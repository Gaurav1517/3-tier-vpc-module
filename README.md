# **“Production-Grade 3-Tier AWS VPC Infrastructure using Terraform Modules”**

##  Project Description

I have design and deploy a **secure, scalable, and modular AWS network architecture** using **Terraform**. The project simulates a **production-level environment** for a **3-tier application** — **web tier**, **application tier**, and **database tier** — each isolated within its own subnet structure for security and scalability.

I have use **Terraform modules** to maintain reusability and structure, following **best DevOps/IaC practices**.

---

##  Project Objectives

1. **Design and implement** a VPC architecture that supports a 3-tier production environment.
2. **Use Terraform modules** to create and manage:

   * VPC
   * Subnets (public & private)
   * Internet Gateway (IGW)
   * NAT Gateway
   * Route Tables
   * Security Groups
   * Network ACLs (optional advanced task)
3. Ensure **network isolation**, **scalability**, and **high availability** across **multiple Availability Zones**.

---

##  Project Architecture Overview

### 1. VPC Configuration

| Component | Description        | Example Value                            |
| --------- | ------------------ | ---------------------------------------- |
| VPC CIDR  | Main network block | `10.0.0.0/16`                            |
| Region    | AWS region         | `us-east-1`                              |
| AZs       | Availability Zones | `us-east-1a`, `us-east-1b`, `us-east-1c` |

---

### 2. Subnets Layout

| Tier     | Type    | CIDR Range                   | AZ Distribution |
| -------- | ------- | ---------------------------- | --------------- |
| Web Tier | Public  | `10.0.1.0/24`, `10.0.2.0/24` | AZ-A, AZ-B      |
| App Tier | Private | `10.0.3.0/24`, `10.0.4.0/24` | AZ-A, AZ-B      |
| DB Tier  | Private | `10.0.5.0/24`, `10.0.6.0/24` | AZ-A, AZ-B      |

---

### 3. Networking Components

* **Internet Gateway (IGW)** — Enables internet access for public subnets.
* **NAT Gateway** — Allows private subnets (App/DB) to access the internet securely (e.g., for patching).
* **Elastic IP** — Assigned to NAT Gateway.
* **Route Tables** —

  * Public Route Table → routes `0.0.0.0/0` to IGW.
  * Private Route Table → routes `0.0.0.0/0` to NAT Gateway.
* **Security Groups** —

  * Web Tier: Allow HTTP/HTTPS inbound.
  * App Tier: Allow inbound only from Web Tier.
  * DB Tier: Allow inbound only from App Tier.

---

### 4. Terraform Project Structure

```
terraform-vpc-project/
3-TIER-VPC
│   main.tf
│   output.tf
│   provider.tf
│   README.md
│   variables.tf
│
└───modules
    ├───nacls
    │       main.tf
    │       output.tf
    │       variables.tf
    │
    ├───security-groups
    │       main.tf
    │       output.tf
    │       variables.tf
    │
    └───vpc
            data.tf
            main.tf
            output.tf
            variables.tf

```

---

##  Terraform Modules (Each Module Does the Following)

* **`vpc` module:** Creates the VPC and default tags.
* **`subnet` module:** Creates subnets across AZs with proper tags.
* **`igw` module:** Creates Internet Gateway and attaches to VPC.
* **`nat` module:** Creates NAT Gateway with EIP.
* **`route-table` module:** Configures route tables for public/private subnets and associations.

---

##  Security Considerations

* No direct SSH access to private subnets — use a **bastion host** (optional advanced step).
* DB tier has no internet access.
* Use Terraform **remote backend** (e.g., S3 + DynamoDB) for **state management** in production.

---

##  Bonus (Advanced Enhancements)

* Add **VPC Flow Logs** for monitoring.
* Add **Network ACLs** for subnet-level security.
* Integrate with **Terraform Cloud** or **GitHub Actions** for CI/CD.

---

