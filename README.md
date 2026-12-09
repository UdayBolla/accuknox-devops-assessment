# AccuKnox DevOps Engineer Trainee Assessment

**Application URL** : https://uday-wisecow.duckdns.org

**GitHub Repository** : https://github.com/UdayBolla/accuknox-devops-assessment

Application URL - https://uday-wisecow.duckdns.org

This repository contains solutions for both practical assessment problems.

# Problem 1 – Wisecow Containerization and Kubernetes Deployment

## Objective

Containerize the Wisecow application, deploy it on Kubernetes, expose it through a Kubernetes Service and configure CI/CD using GitHub Actions.

## Technologies

- Linux and Bash
- Docker
- Docker Hub
- Kubernetes (K3s)
- Helm
- GitHub Actions
- Traefik Ingress
- cert-manager
- DuckDNS
- Let's Encrypt

## Architecture

1. Developer pushes application code to GitHub.
2. GitHub Actions builds the Docker image.
3. The image is pushed to Docker Hub.
4. A self-hosted GitHub Actions runner on EC2 deploys the new image.
5. Kubernetes runs two Wisecow application replicas.
6. A Kubernetes Service exposes the application internally.
7. Traefik Ingress routes external traffic to the Service.
8. cert-manager obtains and renews the TLS certificate from Let's Encrypt.

## Kubernetes Resources

- Namespace: `wisecow`
- Deployment: `wisecow`
- Replicas: 2
- Service: `wisecow-service`
- Ingress: `wisecow-ingress`
- Certificate: `wisecow-certificate`
- TLS Secret: `wisecow-tls`

## Application URL

https://uday-wisecow.duckdns.org

## GitHub Repository

https://github.com/UdayBolla/accuknox-devops-assessment

# Problem 2 – Linux Shell Scripting

## Script 1 – System Health Monitoring

**File:** `problem-2-linux-scripts/system-health.sh`

Monitors:
- CPU utilization
- Memory utilization
- Disk utilization
- Process count

Uses configurable thresholds and writes monitoring results and alerts to a log file.

## Script 2 – Application Health Checker

**File:** `problem-2-linux-scripts/application-health.sh`

Checks an application URL using curl, reads its HTTP status code and reports whether the application is UP or DOWN.

## Running the Scripts

```bash
bash problem-2-linux-scripts/system-health.sh

bash problem-2-linux-scripts/application-health.sh http://localhost:4499
```

## Original Application Attribution

The Wisecow application is based on the original project:

https://github.com/nyrahul/wisecow

The original license and attribution are retained.

---

**Repository Owner:** Uday Bolla  
**GitHub Username:** UdayBolla
