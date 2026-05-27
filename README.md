# Infra Exercises

The reason of this repository is to solve the following three problems.
Each exercise has a corresponding directory with a `README.md` in each that provides insights to the solution.

## Problems

- Reusable VPC Terraform module
- S3 backup bucket with lifecycle and cross-account access
- Local developer sandbox on Minikube

## Structure

```text
.
├── exercise1
│   ├── example
│   │   └── main.tf
│   ├── modules
│   │   └── vpc
│   │       ├── data.tf
│   │       ├── endpoints.tf
│   │       ├── internet_gateway.tf
│   │       ├── nat_gateway.tf
│   │       ├── outputs.tf
│   │       ├── routes.tf
│   │       ├── subnets.tf
│   │       ├── tags.tf
│   │       ├── variables.tf
│   │       └── vpc.tf
│   └── README.md
├── exercise2
│   ├── main.tf
│   ├── modules
│   │   └── s3
│   │       ├── encryption.tf
│   │       ├── lifecycle.tf
│   │       ├── outputs.tf
│   │       ├── ownership.tf
│   │       ├── policy.tf
│   │       ├── public_access.tf
│   │       ├── s3.tf
│   │       ├── tags.tf
│   │       ├── variables.tf
│   │       └── versioning.tf
│   └── README.md
├── exercise3
│   ├── deployment.yaml
│   ├── Dockerfile
│   ├── README.md
│   ├── service.yaml
│   ├── setup.bash
│   └── setup.ps1
└── README.md

9 directories, 31 files
```

## Usage

Each exercise contains a README with further details.
