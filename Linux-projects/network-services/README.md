# Network Services Configuration
## OpenSUSE Linux | BIND | Apache | Samba | OpenSSL


### Overview
I set up a server for a simulated company network. I configured three services: DNS, an internal website, and network file sharing. I also assigned the server a static IP address 10.0.0.100.

What I worked on:

DNS (BIND): Set up forward and reverse lookup zones for digitalairlines.com. Added DNS records so the server and Accounting department could be accessed by hostname.

Apache: Configured a Virtual Host for accounting.digitalairlines.com and created an internal Accounting webpage.

Authentication: Set up password protection using Apache Basic Authentication and the htpasswd utility.

SSL: Generated a self-signed certificate using OpenSSL and configured Apache to serve the website over HTTPS on port 443.

Samba: Set up a shared directory for the geeko user, configured file permissions, and tested accessing and downloading files through smbclient.

The tools that I used to check that the services were configured correctly: dig, host, apache2ctl configtest, and testparm.

**Environment:** OpenSUSE Linux VM  
**Network:** Host-Only / NAT, static IP `10.0.0.100/24`  
**Services:** BIND, Apache, Samba  
**Tools:** YaST, Linux terminal, OpenSSL

## Part 1. Linux VM and Network Configuration

I started by adding a second network adapter to my OpenSUSE virtual machine and configuring it as a Host-Only or NAT adapter.

I used YaST to configure the new interface (`eth1`) with:
- Static IP address: `10.0.0.100`
- Subnet mask: `/24`
- Custom hostname based on my name.

Adding the new adapter removed the existing default gateway configuration, so I restored the default route in `/etc/sysconfig/network/routes`.

I then checked the network configuration and connectivity using `ip address` and `ping`.

**Verification:**
- Checked the IP addresses assigned to `eth0` and `eth1`.
- Tested connectivity to the server's own IP address.
- Tested hostname resolution.
- Checked internet connectivity by pinging `www.georgebrown.ca`.

## Part 2. DNS Server Configuration (BIND)

I installed BIND and configured my Linux VM to act as the DNS server for the `digitalairlines.com` domain.

First, I edited `/etc/named.conf` to configure DNS forwarding through the network gateway and added two master zones:

- Forward lookup zone: `digitalairlines.com`
- Reverse lookup zone: `0.0.10.in-addr.arpa`

I then created two zone files in `/var/lib/named/master/`:

**Forward zone – `digitalairlines.com.zone`**
- Added SOA and NS records.
- Added an A record pointing my server hostname to `10.0.0.100`.
- Added an A record for `accounting.digitalairlines.com`, pointing to the same IP address.

**Reverse zone – `10.0.0.zone`**
- Added SOA and NS records.
- Added PTR records to resolve `10.0.0.100` back to my server hostname and the Accounting hostname.

I restarted the `named` service, checked the logs for configuration errors, and enabled the service to start automatically at boot.

I also updated `/etc/resolv.conf` to use `10.0.0.100` as the first DNS nameserver.

**Verification:**
- Used `host` to test forward DNS lookups.
- Used `host 10.0.0.100` to test reverse lookup.
- Used `dig` to query my DNS server directly.

## Part 3. Apache Web Server Installation

Next, I installed Apache and its required packages (`apache2` and `apache2-prefork`).

I configured Apache to start automatically when the system boots and started the service.

I initially accessed `http://localhost` through the browser to check the installation. Apache responded, but returned a 403 Forbidden page because I had not configured a website directory yet.

This confirmed that the web server was running before I moved on to the Virtual Host configuration.

## Part 4. Apache Virtual Host Configuration

I set up a separate website for the company's Accounting department.

First, I created `/srv/www/accounting` as the website directory and configured its ownership for the Apache service user (`wwwrun`).

I then created an `index.html` file containing a basic Accounting intranet homepage.

