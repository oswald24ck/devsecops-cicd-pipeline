#
DevSecOps CI/CD Pipeline

A production-style DevSecOps CI/CD pipeline integrating automated security scanning, containerization, infrastructure automation, and AWS deployment.

Tech Stack
Python Flask
Docker
GitHub Actions
Gitleaks
Bandit
Trivy
Terraform
AWS ECR
AWS ECS Fargate
Pipeline Architecture
Developer
   │
   ▼
GitHub Push
   │
   ▼
GitHub Actions
   │
   ├── Secret Scanning
   ├── SAST Security Scan
   ├── Dependency Scan
   ├── Docker Build
   ├── Container Security Scan
   ├── Push to Amazon ECR
   └── Deploy to Amazon ECS
