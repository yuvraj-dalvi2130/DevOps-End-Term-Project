# DevOps End-Term Project

## Project Overview
This project demonstrates the deployment and management of a Python Flask web application on an Ubuntu Linux server using DevOps tools and practices.

## Technologies Used
- Ubuntu Linux 24.04
- Python 3
- Flask
- Nginx
- systemd
- Git and GitHub
- Bash scripting
- UFW Firewall
- Cron

## Project Features
- Flask web application with three endpoints.
- `/` – Application homepage.
- `/health` – Application health status.
- `/info` – Project information.
- systemd service for automatic application management.
- Nginx reverse proxy.
- Automated server monitoring.
- Cron-based scheduled monitoring.
- Linux networking and firewall configuration.

## Project Structure
```text
devops-project/
├── app/
│   └── app.py
├── config/
│   └── nginx.conf
├── scripts/
│   └── monitor.sh
├── logs/
├── docs/
├── setup.sh
└── README.md
```

## How to Run

1. Clone the repository.
2. Navigate into the project directory.
3. Run the setup script.
4. Start the Flask application using the configured systemd service.

## Developer
Yuvraj Dalvi

## Version
1.0
