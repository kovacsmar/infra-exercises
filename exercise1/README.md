# Exercise 1

## Requirements

Create a terraform module that does the following:

- [x] Deploys a VPC with internet access
  - [x] 4 subnets across 2 AZs
    - [x] 2 Public subnets, designed to host a load balancer or reverse proxy
      - [x] Can communicate directly with the internet
    - [x] 2 private designed to host application servers
      - [x] internet access for outbound connections.
  - [x] Ensure that calls to the S3 API from within the VPC does not leave the AWS backbone network for security and cost reduction.
  - [x] Create an example where you use the module.

No need to actually deploy this, code is enough! Some resources required here are not included within the free tier, do not spend money! The main goal is that the terraform plan runs successfully.

## Structure

```text
├── example/
│   └── main.tf
├── modules/
│   └── vpc/
│       ├── data.tf
│       ├── endpoints.tf
│       ├── internet_gateway.tf
│       ├── nat_gateway.tf
│       ├── outputs.tf
│       ├── routes.tf
│       ├── subnets.tf
│       ├── tags.tf
│       ├── variables.tf
│       └── vpc.tf
└── README.md
```

## Usage

There is an example local use case in the `example/main.tf` file, using the default values of the module.

```hcl
module "exercise_1" {
  source   = "../modules/vpc"
  vpc_cidr = "10.0.0.0/22"  # default
  region   = "eu-central-1" # default
  env      = "example"      # default
}

output "vpc_id" {
  value = module.exercise_1.vpc_id
}

output "public_subnet_ids" {
  value = module.exercise_1.public_subet_ids
}

output "private_subnet_ids" {
  value = module.exercise_1.private_subnet_ids
}
```

You can also use remotely (and omitting the default values):

```hcl
module "vpc" {
  source   = "github.com/kovacsmar/infra-exercises//exercise1/modules/vpc"
}
```

## Notes

### Subnets

I have decided to go with `/24` subnets, as it is conventional and easy to understand at a glance.

This also meant that the VPC CIDR block have to be able to hold 4 `/24` subnets, so the minimum is `/22` block.

The subnets are automatically divided from the VPC CIDR, calculating the first 4 `/24` subnets:

```hcl
bits        = 24 - tonumber(split("/", var.vpc_cidr)[1])
subnet_list = cidrsubnets(var.vpc_cidr, [for i in range(4) : local.bits]...)
```

This approach is not without drawbacks. The subnets are fixed in size so it can be too many or too few IPs.
If the VPC is bigger than `/22` (eg. `/16`) then the subnets still take the `/22` slice and the rest of the IP ranges are unused.

Ultimately this takes out some control from the user for the added simplicity.

### NAT Gateway

I have went with a single NAT Gateway only deployed to the first public subnet.
This choice comes from the cost consideration with the scope of this code in mind.
For production use I would go with each public subnets holding a NAT Gateway routed to the corresponding subnet AZ.

### Security

This module does not contain any security hardening as it is out of scope for this code.
For production use consider `Network ACLs` for subnet traffic control.
