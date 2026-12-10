---
date: 2023-12-22
modified: 2023-12-22
description: Azure administration portals, architecture resources, learning links, news, and a technical glossary.
tags:
- Tech
- Cloud
---

# Azure

![OldManYellsAtCloud](_OldManYellsAtCloud.svg)

![_bing-azure.jpg](_bing-azure.webp) vs ![_google-azure.jpg](_google-azure.webp)

## Accounts

Visual Studio subscriptions and demos:

- Visual Studio subscription benefits and alternate accounts for Azure DevOps: <https://my.visualstudio.com/Subscriptions>. [Alternate accounts](https://learn.microsoft.com/en-us/visualstudio/subscriptions/use-connected-identities) are not email aliases.
- Demos/Solutions: <https://cdx.transform.microsoft.com/>
- Your Test-Tenant: <https://cdx.transform.microsoft.com/my-tenants>
- Visual Studio subscriber portal (formerly MSDN subscriptions): <https://my.visualstudio.com>

### Administration and Apps

| Portal | Purpose | URL |
| --- | --- | --- |
| Azure portal | Azure resources and subscriptions | <https://portal.azure.com> |
| Azure portal preview | Preview portal experience | <https://preview.portal.azure.com> |
| Microsoft Entra admin center | Identity and directory administration; formerly Azure AD | <https://entra.microsoft.com> |
| Microsoft 365 admin center | Tenant, product, and license administration | <https://admin.microsoft.com> |
| Intune admin center | Device and application management | <https://intune.microsoft.com> |
| Microsoft Defender portal | Security operations; not an Azure-only portal | <https://security.microsoft.com> |
| Microsoft Purview portal | Data governance, risk, and compliance | <https://purview.microsoft.com> |
| Teams admin center | Teams administration | <https://admin.teams.microsoft.com> |
| Exchange admin center | Exchange Online administration | <https://admin.exchange.microsoft.com> |
| Outlook on the web | User mail and calendar | <https://outlook.office.com> |
| Microsoft 365 apps | User application entry point | <https://www.microsoft365.com> |

## Architecture

- Getting started overview: <https://github.com/ricmmartins/AzureGovernance>
- Azure governance docs: <https://github.com/microsoft/azuredevopsgenerator/tree/master/azuregovernance/docs>
- Curated guidance from Microsoft Assessments: <https://learn.microsoft.com/en-us/assessments/?mode=pre-assessment>
- Azure Migration: <https://azure.microsoft.com/en-us/migration/>
- Azure security best practices and patterns: <https://learn.microsoft.com/en-us/azure/security/fundamentals/best-practices-and-patterns>
- Azure architecture examples: <https://learn.microsoft.com/en-us/azure/architecture/browse/>
- Templates and scripts for deploying Azure resources: <https://github.com/Azure/azure-quickstart-templates>
- Cloud Design Patterns: <https://learn.microsoft.com/en-us/azure/architecture/patterns/>
- Azure Architecture Center: <https://learn.microsoft.com/en-us/azure/architecture/>
- Microsoft Cloud Adoption Framework for Azure: <https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/>
- Cloud Adoption Framework tools and templates: <https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/reference/tools-templates>
- Enterprise-Scale Reference Implementation: <https://github.com/Azure/Enterprise-Scale>
- Policy Templates: <https://github.com/Azure/Community-Policy>
- Migration Assistant: <https://azure.microsoft.com/en-us/services/app-service/migration-assistant/>

Related notes: [CAF and WAF](design/caf-waf.md), [landing zones](design/landing-zone.md), [regions](design/azure-regions.md), [networking](design/network.md), [policies](design/policies.md), and [licensing](design/licensing.md).

### Architecture and Optimization Tools

- Host own ARM Visualizer: <https://github.com/shenglol/arm-visualizer>

Optimization Tools:

- Continuous Cloud Optimization Power BI Dashboards Project: <https://github.com/Azure/ccodashboard>
- Azure Optimization Engine: <https://github.com/helderpinto/AzureOptimizationEngine>

Policy Management:

- Policy Overview: <https://github.com/JulianHayward/Azure-MG-Sub-Governance-Reporting>
- Scripts for Policies Management <https://github.com/marketplace/actions/manage-azure-policy>
- Management of Azure Diagnostic Policies: <https://github.com/JimGBritt/AzurePolicy/tree/master/AzureMonitor/Scripts>

