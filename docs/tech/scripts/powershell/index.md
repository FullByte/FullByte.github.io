---
date: 2023-12-22
modified: 2026-12-10
description: PowerShell examples for files, Windows administration, encryption, email and services.
tags:
- Tech
- Scripting
---

# PowerShell Snippets

PowerShell examples for administration and everyday tasks. Windows-specific APIs, COM objects and management modules do not work on every platform.

- [Installation and module management](setup.md)
- [Scripting advice](advice.md)
- [Registry, images and network snippets](snippets.md)

## String manipulation

- Preview renaming JPEG files to their MD5 digest: ```Get-ChildItem -File -Recurse -Filter '*.jpg' | ForEach-Object { $hash = (Get-FileHash -LiteralPath $_.FullName -Algorithm MD5).Hash; Rename-Item -LiteralPath $_.FullName -NewName "$hash.jpg" -WhatIf }```
- Preview renaming all files in a folder to their MD5 digest while keeping extensions: ```Get-ChildItem -File | ForEach-Object { $hash = (Get-FileHash -LiteralPath $_.FullName -Algorithm MD5).Hash; Rename-Item -LiteralPath $_.FullName -NewName "$hash$($_.Extension)" -WhatIf }```
- Get only file names of a folder: ```Get-ChildItem -File | Select-Object -ExpandProperty Name```

Remove `-WhatIf` only after reviewing the proposed renames. Identical files produce the same target name; do not force overwrites. MD5 is useful here as a naming convention, not for security-sensitive integrity checks.

### Base64 Decode/Encode

- Decode: ```[System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String("dGVzdA=="))```
- Encode: ```[Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes("test"))```

### Create a password

Random printable password (PowerShell 7+). Use a cryptographic generator, not `System.Random`:

``` ps1
function New-Password {
    param([ValidateRange(1, 1024)][int]$Length = 20)
    $characters = for ($i = 0; $i -lt $Length; $i++) {
        [char][System.Security.Cryptography.RandomNumberGenerator]::GetInt32(33, 127)
    }
    -join $characters
}
New-Password 15
```

Random 32-byte token represented as 64 hexadecimal characters:

``` ps1
$buffer = New-Object byte[] 32
$rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
try { $rng.GetBytes($buffer) }
finally { $rng.Dispose() }
[BitConverter]::ToString($buffer).Replace("-", "")
```

## System information

List executable files in Windows PATH directories. Report stale directories rather than hiding access errors:

``` ps1
$extensions = $env:PATHEXT -split ';'
$env:Path -split ';' | Where-Object { $_ } | Select-Object -Unique | ForEach-Object {
    if (Test-Path -LiteralPath $_ -PathType Container) {
        Get-ChildItem -LiteralPath $_ -File | Where-Object { $_.Extension -in $extensions }
    }
    else { Write-Warning "PATH directory not found: $_" }
} | Select-Object FullName
```

Programs that run on this system

``` ps1
Get-ScheduledTask | Get-ScheduledTaskInfo | FT
Get-Service
Get-Process
```

Last boot time

``` ps1
Write-Output "System boot:" (Get-CimInstance -ClassName win32_operatingsystem | Select-Object -ExpandProperty LastBootUpTime)
```

Last Installation Date

``` ps1
Write-Output "System install:" (Get-CimInstance -Class Win32_OperatingSystem).InstallDate
```

Installed OCR Packages

``` ps1
Get-WindowsCapability -Online | Where-Object { $_.Name -Like 'Language.OCR*' } | Sort-Object -Property State -Descending | Format-Table -AutoSize
```

Get WiFi Passwords (add more cultures if needed):

``` ps1
$keyword = @{"de-DE" = 'Schlüsselinhalt'; "en-US" = 'Key Content'}
Invoke-Expression -Command '(netsh wlan show profiles) | Select-String "\:(.+)$" | %{$name=$_.Matches.Groups[1].Value.Trim(); $_} | %{(netsh wlan show profile name="$name" key=clear)} | Select-String ($keyword[(get-culture).Name]+"\W+\:(.+)$") | %{$pass=$_.Matches.Groups[1].Value.Trim(); $_} | %{[PSCustomObject]@{ WiFi=$name;PASSWORD=$pass }} | Format-Table -AutoSize'
```

