---
date: 2024-09-18
modified: 2026-12-11
description: XML escaping for credentials and a model- and release-specific reference to initial logins.
tags:
- Tech
- Standards
---

# Passwords

## Passwords in XML

Prefer a secret store or a reference to a credential rather than embedding a password in configuration. **XML escaping is not encryption**: anyone who can read the file can recover the value. If an application requires credentials in XML, restrict access and never commit actual secrets.

Use an XML serializer instead of concatenating strings. Letters, numbers, punctuation, and Unicode characters such as ä, ö, ü, ß, and € normally need no escaping when the document encoding supports them. A UTF-8 document must actually be encoded as UTF-8.

These are XML's five predefined entities; **not all five characters must always be escaped**:

| Character | Meaning | Entity spelling | When required for a literal value |
|-----------|---------|-----------------|-----------------------------------|
| `<` | Less than | `&lt;` | In ordinary element text and attribute values |
| `>` | Greater than | `&gt;` | In text when it would otherwise complete `]]>`; escaping elsewhere is also safe |
| `&` | Ampersand | `&amp;` | In ordinary text and attributes, unless starting an intended entity/character reference |
| `'` | Single quotation mark | `&apos;` | When it matches the single-quote delimiter of an attribute |
| `"` | Double quotation mark | `&quot;` | When it matches the double-quote delimiter of an attribute |

These two dummy examples both decode to the same value, `p&<>"'ä`:

```xml
<password>p&amp;&lt;&gt;"'ä</password>
```

```xml
<credentials password="p&amp;&lt;&gt;&quot;'ä"/>
```

For **XML 1.0**, permitted characters are U+0009, U+000A, U+000D, U+0020–U+D7FF, U+E000–U+FFFD, and U+10000–U+10FFFF. Other C0 controls, unpaired surrogates, U+FFFE, and U+FFFF are forbidden; numeric references do not make them valid.

Literal tabs, line feeds, and carriage returns in attributes are normalized to spaces. Character references such as `&#x9;` preserve those characters in the parsed attribute value; element text also undergoes XML end-of-line normalization. Do not silently trim, normalize, or otherwise change a password.

