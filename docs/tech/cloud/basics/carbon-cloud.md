---
date: 2025-02-13
modified: 2025-02-13
description: Run an Azure-backed Cloud Carbon Footprint dashboard on Ubuntu with Node, nginx, HTTPS, and systemd.
tags:
- Tech
- Cloud
---

# Cloud Carbon Footprint

[Cloud Carbon Footprint (CCF)](https://www.cloudcarbonfootprint.org/) estimates energy use and carbon emissions from cloud usage and billing data. Its estimates are not the same as a cloud provider's own carbon report.

This setup uses an Ubuntu VM, the Azure data source, and CCF's client/API development commands. The current `latest` tag requires **Node 24 or newer** and includes **Yarn 4.12.0**.

## Prepare Azure

Create an app registration, add a client secret, and record:

- Application (client) ID: `AZURE_CLIENT_ID`
- Directory (tenant) ID: `AZURE_TENANT_ID`
- Client secret **value**, not its Secret ID: `AZURE_CLIENT_SECRET`

Assign **Reader** to the application's service principal in each subscription to track. Billing-data access also depends on the subscription's billing agreement and billing-scope permissions; check those if usage-detail requests are denied. **Billing Reader** may be relevant at the billing scope, but **Carbon Optimization Reader** is not required by CCF's Consumption API workflow.

See the [CCF Azure setup](https://www.cloudcarbonfootprint.org/docs/azure/) for provider requirements.

Create an Ubuntu VM and connect using a private key. From a Unix shell, replace `198.51.100.10` with the VM's IP address. The tunnel exposes the VM's dashboard at `http://localhost:3000` on your computer:

``` sh
chmod 400 ~/.ssh/ccfkey.pem
ssh -i ~/.ssh/ccfkey.pem -L 3000:127.0.0.1:3000 carbonuser@198.51.100.10
```

## Install Dependencies

Run these commands on the VM. Install nvm before calling it, then select Node 24:

``` sh
sudo apt update
sudo apt install git curl ca-certificates
export NVM_DIR="$HOME/.nvm"
mkdir -p "$NVM_DIR"
curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.41.0/install.sh | bash
. "$NVM_DIR/nvm.sh"
nvm install 24
nvm use 24
corepack enable yarn
```

Node 24 includes Corepack. Run Yarn from the repository below so it uses the project's configured release.

## Install CCF

### Download

Clone the `latest` tag into the directory used by the remaining commands:

``` sh
git clone --depth 1 --branch latest https://github.com/cloud-carbon-footprint/cloud-carbon-footprint.git ~/cloud-carbon-footprint-latest
cd ~/cloud-carbon-footprint-latest
node --version
yarn --version
```

### Configure Azure

Create the API's environment file as the VM user:

``` sh
nano ~/cloud-carbon-footprint-latest/packages/api/.env
```

Use this Azure configuration, replacing the credential placeholders:

``` dotenv
AZURE_USE_BILLING_DATA=true
AZURE_INCLUDE_ESTIMATES=true
AZURE_CLIENT_ID=your-client-id
AZURE_CLIENT_SECRET=your-client-secret-value
AZURE_TENANT_ID=your-tenant-id
AZURE_AUTH_MODE=default
AZURE_CONSUMPTION_CHUNKS_DAYS=0
AZURE_SUBSCRIPTION_CHUNKS=0
```

All accessible subscriptions are fetched by default. To select particular subscriptions, add `AZURE_SUBSCRIPTIONS=["subscription-id-1","subscription-id-2"]`.

The minimal configuration uses the default local-file cache, so MongoDB is not needed. The API's `.env.template` documents additional settings; copying it unchanged would also enable its example MongoDB configuration. The CLI has a separate `packages/cli/.env`, needed only when running the CLI.

### Configure the Client

Edit `packages/client/src/Config.ts` and replace the `CURRENT_PROVIDERS` array with Azure only, leaving the other configuration fields unchanged:

``` typescript
CURRENT_PROVIDERS: [{ key: 'azure', name: 'Azure' }],
```

Create `packages/client/.env` with UI settings:

``` dotenv
HOST=127.0.0.1
REACT_APP_BASE_URL=/api
```

Azure credentials stay in the API configuration; this client file contains no credentials.

### Install and Run

Install dependencies:

``` sh
cd ~/cloud-carbon-footprint-latest
yarn install
```

Use two terminals on the VM. In the first:

``` sh
cd ~/cloud-carbon-footprint-latest
yarn start-api
```

In the second, load nvm if this is a fresh shell:

``` sh
. "$HOME/.nvm/nvm.sh"
nvm use 24
cd ~/cloud-carbon-footprint-latest
yarn start-client
```

Alternatively, `yarn start` runs both processes in one terminal. Do not combine it with a separate `start-api`, because that starts the API twice.

The client listens on **3000** and proxies `/api` to the API on **4000**. Open `http://localhost:3000` through the SSH tunnel and inspect the terminals for startup or Azure API errors. The first estimate request can take time while usage data is fetched.

## Access and Startup

### Configure nginx

Use nginx rather than a port-80 NAT redirect, so the UI and API share one origin. Stop the development client with `Ctrl+C` in its terminal, then build and copy the static dashboard. Keep the API running:

``` sh
cd ~/cloud-carbon-footprint-latest
sudo apt install nginx
yarn workspace @cloud-carbon-footprint/client build:app &&
  sudo install -d /var/www/cloud-carbon-footprint &&
  sudo cp -r packages/client/build/. /var/www/cloud-carbon-footprint/
sudo nano /etc/nginx/sites-available/cloud-carbon-footprint
```

Replace `ccf.example.com` with a hostname that resolves to the VM:

``` nginx
server {
  listen 80;
  server_name ccf.example.com;
  root /var/www/cloud-carbon-footprint;
  index index.html;

  location /api/ {
    proxy_pass http://127.0.0.1:4000;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto $scheme;
  }

  location / {
    try_files $uri $uri/ /index.html;
  }
}
```

The API `proxy_pass` deliberately has no trailing slash: `/api/...` must reach the API with that prefix intact. nginx serves the built client directly, so port 3000 and the client development server are no longer needed.

``` sh
sudo ln -s /etc/nginx/sites-available/cloud-carbon-footprint /etc/nginx/sites-enabled/cloud-carbon-footprint
sudo nginx -t && sudo systemctl reload nginx
```

### Enable HTTPS

The hostname must resolve to the VM, and inbound TCP 80/443 must reach nginx through the VM's network security group and any host firewall.

``` sh
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d ccf.example.com
sudo certbot renew --dry-run
```

### Autostart

Stop the manually started API before starting the service. This unit runs the API with the same development command used above; nginx serves the built client:

``` sh
sudo nano /etc/systemd/system/cloud-carbon-footprint-api.service
```

Use the following content, adjusting `carbonuser` and the home directory to match the VM user:

``` ini
[Unit]
Description=Cloud Carbon Footprint API
Wants=network-online.target
After=network-online.target

[Service]
Type=simple
User=carbonuser
WorkingDirectory=/home/carbonuser/cloud-carbon-footprint-latest
Environment=NVM_DIR=/home/carbonuser/.nvm
Environment=NODE_ENV=development
ExecStart=/bin/bash -c '. "$NVM_DIR/nvm.sh" && nvm use 24 && exec yarn start-api'
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
```

Enable it and inspect its logs:

``` sh
sudo systemctl daemon-reload
sudo systemctl enable --now cloud-carbon-footprint-api.service
sudo systemctl status cloud-carbon-footprint-api.service
sudo journalctl -u cloud-carbon-footprint-api.service -n 50 --no-pager
```

References: [CCF getting started](https://www.cloudcarbonfootprint.org/docs/getting-started/), [configuration glossary](https://www.cloudcarbonfootprint.org/docs/configurations-glossary/), and [current source](https://github.com/cloud-carbon-footprint/cloud-carbon-footprint/tree/latest).