### Thermal-Zone Temperatures

These counters report firmware thermal zones, not necessarily CPU cores, and may be unavailable on your hardware. `Temperature` is measured in Kelvin:

``` ps1
Get-CimInstance -ClassName Win32_PerfFormattedData_Counters_ThermalZoneInformation |
    Select-Object Name, @{Name='TemperatureInCelsius';Expression={$_.Temperature - 273.15}}
```

Log thermal-zone temperatures over time; press Ctrl+C to stop:

``` ps1
while ($true) {
    $date = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $tempInfo = Get-CimInstance -ClassName Win32_PerfFormattedData_Counters_ThermalZoneInformation |
    Select-Object @{Name='Timestamp';Expression={$date}}, Name, @{Name='TemperatureInCelsius';Expression={"{0:N2}" -f ($_.Temperature - 273.15)}}
    $tempInfo | Out-String | Out-File -FilePath "TemperatureLog.txt" -Append
    Start-Sleep -Seconds 5
}
```

WinSAT information

Run `WinSAT formal` from an elevated Windows shell where the tool is available. It performs benchmarks; do not run it casually on a busy production machine. XML contents depend on the tests completed.

``` ps1
# Get WinSAT Data (XML)
WinSAT formal
$path = Get-ChildItem -Path 'C:\Windows\Performance\WinSAT\DataStore\*Formal.*.xml' | Sort-Object -Property CreationTime -Descending | Select-Object -First 1 -ExpandProperty FullName 

# Parse as XML
$xml = [xml]::new()
$xml.Load($Path)

# Read XML
$node = $xml.WinSAT.Metrics.CPUMetrics.CompressionMetric
'CPU Compression Performance is {0} {1}' -f $node.'#text', $node.units
'CPU Manufacturer is {0} ' -f $xml.WinSAT.SystemConfig.Processor.Instance.Signature.Manufacturer.friendly
```

Windows Defender statistics/information

``` ps1
$DefenderStatus = (Get-Service WinDefend -ErrorAction Stop).Status
if ($DefenderStatus -ne "Running") {
    throw "The Windows Defender service is not currently running"
}
Get-MpComputerStatus
```

Firmware-embedded Windows product key, if present (not all activation methods store one here). Treat the output as sensitive:

``` ps1
(Get-CimInstance -ClassName SoftwareLicensingService).OA3xOriginalProductKey
```

List installed apps

``` ps1
# Get install apps from app-store
Get-AppxPackage | Select-Object -Property Name, Status, Version, InstallLocation | Format-Table

# List registered desktop applications without triggering MSI consistency checks
$uninstallPaths = @(
    'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
    'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
    'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
)
Get-ItemProperty -Path $uninstallPaths |
    Where-Object { $_.DisplayName -and $_.Publisher -notlike '*Microsoft*' } |
    Select-Object DisplayName, DisplayVersion, Publisher | Sort-Object DisplayName
```

List installed Windows Store apps for the current user, excluding Microsoft packages. This is a listing, not an uninstall script:

``` ps1
Import-Module Appx
$Packages = Get-AppxPackage
$Whitelist = @('*WindowsCalculator*', '*MSPaint*', '*Office.OneNote*', '*Microsoft.net*', '*MicrosoftEdge*', '*Microsoft*') ## Ignore MS Stuff

## Remove all things to ignore
ForEach($App in $Packages){
    $Matched = $false
    Foreach($Item in $Whitelist){
        If($App.Name -like $Item){
            $Matched = $true
            break
        }
    }

    if($matched -eq $false){
        [PSCustomObject]@{
        Name = $App.Name
        Location = $App.InstallLocation
        }
    }
}
```

List all Start Menu Programs and their paths

``` ps1
ForEach ($Item in Get-ChildItem "$Env:ProgramData\Microsoft\Windows\Start Menu\Programs" -Recurse -Include *.lnk) {
    $Shell = New-Object -ComObject WScript.Shell
    $Properties = @{ ShortcutName = $Item.Name; Target = $Shell.CreateShortcut($Item).targetpath }
    New-Object PSObject -Property $Properties
}
```

