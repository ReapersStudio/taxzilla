# Deploy script: build Docker image and push to AWS ECR
# Usage: .\deploy.ps1 [-Tag "my-tag"]  (defaults to git short SHA)

param(
    [string]$Tag = ""
)

$AWS_ACCOUNT_ID = "533266968927"
$AWS_REGION     = "ap-south-1"
$ECR_REPO       = "taxzilla-backend"
$ECR_URI        = "$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/$ECR_REPO"

# Default tag = git short SHA
if (-not $Tag) {
    $Tag = (git rev-parse --short HEAD).Trim()
}

Write-Host "==> ECR target : $ECR_URI"
Write-Host "==> Image tag  : $Tag"

# 1. Authenticate Docker to ECR
Write-Host "`n[1/4] Authenticating with ECR..."
aws ecr get-login-password --region $AWS_REGION |
    docker login --username AWS --password-stdin "$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com"
if ($LASTEXITCODE -ne 0) { Write-Error "ECR login failed"; exit 1 }

# 2. Build the image (linux/amd64 for ECS Fargate/EC2)
Write-Host "`n[2/4] Building Docker image..."
docker build --platform linux/amd64 -t "${ECR_REPO}:${Tag}" .
if ($LASTEXITCODE -ne 0) { Write-Error "Docker build failed"; exit 1 }

# 3. Tag for ECR (versioned + latest)
Write-Host "`n[3/4] Tagging image..."
docker tag "${ECR_REPO}:${Tag}" "${ECR_URI}:${Tag}"
docker tag "${ECR_REPO}:${Tag}" "${ECR_URI}:latest"

# 4. Push both tags
Write-Host "`n[4/4] Pushing to ECR..."
docker push "${ECR_URI}:${Tag}"
if ($LASTEXITCODE -ne 0) { Write-Error "Push failed for tag $Tag"; exit 1 }
docker push "${ECR_URI}:latest"
if ($LASTEXITCODE -ne 0) { Write-Error "Push failed for tag latest"; exit 1 }

Write-Host "`nDone! Pushed:"
Write-Host "  ${ECR_URI}:${Tag}"
Write-Host "  ${ECR_URI}:latest"
