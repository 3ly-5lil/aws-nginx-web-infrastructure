# AWS Highly Available NGINX Web Infrastructure

This project demonstrates the provisioning of a secure, foundational web hosting environment on Amazon Web Services (AWS) using Terraform. It automates the deployment of a custom Virtual Private Cloud (VPC) network and launches an EC2 instance pre-configured as an NGINX web server.

## 🏗️ Architecture Overview

The Terraform configurations in this repository deploy the following resources:

* **Networking (`vpc.tf`):**
  * A custom VPC (`10.0.0.0/16`) to isolate the infrastructure.
  * A Public Subnet (`10.0.0.0/24`) with automatic public IP assignment.
  * An Internet Gateway (IGW) to allow internet access to the VPC.
  * A Route Table associated with the public subnet, routing external traffic (`0.0.0.0/0`) through the IGW.
* **Security (`sg.tf`):**
  * A Security Group restricting inbound traffic to HTTP (port 80), HTTPS (port 443), and SSH (port 22) from the internet (`0.0.0.0/0`), while allowing all outbound traffic.
* **Compute (`ec2.tf`):**
  * An Amazon EC2 `t2.micro` instance running Ubuntu.
  * Bootstrapped via `user_data` to automatically install, start, and enable the NGINX web server upon launch.
* **State Management (`providers.tf`):**
  * Configured to use an S3 remote backend (`terraform-proj-backend-bucket`) for secure, centralized state management.

## 🚀 Prerequisites

Before you begin, ensure you have the following installed and configured:

* [Terraform](https://developer.hashicorp.com/terraform/downloads) (v1.14.8 or compatible)
* [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) configured with valid credentials (`aws configure`)
* An existing AWS S3 bucket named `terraform-proj-backend-bucket` in `us-east-1` (or update `providers.tf` to match your state bucket, or remove the backend block to use local state).

## 🛠️ Usage & Deployment

1. **Initialize Terraform:**
    Downloads the required AWS provider and initializes the backend.

    ```bash
    terraform init
    ```

2. **Review the Execution Plan:**
    See exactly what resources Terraform will create before making any changes.

    ```bash
    terraform plan
    ```

3. **Apply the Infrastructure:**
    Deploy the infrastructure to AWS. You will be prompted to type `yes` to confirm.

    ```bash
    terraform apply
    ```

4. **Access the Web Server:**
    Once the deployment is complete, Terraform will output the public IP address of the EC2 instance.

    ```bash
    Outputs:
    web_server_public_ip = "X.X.X.X"
    ```

    Open a web browser and navigate to `http://X.X.X.X` to view the default NGINX welcome page.

## 🧹 Clean Up

To prevent ongoing AWS charges, ensure you destroy the infrastructure when you are finished testing:

```bash
terraform destroy
```
