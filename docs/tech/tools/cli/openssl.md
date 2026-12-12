---
date: 2023-12-22
modified: 2023-12-22
description: OpenSSL certificate, key, TLS and file-encryption examples.
tags:
- Tech
- Tools
---

# OpenSSL

| What          | Where |
|---------------|-------|
| Official Page | <https://www.openssl.org/> |
| Source        | <https://github.com/openssl/openssl> |
| Download      | <https://www.openssl.org/source/> (source releases) |
| Documentation | <https://docs.openssl.org/> |
| Install       | Use your OS package manager or a trusted binary distributor |

These examples target OpenSSL 3.x and Unix shells/Git Bash. Check `openssl version -a`; filenames do not determine a certificate's encoding. Use fresh output files, protect private keys and never commit them. On Unix, `umask 077` before creating key files restricts their default permissions.

If a command cannot find `openssl.cnf`, check whether `OPENSSL_CONF` points to a removed or different installation. Use the configuration belonging to the OpenSSL build you are running, rather than changing unrelated shared settings.

Another tool for testing TLS is <https://testssl.sh/>. Run network tests only against services you own or are authorized to assess.

## Create certificates and keys

Generate an encrypted private key and Certificate Signing Request (CSR). Enter a strong key passphrase when prompted; the CA must validate and issue the requested certificate:

``` sh
openssl req -out CSR.csr -new -newkey rsa:2048 -sha256 -keyout privateKey.key \
  -addext "subjectAltName=DNS:localhost,IP:127.0.0.1"
```

Generate a self-signed localhost certificate for a lab. This deliberately writes an **unencrypted** key (`-noenc`, called `-nodes` in older examples); restrict access to it. The certificate is not automatically trusted by clients:

``` sh
openssl req -x509 -sha256 -noenc -days 365 -newkey rsa:2048 \
  -keyout localhost.key -out localhost.crt -subj "/CN=localhost" \
  -addext "subjectAltName=DNS:localhost,IP:127.0.0.1" \
  -addext "basicConstraints=critical,CA:FALSE"
```

The following `certificate.crt`/`privateKey.key` examples refer to a matching issued certificate and its key, not necessarily the separate localhost lab files above.

Generate a certificate signing request (CSR) for an existing private key

``` sh
openssl req -out renewed.csr -key privateKey.key -new -sha256 \
  -addext "subjectAltName=DNS:localhost,IP:127.0.0.1"
```

Generate a certificate signing request based on an existing certificate

``` sh
openssl x509 -x509toreq -in certificate.crt -out from-certificate.csr -signkey privateKey.key
```

This is a new request, not a certificate renewal by itself. Certificate extensions are not all copied automatically; inspect/re-add required SANs before submitting.

Remove a passphrase from a private key only when the consuming service requires it. `pkey` also supports non-RSA keys:

``` sh
openssl pkey -in privateKey.key -out newPrivateKey.pem
```

If a service needs a DH parameter file, use a standardized finite-field group instead of spending minutes generating custom primes. TLS 1.3 normally negotiates named groups:

``` sh
openssl genpkey -genparam -algorithm DH -pkeyopt group:ffdhe4096 -out dhparam.pem
```

Remove Passphrase from SSL Key

``` sh
openssl pkey -in www.key -out new.key
```

## Validate Certificates and Keys

Compare SHA-256 hashes of the **DER-encoded public keys**, which works for RSA and EC keys rather than only comparing RSA moduli. All three should match. Bash's `pipefail` prevents a failed decoder from being hidden by hashing empty input:

``` bash
set -euo pipefail
openssl x509 -in certificate.crt -pubkey -noout | openssl pkey -pubin -outform DER | openssl dgst -sha256
openssl pkey -in privateKey.key -pubout -outform DER | openssl dgst -sha256
openssl req -in CSR.csr -pubkey -noout | openssl pkey -pubin -outform DER | openssl dgst -sha256
```

Check a TLS connection with SNI, hostname verification and failure on certificate-validation errors:

``` sh
openssl s_client -connect www.google.com:443 -servername www.google.com \
  -showcerts -verify_hostname www.google.com -verify_return_error
```

`-showcerts` shows the certificates **sent by the server**, not necessarily a complete or trusted chain; roots are usually omitted. The client needs an appropriate CA trust store (`-CAfile` for a private CA). A successful handshake alone does not prove certificate validity.

Check Certificate

``` sh
openssl x509 -in certificate.crt -text -noout
```

Check CSR of Certificate

Decode your Certificate Signing Request (CSR) and verify that it contains the correct information:

``` sh
openssl req -in CSR.csr -noout -text -verify
```

Check a private key

``` sh
openssl pkey -in privateKey.key -check -noout
```

Check a PKCS#12 file (.pfx or .p12)

``` sh
openssl pkcs12 -info -noout -in keyStore.p12
```

## Converting Using OpenSSL

Convert certificates and keys to different formats to make them compatible with OS/software required.

Convert a DER file (.crt .cer .der) to PEM

``` sh
openssl x509 -inform der -in certificate.cer -out certificate.pem
```

Convert a PEM file to DER

``` sh
openssl x509 -outform der -in certificate.pem -out certificate.der
```

