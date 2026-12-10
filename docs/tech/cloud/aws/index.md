---
date: 2023-12-22
modified: 2023-12-22
description: AWS PowerShell tools, published IPv4/IPv6 ranges, and region codes with launch history.
tags:
- Tech
- Cloud
---

# Amazon Web Services

![OldManYellsAtCloud](_OldManYellsAtCloud.svg)

Terraform Generator: <https://terragen.dev/>

## AWS PowerShell Module

[AWS Tools for PowerShell](https://docs.aws.amazon.com/powershell/latest/userguide/pstools-welcome.html)

The modular **AWS.Tools** packages work across Windows, Linux, and macOS. Install the installer and the service modules you need:

``` ps1
Install-Module -Name AWS.Tools.Installer -Scope CurrentUser
Install-AWSToolsModule AWS.Tools.EC2,AWS.Tools.S3 -Scope CurrentUser -CleanUp
```

`-CleanUp` removes older versions of the modules being installed. **AWSPowerShell.NetCore** is a monolithic alternative containing all service cmdlets, not a Linux-only package.

## Public IPs

A [JSON file](https://ip-ranges.amazonaws.com/ip-ranges.json) contains AWS's [published public IP ranges](https://docs.aws.amazon.com/vpc/latest/userguide/aws-ip-ranges.html). IPv4 entries are in `prefixes`; IPv6 entries are in `ipv6_prefixes`. The feed does not include every AWS service's addresses or customer-owned BYOIP ranges.

Historical excerpt from March 25, 2022, showing one IPv4 entry:

``` json
{
  "syncToken": "1648221200",
  "createDate": "2022-03-25-15-13-20",
  "prefixes": [
    {
      "ip_prefix": "3.5.140.0/22",
      "region": "ap-northeast-2",
      "service": "AMAZON",
      "network_border_group": "ap-northeast-2"
    }
  ]
}
```

The `Get-AWSPublicIpAddressRange` cmdlet is supplied by **AWS.Tools.Common**, which the modular installer installs as a dependency. Both `-ServiceKey` and `-Region` accept arrays:

``` ps1
Get-AWSPublicIpAddressRange -ServiceKey EC2 -Region eu-west-1,eu-central-1
```

Example output (the published ranges change over time):

``` txt
IpPrefix           : 54.247.0.0/16
IpAddressFormat    : Ipv4
Region             : eu-west-1
Service            : EC2
NetworkBorderGroup : eu-west-1
```

The `AMAZON` service label aggregates ranges also published under other service labels, so counting entries does not give a count of unique networks. For geographic analysis, AWS also publishes a [geolocation feed](https://docs.aws.amazon.com/vpc/latest/userguide/aws-ip-ranges.html), including Local Zones.

Saved snapshots: [IP range history](locations.md).

## Regions

### Commercial Regions

| Region Code | Region Name | Launch Year / Note |
| --- | --- | --- |
| us-east-1 | US East (N. Virginia) | 2006 |
| us-east-2 | US East (Ohio) | 2016 |
| us-west-1 | US West (N. California) | 2009 |
| us-west-2 | US West (Oregon) | 2011 |
| ca-central-1 | Canada (Central) | 2016 |
| ca-west-1 | Canada West (Calgary) | 2023 |
| eu-north-1 | Europe (Stockholm) | 2018 |
| eu-west-3 | Europe (Paris) | 2017 |
| eu-west-2 | Europe (London) | 2016 |
| eu-west-1 | Europe (Ireland) | 2007; EC2 launched in 2008 |
| eu-central-1 | Europe (Frankfurt) | 2014 |
| eu-central-2 | Europe (Zurich) | 2022 |
| eu-south-1 | Europe (Milan) | 2020 |
| eu-south-2 | Europe (Spain) | 2022 |
| ap-south-1 | Asia Pacific (Mumbai) | 2016 |
| ap-south-2 | Asia Pacific (Hyderabad) | 2022 |
| ap-northeast-1 | Asia Pacific (Tokyo) | 2011 |
| ap-northeast-2 | Asia Pacific (Seoul) | 2016 |
| ap-northeast-3 | Asia Pacific (Osaka) | 2018 as Osaka-Local; full Region in 2021 |
| ap-southeast-1 | Asia Pacific (Singapore) | 2010 |
| ap-southeast-2 | Asia Pacific (Sydney) | 2012 |
| ap-southeast-3 | Asia Pacific (Jakarta) | 2021 |
| ap-southeast-4 | Asia Pacific (Melbourne) | 2023 |
| ap-southeast-5 | Asia Pacific (Malaysia) | 2024 |
| ap-southeast-6 | Asia Pacific (New Zealand) | 2025 |
| ap-southeast-7 | Asia Pacific (Thailand) | 2025 |
| ap-east-1 | Asia Pacific (Hong Kong) | 2019 |
| ap-east-2 | Asia Pacific (Taipei) | 2025 |
| sa-east-1 | South America (São Paulo) | 2011 |
| me-south-1 | Middle East (Bahrain) | 2019 |
| me-central-1 | Middle East (UAE) | 2022 |
| af-south-1 | Africa (Cape Town) | 2020 |
| il-central-1 | Israel (Tel Aviv) | 2023 |
| mx-central-1 | Mexico (Central) | 2025 |

References: [current Region list](https://docs.aws.amazon.com/global-infrastructure/latest/regions/aws-regions.html), [launch history](https://docs.aws.amazon.com/global-infrastructure/latest/regions/doc-history.html), and [Ireland's 2007 opening](https://www.aboutamazon.eu/news/aws/everything-you-need-to-know-about-aws-in-ireland).

Some Regions require account opt-in, and not every service is available in every Region. With configured AWS CLI credentials, list Regions and their opt-in status:

``` sh
aws ec2 describe-regions --all-regions --region eu-west-1 --query "Regions[].{Code:RegionName,Status:OptInStatus}" --output table
```

### Separate Account Types

GovCloud and China use separate accounts and cannot be queried or accessed through a commercial AWS account.

| Region Code | Region Name | Launch Year |
| --- | --- | --- |
| us-gov-west-1 | AWS GovCloud (US-West) | 2011 |
| us-gov-east-1 | AWS GovCloud (US-East) | 2018 |
| cn-north-1 | China (Beijing), operated by Sinnet | 2016 |
| cn-northwest-1 | China (Ningxia), operated by NWCD | 2017 |

References: [GovCloud](https://aws.amazon.com/govcloud-us/) and [AWS China](https://aws.amazon.com/china-gateway/).

AWS also operates classified Regions, but these are not commercial/GovCloud Regions; the public table above does not assign speculative codes to them.
