#  Static Website Hosting with S3 + CloudFront (Terraform)

##  Project Overview
This project provisions a secure, serverless static website architecture on AWS using Terraform.  
The website is hosted in a private Amazon S3 bucket and delivered globally through Amazon CloudFront with HTTPS support and Origin Access Control (OAC).

The goal of this project is to demonstrate real-world cloud engineering practices including:
- Infrastructure as Code (Terraform)
- Secure origin architecture (private S3)
- Global content delivery (CloudFront CDN)
- Least privilege access design
- Scalable serverless hosting

---

##  Architecture
Users (Internet)
│
▼
CloudFront Distribution (HTTPS, CDN, Caching)
│
▼
Origin Access Control (OAC)
│
▼
Private S3 Bucket (Static Website Files)

### Key Design Decisions
- S3 bucket is **private** (not publicly accessible)
- CloudFront is the **only entry point**
- OAC (Origin Access Control) used instead of legacy OAI
- HTTPS enforced via CloudFront
- Fully serverless (no EC2, no load balancers)

---

##  Technologies Used
- **Terraform** (Infrastructure as Code)
- **AWS S3** (Static file storage)
- **AWS CloudFront** (Global CDN + HTTPS)
- **AWS IAM** (Security & permissions)

---

##  Project Structure
static-s3-website/
│
├── providers.tf # AWS provider configuration
├── variables.tf # Input variables
├── s3.tf # S3 buckets + website objects
├── cloudfront.tf # CloudFront distribution + OAC
├── outputs.tf # Terraform outputs
├── random.tf # Unique naming resources
│
└── website/
├── index.html
├── index2.html
└── error.html

---

## Security Features
- Private S3 bucket (no public access)
- Origin Access Control (OAC) for secure CloudFront access
- HTTPS enforced via CloudFront
- Direct S3 URL returns **Access Denied**
- Principle of Least Privilege bucket policy

---

## How It Works
1. Static website files are uploaded to a private S3 bucket
2. CloudFront distribution is configured with S3 as the origin
3. OAC signs requests from CloudFront to S3
4. Users access the site via CloudFront (HTTPS + caching)
5. CloudFront caches content at edge locations for low latency

---

##  Deployment Instructions

### 1 Initialize Terraform
```bash
terraform init
2 Validate Configuration
terraform validate

3 Preview Infrastructure Plan
terraform plan

4 Deploy Infrastructure
terraform apply
Type yes when prompted.

Testing the Website
After deployment, Terraform will output:
- CloudFront Distribution Domain Name
Example:
https://dxxxxx.cloudfront.net

Validation Steps:
- Visit the CloudFront URL
- Confirm index.html loads
- Try direct S3 URL (should show AccessDenied)
- Verify HTTPS is working

Key Cloud Engineering Concepts Demonstrated
- Infrastructure as Code (IaC)
- CDN Caching Strategies
- Secure Origin Architecture
- Serverless Web Hosting
- Global Edge Networking
- Terraform State & Provider Management
- AWS Best Practices (OAC over OAI)

Cost Optimization
- S3: Pay only for storage used
- CloudFront: Caching reduces origin requests
- No compute costs (fully serverless)
- No autoscaling or patching required

Estimated cost for low traffic:
~$1–3/month

Future Improvements
- AWS WAF integration for security
- Custom domain with Route 53 + ACM
- Monitoring with CloudWatch dashboards
