# AWS Infrastructure Automation Using Terraform and GitHub Actions

## Project Overview

**Project-03** focuses on automating AWS infrastructure deployment using **Terraform** and **GitHub Actions**.

The project uses Infrastructure as Code (IaC) to provision AWS resources and implements a CI/CD pipeline to automate Terraform formatting, initialization, validation, planning, and deployment with a manual approval step.

The EC2 instance is automatically configured with Nginx to host a custom landing page accessible through an Elastic IP.

## Technologies Used

- **Infrastructure as Code:** Terraform
- **Cloud Platform:** Amazon Web Services (AWS)
- **Automation:** GitHub Actions
- **Version Control:** Git and GitHub
- **Web Server:** Nginx
- **Remote State:** Amazon S3
- **Authentication:** AWS IAM and GitHub OIDC

## Architecture Overview

The project follows this deployment workflow:

```text
GitHub Repository
       |
       v
GitHub Actions Workflow
       |
       v
Terraform Format
       |
       v
Terraform Init
       |
       v
Terraform Validate
       |
       v
Terraform Plan
       |
       v
Upload Plan Artifact
       |
       v
Manual Approval
       |
       v
Terraform Apply
       |
       v
AWS Infrastructure
       |
       v
Terraform Outputs
       |
       v
Infrastructure Validation
```

## AWS Infrastructure Created

The following AWS resources are provisioned using Terraform:

| Resource | Description |
|---|---|
| VPC | Creates an isolated virtual network |
| Public Subnets | Creates two public subnets |
| Internet Gateway | Provides internet connectivity |
| Route Table | Routes public internet traffic |
| Security Group | Controls EC2 network access |
| EC2 Instance | Hosts the web application |
| Elastic IP | Provides a static public IP |
| S3 Bucket | Stores project assets |
| IAM Role | Provides permissions to EC2 |
| Instance Profile | Attaches the IAM role to EC2 |

## Terraform Modules

The project uses reusable Terraform modules to organize infrastructure configuration.

