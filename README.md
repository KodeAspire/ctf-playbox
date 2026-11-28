# :detective: Operation Rabbit - Play Box

A fully containerized Capture The Flag (CTF) Play Box designed as part of Module IE3132 - Penetration Testing, Assignment: CTF Play Box Implementation


## :mag: Overview

This CTF follows the story of investigating Ms. Rabbit, the replacement manager to Mr. Fish O' Nile, being unable to log in to her company account. The challenge follows six stages with increasing difficulty, guiding the player through a digital forensics and pen testing narrative. 


## Authors & Contributions

1. Dissanayake D.M.K.H - Platform architecture and network topology design. Deployment plan development and security automation scripting
2. Fernando S.K - Challenge Stages 2, 3, 5 development
3. Thaveesha L.H.K - Challenge Stage 1, 4, 6 development
4. Santhilani W.M.K - Testing criteria, analysis of risks and limitations of projects


### :computer: Live Playthrough (Local)

The box is designed to be deployed locally by anyone with Docker.

### Clone the repository
git clone https://github.com/KodeAspire/ctf-playbox.git
cd ctf-playbox

### Start the entire environment
docker compose up -d

- Admin Side - Navigate to http://localhost:8000 in your browser to access the CTFd platform
- Player Side - check IP address of your machine. Navigate to http://<ip>:8000 in browser to access the CTFd platform

## :clipboard: Requirements

- Docker Engine 24.0 or later
- Docker Compose v2.0 or later
- 4 GB RAM minimum for the Ubuntu VM
- 25 GB free disk space
- Linux, macOS, or Windows (with Docker Desktop)
- No external dependencies or internet access is required once images are pulled.

## :rocket: Quick Start

git clone <REPO_URL>
cd ctf-playbox
docker compose up -d
Navigate to http://localhost:8000 in a browser.
Click Register and create an account. You will be dropped into the first stage.

## :globe_with_meridians: Services

| Service | Network	| Purpose | Port |
| :--- | :--- | :--- | :--- |
|ctfd | ctfdnet | CTF platform | 8000 (host) |
| :--- | :--- | :--- | :--- |
| db | ctfdnet | MariaDB (challenges, users, flags) | internal |
| :--- | :--- | :--- | :--- |
| cache | ctfdnet | Redis (session cache) | internal |
| :--- | :--- | :--- | :--- |
| db-seed | ctfdnet | One-shot seeder — loads seed.sql on first boot | none |
| :--- | :--- | :--- | :--- |
| stage5-linux | challnet |	SSH Linux challenge container | 2222 (host) |
| :--- | :--- | :--- | :--- |
| stage3-intranet | challnet | Nginx serving Stage 3 HTML pages | 8080 (host) |
| :--- | :--- | :--- | :--- |

#### Network Segmentation

- ctfdnet — Platform services only. Contains CTFd, its database, and Redis.
- challnet — Challenge services only. Contains the Stage 5 container and the Stage 3 intranet.
- Containers on different Docker networks cannot reach each other by default. 

This means:

- The Stage 5 challenge container cannot reach CTFd, the database, or Redis.
- The Stage 3 intranet server cannot reach the platform.
- Even if a player fully compromises the challenge container, they cannot pivot to the CTF platform.
Firewall

## :fire: Host Firewall (UFW) to restrict inbound traffic.

sudo ufw status
Expected rules:

## :lock: Port Purpose
- 22/tcp	: Admin SSH (optional — disable if managing via console)
- 8000/tcp	: CTFd platform
- 8080/tcp	: Stage 3 intranet
- 2222/tcp	: Stage 5 SSH challenge

All other ports are denied by default.

Note on Docker and UFW: Docker manipulates iptables directly and can bypass UFW rules for published container ports. Only ports explicitly published in docker-compose.yml should be considered exposed. The rules above ensure the host's own services (SSH, etc.) remain protected.

## :video_game: Challenge Progression

Six stages across six cybersecurity domains, with a shared narrative.


1	The Altered ID - Steganography -	Easy

2	The Lizard Cipher -	Cryptography -	Easy

3	Who is Lizard? - OSINT / Reconnaissance - 	Moderate

4	The Onboarding Evidence	- Digital Forensics -	Moderate

5	The Forgotten Permission - Linux / System Security	- Moderate–Hard

6	The Final Trace	- Networking	- Hard

Stages unlock sequentially. Each flag is formatted as FLAG{...}.

## :gear: Administration & Automation Scripts

This repository contains built-in Bash automation scripts for platform management and health checks.

- ./reset-all.sh - Wipe all data and restore the CTF from the seed .sql
- ./reset-stage5.sh - Rebuilds only the Stage 5 challenge container without affecting player scores
- ./verify-deployment.sh - A health check that tests: 
    - Container statuses
    - CTFd HTTP reachability.
    - SSH and Nginx port availability.
    - Database seeding status.
    - Network isolation (conforms Stage 5 cannot resolve the CTFd container)

## :hammer_and_wrench: Troubleshooting

- Port already in use (8000, 8080, 2222)
- Stop the conflicting service on your host machine, or modify the published ports in docker-compose.yml

### CTFd shows the Setup Wizard instead of challenges
The database did not seed correctly. Check logs.

docker compose logs db-seed

If you need to force a fresh seed, run docker compose down -v and then docker compose up -d.

If write access is not properly received by CTFd service, 

docker compose restart ctfd 

## :shield: Security Controls Implemented 

- Network Isolation: Separate Docker bridge networks (ctfdnet / challnet).

- Host Firewall: UFW restricts host-level exposure.

- Authentication: Role-based access (admin/player) via CTFd.

- Evidence Integrity: SHA-256 hash manifests provided to players for forensics stages.

- Privilege Separation: Challenge containers run with limited privileges (e.g., a low-privilege investigator user in Stage 5).

## :star2: Acknowledgments

- CTFd — CTF platform (https://github.com/CTFd/CTFd)
- MariaDB — database
- Redis — session cache
- Nginx — static intranet server
- Steghide — steganography tool (used to embed Stage 1 payload)
- Wireshark — packet capture analysis (Stage 6)
- Autopsy — used to generate Stage 4 forensics evidence
- Challenge development and content by Group 39. Platform, architecture, and infrastructure by Member 




