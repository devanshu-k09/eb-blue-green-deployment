#!/usr/bin/env bash
set -euo pipefail

REGION="${AWS_REGION:-ap-south-1}"
BLUE_ENV="${BLUE_ENV:-web-app-blue}"
GREEN_ENV="${GREEN_ENV:-web-app-green}"

echo "Rolling back traffic by swapping CNAME back to $BLUE_ENV..."
aws elasticbeanstalk swap-environment-cnames \
  --region "$REGION" \
  --source-environment-name "$GREEN_ENV" \
  --destination-environment-name "$BLUE_ENV"
