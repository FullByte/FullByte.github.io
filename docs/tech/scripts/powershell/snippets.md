---
date: 2024-12-18
modified: 2026-12-10
description: PowerShell examples for registry inspection, PATH, image conversion and network testing.
tags:
- Tech
- Scripting
---

# PowerShell Snippets

Most system and image examples below require Windows.

## Registry

List Outlook add-in subkeys, then read their values:

``` ps1
Get-ChildItem -Path "HKCU:\Software\Microsoft\Office\Outlook\Addins" | Get-ItemProperty
Get-ChildItem -Path "HKLM:\Software\Microsoft\Office\Outlook\Addins" | Get-ItemProperty
```

## Add PATH

Persist the current filesystem folder in your Windows user's PATH without adding it twice.

``` ps1
$folder = (Get-Location).ProviderPath
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if ($folder -notin ($userPath -split ';')) {
    $newPath = (@($folder, $userPath) | Where-Object { $_ }) -join ';'
    [Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
}
```

Open a new terminal to inherit the change. Use the `Machine` scope only when a system-wide change is intended and you have administrator privileges.

## Media

Convert PNG images in the current folder to JPEG on Windows. JPEG does not support transparency, so flatten transparent pixels onto white. Existing JPEGs are not overwritten:

``` ps1
Add-Type -AssemblyName System.Drawing
$encoder = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() |
    Where-Object MimeType -EQ 'image/jpeg'
Get-ChildItem -File -Filter *.png | ForEach-Object {
    $jpg = [System.IO.Path]::ChangeExtension($_.FullName, '.jpg')
    if (Test-Path -LiteralPath $jpg) { throw "File already exists: $jpg" }
    $img = [System.Drawing.Image]::FromFile($_.FullName)
    $bitmap = $graphics = $parameters = $null
    try {
        $bitmap = [System.Drawing.Bitmap]::new($img.Width, $img.Height)
        $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
        $graphics.Clear([System.Drawing.Color]::White)
        $graphics.DrawImage($img, 0, 0, $img.Width, $img.Height)
        $parameters = [System.Drawing.Imaging.EncoderParameters]::new(1)
        $parameters.Param[0] = [System.Drawing.Imaging.EncoderParameter]::new(
            [System.Drawing.Imaging.Encoder]::Quality, [long]90)
        $bitmap.Save($jpg, $encoder, $parameters)
        Write-Output "Converted: $jpg"
    }
    finally {
        if ($parameters) { $parameters.Dispose() }
        if ($graphics) { $graphics.Dispose() }
        if ($bitmap) { $bitmap.Dispose() }
        $img.Dispose()
    }
}
```

## Network

### Static Web Server

Install Polaris (`Install-Module -Name Polaris -Scope CurrentUser`) and run this one-liner:

``` ps1
Import-Module Polaris; New-PolarisStaticRoute -RoutePath '' -FolderPath (Get-Location).Path -Force; Start-Polaris -Port 8888
```

This Polaris example serves the current directory. Stop it with `Stop-Polaris`.

### UDP

#### UDP Sender

``` ps1
$udpSender = New-Object System.Net.Sockets.UdpClient
try {
    $bytes = [System.Text.Encoding]::UTF8.GetBytes("Hello from the client")
    $udpSender.Send($bytes, $bytes.Length, "127.0.0.1", 12345)
}
finally { $udpSender.Dispose() }
```

#### UDP Listener

``` ps1
$udpClient = New-Object System.Net.Sockets.UdpClient 12345
$remoteEP = New-Object System.Net.IPEndPoint ([System.Net.IPAddress]::Any, 0)

Write-Host "Listening on UDP port 12345..."
try {
    while ($true) {
        $data = $udpClient.Receive([ref]$remoteEP)
        $text = [System.Text.Encoding]::UTF8.GetString($data)
        Write-Host "Received from $($remoteEP.Address): $text"
    }
}
finally { $udpClient.Dispose() }
```

The listener binds to all interfaces. Sending UDP successfully does not prove that a receiver is listening.

#### UDP Check

``` ps1
Get-NetUDPEndpoint | Select-Object -Property LocalAddress, LocalPort, OwningProcess | Sort-Object LocalPort
```

#### UDP Throughput with iPerf

Run `iperf3 -s` on the test server first. `-R` reverses traffic, `-u` selects UDP, and `-P 10` creates ten parallel streams. Set `-b` to an intentional test bitrate rather than relying on the UDP default.