## System Config

### Enable Remote Desktop

Requires administrator privileges and a Windows edition that can host RDP. Keep Network Level Authentication enabled and restrict incoming RDP to trusted sources:

``` ps1
Set-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name fDenyTSConnections -Value 0
Set-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp' -Name UserAuthentication -Value 1
Get-NetFirewallRule -Name 'RemoteDesktop-UserMode-In-TCP', 'RemoteDesktop-UserMode-In-UDP' |
    Set-NetFirewallRule -Enabled True -RemoteAddress LocalSubnet
```

Run Repair-Volume on all valid drives

``` ps1
Get-Volume | Where-Object { $_.HealthStatus -eq 'Healthy' -and $_.FileSystemType -eq 'NTFS' -and $_.DriveLetter } |
    ForEach-Object { Write-Host "Scanning drive: $($_.DriveLetter)"; Repair-Volume -DriveLetter $_.DriveLetter -Scan }
```

## Take a screenshot

Take a screenshot and save the image on your desktop:

``` ps1
Add-Type -AssemblyName System.Windows.Forms
Add-type -AssemblyName System.Drawing
$Screen = [System.Windows.Forms.SystemInformation]::VirtualScreen
$bitmap = New-Object System.Drawing.Bitmap $Screen.Width, $Screen.Height
$graphic = [System.Drawing.Graphics]::FromImage($bitmap)
try {
    $graphic.CopyFromScreen($Screen.Left, $Screen.Top, 0, 0, $bitmap.Size)
    $bitmap.Save([Environment]::GetFolderPath("Desktop") + "\Screenshot.bmp")
}
finally { $graphic.Dispose(); $bitmap.Dispose() }
```

## Encryption

Encrypt or decrypt a **text file** with CMS and a document-encryption certificate on Windows. Keep a secure backup of the certificate's private key. Encrypted output is separate from the original; these cmdlets are not a binary-file encryption utility.

``` ps1
$pfxPath = "$HOME\document-encryption.pfx"
if (Test-Path -LiteralPath $pfxPath) { throw "PFX backup already exists: $pfxPath" }
$cert = New-SelfSignedCertificate -Subject 'CN=LocalDocumentEncryption' -Type DocumentEncryptionCert -CertStoreLocation Cert:\CurrentUser\My
$pfxPassword = Read-Host -Prompt 'PFX export password' -AsSecureString
Export-PfxCertificate -Cert $cert -FilePath $pfxPath -Password $pfxPassword -ErrorAction Stop

$path = 'D:\test.txt'
$encryptedPath = "$path.cms"
if (Test-Path -LiteralPath $encryptedPath) { throw "File already exists: $encryptedPath" }
Protect-CmsMessage -LiteralPath $path -To $cert -OutFile $encryptedPath -ErrorAction Stop

$message = Unprotect-CmsMessage -LiteralPath $encryptedPath -To $cert -ErrorAction Stop
$message
```

For an existing certificate, select its actual object from `Get-ChildItem Cert:\CurrentUser\My -DocumentEncryptionCert` and ensure it has a private key for decryption. Do not pass a projected `Select-Object` summary as the certificate. Export a newly created private key before relying on it, and do not overwrite an existing PFX backup.

## Sound

Tune the guitar

``` ps1
82, 110, 146, 196, 246, 329 | Foreach-Object {[console]::beep($_,4000)} # E,A,D,G,B,E
```

## Speech

`System.Speech` is Windows-specific. Its availability depends on the PowerShell/.NET installation; Windows PowerShell 5.1 includes .NET Framework support. Use `Add-Type` rather than deprecated partial-name assembly loading:

``` ps1
Add-Type -AssemblyName System.Speech
$tts = New-Object System.Speech.Synthesis.SpeechSynthesizer
$tts.Speak("OMG I can speak!")
```

