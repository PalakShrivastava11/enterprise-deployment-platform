# enterprise-deployment-platform

An automated application deployment platform that automates the process of testing, packaging, and releasing an application to a live environment. Provides an end-to-end DevOps workflow with secure cloud authentication, automated deployments, rollback and infrastructure automation. Built using Python, Docker, Terraform, GitHub Actions and AWS.

## Architecture

```mermaid
flowchart TB
    A["GitHub Repository"]

    A --> B["Application CI"]
    B --> C["Test & Validate"]
    C --> D["Docker Build & Trivy Scan"]
    D --> E["Docker Hub"]
    E --> F["Deployment Workflow"]
    F --> G["AWS OIDC + SSM"]
    G --> H["AWS EC2"]
    H --> I["Docker Container"]
    I --> J["Nginx"]
    J --> K["Live Application"]

    A --> L["Terraform CI/CD"]
    L --> M["Format & Validate"]
    M --> N["Terraform Plan"]
    N --> O["GitHub Environment Approval"]
    O --> P["Terraform Apply"]
    P <--> Q["AWS S3 Remote State"]
    P --> R["AWS Infrastructure"]
```

## Tech Stack

| Technology | Purpose |
|---|---|
| Python (Flask) | Application development |
| Pytest | Application testing |
| Git & GitHub | Version control |
| GitHub Actions | CI/CD automation |
| Docker | Application containerization |
| Docker Hub | Docker image storage |
| Trivy | Container vulnerability scanning |
| Terraform | Infrastructure as Code |
| AWS EC2 | Application hosting |
| AWS S3 | Terraform remote state storage |
| AWS Systems Manager (SSM) | Remote deployment execution |
| AWS IAM & OIDC | AWS authentication |
| Nginx | Reverse proxy |
| Gunicorn | Python application server |

## Application Deployment Workflow

1. Code changes are pushed to the GitHub repository.
2. GitHub Actions runs application validation and tests.
3. On successful CI, a Docker image is built and scanned using Trivy.
4. The Docker image is pushed to Docker Hub.
5. GitHub Actions authenticates with AWS using OIDC.
6. AWS Systems Manager sends deployment commands to EC2.
7. EC2 pulls the Docker image and starts the application container.
8. Nginx forwards incoming requests to the application.
9. Automated rollback restores the previous working image if deployment fails.

## Terraform Infrastructure Workflow

1. Terraform configuration changes trigger GitHub Actions.
2. The workflow runs formatting and validation checks.
3. Terraform generates an execution plan using the AWS S3 remote backend.
4. GitHub Environment approval is required before applying changes.
5. Terraform Apply executes the approved plan to manage AWS infrastructure.

## Future Enhancements

- Monitoring and logging for improved application health and deployment visibility.
- Kubernetes-based application deployment.
  
## Project Status

Application CI/CD, Docker-based deployment, automated rollback and Terraform-based infrastructure automation are implemented and working. Terraform infrastructure changes are managed through GitHub Actions with manual environment approval before deployment.
