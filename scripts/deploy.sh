#!/bin/bash

set -e

# Configuration
AWS_ACCOUNT_ID="${AWS_ACCOUNT_ID:-your-account-id}"
AWS_REGION="${AWS_REGION:-us-east-1}"
VERSION="${VERSION:-1.0.0}"

echo "Step 1: Build production images..."
docker-compose -f docker-compose.prod.yml build

echo "Step 2: Authenticate with ECR..."
aws ecr get-login-password --region $AWS_REGION | \
  docker login --username AWS --password-stdin $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com

echo "Step 3: Tag images..."
docker tag osint-frontend:latest $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/osint-frontend:$VERSION
docker tag osint-backend:latest $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/osint-backend:$VERSION
docker tag osint-llm:latest $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/osint-llm:$VERSION

echo "Step 4: Push images to ECR..."
docker push $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/osint-frontend:$VERSION
docker push $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/osint-backend:$VERSION
docker push $AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/osint-llm:$VERSION

echo "Step 5: Apply Terraform configuration..."
cd infra/terraform
terraform init
terraform apply -auto-approve

echo "Step 6: Update ECS task definitions..."
aws ecs update-service \
  --cluster osint-cluster \
  --service osint-service \
  --force-new-deployment \
  --region $AWS_REGION

echo "Deployment completed!"

