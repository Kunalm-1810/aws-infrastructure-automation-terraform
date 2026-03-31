# AWS Infrastructure Automation with Terraform

Automated AWS infrastructure using Terraform modules — VPC, ECS (EC2 launch type), ALB, and RDS PostgreSQL deployed in `ap-south-1`.

---

## Architecture

```
Internet
   │
   ▼
[ALB] ── public subnets (ap-south-1a, ap-south-1b)
   │
   ▼
[ECS Cluster] ── private subnets (EC2 + ASG)
   │
   ▼
[RDS PostgreSQL] ── private subnets
```

| Layer | Service | Details |
|-------|---------|---------|
| Network | VPC | 10.0.0.0/16, 2 public + 2 private subnets, NAT Gateway |
| Load Balancer | ALB | HTTP:80, forwards to ECS target group |
| Compute | ECS on EC2 | t3.medium, ASG (min:1, desired:2, max:3), nginx container |
| Database | RDS PostgreSQL | db.t3.micro, 20GB, encrypted, private subnets |

---

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.0
- AWS CLI configured with appropriate permissions
- AWS account with access to `ap-south-1`

---

## Usage

**1. Clone and initialize**
```bash
git clone <repo-url>
cd Aws-infra-automation-terraform
terraform init
```

**2. Create `terraform.tfvars`**
```hcl
db_username = "admin"
db_password = "your-secure-password"
```

**3. Deploy**
```bash
terraform plan
terraform apply
```

**4. Get ALB DNS**
```bash
terraform output alb_dns
```

**5. Destroy**
```bash
terraform destroy
```

---

## Module Structure

```
.
├── main.tf               # Root module — wires all modules together
├── variable.tf           # Input variables (region, db credentials)
├── output.tf             # ALB DNS output
└── modules/
    ├── vpc/              # VPC, subnets, IGW, NAT, route tables
    ├── alb/              # ALB, target group, HTTP listener, security group
    ├── ecs/              # ECS cluster, task definition, service, ASG, IAM
    └── rds/              # RDS PostgreSQL, subnet group, security group
```

---

## Inputs

| Variable | Description | Default |
|----------|-------------|---------|
| `region` | AWS region | `ap-south-1` |
| `db_username` | RDS master username | — |
| `db_password` | RDS master password (sensitive) | — |

## Outputs

| Output | Description |
|--------|-------------|
| `alb_dns` | DNS name of the Application Load Balancer |

---

## Security Notes

- ECS instances only accept traffic from the ALB security group
- RDS is restricted to VPC CIDR (`10.0.0.0/16`) on port 5432
- RDS storage is encrypted at rest
- `terraform.tfvars` is gitignored — never commit credentials
