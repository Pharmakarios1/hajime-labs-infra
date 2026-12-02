# hajime-labs-infra
Automated AWS Infrastructure Provisioning with Terraform and GitHub Actions: the Hajime-labs-infra

The goal was to build a structured, secure and scalable AWS network architecture while making infrastructure deployment repeatable through CI/CD 

 Networking is an important skill for a cloud and platform engineer and that i showed on a  3 tier app design.

![AWS Infrastructure Architecture](screenshots/infra-design.png)


**Infrastructure deployed**

- Custom AWS VPC (`10.0.0.0/16`)
- Six subnets across two Availability Zones:
  - 2 public subnets
  - 2 private web subnets
  - 2 private database subnets
- Internet Gateway for public connectivity
- Two NAT Gateways for private web-tier outbound connectivity
- Separate route tables for public, web and database networks
- Security Groups controlling communication between application tiers
- EC2 instances deployed in private subnets
- Application Load Balancer distributing traffic to the web instances
- AWS Systems Manager integration for instance management without relying on SSH.

**Automation and DevOps practices**

I also implemented:

- Terraform for Infrastructure as Code.
- Amazon S3 remote backend for centralized Terraform state management.
- GitHub Actions for automated formatting, validation, planning and deployment.
- AWS IAM OIDC federation for secure, short-lived authentication without storing permanent AWS access keys in GitHub.
- GitHub Environment protection to require approval before production deployment.

![AWS Infrastructure Architecture](screenshots/vpc.png)

**💡 What this project reinforced**

This exercise strengthened my understanding of AWS networking, subnet isolation, routing, load balancing, IAM, remote state management and CI/CD automation.

More importantly, it demonstrated how infrastructure can move from local Terraform configuration to an automated, controlled AWS deployment pipeline.

I'm learning, building, troubleshooting and improving through practical implementation.