```text
terraform-aws-automation/
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── modules/
│   ├── networking/
│   └── compute/
│
├── backend.tf
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── s3.tf
├── terraform.tfvars
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

### Networking Module

Responsible for creating:
- VPC
- Two public subnets
- Internet Gateway
- Public route table
- Route table associations

### Compute Module

Responsible for creating:
- EC2 instance
- Security Group
- IAM Role
- IAM Instance Profile
- Elastic IP
- EC2 User Data configuration

## Terraform Variables and Outputs

Terraform variables allow infrastructure configuration without modifying the main resource definitions.

The project uses the following variables:

| Variable | Default Value |
|---|---|
| AWS Region | ap-south-1 |
| Project | p03 |
| Environment | dev |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnets | 10.0.1.0/24, 10.0.2.0/24 |
| Instance Type | t3.micro |
| AMI ID | Latest Amazon Linux 2023 when not specified |

Important Terraform outputs include:

- VPC ID
- EC2 Instance ID
- Elastic IP
- Application URL
- S3 Bucket Name

## Remote State Management

Terraform uses Amazon S3 for remote state management.

The backend configuration includes:

- S3 remote state storage
- State encryption
- Terraform state locking using `use_lockfile`
- A dedicated state file key

Remote state prevents the Terraform state from being stored only on the local machine.

**Note:** The configured backend S3 bucket must already exist before running `terraform init`.

## S3 Bucket Configuration

The project creates an S3 bucket with:

- Versioning enabled
- Server-side encryption using AES256
- Public access blocked
- Public ACLs and public bucket policies restricted

These configurations help protect stored project assets.

## AWS Security

The project follows basic AWS security practices:

- IAM Role and Instance Profile for EC2
- Least-privilege access to the project S3 bucket
- No hardcoded AWS credentials
- GitHub Actions authentication using OIDC
- Security Group access restricted to required application traffic
- EC2 metadata service requires IMDSv2
- EC2 root volume encryption enabled
- Terraform state stored remotely

The EC2 Security Group allows HTTP traffic on port 80 for public web access. Administrative access can use AWS Systems Manager Session Manager.

## EC2 Web Server Deployment

Terraform User Data automatically configures the EC2 instance during its initial launch.

The configuration performs the following tasks:

1. Installs Nginx.
2. Creates a custom HTML landing page.
3. Starts the Nginx service.
4. Enables Nginx to start automatically after reboot.

The deployed application is accessible through the EC2 Elastic IP.

## GitHub Actions CI/CD Pipeline

The GitHub Actions workflow is located at:

`.github/workflows/terraform.yml`

The pipeline contains the following stages:

1. Checkout repository
2. Setup Terraform
3. Configure AWS credentials using OIDC
4. Terraform Format
5. Terraform Init
6. Terraform Validate
7. Terraform Plan
8. Upload Terraform Plan as an Artifact
9. Manual Approval
10. Terraform Apply
11. Terraform Outputs
12. Infrastructure Validation

### Manual Approval

The Apply job uses the GitHub Actions `production` environment.

The deployment pauses until an authorized reviewer approves the infrastructure changes.

This prevents automatic application of Terraform changes without review.

### Plan Artifact

The Terraform plan is uploaded using GitHub Actions artifact storage.

The artifact contains:
- `tfplan`
- `plan.txt`

The artifact is retained for seven days and downloaded by the Apply job before deployment.

## GitHub Actions Configuration

The workflow uses GitHub OIDC authentication to assume an AWS IAM role.

Configure the following repository secret:

| Secret | Description |
|---|---|
| AWS_ROLE_ARN | ARN of the IAM role assumed by GitHub Actions |

The AWS IAM role must have the required trust relationship and permissions.

Also configure the `production` GitHub environment with the required reviewers.

No static AWS access keys are required in the workflow.

## How to Run the Project

### Prerequisites

- AWS account
- GitHub account
- Terraform 1.10 or later
- AWS IAM role configured for GitHub OIDC
- Existing S3 backend bucket
- Git installed

### Step 1: Clone the Repository

```bash
git clone https://github.com/mals77703/terraform-aws-automation.git
```

```bash
cd terraform-aws-automation
```

### Step 2: Initialize Terraform

```bash
terraform init
```

### Step 3: Format Terraform Files

```bash
terraform fmt -check -recursive
```

### Step 4: Validate Configuration

```bash
terraform validate
```

### Step 5: Generate Terraform Plan

```bash
terraform plan -out=tfplan
```

### Step 6: Deploy Through GitHub Actions

Push changes to the `main` branch to trigger the workflow, or start it manually using the GitHub Actions workflow dispatch option.

The workflow generates a Terraform plan and uploads it as an artifact.

The Apply job waits for manual approval before provisioning the infrastructure.

### Step 7: View Terraform Outputs

After a successful deployment, retrieve the outputs using:

```bash
terraform output
```

To retrieve the application URL:

```bash
terraform output -raw application_url
```

## Infrastructure Validation

The GitHub Actions workflow validates the deployment by checking:

- HTTP response from the application URL
- EC2 instance state
- S3 bucket versioning
- S3 public access block configuration
- Terraform outputs

The application is expected to return an HTTP 200 response.

## Expected Result

After successful deployment:

- AWS infrastructure is provisioned using Terraform.
- GitHub Actions automates the Terraform deployment lifecycle.
- Infrastructure changes require manual approval before applying.
- Terraform state is stored remotely in Amazon S3.
- EC2 automatically runs an Nginx web server.
- The custom landing page is accessible through the Elastic IP.
- Terraform outputs provide important deployment information.

## GitHub Repository

Repository: https://github.com/mals77703/terraform-aws-automation

## Conclusion

This project demonstrates Infrastructure as Code using Terraform and automated infrastructure deployment through GitHub Actions.

It integrates AWS resource provisioning, reusable Terraform modules, remote state management, IAM security, OIDC authentication, deployment approval, and infrastructure validation into a single automated workflow.
