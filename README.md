# AWS CI/CD Pipeline

## Architecture
- **CodePipeline**: Orchestrates the entire CI/CD workflow
- **CodeBuild**: Builds and pushes Docker images to ECR
- **CodeDeploy**: Deploys applications to EC2 instances

## Setup

### 1. Prerequisites
```bash
# Create ECR repository
aws ecr create-repository --repository-name flask-app

# Create GitHub personal access token with repo permissions
```

### 2. Deploy Pipeline
```bash
# Set GitHub token
export TF_VAR_github_token="your-github-token"

# Deploy infrastructure
terraform init
terraform plan
terraform apply
```

### 3. Configure Repository
- Add buildspec.yml and appspec.yml to your GitHub repository
- Include scripts/ directory with deployment scripts
- Tag EC2 instances with Name=flask-app-instance

## Pipeline Flow
1. **Source**: GitHub webhook triggers pipeline on code push
2. **Build**: CodeBuild creates Docker image and pushes to ECR
3. **Deploy**: CodeDeploy pulls image and deploys to EC2 instances

## Files
- `buildspec.yml`: CodeBuild configuration
- `appspec.yml`: CodeDeploy configuration  
- `scripts/`: Deployment lifecycle scripts
- `pipeline.tf`: Complete infrastructure as code

## Monitoring
- View pipeline status in AWS CodePipeline console
- Check build logs in CodeBuild console
- Monitor deployments in CodeDeploy console