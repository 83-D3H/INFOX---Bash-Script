# INFOX

**INFOX** is a lightweight Bash-based cyber recon and OSINT tool built for quick system and network information gathering on Linux environments.

It provides an interactive menu to collect screen details, IP addresses, MAC addresses, IP geolocation data, and perform reverse image lookup through Google Lens.

---

## Features

- Display screen resolution and refresh rate
- Show connected displays
- Show private and public IPv4/IPv6 addresses
- Display device MAC address
- Retrieve IP geolocation, ISP, country, region, and more
- Search where an image appears online using Google Lens
- Simple interactive terminal menu
- Lightweight and easy to use

---

## Menu Options

### 1. Screen information
Shows screen resolution, refresh rate, and connected displays.

### 2. Show My Private and Public IP
Displays local and public IPv4/IPv6 addresses.

### 3. Show Device MAC Address
Prints the MAC address of available network interfaces.

### 4. Show IP Geo, ISP and More
Retrieves geolocation and ISP information for a target IP or your public IP.

### 5. Search Where Image Appears Online
Uploads a local image and opens Google Lens to search for matches online.

### 6. Exit
Closes the tool.

---

## Requirements

Make sure these tools are installed on your Linux system:

- `bash`
- `curl`
- `awk`
- `ip`
- `xrandr`
- `python3`
- `xdg-open`

On Debian, Ubuntu, or Kali:

```bash
sudo apt update
sudo apt install curl iproute2 x11-xserver-utils python3 xdg-utils gawk
```

---

## Installation

Clone the repository:

```bash
git clone https://github.com/yourusername/INFOX.git
cd INFOX
```

Make the script executable:

```bash
chmod +x infox.sh
```

Run the tool:

```bash
./infox.sh
```

---

## Example Use Cases

- Quick host profiling
- Basic network reconnaissance
- Viewing public and private IP details
- Checking IP ownership and geolocation
- Reverse image lookup for OSINT investigations
- Collecting simple device and network information in one place

---

## Notes

- The image search feature uploads the selected image to a third-party file hosting service before opening Google Lens.
- Public IP and geolocation results depend on external online services.
- Some features require an active internet connection.
- `xrandr` works in graphical Linux environments and may not work correctly in headless systems.