It is possible to add [SSML](https://www.w3.org/TR/speech-synthesis) to set pitch and language:

``` ps1
Add-Type -AssemblyName System.speech
$tts = New-Object System.Speech.Synthesis.SpeechSynthesizer

$Phrase = '
<speak version="1.0" xmlns="http://www.w3.org/2001/10/synthesis" 
    xml:lang="en-US">
    <voice xml:lang="en-US">
    <prosody rate="1">
        <p>Normal pitch. </p>
        <p><prosody pitch="x-high"> High Pitch. </prosody></p>
    </prosody>
    </voice>
</speak>
'
$tts.SpeakSsml($Phrase)
```

This version uses the SAPI.SpVoice COM object and works with PowerShell 5 and 7:

``` ps1
$sp = New-Object -ComObject SAPI.SpVoice
$sp.Speak("Time for the $((Get-Date).DayOfWeek) shuffle")
```

## Web

Download images referenced by HTML `<img src>` elements. This does not execute JavaScript or process `srcset`/CSS images. Respect the site's permissions and usage limits; replace the example URL:

``` ps1
$url = [System.Uri]"https://example.org"
$FilePath = Join-Path ([Environment]::GetFolderPath('Desktop')) $url.Authority
New-Item -ItemType Directory -Force -Path $FilePath | Out-Null
$page = Invoke-WebRequest -Uri $url -UseBasicParsing -ErrorAction Stop
$sources = $page.Images | ForEach-Object { $_.src } | Where-Object { $_ } | Select-Object -Unique
foreach ($source in $sources) {
    $imgUri = [uri]::new($url, [System.Net.WebUtility]::HtmlDecode($source))
    if ($imgUri.Scheme -notin 'http', 'https') {
        Write-Warning "Skipping unsupported image URI: $imgUri"
        continue
    }
    $name = [System.IO.Path]::GetFileName($imgUri.LocalPath)
    if (-not $name) { throw "Image URL has no filename: $imgUri" }
    $destination = Join-Path $FilePath $name
    if (Test-Path -LiteralPath $destination) { throw "File already exists: $destination" }
    Invoke-WebRequest -Uri $imgUri -OutFile $destination -ErrorAction Stop
    Write-Output "Downloaded '$imgUri' to '$destination'"
}
```

## SQLite

Example of creating a SQLite database and inserting a row. Requires a [System.Data.SQLite build](https://system.data.sqlite.org/index.html/doc/trunk/www/downloads.wiki) compatible with your PowerShell/.NET runtime and process architecture; the older `netFx46` example targets Windows PowerShell 5.1.

``` ps1
add-type -Path "sqlite-netFx46-binary-x64-2015-1.0.109.0\System.Data.SQLite.dll"            
            
$connectionstring = "data source=C:\Users\fabia\desktop\gpstestdb.db"             
$sqliteconnection = New-Object -TypeName System.Data.SQLite.SQLiteConnection          
$sqliteconnection.ConnectionString = $connectionstring        
$sqliteconnection.Open()  

function createDB($sqlitecommandcreate, $connectionstring){            
    $newDBquery = $sqliteconnection.CreateCommand()          
    $newDBquery.CommandText = $sqlitecommandcreate     
    $newDBquery.ExecuteNonQuery()           
    $newDBquery.Dispose()      
}            
            
$sqlitecommandcreate = "CREATE TABLE example (string varchar(20), number int)"
createDB $sqlitecommandcreate $connectionstring

function insertRow($sqlitecommandinsert, $connectionstring) {            
    $newInsertQuery = $sqliteconnection.CreateCommand()            
    $newInsertQuery.CommandText = $sqlitecommandinsert # pass your query            
    $newInsertQuery.Parameters.AddWithValue("@string", "example-name")            
    $newInsertQuery.ExecuteNonQuery()
    $newInsertQuery.Dispose()        
}            
            
$sqlitecommandinsert = "INSERT INTO example (string, number) VALUES (@string, 4)"
insertRow $sqlitecommandinsert $connectionstring

$sqliteconnection.Dispose()
```

## Email and Calendar

### SMTP Email (Legacy)

`Send-MailMessage` is deprecated and does not guarantee secure SMTP connections. This is a historical example, not a recommendation for new automation. Modern providers may require OAuth rather than a username/password credential; ordinary Gmail account passwords do not make this example work.

``` ps1
$From = "You@gmail.com"
$To = "sombody@somewhere.com"
$Attachment = "D:\test.txt"
$Subject = "Subject"
$Body = "Hi"
$SMTPServer = "smtp.gmail.com"
$SMTPPort = "587"
Send-MailMessage -From $From -to $To -Subject $Subject -Body $Body -SmtpServer $SMTPServer -port $SMTPPort -UseSsl -Credential (Get-Credential) -Attachments $Attachment
```

### Today's Outlook Meetings

Requires classic Outlook for Windows with a configured profile. The new Outlook does not expose this COM interface. Sort appointments before enabling recurrence expansion, and use a non-empty date range:

``` ps1
$outlook = New-Object -ComObject Outlook.Application
$ns = $outlook.GetNamespace('MAPI')
$today = (Get-Date).Date
$Start = $today.ToString('g')
$End = $today.AddDays(1).ToString('g')
$appointments = $ns.GetDefaultFolder(9).Items
$appointments.Sort('[Start]')
$appointments.IncludeRecurrences = $true
$appointments.Restrict("[Start] < '$End' AND [End] > '$Start'") |
    ForEach-Object {
        "[ ] $($_.Start.ToString('HH:mm')) - $($_.Subject) with: $($_.RequiredAttendees)"
}
```

## HyperV

**Install and config**

Run as administrator on a supported Windows edition. `Install-WindowsFeature` and `Get-WindowsFeature` are Windows Server cmdlets; client Windows uses optional-feature cmdlets.

- Install on Windows Server: ```Install-WindowsFeature -Name Hyper-V -IncludeManagementTools``` (restart when required)
- Check on Windows Server: ```Get-WindowsFeature -Name Hyper-V```
- Install on a supported Windows client: ```Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V -All```
- Configure automatic service startup: ```Set-Service -Name vmms -StartupType Automatic```
- Restart the service: ```Restart-Service -Name vmms``` (can affect VM management)
- Preview removing a VM registration: ```Remove-VM -Name "Linux" -WhatIf``` (review before removing `-WhatIf`; this does not delete its VHD files)

**Get VHD owner**

``` ps1
$HyperVNodes = @('HOSTNAME')
$VHDPath = 'D:\VMs\disk.vhdx'
Get-VM -ComputerName $HyperVNodes | Get-VMHardDiskDrive |
    Where-Object Path -EQ $VHDPath |
    Select-Object ComputerName, VMName, Path
```

## KMS

For an authorized volume-licensed installation, configure your organization's KMS host from an elevated shell:

``` ps1
cscript.exe "$env:SystemRoot\System32\slmgr.vbs" /skms kms.example.org:1688
```

To trigger Windows activation you need to execute the following command:

``` ps1
cscript.exe "$env:SystemRoot\System32\slmgr.vbs" /ato
```

## IIS

Inspect site names and configured usernames without printing credentials. Requires the WebAdministration module:

``` ps1
Import-Module WebAdministration
Get-ChildItem IIS:\Sites | Select-Object Name, State
```

### Application Pool and HTTPS Binding

Requires administrator privileges, installed IIS and the WebAdministration module. Binding a site to HTTPS does not install or associate a TLS certificate; configure that separately:

``` ps1
Import-Module WebAdministration
$Site = 'Example'
$AppPoolName = 'ExamplePool'
$Port = 443
$HostName = 'www.example.org'
Set-ItemProperty -Path "IIS:\Sites\$Site" -Name ApplicationPool -Value $AppPoolName
New-WebBinding -Name $Site -Protocol https -Port $Port -HostHeader $HostName -SslFlags 1
Get-WebBinding -Name $Site
```

Inspect binding properties without manually parsing IP addresses (which can contain colons in IPv6):

``` ps1
Get-WebBinding -Name 'Example' | Select-Object protocol, bindingInformation, sslFlags
```

## Files and System Diagnostics

- Inspect disks before initializing or formatting: ```Get-Disk | Select-Object Number, FriendlyName, SerialNumber, PartitionStyle, Size``` (never pipe every raw disk into a destructive formatting command)
- Check for a local TCP listener on port 8080: ```Get-NetTCPConnection -LocalPort 8080 -State Listen```
- Get all "svchost" process-ids: ```Get-Process "svchost" | select -expand id```
- View open connections for a given service: ```get-nettcpconnection | select local*,remote*,state,@{Name="Process";Expression={(Get-Process -Id $_.OwningProcess).ProcessName}} | Where-Object {$_.Process -eq "svchost"} | Format-Table```
- Check for Windows Updates: ```(New-Object -ComObject Microsoft.Update.AutoUpdate).DetectNow()```
- Export PowerShell command history to a file: ```Get-History | Export-CSV $env:USERPROFILE\Desktop\CommandHistory.CSV```
- Show entire history: ```Get-Content (Get-PSReadLineOption).HistorySavePath```
- Export all available PowerShell commands: ```Get-Command  | Export-CSV $env:USERPROFILE\Desktop\CommandsAvailable.CSV```
- Latest 10 reliability records (not exclusively software installations): ```Get-CimInstance Win32_ReliabilityRecords | Sort-Object TimeGenerated -Descending | Select-Object -First 10 TimeGenerated, Message```
- Last 10 security event log entries (requires permission): ```Get-WinEvent -LogName Security -MaxEvents 10```
- Get available cmdlet help examples: ```Get-Command -CommandType Cmdlet | ForEach-Object { Get-Help -Name $_.Name -Examples }```
- Last boot time: ```(Get-CimInstance Win32_OperatingSystem).LastBootUpTime```
- Search recursively for a string in files: ```Get-ChildItem -File -Recurse | Select-String -SimpleMatch "searchforthis"```
- Top 5 processes by working-set memory: ```Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5 Name, Id, WorkingSet64```
- List certificates in the local machine's personal store: ```Get-ChildItem Cert:\LocalMachine\My``` (not all are self-signed)
- Create NIC teaming (supported Windows Server systems, elevated shell): ```New-NetLbfoTeam -Name Guest -TeamMembers Guest-A,Guest-B -TeamingMode SwitchIndependent``` (changes networking and can interrupt remote access)
- Follow warning lines in a log file: ```Get-Content myTestLog.log -Wait | Where-Object { $_ -match "WARNING" }```
- Read Registry Key: ```Get-ItemProperty -Path Registry::"HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\" | format-list```
- Report USB controller/device associations: ```Get-CimInstance Win32_USBControllerDevice | Format-List Antecedent, Dependent```
- NTFS folder permissions for D:\Temp: ```Get-Acl "D:\Temp"```
- NTFS folder permissions for all files below D:\Temp: ```Get-ChildItem "D:\Temp" -recurse | Get-Acl```
- Get SHA256 hashes of files in the current folder: ```Get-ChildItem -File | Get-FileHash -Algorithm SHA256```
- Find the 20 largest files in a folder and its subfolders: ```Get-ChildItem -File -Recurse | Sort-Object Length -Descending | Select-Object -First 20 FullName, Length | Format-Table```
- List files and folders with attributes: ```gci -rec | Select-Object Mode, Name, CreationTime, LastAccessTime, LastWriteTime | ft -autosize```

### Map a WebDAV Share

Windows requires the WebClient service and a trusted HTTPS endpoint. Use a UNC WebDAV path, not a URL or slash-separated share:

``` ps1
(Invoke-WebRequest https://webdav.example.org/ -Method Options -UseBasicParsing).Headers.DAV
$WebDAVShare = '\\webdav.example.org@SSL\DavWWWRoot\path\to\files'
New-PSDrive -Name S -PSProvider FileSystem -Root $WebDAVShare -Credential (Get-Credential)
```

### Network Profile

Inspect profiles, then change only a trusted network to Private. This can enable less restrictive firewall rules; do not mark every connection as trusted:

``` ps1
Get-NetConnectionProfile
Set-NetConnectionProfile -InterfaceIndex 12 -NetworkCategory Private
```

Replace `12` with the interface index you inspected and run the change with appropriate privileges.