UDP Download

``` ps1
iperf3.exe -c <server> -u -P 10 -b 10M -4 -R
```

UDP Upload

``` ps1
iperf3.exe -c <server> -u -P 10 -b 10M -4
```

### TCP

#### TCP Connect

``` ps1
Test-NetConnection -ComputerName 127.0.0.1 -Port 7600
```

#### TCP Connection with a Timeout

Send and receive timeouts do not limit `Connect`. Bound the asynchronous connection attempt explicitly. A timeout alone cannot distinguish a firewall drop from routing or host problems:

``` ps1
$tcp = New-Object System.Net.Sockets.TcpClient
try {
    $connect = $tcp.ConnectAsync("127.0.0.1", 7600)
    if (-not ([IAsyncResult]$connect).AsyncWaitHandle.WaitOne(3000)) {
        throw [System.TimeoutException]::new("TCP connection timed out after 3 seconds")
    }
    $null = $connect.GetAwaiter().GetResult()
    "Connected"
}
catch [System.Net.Sockets.SocketException] {
    Write-Error "TCP connection failed: $($_.Exception.SocketErrorCode) - $($_.Exception.Message)"
}
finally { $tcp.Dispose() }
```

#### TCP Listener

``` ps1
$listener = [System.Net.Sockets.TcpListener]::Create(7600)
$listener.Start()
Write-Host "TCP listener running on port 7600..."
try {
    while ($true) {
        if ($listener.Pending()) {
            $client = $listener.AcceptTcpClient()
            try { Write-Host "New connection: $($client.Client.RemoteEndPoint)" }
            finally { $client.Dispose() }
        }
        Start-Sleep -Milliseconds 500
    }
}
finally { $listener.Stop() }
```

#### TCP Check

``` ps1
Get-NetTCPConnection -State Listen | Select-Object -Property LocalAddress, LocalPort, OwningProcess | Sort-Object LocalPort
```

#### TCP Check with iPerf

TCP Download

``` ps1
iperf3.exe -c <server> -P 10 -4 -R
```

TCP Upload

``` ps1
iperf3.exe -c <server> -P 10 -4
```

### Multicast

Checks

- Port must be allowed (check Firewall local or in network)
- Verify that the network infrastructure (switches, routers) allows multicast (no filtering/IGMP blocking).
- Ensure both sender and receiver are on the same LAN/subnet (unless you have multicast routing set up).
- Use an administratively scoped test group such as `239.255.0.1`; not all addresses in `224.0.0.0/4` are available for arbitrary application use.
- On machines with multiple network interfaces, explicitly choose the interface for joining or sending if the default route selects the wrong one.

#### Multicast Listener

``` ps1
$groupAddress = "239.255.0.1"
$port = 5001

$udpClient = New-Object System.Net.Sockets.UdpClient
$localEp = New-Object System.Net.IPEndPoint ([System.Net.IPAddress]::Any, $port)
$udpClient.Client.SetSocketOption([System.Net.Sockets.SocketOptionLevel]::Socket, [System.Net.Sockets.SocketOptionName]::ReuseAddress, $true)
$udpClient.ExclusiveAddressUse = $false
$udpClient.Client.Bind($localEp)

$udpClient.JoinMulticastGroup([System.Net.IPAddress]::Parse($groupAddress))

Write-Host "Listening for multicast on ${groupAddress}:$port..."
try {
    while ($true) {
        $received = $udpClient.Receive([ref]$localEp)
        $text = [System.Text.Encoding]::UTF8.GetString($received)
        Write-Host "Received from $($localEp.Address): $text"
    }
}
finally { $udpClient.Dispose() }
```

#### Multicast Sender

``` ps1
$groupAddress = "239.255.0.1"
$port = 5001
$message = "Hello multicast from $(hostname)"
$remoteIp = [System.Net.IPAddress]::Parse($groupAddress)
$remoteEp = New-Object System.Net.IPEndPoint $remoteIp, $port

$udpClient = New-Object System.Net.Sockets.UdpClient
$bytes = [System.Text.Encoding]::UTF8.GetBytes($message)

try {
    for ($i = 1; $i -le 10; $i++) {
        $udpClient.Send($bytes, $bytes.Length, $remoteEp) | Out-Null
        Write-Host "Sent: $message"
        Start-Sleep -Seconds 1
    }
}
finally { $udpClient.Dispose() }
```
