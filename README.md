# Semgrep Terraform IaC Demo

Demo repository showing how to apply **Semgrep** (SAST) to **Terraform** Infrastructure-as-Code (IaC) projects.

Includes:
- `main-vulnerable.tf` — example Terraform config with insecure patterns (public S3 bucket, open security group).
- `main-secure.tf` — corrected secure version.
- `semgrep-rules/` — custom Semgrep rule(s) to detect insecure Terraform patterns.
- `.github/workflows/semgrep.yml` — GitHub Actions workflow that runs Semgrep on push and PR.
- `docs/` — screenshots, explanation and demo run commands.

## Quick start
1. Clone repo:
   ```bash
   git clone https://github.com/YOUR-USER/semgrep-terraform-iac-demo.git
   cd semgrep-terraform-iac-demo
