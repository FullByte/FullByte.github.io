---
date: 2023-12-22
modified: 2023-12-22
description: These notes are from a challenge I did @hackthebox called LightningFast.
tags:
- Tech
- Security
---

# Lightning Fast

These notes are from a challenge I did @[hackthebox](https://hackthebox.com) called [LightningFast](https://app.hackthebox.com/challenges/lightningfast).

Download the files and start the challenge instance.

Playing the game requires connecting to that instance. The address `206.189.117.48:31690` below belongs to the historical capture; use the IP and port assigned to your current instance.

The score is stored even if the game is stopped.
It could be stored locally... or transmitted to the challenge server.

Let's run Wireshark, replace the IP in the display filter `ip.addr == 206.189.117.48`, search for a POST, and choose **Follow > HTTP Stream**.

The following excerpt is reformatted with blank lines between messages for readability. It includes both client requests and server responses, not a single request to paste into a socket.

``` http
POST /moupNn HTTP/1.1
Host: 206.189.117.48:31690
User-Agent: UnityPlayer/2021.1.12f1 (UnityWebRequest/1.0, libcurl/7.75.0-DEV)
Accept: /
Accept-Encoding: identity
Content-Type: application/json
X-Unity-Version: 2021.1.12f1
Content-Length: 14

{"score": 161}

HTTP/1.1 200 OK
X-Powered-By: Express
Content-Type: application/json; charset=utf-8
Content-Length: 13
ETag: W/"d-t6O51JE27cWM115Auh24Li81kk8"
Date: Thu, 01 Sep 2022 19:05:23 GMT
Connection: keep-alive
Keep-Alive: timeout=5

{"score":161}

GET /endpoints HTTP/1.1
Host: 206.189.117.48:31690
User-Agent: UnityPlayer/2021.1.12f1 (UnityWebRequest/1.0, libcurl/7.75.0-DEV)
Accept: /
Accept-Encoding: identity
X-Unity-Version: 2021.1.12f1

HTTP/1.1 200 OK
X-Powered-By: Express
Content-Type: application/json; charset=utf-8
Content-Length: 37
ETag: W/"25-U7Gi7IARGv2RpF3sXmCE8Zala8Q"
Date: Thu, 01 Sep 2022 19:05:23 GMT
Connection: keep-alive
Keep-Alive: timeout=5

{"getter":"xLsFrn","setter":"moupNn"}

GET /xLsFrn HTTP/1.1
Host: 206.189.117.48:31690
User-Agent: UnityPlayer/2021.1.12f1 (UnityWebRequest/1.0, libcurl/7.75.0-DEV)
Accept: /
Accept-Encoding: identity
X-Unity-Version: 2021.1.12f1

HTTP/1.1 200 OK
X-Powered-By: Express
Content-Type: application/json; charset=utf-8
Content-Length: 13
ETag: W/"d-t6O51JE27cWM115Auh24Li81kk8"
Date: Thu, 01 Sep 2022 19:05:26 GMT
Connection: keep-alive
Keep-Alive: timeout=5

{"score":161}
```

The first bit is already interesting: the game sends the score as JSON. `/endpoints` reveals the getter and setter names. In this capture they are `xLsFrn` and `moupNn`; use the names returned by your instance.

These commands use Bash. Set the current instance address, inspect its endpoints, then send a POST to its setter, for example to set the score to `666`:

``` sh
HOST='YOUR_INSTANCE_IP'
PORT='YOUR_INSTANCE_PORT'
BASE_URL="http://$HOST:$PORT"
curl --fail --show-error "$BASE_URL/endpoints"
curl --fail --show-error -H 'X-Unity-Version: 2021.1.12f1' \
  -H 'Content-Type: application/json' --data '{"score": 666}' "$BASE_URL/moupNn"
curl --fail --show-error "$BASE_URL/xLsFrn"
```

Once we start a new game the score continues at 666.

There are many options to send a POST request... let's use Telnet to achieve the required score for the flag :D

The Windows Telnet Client is an optional Windows feature. Enable CRLF line endings so that Enter terminates HTTP header lines correctly:

``` console
telnet
Microsoft Telnet> set crlf
Microsoft Telnet> open YOUR_INSTANCE_IP YOUR_INSTANCE_PORT
```

Then paste only the adjusted request, using your instance's setter path and `Host` header. Leave the blank line between headers and body. `Content-Length` counts body **bytes**: the ASCII body `{"score": 1000000}` below is exactly `18` bytes, excluding any trailing newline.

``` telnet
POST /moupNn HTTP/1.1
Host: YOUR_INSTANCE_IP:YOUR_INSTANCE_PORT
User-Agent: UnityPlayer/2021.1.12f1 (UnityWebRequest/1.0, libcurl/7.75.0-DEV)
Accept: /
Accept-Encoding: identity
Content-Type: application/json
X-Unity-Version: 2021.1.12f1
Content-Length: 18

{"score": 1000000}
```

Once the score is set to `1000000`, we get to see the flag in the store ^^
