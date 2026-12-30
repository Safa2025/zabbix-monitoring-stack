# Zabbix Monitoring Stack

![Zabbix](https://img.shields.io/badge/Zabbix-7.0%20LTS-D40000?logo=zabbix&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-11-F46800?logo=grafana&logoColor=white)
![Docker](https://img.shields.io/badge/Docker%20Compose-2496ED?logo=docker&logoColor=white)
![Validate](https://github.com/Safa2025/zabbix-monitoring-stack/actions/workflows/validate.yml/badge.svg)

A ready-to-use **network and infrastructure monitoring stack** with Zabbix 7.0 LTS, PostgreSQL and Grafana, deployed with Docker Compose. It is inspired by the network supervision work I did during my internship at STB Bank.

## Architecture
```
                +-------------------+
 devices  --->  |  Zabbix Server    |  <---  Zabbix Agent 2 (Docker host)
 (SNMP/ICMP)    +---------+---------+
                          |
                +---------v---------+       +-------------+
                |    PostgreSQL     | <---- |  Zabbix Web | :8081
                +-------------------+       +------+------+
                                                   |
                                            +------v------+
                                            |   Grafana   | :3000
                                            +-------------+
```

## Features
- Zabbix Server 7.0 LTS with PostgreSQL 16 backend and health checks
- Zabbix web interface (Nginx) and Zabbix Agent 2 monitoring the Docker host
- Grafana with the Zabbix plugin and an automatically provisioned data source
- Isolated Docker networks, persistent volumes and secrets in a `.env` file
- Setup scripts for Windows (PowerShell) and Linux
- Guide for monitoring switches and routers with SNMP: [docs/network-device-monitoring.md](docs/network-device-monitoring.md)
- CI that validates the Compose configuration

## Quick start
Requirements: Docker Desktop (or Docker Engine with Compose).

```powershell
git clone https://github.com/Safa2025/zabbix-monitoring-stack.git
cd zabbix-monitoring-stack
.\scripts\setup.ps1
```

| Service | URL | Default login |
|---|---|---|
| Zabbix | http://localhost:8081 | Admin / zabbix |
| Grafana | http://localhost:3000 | values from `.env` |

Change the default Zabbix password after the first login.

## Author
**Safa Jelassi** - [GitHub](https://github.com/Safa2025)
