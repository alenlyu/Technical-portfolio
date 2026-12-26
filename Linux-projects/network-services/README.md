# Network Services Configuration
## OpenSUSE Linux | BIND | Apache | Samba | OpenSSL


### Overview
I set up a server for a simulated company network. I configured three services: DNS, an internal website, and network file sharing. I also assigned the server a static IP address 10.0.0.100.

### What I worked on:

DNS (BIND): Set up forward and reverse lookup zones for digitalairlines.com. Added DNS records so the server and Accounting department could be accessed by hostname.

Apache: Configured a Virtual Host for accounting.digitalairlines.com and created an internal Accounting webpage.

Authentication: Set up password protection using Apache Basic Authentication and the htpasswd utility.

SSL: Generated a self-signed certificate using OpenSSL and configured Apache to serve the website over HTTPS on port 443.

Samba: Set up a shared directory for the geeko user, configured file permissions, and tested accessing and downloading files through smbclient.

The tools that I used to check that the services were configured correctly: dig, host, apache2ctl configtest, and testparm.

