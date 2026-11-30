# Linux Network and Service Troubleshooting

## Purpose

Diagnose network connectivity, DNS resolution,
firewall restrictions, and web service availability.

## Prerequisites

- Debian-based Linux system
- Terminal and administrative access
- Known network configuration
- Authorized access to the system

## Step 1 - Inspect Network Configuration

    ip -br a
    ip route

Identify the active interface, assigned IP address,
subnet, and default gateway.

## Step 2 - Test Connectivity

Replace GATEWAY_IP with the actual default gateway.

    ping -c 4 GATEWAY_IP
    ping -c 4 1.1.1.1

If the gateway responds but external addresses do not,
investigate routing and upstream connectivity.

## Step 3 - Test DNS Resolution

    getent hosts example.com
    cat /etc/resolv.conf

If external IP addresses respond but domain names
do not resolve, investigate DNS configuration.

## Step 4 - Inspect the Web Service

    systemctl status nginx
    sudo nginx -t
    sudo ss -tulpn
    curl -I http://localhost

Confirm that Nginx is running and listening on the
expected network port.

## Step 5 - Inspect Firewall Rules

    sudo ufw status verbose

Verify that only required incoming connections
are permitted.

For the original lab, the required ports were:

- TCP 22: SSH
- TCP 80: HTTP
- TCP 3389: Remote Desktop

On an authorized lab machine, configure UFW as needed.

    sudo ufw allow 22/tcp
    sudo ufw allow 80/tcp
    sudo ufw allow 3389/tcp
    sudo ufw default deny incoming
    sudo ufw default allow outgoing
    sudo ufw enable

Only permit Remote Desktop if the service is required.
Preserve administrative access before enabling a firewall.

## Step 6 - Test From Another Machine

From a Windows PowerShell terminal, replace SERVER_IP
with the actual Linux server address.

    Test-NetConnection SERVER_IP -Port 80
    Test-NetConnection SERVER_IP -Port 8080

In the original lab, port 80 was permitted and port
8080 was tested to verify the firewall restrictions.

## Verification

- Correct IP address and default route
- Successful gateway connectivity
- Successful DNS resolution
- Nginx running and responding
- Required firewall ports accessible
- Unnecessary ports restricted

## Troubleshooting Method

Investigate each network layer individually instead
of changing several settings at once.

Interface -> Routing -> Connectivity -> DNS ->
Firewall -> Application

## Safety

Record existing network and firewall settings before
making changes. Avoid interrupting remote access.

## Source

IT 186 Week 10 - Networking and Troubleshooting.