Next, I created `accounting.conf` in `/etc/apache2/vhosts.d/` and configured the Virtual Host with:

- Server name: `accounting.digitalairlines.com`
- Document root: `/srv/www/accounting`
- Separate access and error logs.
- Directory access and override settings.

I also enabled the `mod_access_compat` module required by the access directives used in the configuration.

After checking the Apache configuration with `apache2ctl configtest`, I restarted the service and accessed the website using its DNS hostname instead of the server IP address.

**Verification:**
Opened `http://accounting.digitalairlines.com` and checked that the Accounting intranet page was displayed.

## Part 5. Website Authentication

After setting up the website, I added password-based access control.

I created a Linux user named `geeko` and configured Apache's password file using the `htpasswd2` utility.

I then updated `accounting.conf` with the authentication directives:

- `AuthType Basic`
- `AuthName`
- `AuthUserFile`
- `Require user geeko`

This restricted access to the website to the specified user.

**Verification:**
Opened the website in the browser, checked that Apache displayed a login prompt, and tested access using the configured credentials.

## Part 6. SSL Certificate and HTTPS Configuration

I then configured the Accounting website to support HTTPS.

Using OpenSSL, I generated a self-signed certificate and a private key with:
- RSA 2048-bit key.
- SHA-256 signature.
- 365-day certificate validity.

I moved the generated files into Apache's SSL directories:

- `/etc/apache2/ssl.key/server.key`
- `/etc/apache2/ssl.crt/server.crt`

I copied the existing Accounting Virtual Host configuration to create `accounting-ssl.conf` and modified it to listen on port `443`.

I added the SSL directives to enable encryption and specify the certificate and private key locations.

I also updated `/etc/sysconfig/apache2` to enable SSL support and configured the required shared-memory caching module (`socache_shmcb`).

After checking the configuration using `apache2ctl configtest`, I restarted Apache and accessed:

`https://accounting.digitalairlines.com`

**Verification:**
- Checked the generated certificate details in the browser.
- Confirmed that the browser recognized the connection as HTTPS.
- Reviewed the self-signed certificate warning.
- Accessed the protected website through HTTPS and tested authentication again.

## Part 7. Samba File Server Configuration

For the final part, I configured Samba to provide network file sharing for the `geeko` user.

I installed the Samba and Samba Client packages and backed up the original configuration file before creating a new `/etc/samba/smb.conf`.

I configured the global Samba settings, including:
- Workgroup: `Accounting`
- NetBIOS name: my Linux hostname.
- Security mode: `user`.

I then created a share called `geeko-dir`, pointing to:

`/srv/samba/geeko`

I configured the share to allow access to the `geeko` user and enabled write access.

Next, I created the shared directory and a test file called `my_file`. I changed the directory ownership to `geeko` and added the user to the Samba password database using `smbpasswd`.

I checked the configuration using `testparm` and restarted the `nmb` and `smb` services.

**Verification:**

I used `smbclient` to connect to the shared directory:

`//localhost/geeko-dir`

I authenticated as `geeko`, listed the contents of the share, downloaded `my_file` using the `get` command, and verified that the file appeared in my local directory.

## Commands and Configuration Files

| Area | Main commands / files |
|---|---|
| Network | `ip address`, `ping`, network routes |
| DNS | `/etc/named.conf`, DNS zone files, `host`, `dig` |
| Apache | `apache2ctl`, `systemctl`, `accounting.conf` |
| Authentication | `htpasswd2`, Apache authentication directives |
| SSL | `openssl`, `server.key`, `server.crt` |
| Samba | `smb.conf`, `smbpasswd`, `testparm`, `smbclient` |

## What I Worked With

OpenSUSE Linux, virtual machine networking, static IP configuration, DNS administration, BIND, Apache Virtual Hosts, HTTP Basic Authentication, OpenSSL, HTTPS, Samba, SMB file sharing, Linux permissions, service management and troubleshooting.
