---
date: 2025-05-23
modified: 2025-05-23
description: JDK tools, distribution licensing and practical Java keystore examples.
tags:
- Tech
- Tools
---

# JDK

The JDK (Java Development Kit) includes the JVM, runtime libraries and development tools such as `javac`, `jar` and `javadoc`. A JRE is a runtime-only distribution without the compiler and other development tools. Oracle stopped providing separate JRE downloads with Java 11, but vendors such as Eclipse Temurin still provide JRE packages. Modern JDKs no longer have the old nested `jre` directory.

Java's module system also allows custom runtime images with `jlink`. Choose the runtime and update/support policy appropriate to the application; a full JDK is not mandatory for every production deployment.

## Tool overview

JDK tools and a historically bundled companion tool, with simple examples:

| Tool          | Purpose                                 | Example Command                                                                             |
| ------------- | --------------------------------------- | ------------------------------------------------------------------------------------------- |
| **javac**     | Compile Java source code                | `javac HelloWorld.java`                                                                     |
| **java**      | Run Java programs                       | `java HelloWorld`                                                                           |
| **jar**       | Package a runnable Java application     | `jar --create --file app.jar --main-class HelloWorld HelloWorld.class`                       |
| **javadoc**   | Generate API documentation              | `javadoc -d doc HelloWorld.java`                                                            |
| **jdb**       | Debug Java applications                 | `jdb HelloWorld`                                                                            |
| **jconsole**  | Monitor/manage Java apps (GUI)          | `jconsole`                                                                                  |
| **jvisualvm** | Historical launcher; VisualVM is now separate | Install [VisualVM](https://visualvm.github.io/) separately                              |
| **jstack**    | View thread stack traces                | `jstack <pid>`                                                                              |
| **jmap**      | Heap object statistics/dumps            | `jmap -histo <pid>`                                                                         |
| **jcmd**      | JVM diagnostic commands                 | `jcmd <pid> GC.heap_info`                                                                   |
| **jstat**     | JVM stats (GC, class loading, etc.)     | `jstat -gc <pid>`                                                                           |
| **jps**       | List Java processes                     | `jps`                                                                                       |
| **jinfo**     | JVM configuration info                  | `jinfo <pid>`                                                                               |
| **jshell**    | Interactive Java shell (REPL)           | `jshell`                                                                                    |
| **javap**     | Disassemble class files                 | `javap HelloWorld`                                                                          |
| **keytool**   | Manage keys/certificates/keystores      | `keytool -genkeypair -keyalg RSA -alias mykey -storetype JKS -keystore mykeystore.jks`       |
| **serialver** | Show serialVersionUID for Serializable classes | `serialver java.lang.String`                                                         |
| **jdeps**     | Analyze class/module dependencies       | `jdeps --print-module-deps app.jar`                                                         |
| **jlink**     | Minimal example runtime (Java 9+)       | `jlink --add-modules java.base --output helloworld-runtime`                                 |

Replace `<pid>` with an actual PID without angle brackets. Diagnostic tools require appropriate permissions and can affect a running JVM; heap dumps can contain credentials or other sensitive data. `jmap -heap` is an obsolete example for modern JDKs. VisualVM is not bundled with current JDKs.

Save this as `HelloWorld.java` for the compile/run/package examples:

``` java
public class HelloWorld {
    public static void main(String[] args) {
        System.out.println("Hello, world!");
    }
}
```

Run `java HelloWorld` after compilation, or `java -jar app.jar` after packaging. The `jlink` example includes only `java.base`; real applications may need more modules. Its output directory must not already exist. See the [JDK tool reference](https://docs.oracle.com/en/java/javase/21/docs/specs/man/index.html) for version-specific options.

## Comparing builds

| Name              | License                      | Supported By       | Open Source | Free  | LTS | Target Audience/Notes                       |
| ----------------- | ---------------------------- | ------------------ | ----------- | ----- | --- | ------------------------------------------- |
| Oracle JDK        | NFTC or OTN; release/update-dependent | Oracle     | Not under an open-source binary license | Depends on release/use | Selected releases | Oracle binaries; enterprise support |
| OpenJDK           | GPLv2 + Classpath Exception  | Community          | Yes         | Yes   | Vendor/update-project dependent | Upstream source; most other JDKs are based on this |
| Amazon Corretto   | GPLv2 + Classpath Exception  | Amazon             | Yes         | Yes   | Selected releases | Free, supported by AWS                     |
| Microsoft OpenJDK | GPLv2 + Classpath Exception  | Microsoft          | Yes         | Yes   | Selected releases | General-purpose builds; Microsoft support policy |
| Eclipse Temurin   | GPLv2 + Classpath Exception  | Eclipse Foundation | Yes         | Yes   | Selected releases | Broad adoption, successor to AdoptOpenJDK  |
| Red Hat OpenJDK   | GPLv2 + Classpath Exception  | Red Hat            | Yes         | Yes   | Selected releases | Default for RHEL, commercial support       |
| Azul Zulu OpenJDK | GPLv2 + Classpath Exception  | Azul Systems       | Yes         | Yes   | Selected releases | Commercial/enterprise options              |
| SAP SapMachine    | GPLv2 + Classpath Exception  | SAP                | Yes         | Yes   | Selected releases | For SAP users                              |

LTS is a release/support policy, not a guarantee for every version in a product line. Free binaries and paid enterprise support are separate matters; check each vendor's supported versions and update schedule.

Oracle licensing depends on the exact update and use case: as of December 2026, Oracle JDK 21.0.13 and later are under OTN rather than NFTC, while JDK 25's published NFTC window runs through September 2028. Do not assume every Java 17+ Oracle update is free for production. Consult the [Oracle licensing FAQ](https://www.oracle.com/java/technologies/javase/jdk-faqs.html), [Microsoft licensing FAQ](https://learn.microsoft.com/java/openjdk/faq) and [Temurin downloads](https://adoptium.net/temurin/releases/).

## keytool

Keytool is a command-line utility that comes with the Java Development Kit (JDK). It is used to generate, import, export, and store keys and certificates.

Here are some more details on how to use it:

The examples are alternatives, not a script to run repeatedly against the same alias. Use fresh files or backups before modifying stores. Modern `keytool` defaults to PKCS12 regardless of a `.jks` filename; these legacy-JKS examples specify `-storetype JKS` explicitly. Prefer PKCS12 for new interoperable stores where appropriate.

Passwords are entered through prompts, not embedded as `secret`, `password` or `changeit` in command arguments. Protect keystores containing private keys. For automation, `keytool` supports password sources such as `-storepass:env VARIABLE` or `-storepass:file FILE`; protect those sources and do not commit them.

### Creation and Importing

Generate a Java keystore and key pair:

```bash
keytool -genkeypair -keyalg RSA -keysize 2048 -storetype JKS -keystore keystore.jks -alias server -validity 365
```

Generate a Java keystore and key pair with Distinguished Name and extensions:

```bash
keytool -genkeypair -keyalg RSA -keysize 2048 -storetype JKS -keystore keystore.jks -alias server \
  -dname "CN=0xfab1,OU=net,O=lol,C=DE" -validity 365 \
  -ext KeyUsage=digitalSignature,keyEncipherment \
  -ext ExtendedKeyUsage=serverAuth,clientAuth \
  -ext SubjectAlternativeName=DNS:localhost,IP:127.0.0.1
```

Import a certificate into a Java keystore:

```bash
keytool -importcert -file server.crt -storetype JKS -keystore truststore.jks -alias server
```

Generate a self-signed Root CA for a **local demonstration**, with critical CA/signing extensions. This is not a production CA-management procedure; protect the CA key and do not add it to global trust stores merely to test:

```bash
keytool -genkeypair -storetype JKS -keystore root-ca.jks -keyalg RSA -keysize 2048 \
  -alias root-ca -validity 3650 -dname "CN=Root-CA,OU=Certificate Authority,O=lol,C=DE" \
  -ext KeyUsage:critical=keyCertSign,cRLSign -ext BasicConstraints:critical=ca:true,pathlen:3
```

Generate a Certificate Signing Request (CSR):

```bash
keytool -certreq -storetype JKS -keystore keystore.jks -alias server -file server.csr
```

Import a root or intermediate CA certificate only after independently verifying its fingerprint. `-trustcacerts` lets keytool consult the JDK's CA store while building trust; it does not prove an arbitrary imported certificate is authentic:

```bash
keytool -importcert -trustcacerts -file root-ca.crt -alias my-newly-trusted-ca -storetype JKS -keystore keystore.jks
```

Import keystore contents into another keystore:

```bash
keytool -importkeystore -srckeystore source.p12 -srcstoretype PKCS12 \
  -destkeystore target.p12 -deststoretype PKCS12
```

### Checking

Check a standalone certificate:

```bash
keytool -printcert -file server.crt
```

Read a certificate and print it in PEM format (`-rfc` controls output, not the input's format):

```bash
keytool -printcert -file server.crt -rfc
```

List certificates in a keystore:

```bash
keytool -list -v -storetype JKS -keystore keystore.jks
```

List details of a specific keystore entry:

```bash
keytool -list -v -storetype JKS -keystore keystore.jks -alias server
```

### Other Commands

Delete an entire entry, including its private key and certificate chain if present. Back up the store first:

```bash
keytool -delete -alias server -storetype JKS -keystore keystore.jks
```

Change keystore password:

```bash
keytool -storepasswd -storetype JKS -keystore keystore.jks
```

Change a JKS key-entry password (`keytool -keypasswd` does not support PKCS12):

```bash
keytool -keypasswd -alias server -storetype JKS -keystore keystore.jks
```

Sign a CSR with a CA keystore:

```bash
keytool -gencert -infile server.csr -outfile server-signed.cer -storetype JKS -keystore root-ca.jks \
  -alias root-ca -validity 365 \
  -ext KeyUsage=digitalSignature,keyEncipherment \
  -ext ExtendedKeyUsage=serverAuth,clientAuth \
  -ext SubjectAlternativeName=DNS:localhost,IP:127.0.0.1
```

Specify required extensions explicitly when signing; CSR extensions are not automatically all honored. For a server-only certificate, use only `serverAuth` unless client authentication is also intended. A self-signed/local CA certificate is not automatically trusted by browsers or clients.

Sign a CSR with extensions for Subject Alternative Name and Authority Info Access:

```bash
keytool -gencert -infile server.csr -outfile server-with-aia.cer -storetype JKS -keystore root-ca.jks \
  -alias root-ca -validity 365 \
  -ext KeyUsage=digitalSignature,keyEncipherment \
  -ext ExtendedKeyUsage=serverAuth,clientAuth \
  -ext SubjectAlternativeName=DNS:localhost,DNS:myserver.local,IP:127.0.0.1 \
  -ext AuthorityInfoAccess=caIssuers:uri:http://ca.example.test/root-ca.crt
```

The AIA URL is a placeholder: it must serve the actual issuing CA certificate, not an unrelated DigiCert certificate. Replace it with a URL you control.

For the local signing example, export the root, import it into the **identity** keystore, then import the signed reply under the existing `server` private-key alias:

``` bash
keytool -exportcert -storetype JKS -keystore root-ca.jks -alias root-ca -rfc -file root-ca.crt
keytool -importcert -storetype JKS -keystore keystore.jks -alias lab-root-ca -file root-ca.crt
keytool -importcert -storetype JKS -keystore keystore.jks -alias server -file server-signed.cer
```

Verify the root fingerprint before accepting the import prompt, then check that the `server` entry has the expected certificate chain. Importing a public certificate into a separate truststore does not install a signed reply for the identity's private key.

Convert JKS to PKCS12:

```bash
keytool -importkeystore -srckeystore keystore.jks -srcstoretype JKS -destkeystore keystore.p12 \
  -deststoretype PKCS12
```

Convert PKCS12 to JKS:

```bash
keytool -importkeystore -srckeystore keystore.p12 -srcstoretype PKCS12 -destkeystore keystore.jks \
  -deststoretype JKS
```

Use a different destination file when preserving an existing store; confirm aliases and chains after conversion. PKCS12 handling in keytool expects compatible key/store passwords and is not a drop-in replacement for every JKS password arrangement.

### Exporting

Export a certificate in binary format:

```bash
keytool -exportcert -storetype JKS -keystore keystore.jks -alias server -file server.crt
```

Export a certificate in PEM format:

```bash
keytool -exportcert -storetype JKS -keystore keystore.jks -alias server -rfc -file server.pem
```

Export Java keystore to PKCS12 (.p12):

```bash
keytool -importkeystore -srckeystore keystore.jks -destkeystore keystore.p12 -srcstoretype JKS -deststoretype PKCS12
```

Certificate export contains public certificates, not private keys. `-importkeystore` can copy private-key entries as well as certificates, so protect the resulting store.