Convert a PKCS#12 file (.pfx .p12) containing a private key and certificates to PEM

You can add `-nocerts` to output only keys or `-nokeys` to output only certificates. By default, exported private keys are encrypted and prompt for an output passphrase; adding `-noenc` would remove that protection.

``` sh
openssl pkcs12 -in keyStore.pfx -out keyStore.pem
```

Convert a PEM certificate file and a private key to PKCS#12 (.pfx .p12)

``` sh
openssl pkcs12 -export -out certificate.pfx -inkey privateKey.key -in certificate.crt -certfile CACert.crt
```

`CACert.crt` must contain the appropriate additional issuer-chain certificates; omit `-certfile` if none are needed. For trusted old PFX files using algorithms such as RC2, OpenSSL 3 may need `-legacy` for import. Do not enable legacy algorithms globally just to read an archive.

## How to encrypt and decrypt files with OpenSSL

Install the OpenSSL CLI. Development headers are not needed for these commands:

Run `openssl version -a` to check the installation. On Debian/Ubuntu:

``` sh
sudo apt install openssl
```

Create a test file named **"plain.txt"** which we shall encrypt & decrypt in the next step.

``` sh
echo "this is a test" > plain.txt
```

Historical encrypt/decrypt example using Triple DES (**retired; do not use for new data**).

These commands prompt for the password rather than exposing `password` in shell history/process arguments. Both sides must use the same PBKDF2 iteration count; old examples without PBKDF2 produce a different format:

``` sh
openssl enc -des-ede3-cbc -salt -pbkdf2 -iter 200000 -in plain.txt -out encrypted-des3.bin
openssl enc -des-ede3-cbc -d -pbkdf2 -iter 200000 -in encrypted-des3.bin -out decrypted-des3.txt
```

The decrypted plaintext should match the test file:

``` sh
diff -s plain.txt decrypted-des3.txt
```

Encrypt and Decrypt example via AES-256 with CBC

Use `openssl enc -list` to inspect available ciphers. This AES-CBC example is a demonstration, **not authenticated file encryption**: changes to ciphertext or a wrong password are not reliably detected. `enc` does not support GCM/CCM; do not just substitute `-aes-256-gcm`. Prefer a suitable authenticated file-encryption tool, such as [GPG](gpg.md), for sensitive files.

``` sh
openssl enc -aes-256-cbc -a -salt -pbkdf2 -iter 200000 -in plain.txt -out encrypted-aes.txt
openssl enc -aes-256-cbc -d -a -pbkdf2 -iter 200000 -in encrypted-aes.txt -out decrypted-aes.txt
```

Encrypt image bytes using a raw key and IV. The fixed values below are **public demonstration values, not secrets**; real CBC use needs a fresh unpredictable IV and proper key management. `-K` exposes the key in process arguments. Ordinary encrypted PNG data is not a usable image, but do not judge encryption by its signature: these particular demo values can even retain the PNG header. Verify with a full decrypt/byte comparison, not the filename or first bytes:

``` sh
openssl enc -aes-128-cbc -K "55555555555555555555555555555555" -iv "83deccd3f93b37c70d37297f319cf367" -in WRxFKdq.png -out OMG_SAME_IMAGE.bin
```

Historical screenshot (the commands/password handling above have been updated):

![OpenSSL fle encyption and decryption demo](_openssl_file_encrpytion_decryption.webp)

## HTTPS webserver

`s_server` is a TLS diagnostic server, not a production webserver. These independent localhost examples use unencrypted lab keys and `-www` to return a status page, rather than `-WWW`, which serves files from the working directory:

``` sh
openssl req -x509 -newkey rsa:2048 -noenc -days 30 -subj "/CN=localhost" \
  -addext "subjectAltName=DNS:localhost,IP:127.0.0.1" -addext "basicConstraints=critical,CA:FALSE" \
  -keyout demo.key -out demo.crt &&
openssl s_server -www -accept 127.0.0.1:8443 -cert demo.crt -key demo.key
```

``` sh
openssl req -newkey rsa:2048 -noenc -x509 -subj "/CN=localhost" -days 30 \
  -addext "subjectAltName=DNS:localhost,IP:127.0.0.1" -addext "basicConstraints=critical,CA:FALSE" \
  -out server.cert -keyout server.key
```

``` sh
openssl s_server -accept 127.0.0.1:7781 -cert server.cert -key server.key -www
```

Stop the server with `Ctrl+C`. A client must explicitly trust the lab certificate; do not suppress verification to make a test appear successful.

## Extract a certificate and private key from PFX file

``` bash
set -euo pipefail
umask 077
PfxCert='cert.pfx'
CertName='cert'
openssl pkcs12 -in "$PfxCert" -nocerts -out "$CertName.encrypted-key.pem"
openssl pkcs12 -in "$PfxCert" -clcerts -nokeys -out "$CertName.pem"
```

The first command exports an encrypted private key; the second exports end-entity certificates. Omit `-clcerts` if you need all certificates. Only if an application requires an unencrypted key, explicitly run `openssl pkey -in cert.encrypted-key.pem -out cert.key` and protect that file.

## Create a random password

``` sh
openssl rand -base64 32
```
