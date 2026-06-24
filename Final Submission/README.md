# Trendify Application Deployment Project

## Project Overview

This project demonstrates a complete DevOps CI/CD pipeline for deploying the Trendify application on AWS using Terraform, Jenkins, Docker, DockerHub, Kubernetes (Amazon EKS), and GitHub.

The objective was to deploy the provided production-ready React application into a production-like environment using Infrastructure as Code, containerization, CI/CD automation, and Kubernetes orchestration.

Original Repository:

https://github.com/Vennilavanguvi/Trend

---

# Architecture

GitHub Repository

↓

Jenkins CI/CD Pipeline

↓

Docker Build

↓

DockerHub Image Repository

↓

Amazon EKS Cluster

↓

Kubernetes Deployment & Service

↓

AWS LoadBalancer

↓

Trendify Application

---

# Technologies Used

* AWS EC2
* AWS EKS
* Terraform
* Jenkins
* Docker
* DockerHub
* Kubernetes
* GitHub
* Nginx

---

# Infrastructure Provisioning Using Terraform

Terraform was used to provision the complete AWS infrastructure.

Resources Created:

* VPC
* Public Subnets
* Internet Gateway
* Route Tables
* Security Groups
* Jenkins EC2 Instance
* EKS Cluster
* EKS Node Group
* IAM Roles and Policies

Terraform Commands Used:

```bash
terraform init

terraform validate

terraform plan

terraform apply
```

Terraform Files:

* provider.tf
* vpc.tf
* security-group.tf
* ec2.tf
* eks.tf
* nodegroup.tf
* nodegroup-role.tf
* outputs.tf
* variables.tf

---

# Dockerization

A Dockerfile was created to containerize the application.

Docker Build:

```bash
docker build -t jasmine2324/trend-app:latest .
```

Run Container Locally:

```bash
docker run -d -p 3000:80 jasmine2324/trend-app:latest
```

Docker Verification:

```bash
docker images

docker ps
```

---

# DockerHub Repository

DockerHub Repository:

jasmine2324/trend-app

Push Docker Image:

```bash
docker push jasmine2324/trend-app:latest
```

DockerHub URL:

https://hub.docker.com/r/jasmine2324/trend-app

---

# Version Control

GitHub was used for source control and CI/CD integration.

Repository URL:

https://github.com/JoyceJasmine-24/Trend-Application-Deployment

Version control best practices implemented:

* Git CLI usage
* .gitignore
* .dockerignore
* Branch synchronization with GitHub

Git Commands Used:

```bash
git add .

git commit -m "Project update"

git push origin main
```

---

# Jenkins Installation and Configuration

Jenkins was installed on an AWS EC2 instance.

Installed Plugins:

* Git Plugin
* Docker Plugin
* Docker Pipeline Plugin
* Kubernetes Plugin
* Pipeline Plugin

Configured Components:

* GitHub Integration
* GitHub Webhook
* DockerHub Credentials
* Jenkins Pipeline Job

---

# GitHub Webhook Integration

GitHub webhook was configured to automatically trigger Jenkins builds whenever code is pushed to the repository.

Webhook Flow:

GitHub Push Event

↓

Jenkins Webhook Trigger

↓

Automatic Pipeline Execution

Verification:

A README update commit was pushed to GitHub and Jenkins automatically triggered a successful Jenkins build.

---

# CI/CD Pipeline

A Declarative Jenkins Pipeline was implemented using Jenkinsfile.

Pipeline Stages:

1. Verify Tools
2. Clone Repository
3. Build Docker Image
4. Push Docker Image to DockerHub
5. Deploy Kubernetes Manifests

Pipeline automatically executes whenever a GitHub push event occurs.

---

# Jenkinsfile Workflow

```text
Verify Tools
    ↓
Clone Repository
    ↓
Build Docker Image
    ↓
Push Image to DockerHub
    ↓
Deploy Kubernetes Resources
```

---

# Kubernetes Deployment

Amazon EKS was used to host the application.

Cluster Name:

trend-eks-cluster

Verification Commands:

```bash
kubectl get nodes

kubectl get deployments

kubectl get pods

kubectl get svc
```

---

# Kubernetes Deployment Manifest

File:

deployment.yaml

Deployment Name:

trend-app

Replicas:

2

Docker Image:

jasmine2324/trend-app:latest

Apply Deployment:

```bash
kubectl apply -f deployment.yaml
```

---

# Kubernetes Service Manifest

File:

service.yaml

Service Type:

LoadBalancer

Apply Service:

```bash
kubectl apply -f service.yaml
```

Verify Service:

```bash
kubectl get svc
```

---

# Application Deployment Verification

Deployment Verification:

```bash
kubectl get deployments
```

Pod Verification:

```bash
kubectl get pods
```

Service Verification:

```bash
kubectl get svc
```

Results:

* Deployment Successfully Created
* Pods Running Successfully
* LoadBalancer Provisioned Successfully
* Application Accessible Through Public Endpoint

---

# Application URL

LoadBalancer Endpoint:

http://a7aacf182663c460db58fa91153e8325-1272461496.ap-south-1.elb.amazonaws.com

AWS Region:

ap-south-1

---

# Monitoring

Basic Kubernetes monitoring was performed using:

```bash
kubectl get nodes

kubectl get pods

kubectl get deployments

kubectl get svc
```

Future Enhancement:

* Prometheus
* Grafana
* AlertManager

can be integrated for production-grade monitoring and alerting.

---

# Project Screenshots

The following screenshots are included in the submission:

* Terraform Infrastructure Creation
* VPC Creation
* EKS Cluster Creation
* Node Group Creation
* Jenkins Installation
* Jenkins Plugin Installation
* Docker Installation
* GitHub Repository Setup
* GitHub Webhook Configuration
* DockerHub Repository Creation
* DockerHub Credentials Configuration
* Jenkins Pipeline Configuration
* Successful Jenkins Builds
* Docker Image Build
* Docker Image Push
* EKS Verification
* Kubernetes Deployment
* Kubernetes Service
* Running Pods
* LoadBalancer Creation
* Trendify Application Running

---

# Project Outcome

Successfully completed an end-to-end DevOps deployment pipeline for the Trendify application using:

* Terraform for Infrastructure as Code
* Jenkins for CI/CD Automation
* Docker for Containerization
* DockerHub for Image Registry
* Amazon EKS for Kubernetes Orchestration
* GitHub for Source Control and Webhook Integration

The application was successfully deployed and accessed through an AWS Kubernetes LoadBalancer endpoint.

---

# Author

Jasmine

DevOps Practice Project

AWS • Terraform • Jenkins • Docker • Kubernetes • GitHub
