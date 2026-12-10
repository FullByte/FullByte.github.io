---
date: 2023-12-22
modified: 2023-12-22
description: Notes on the scripting and AWS challenges in Advent of Cyber 2 and 3.
tags:
- Tech
- Security
---

# Advent of Cyber

## Advent of Cyber 2

These notes are from a challenge I did @[tryhackme](https://tryhackme.com) called [Advent of Cyber 2](https://tryhackme.com/room/adventofcyber2).

### [Day 16] Scripting Help! Where is Santa?

A short Python script to query the API :) Install Requests with `python -m pip install requests`.

`range(1, 100, 2)` queries the **odd IDs from 1 to 99**, not every ID. To query all IDs from 1 through 100, use `range(1, 101)` instead. `localhost` refers to the machine running this script; the example assumes the API is reachable there on port `8080`.

``` python
import requests

with requests.Session() as session:
    for number in range(1, 100, 2):
        response = session.get(f"http://localhost:8080/api/{number}", timeout=10)
        response.raise_for_status()
        print(f"{number} --> {response.text}")
```

## Advent of Cyber 3

These notes are from [Advent of Cyber 3](https://tryhackme.com/room/adventofcyber3).

### [Day 17] Cloud Elf Leaks

Install AWS CLI v2 on Linux **x86-64**, with `unzip` available. For other architectures or an existing installation, follow the [AWS installation instructions](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html).

``` sh
curl --fail --show-error "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install
aws --version
```

List the challenge's public S3 bucket and download the backup to a file, rather than printing a ZIP archive to the terminal. This bucket name comes from the historical exercise and may no longer be available.

``` sh
aws s3 ls s3://images.bestfestivalcompany.com/ --no-sign-request

aws s3 cp s3://images.bestfestivalcompany.com/wp-backup.zip ./wp-backup.zip --no-sign-request
```

The WordPress configuration in the backup contains PHP settings like these. Substitute the credentials supplied by the current lab:

``` php
define('S3_UPLOADS_BUCKET', 'images.bestfestivalcompany.com');
define('S3_UPLOADS_KEY', '<LAB_ACCESS_KEY_ID>');
define('S3_UPLOADS_SECRET', '<LAB_SECRET_ACCESS_KEY>');
define('S3_UPLOADS_REGION', 'us-east-1');
```

Configure a named profile instead of overwriting the default one:

``` sh
aws configure --profile aoc-lab
```

``` text
AWS Access Key ID [None]: <LAB_ACCESS_KEY_ID>
AWS Secret Access Key [None]: <LAB_SECRET_ACCESS_KEY>
Default region name [None]: us-east-1
Default output format [None]: json
```

Use the same profile throughout. `get-access-key-info` returns the owning account ID, not whether the key is active or which permissions it has. `get-caller-identity` identifies the principal represented by the configured credentials.

``` sh
LAB_ACCESS_KEY_ID=$(aws configure get aws_access_key_id --profile aoc-lab)
aws sts get-access-key-info --access-key-id "$LAB_ACCESS_KEY_ID" --profile aoc-lab
aws s3 ls --profile aoc-lab
aws sts get-caller-identity --profile aoc-lab
aws ec2 describe-instances --output text --region us-east-1 --profile aoc-lab
```

Secrets Manager is regional. There is no AWS region named `us-north-1`; the original exercise uses `eu-north-1` (Stockholm). Use the region containing the lab's secret.

``` sh
aws secretsmanager list-secrets --region eu-north-1 --profile aoc-lab
aws secretsmanager get-secret-value --secret-id HR-Password --region eu-north-1 --profile aoc-lab
```