Augmenting Azure Advisor Cost Recommendations for Automated Continuous Optimization:

- Part 1: <https://techcommunity.microsoft.com/t5/core-infrastructure-and-security/augmenting-azure-advisor-cost-recommendations-for-automated/ba-p/1339298>
- Part 2: <https://techcommunity.microsoft.com/t5/core-infrastructure-and-security/augmenting-azure-advisor-cost-recommendations-for-automated/ba-p/1457687>
- Part 3: <https://techcommunity.microsoft.com/t5/core-infrastructure-and-security/augmenting-azure-advisor-cost-recommendations-for-automated/ba-p/1544796>
- Part 4: <https://techcommunity.microsoft.com/t5/core-infrastructure-and-security/automating-continuous-optimization-with-the-azure-optimization/ba-p/1851317>

### Azure Code Templates

- Azure PowerShell cmdlets and source: <https://github.com/Azure/azure-powershell>
- ARM-Template Resources (1): <https://github.com/Azure/azure-quickstart-templates>
- ARM-Template Resources (2): <https://azure.microsoft.com/en-us/resources/templates/>
- Runbooks: <https://learn.microsoft.com/en-us/azure/automation/manage-runbooks>

## Learning Azure

### Microsoft Learning Material

- Microsoft Learn for Azure: <https://learn.microsoft.com/en-us/training/azure/>
- Azure Online Training <https://www.microsoft.com/de-de/learning/azure-skills-training.aspx>
- Certification overview: <https://learn.microsoft.com/en-us/credentials/browse/>
- Azure Online Events: <https://events.microsoft.com/?timeperiod=all&isSharedInLocalViewMode=false&category=Online&product=Cloud%20Platform&product=Developer%20Tools&product=Microsoft%20Azure&language=English>
- Microsoft OpenHack: <https://openhack.microsoft.com>
- Getting started with Azure DevOps: <https://azuredevopslabs.com/>
- DevOps Training Days: <https://azuredevcollege.com/trainingdays/>
- Azure CSAs in Microsoft OCP team in Germany: <https://github.com/CSA-OCP-GER>

### Other Learning Material

- AzureAcademy: <https://www.youtube.com/c/AzureAcademy/videos>
- Pluralsight: <https://app.pluralsight.com>
- Certbase <https://www.certbase.de/>
- Fastlane: <https://www.fastlane.live/de_en>
- Skillpipe: <https://www.Skillpipe.com>
- Whizlabs: <https://www.whizlabs.com/>
- Mindhub: <https://www.mindhub.com/>
- Udemy Azure Courses: <https://www.udemy.com/topic/microsoft-azure/>
- AWS-focused cloud security labs: <http://flaws.cloud/> and <http://flaws2.cloud/>
- CS349D: Cloud Computing Technology: <https://web.stanford.edu/class/cs349d/>

### Azure Forums

- Azure Knowledge Center: <https://azure.microsoft.com/de-de/resources/knowledge-center/>
- Microsoft Q&A (successor to the MSDN forums): <https://learn.microsoft.com/en-us/answers/>
- Server Fault: <https://serverfault.com/questions/tagged/azure>
- Stack Overflow: <https://stackoverflow.com/questions/tagged/azure>

## Azure News

Overview of links to regularly check to stay up-to-date on Azure.

- Azure Tips And Tricks: <https://microsoft.github.io/AzureTipsAndTricks>
- Azure Case Studies: <https://azure.microsoft.com/de-de/case-studies/>
- Heise Azure News: <https://www.heise.de/suche/?q=azure&search_submit.x=0&search_submit.y=0&rm=search>
- Hacker News Azure: <https://hn.algolia.com/?query=azure&sort=byPopularity&prefix&page=0&dateRange=pastYear&type=all>
- Azure Update heat map: <https://azurecharts.com/>
- Cloud News: <https://www.cloudnews.dev/>
- Azure AppService Blog: <https://azure.github.io/AppService/>
- Sapico Cloudnews: <http://cloudnews.sapico.me/>

### Blogs and Feeds