Reference: [XML 1.0, character data and attribute-value normalization](https://www.w3.org/TR/xml/).

## Default Passwords

This is a mixed reference of **historical defaults, installation-media accounts, and current initialization mechanisms**, reviewed on December 11, 2026. It is not a list of credentials that work on every installation.

Check the exact model, firmware, image, installer, and authentication method in the vendor documentation. A blank password, a disabled password login, an unauthenticated service, and an account that has not been created are different situations. Use this only to administer systems you own or are authorized to manage, and replace factory credentials before exposing a service.

| **Product**                       | **Username**  | **Password**          | **Notes**                                       |
|-----------------------------------|---------------|-----------------------|-------------------------------------------------|
| **3Com Switches** | admin | admin | Historical example for some older models; model-specific |
| **Alpine Linux** | root | (blank on installation media) | Local installation-media login, not a default password for an installed system |
| **Android (ADB interface)** | (not a password-login account) | Device authorization; build-dependent | ADB authorization is not a root password; production builds normally disallow `adb root` |
| **Apple Airport** | (AirPort Utility) | public (historical) | Older base-station password; not a universal `admin` web account |
| **Arch Linux** | root | (blank on installation media) | Local official-ISO login; configure installed accounts separately |
| **Aruba Networks** | Model-specific | Model/firmware-specific | Historical `admin/admin` examples are not universal across Aruba products |
| **Brocade Switches** | admin | password (historical) | Older model-specific example, not a guarantee for all firmware |
| **Buffalo LinkStation NAS** | admin | password (historical) | Older model-specific example; check the device manual |
| **Cisco Devices** | Model-specific | Model-specific | Some Cisco Business products use `cisco/cisco`; many IOS devices require initial account configuration |
| **Debian Live CD** | user | live | Standard live-image example, not an installed Debian default |
| **Dell iDRAC** | root | Device-specific; calvin on older systems | Check the secure-default password on the device information label |
| **Docker (swarm root)** | (no such Swarm login) | N/A | Swarm node identity uses mutual TLS; join tokens are not a `root` account password |
| **DrayTek Routers** | admin | admin (historical/model-specific) | Check current model and firmware initialization instructions |
| **Elasticsearch** | elastic | Generated/configured | Security auto-configuration in 8.x+ generates a password; `changeme` is a legacy example, not the current default |
| **Fedora Live CD** | liveuser | (blank/local auto-login) | Live-media account, not a passwordless installed or remote account |
| **Fortinet Firewall** | admin | (blank on some factory configurations) | Product/firmware-specific; initial setup can require setting a password |
| **Foscam Cameras** | Model-specific | Blank on some older units; setup-selected on others | Not universally `admin/admin`; newer models can require creating credentials |
| **GitLab (Community Edition)** | root | Generated or supplied during installation | Linux packages use `/etc/gitlab/initial_root_password`; `5iveL!fe` is historical |
| **GlassFish Server** | admin | Blank on standard distributions; package-specific | Do not assume `adminadmin`; check installation and secure-admin settings |
| **Grafana** | admin | admin | Standard initial defaults unless overridden; change during initial setup |
| **HP iLO** | Administrator | Label-specific | Check the device information label; not a shared password |
| **Hikvision IP Cameras** | admin | 12345 (historical) | Older models; newer activation workflows require setting a password |
| **Huawei Routers** | Model-specific | Model-specific | Historical `admin`/blank examples do not apply to every device |
| **JBoss (WildFly default)** | Administrator-created | Administrator-created | No universal `admin/admin`; create a management user with the documented setup utility |
| **Jenkins (Docker image)** | Setup-selected; admin for the initial fallback account | Generated initial password | Unlock with `secrets/initialAdminPassword`, then create the administrator; not `admin/admin` |
| **Juniper Networks** | root | (initially unset on some Junos devices) | Initial console setup requires configuring authentication; not a promise of blank remote login |
| **Kali Linux (2020.1 and newer)** | kali | kali | Live/pre-created images; installers prompt for a user, and cloud images can use SSH keys |
| **Kali Linux (before 2020.1)** | root | toor (historical) | Previous image default; the boundary is 2020.1, not an overlapping calendar year |
| **Linksys Routers** | Blank or admin; model-specific | admin (historical) | Older models differ in whether a username is used |
| **MikroTik RouterOS** | admin | Blank on older units; device-specific on newer units | Check the product label and current first-configuration instructions |
| **MongoDB (default install)** | (no login when access control is disabled) | N/A in that mode | Disabled authentication is not a blank-password account; configure access control for deployment |
| **MySQL** | root | Installation-dependent | May be generated, explicitly set, or use distribution-specific socket authentication; empty initialization is not universal |
| **Nagios (initial install)** | nagiosadmin (common example) | Installer/image-selected | `nagios` is not a universal password; web authentication is configured during installation |
| **Netgear Routers** | admin | password (historical/model-specific) | Check the model; web-admin and Wi-Fi credentials are different |
| **Nvidia Jetson (Developer Kit)** | First-boot/setup-selected | First-boot/setup-selected | `nvidia/nvidia` is historical; current developer-kit setup creates the account |
| **OpenVPN Access Server** | openvpn | Generated/configured | Current installation prints a generated administrator password; not `openvpn/openvpn` |
| **OpenWrt (default image)** | root | (initially unset on standard images) | Set during initial configuration; image and access-method policies matter |
| **Oracle Database** | system | manager (historical) | Not a current universal default; database creation configures administrative passwords |
| **Palo Alto Firewalls** | admin | admin (factory-default example) | Product/installation-specific; change immediately as directed by setup |
| **phpMyAdmin** | MySQL/MariaDB account | That database account's credentials | No independent universal `admin` account; authentication configuration determines the login |
| **PostgreSQL (initial install)** | postgres (common database role) | Installation/authentication-dependent | Local peer/trust and network password authentication are different; check `pg_hba.conf` |
| **Prometheus (no login)** | N/A without configured web authentication | N/A | Can configure web authentication/TLS; an unauthenticated endpoint is not a blank-password user |
| **QNAP NAS** | admin | Device Cloud Key in QTS/QuTS hero 5.2+ | Earlier 4.4.2–5.1.x used the first-interface MAC; still older versions used `admin`; applies to initialization/reset |
| **Raspberry Pi (Raspbian)** | Setup-selected; pi on older images | Setup-selected; raspberry on older images | Raspberry Pi OS removed the default `pi` user in April 2022 |
| **Redis (older versions)** | (classic password-only AUTH) | Unset unless configured | Historical configuration example, not a recommendation to expose an unauthenticated service |
| **Redis** | default (ACL user in 6.x+) | Configuration-dependent | ACLs/`requirepass`, protected mode, and network binding are separate controls |
| **RHEL (cloud instances)** | ec2-user (common AWS AMI example) | SSH key, not a blank login password | Image/provider-specific; check its connection instructions |
| **Samsung Smart TV** | (no universal admin login) | Model-specific PIN/setup credential | Do not assume `admin/00000000`; TV PINs and service-menu codes are different mechanisms |
| **SonicWall Firewall** | admin | password (factory-default example) | Model/firmware-specific; initial setup changes the password |
| **SonarQube** | admin | admin | Standard initial account; change the password on first login |
| **Sonatype Nexus** | admin | Installation-specific | `admin123` is a historical example; follow initial-setup instructions and use `admin.password` where provided, not a universal fixed password |
| **Supermicro IPMI** | ADMIN | Device-specific on newer units; ADMIN historically | Check the unique BMC password label and model documentation |
| **Synology NAS** | Setup-selected; admin historically/on some reset workflows | Setup-selected; blank on some older/reset workflows | Not `admin/admin`; the built-in account can be disabled |
| **TP-Link Routers** | admin (older models) | admin (older models) | Many newer models prompt for an initial password; model-specific |
| **Tomcat (default web manager)** | Administrator-configured | Administrator-configured | No enabled universal Manager login; assign the appropriate Manager role explicitly |
| **TrendNet Routers** | admin | admin (historical/model-specific) | Check the exact product and current firmware |
| **Ubiquiti UniFi** | ubnt (older, unadopted-device SSH example) | ubnt (historical) | Not a universal UniFi console account; adoption can provision different device credentials |
| **Ubuntu (cloud instances)** | ubuntu (common image account) | SSH key, not a blank login password | Image/provider-specific; not the default for a manually installed system |
| **Vagrant Boxes (default user)** | vagrant (common convention) | vagrant (common convention) | Box-specific; SSH often uses a provisioning key, not password login |
| **WordPress (first login)** | Installation-selected | Installation-selected | No universal `admin/admin`; installer/hosting-provider setup determines the account |
| **XAMPP (MySQL / phpMyAdmin)** | root (bundled database example) | Blank on common development installations | A database credential, not a separate phpMyAdmin password; do not use this development setup as a production default |
| **Xerox Printers** | admin | 1111 (older models), or device-specific | Model/firmware-dependent; newer devices can use a unique initial password |
| **Yealink IP Phones** | admin | admin (factory-default example) | Model/provisioning-specific; administrators or providers may replace it |
| **Zabbix** | Admin | zabbix | Standard initial web account; username case matters |
| **Zoom Room Controllers** | (no universal admin login) | Deployment-specific room/setup passcode | Do not assume `admin/1234`; room passcodes, controller pairing, and Zoom account login are distinct |

Sources for important initialization differences: [Jenkins](https://www.jenkins.io/doc/book/installing/war-file/), [GitLab Linux package](https://docs.gitlab.com/install/package/), [Elasticsearch](https://www.elastic.co/guide/en/elasticsearch/reference/8.19/configuring-stack-security.html), [Kali](https://www.kali.org/docs/introduction/default-credentials/), [Raspberry Pi OS](https://www.raspberrypi.com/news/raspberry-pi-bullseye-update-april-2022/), [NVIDIA Jetson](https://docs.nvidia.com/jetson/agx-orin-devkit/user-guide/quick_start.html), [QNAP](https://www.qnap.com/en-au/how-to/faq/article/nas-default-administrator-password-changed-to-cloud-key-starting-from-qtsquts-hero-520), [OpenVPN Access Server](https://openvpn.net/as-docs/tutorials/tutorial--change-admin-user-password/), and [phpMyAdmin](https://docs.phpmyadmin.net/en/latest/privileges.html).
