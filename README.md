# Terraform S3 + CloudFront CI/CD Project

## 📁 Project Structure

```
terraform-s3-cloudfront/
│
├── .github/
│   └── workflows/
│       └── terraform.yml        # CI/CD pipeline using GitHub Actions
│
├── modules/                    # Reusable Terraform modules
│   │
│   ├── s3/                     # S3 bucket module
│   │   ├── main.tf             # Creates S3 bucket + security
│   │   ├── variables.tf        # Input variables
│   │   └── outputs.tf          # Outputs (bucket name, ARN)
│   │
│   └── cloudfront/             # CloudFront CDN module
│       ├── main.tf             # Distribution + OAI setup
│       ├── variables.tf        # Input variables
│       └── outputs.tf          # Outputs (domain, OAI ARN)
│
├── env/                        # Environment-specific configuration
│   └── dev/
│       ├── main.tf             # Connects all modules
│       ├── variables.tf        # Variable declarations
│       ├── terraform.tfvars    # Actual values
│       └── provider.tf         # AWS provider configuration
│
├── .gitignore                  # Ignore sensitive and temp files
└── README.md                   # Project documentation
```

---

## 🧠 Architecture Overview

```
User
 ↓
CloudFront (CDN)
 ↓
S3 (Private Bucket)
```

---

## 🚀 Features

* Modular Terraform structure
* Secure S3 (private bucket)
* CloudFront CDN with OAI
* CI/CD using GitHub Actions
* Environment-based configuration

---

## 🎯 Use Case

This project demonstrates how to deploy a **secure and scalable static website** using AWS services and automate the deployment using CI/CD pipelines.

---

## 🧪 How to Run

```bash
cd env/dev
terraform init
terraform plan
terraform apply
```

---

## 🔐 CI/CD

* Triggered on push to `main` branch
* Runs Terraform init & plan automatically
* Uses GitHub Secrets for AWS credentials

---

## 🎤 Interview Summary

> Implemented a modular Terraform-based static website hosting solution using S3 and CloudFront with CI/CD automation via GitHub Actions.
