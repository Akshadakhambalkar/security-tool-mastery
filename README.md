# Security Tool Mastery Project

## Project Overview
This project demonstrates practical cloud and container security assessment using Trivy, Checkov, and Docker.

## Tools Used
- Trivy – Container image vulnerability scanning
- Checkov – Terraform infrastructure security scanning
- Docker – Container inspection and log analysis
- Linux – Command-line security assessment

## Project Structure
- trivy-scan/ – Trivy scan report
- checkov-scan/ – Terraform configuration and Checkov reports
- reports/ – Consolidated security findings

## Security Assessment Results

### Checkov
- Total checks: 16
- Passed: 5
- Failed: 11

The failed checks identify configuration improvements for S3 security, including public access blocking, versioning, encryption, logging, lifecycle policies, and replication.

### Trivy
A JSON vulnerability scan report was generated for the local Docker image `auto-dealer-cicd-app:latest`.

### Docker
The running application container was inspected.
- Container status: Running
- Privileged mode: Disabled
- Read-only root filesystem: Disabled
- No matching error or warning keywords were found in the inspected logs.

## Important Note
The Terraform configuration was scanned locally only. No AWS resources were deployed. The intentionally insecure test configuration must not be applied to a live AWS account.

## Learning Outcomes
- Container image vulnerability scanning
- Infrastructure-as-Code security assessment
- Docker container inspection
- Security findings documentation
- Basic cloud security hardening recommendations
