#!/usr/bin/env bash
set -euo pipefail

REGION="${AWS_REGION:-ap-south-1}"
BLUE_ENV="${BLUE_ENV:-web-app-blue}"
GREEN_ENV="${GREEN_ENV:-web-app-green}"

echo "Checking health of green environment: $GREEN_ENV in $REGION..."
aws elasticbeanstalk describe-environments \
  --region "$REGION" \
  --environment-names "$GREEN_ENV" \
  --query "Environments[0].{Name:EnvironmentName,Health:Health,Status:Status,CNAME:CNAME}"

echo "Swapping environment CNAMEs so $GREEN_ENV receives production traffic..."
aws elasticbeanstalk swap-environment-cnames \
  --region "$REGION" \
  --source-environment-name "$BLUE_ENV" \
  --destination-environment-name "$GREEN_ENV"