- Azure Updates News: [Website](https://azure.microsoft.com/en-in/updates/) + [RSS Feed](https://azurecomcdn.azureedge.net/en-in/updates/feed/)
- Azure Blog by James Randall: [Website](https://www.azurefromthetrenches.com/) + [RSS Feed](https://www.azurefromthetrenches.com/feed)
- Azure Official Blog: [Website](https://azure.microsoft.com/en-us/blog/#popular) + [RSS Feed](https://azure.microsoft.com/en-us/blog/feed)
- Azure Blog Michael Collier: [Website](https://michaelcollier.wordpress.com/) + [RSS Feed](https://michaelcollier.wordpress.com/feed)
- Azure Blog Brent Stineman: [Website](https://brentdacodemonkey.wordpress.com/) + [RSS Feed](https://brentdacodemonkey.wordpress.com/feed/)
- Azure Blog "we do azure": [Website](https://wedoazure.ie/) + [RSS Feed](https://wedoazure.ie/feed)
- Last week in Azure: [Website](https://azure.microsoft.com/en-us/blog/topics/last-week-in-azure/) + [RSS Feed](https://azurecomcdn.azureedge.net/en-us/blog/topics/last-week-in-azure/feed/)
- Azure Friday: [Video series](https://learn.microsoft.com/en-us/shows/azure-friday/)
- Cloud Expert: [News](http://azurecloud.expert/category/news/) + [RSS Feed](http://azurecloud.expert/feed/)
- Microsoft Open Source: [Blog](https://cloudblogs.microsoft.com/opensource/) + [RSS Feed](https://cloudblogs.microsoft.com/opensource/feed)
- Microsoft .NET Blog: [Blog](https://devblogs.microsoft.com/dotnet/) + [RSS Feed](https://devblogs.microsoft.com/dotnet/feed)
- Heise on Azure: [Topic Page](https://www.heise.de/thema/Microsoft-Azure) + [Atom Feed](https://www.heise.de/thema/Microsoft-Azure?view=atom)
- Azure Weekly: [Newsletter](https://azureweekly.info/) + [RSS Feed](https://azureweekly.info/rss.xml)

### YouTube Channels and Lists

- Microsoft Ignite: <https://www.youtube.com/channel/UCrhJmfAGQ5K81XQ8_od1iTg>
- Microsoft Mechanics: <https://www.youtube.com/channel/UCJ9905MRHxwLZ2jeNQGIWxA>
- Microsoft Cloud: <https://www.youtube.com/user/MSCloudOS>
- Microsoft Developer: <https://www.youtube.com/channel/UCsMica-v34Irf9KVTh6xx-g>
- Azure Academy: <https://www.youtube.com/channel/UC-MXgaFhsYU8PkqgKBdnusQ>
- John Savill: <https://www.youtube.com/user/NTFAQGuy>
- DEV205: <https://www.youtube.com/channel/UCD6bUAm2vnOslaepTJBtSHg>
- Cloud Academy: <https://www.youtube.com/channel/UCeRY0LppLWdxWAymRANTb0g>
- Tim Warner: <https://www.youtube.com/channel/UCim7PFtynyPuzMHtbNyYOXA>
- Azure 4 Everyone: <https://www.youtube.com/channel/UCdmEIMC3LBil4o0tjaTbj0w>
- Tips and Tricks: <https://www.youtube.com/playlist?list=PLLasX02E8BPCNCK8Thcxu-Y-XcBUbhFWC>

## Other Lists

- Awesome Azure: <https://github.com/kristofferandreasen/awesome-azure>

## Glossary

| Term                    | Explanation                                                                                                                                                                                                                                                          |
|-------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Integration runtime (IR) | Compute infrastructure for data movement and activity dispatch in Data Factory and Synapse pipelines. Capabilities depend on the runtime type. |
| Blob | Binary large object, stored as an object in Azure Blob Storage. |
| Azure Data Lake Storage | Gen2 adds hierarchical namespace and directory/file semantics to Blob Storage for analytics workloads. |
| Azure Cosmos DB | Managed distributed NoSQL database with partitioned data and configurable consistency. |
| Connection string | Configuration containing service endpoints and, depending on the format, authentication details such as an account key or SAS token. |
| OLAP | Online analytical processing: aggregations and analysis across large datasets. |
| OLTP | Online transaction processing: frequent, short operational transactions such as inserts and updates. |
| SMB | Server Message Block, a network file-sharing protocol. |
| Integer surrogate key | An artificial identifier with no intrinsic business meaning, often generated by an identity column or sequence. |
| Azure Event Hubs | An event-ingestion and streaming platform. |
| NSG | Network security group: stateful network rules applied to subnets or network interfaces. |
