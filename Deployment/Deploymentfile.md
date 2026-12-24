# Deployment Guide – AWS ECS Fargate with ALB

This document explains how to deploy a Dockerized application on AWS ECS Fargate and expose it through an Application Load Balancer.

## 1. Prerequisites

Before starting, ensure you have:

- An AWS account.
- AWS CLI installed and configured.
- Docker installed.
- Application source code.
- An Amazon ECR repository.
- An existing VPC with suitable subnets.
- Appropriate IAM permissions.

## 2. Build the Docker Image

Clone the application repository:

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd YOUR_PROJECT_DIRECTORY
```

Build the Docker image:

```bash
docker build -t my-application .
```

Test the container locally:

```bash
docker run -d -p 3000:3000 --name my-application my-application
```

Verify that the application is accessible:

```bash
curl http://localhost:3000
```

## 3. Push the Image to Amazon ECR

Create an ECR repository through the AWS Console or use an existing repository.

Set your deployment variables:

```bash
AWS_REGION=us-east-1
AWS_ACCOUNT_ID=YOUR_AWS_ACCOUNT_ID
ECR_REPOSITORY=YOUR_ECR_REPOSITORY
IMAGE_TAG=v1
```

Authenticate Docker with Amazon ECR:

```bash
aws ecr get-login-password --region $AWS_REGION | \
docker login --username AWS \
--password-stdin $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com
```

Tag the Docker image:

```bash
docker tag my-application:latest \
$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/$ECR_REPOSITORY:$IMAGE_TAG
```

Push the image:

```bash
docker push \
$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/$ECR_REPOSITORY:$IMAGE_TAG
```

Verify the image in the Amazon ECR console.

## 4. Create the ECS Task Definition

Create a Task Definition with the following configuration:

| Setting | Configuration |
|---|---|
| Launch type compatibility | Fargate |
| Network mode | awsvpc |
| Container image | Amazon ECR image URI |
| Container name | crammm-container |
| Container port | 3000 |
| Protocol | TCP |

Configure CPU, memory, IAM roles, environment variables, and logging according to the application requirements.

Register the Task Definition.

## 5. Create an ECS Cluster

1. Open the Amazon ECS console.
2. Select Clusters.
3. Click Create Cluster.
4. Enter a cluster name.
5. Choose the AWS Fargate-compatible infrastructure option.
6. Create the cluster.

## 6. Create an Application Load Balancer

1. Open EC2 → Load Balancers.
2. Select Create Load Balancer.
3. Choose Application Load Balancer.
4. Configure it as internet-facing if public access is required.
5. Select IPv4.
6. Choose the VPC and at least two suitable Availability Zone subnets.
7. Attach an appropriate security group.
8. Create the load balancer.

Configure the ALB security group to allow the required listener traffic, such as HTTP on port 80.

## 7. Create the Target Group

Create a new Target Group with the following settings:

| Setting | Value |
|---|---|
| Target type | IP addresses |
| Protocol | HTTP |
| Port | 3000 |
| VPC | Same VPC as ECS |
| Protocol version | HTTP1 |
| Health check path | / |
| Success codes | 200 |

Do not manually register Fargate task IPs when using ECS Service integration.

Configure the ECS task security group to allow inbound TCP traffic on port 3000 from the ALB security group.

## 8. Configure the ALB Listener

1. Open the Application Load Balancer.
2. Navigate to Listeners and rules.
3. Configure an HTTP listener on port 80.
4. Set the default action to forward traffic to the ECS Target Group.
5. Save the listener configuration.

## 9. Create the ECS Service

1. Open ECS → Clusters.
2. Select your ECS Cluster.
3. Choose Create Service.
4. Select the existing Task Definition and revision.
5. Choose AWS Fargate as the compute option.
6. Configure the desired number of tasks.
7. Select the appropriate VPC and subnets.
8. Attach the ECS task security group.
9. Enable load balancing.
10. Select the Application Load Balancer.
11. Choose the Target Group.
12. Select the container name and container port 3000.
13. Create the ECS Service.

## 10. Automatic Target Registration

Once the ECS Service is associated with the Target Group, ECS manages task registration.

The process is:

1. ECS launches a Fargate task.
2. The task receives a private IP address through awsvpc networking.
3. ECS registers the task IP in the Target Group.
4. The ALB performs health checks.
5. When the task is removed or replaced, ECS deregisters its IP.

No manual IP registration is required.

## 11. Verify Deployment

### ECS Service

Open ECS → Clusters → Your Cluster → Services.

Verify:
- Service status is Active.
- Deployment status is Success.
- Running task count matches the desired count.

### Target Group

Open EC2 → Target Groups → Your Target Group → Targets.

Verify:
- Target type is IP.
- The Fargate task private IP is registered.
- The target health status is Healthy.
- The target port is 3000.

### Application Access

Open EC2 → Load Balancers.

Copy the Application Load Balancer DNS name and open:

```text
http://YOUR_ALB_DNS_NAME
```

Confirm that the application loads successfully.

## 12. Troubleshooting

| Issue | Things to check |
|---|---|
| ECS task stops | Container logs, task stopped reason, CPU and memory |
| Target is unhealthy | Health check path, port, application response |
| Target timeout | ECS task security group and ALB connectivity |
| Connection refused | Application listening address and container port |
| Image pull failure | ECR image URI and task execution role permissions |
| ALB returns 503 | Target registration, health status, listener rules |

## 13. Cleanup

To avoid unexpected AWS charges, remove resources when they are no longer needed.

Recommended cleanup order:

1. Delete or scale down the ECS Service.
2. Stop any remaining standalone ECS tasks.
3. Delete the Application Load Balancer.
4. Delete the Target Group.
5. Delete the ECS Cluster when empty.
6. Delete unused ECR images and repositories if no longer required.
7. Review associated networking resources and CloudWatch log groups.

Be careful not to delete shared VPCs, security groups, or subnets used by other applications.

---

**Deployment Platform:** AWS

**Compute:** Amazon ECS Fargate

**Container Registry:** Amazon ECR

**Load Balancing:** Application Load Balancer

**Container Port:** 3000
