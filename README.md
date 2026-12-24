# AWS-ECS-Fargate-ALB-deployment
# AWS ECS Fargate Deployment with Application Load Balancer

## Project Overview

This project demonstrates the deployment of a Dockerized web application on AWS using Amazon ECS Fargate, Amazon Elastic Container Registry (ECR), and Application Load Balancer (ALB).

The objective was to deploy a containerized application without managing EC2 instances, configure load balancing, and enable automatic task IP registration through an ECS Service.

## Architecture Diagram

![AWS ECS Fargate Deployment Architecture](architecture/AWS%20ECS%20Fargate%20Deployment%20Architecture.png)

## Architecture Workflow

1. Application source code is maintained in GitHub.
2. Docker is used to build the application image.
3. The Docker image is pushed to Amazon ECR.
4. An ECS Task Definition specifies the container configuration and image.
5. An ECS Cluster hosts the application service.
6. AWS Fargate runs the application container.
7. An ECS Service maintains the desired number of running tasks.
8. An Application Load Balancer receives incoming HTTP requests.
9. The ALB Target Group forwards traffic to the Fargate task using its private IP address.
10. ECS automatically registers and deregisters task IP addresses in the Target Group.

## AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon ECS | Container orchestration |
| AWS Fargate | Serverless container compute |
| Amazon ECR | Docker image storage |
| Application Load Balancer | Incoming application traffic |
| Target Group | Routes requests to ECS task IPs |
| Amazon VPC | Network isolation and connectivity |
| Security Groups | Network traffic control |
| IAM | AWS permissions and access management |
| Amazon CloudWatch | Logs and monitoring, where configured |

## Technologies Used

- AWS
- Docker
- Amazon ECS Fargate
- Amazon ECR
- Application Load Balancer
- Git and GitHub
- Linux

## Infrastructure Configuration

| Configuration | Value |
|---|---|
| ECS Launch Type | Fargate |
| Network Mode | awsvpc |
| Task Definition | crammm-task-definition:2 |
| ECS Cluster | note-app-cluster |
| ECS Service | crammm-task-definition-service-aoav94q8 |
| Container Name | crammm-container |
| Container Port | 3000 |
| Target Group Type | IP |
| Target Group Protocol | HTTP |
| Target Group Port | 3000 |
| Desired Task Count | 1 |
| Target Health | Healthy |

## Key Implementation Details

### 1. Docker Containerization

- Built a Docker image for the application.
- Packaged the application and its dependencies into a container.
- Configured the application to listen on port 3000.

### 2. Amazon ECR

- Created an Amazon ECR repository.
- Built and tagged the Docker image.
- Pushed the image to the public ECR repository.

### 3. ECS Task Definition

Configured the ECS Task Definition with:
- Container image from Amazon ECR.
- Container port mapping.
- CPU and memory settings.
- Fargate compatibility.
- awsvpc network mode.

### 4. ECS Cluster and Service

- Created an ECS Cluster.
- Configured an ECS Service using the Task Definition.
- Selected AWS Fargate as the launch type.
- Configured the desired number of running tasks.

### 5. Application Load Balancer

- Created an Application Load Balancer.
- Configured an HTTP listener.
- Connected the listener to the application Target Group.

### 6. Target Group Integration

Configured the Target Group with:
- Target type: IP addresses.
- Protocol: HTTP.
- Port: 3000.
- Health check path: `/` (verify against the actual application response).

Integrated the Target Group with the ECS Service.

ECS automatically manages Fargate task IP registration and deregistration through the service integration.

### 7. Health Checks

Configured ALB health checks to monitor application availability and verify that the target can respond successfully.

## Project Outcome

- Successfully deployed a Dockerized application on AWS ECS Fargate.
- Stored and managed Docker images using Amazon ECR.
- Integrated an Application Load Balancer with an ECS Service.
- Achieved healthy target registration in the ALB Target Group.
- Enabled automatic task IP registration and deregistration.
- Accessed the application through the ALB DNS endpoint.

### Amazon CloudWatch – Container Insights

Enabled Amazon CloudWatch Container Insights with enhanced observability for the ECS Cluster.

**Cluster:** `note-app-cluster`

**Monitoring capabilities:**
- ECS cluster-level performance monitoring.
- ECS service and task monitoring.
- Container CPU and memory utilization.
- Container-level performance visibility.
- Network and storage performance metrics where supported.

**Configuration:**
- Monitoring service: Amazon CloudWatch
- Feature: Container Insights with enhanced observability
- Status: Enabled

**Note:** Container Insights is used for infrastructure and container performance monitoring. Application log collection through CloudWatch Logs is a separate configuration.

**ECS Container Logging Configuration:**

The ECS Task Definition can configure the CloudWatch Logs driver with:

| Setting | Example |
|---|---|
| Log driver | awslogs |
| Log group | /ecs/crammm-task |
| AWS Region | us-east-1 |
| Stream prefix | ecs |

## What I Learned

- Docker image building and container deployment.
- ECS Clusters, Task Definitions, Tasks, and Services.
- Fargate networking using awsvpc mode.
- Application Load Balancer and Target Group integration.
- IP-based target registration.
- ECS deployment lifecycle and health checks.
- Troubleshooting container and load balancer connectivity.

## Future Improvements

- Configure HTTPS using AWS Certificate Manager and a custom domain.
- Implement CI/CD using Jenkins or GitHub Actions.
- Automate infrastructure provisioning using Terraform.
- Configure CloudWatch alarms and dashboards.
- Implement ECS Service Auto Scaling.
- Explore separate frontend and backend routing.

## Repository Structure

```text
aws-ecs-fargate-alb-deployment/
│
├── README.md
├── architecture/
│   ├── AWS ECS Fargate Deployment Architecture.png
│
│
├── screenshots/
│   ├── ecr.png
│   ├── ecs-cluster.png
│   ├── ecs-services.png
│   ├── running-task.png
│   ├── ecs-loadbalancer.png
│   └── ecs-target-group.png
│
├── deployment/
│   └── deployment-guide.md
│
├── Dockerfile
└
```

## Author

**Abhijit Dash**

Cloud & DevOps Engineering

**Project:** AWS ECS Fargate Deployment with Application Load Balancer
