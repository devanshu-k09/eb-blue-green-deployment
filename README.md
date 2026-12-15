# AWS Elastic Beanstalk Blue/Green Deployment for a Web Application

## Overview
This repository provides a Python Flask web application configured for **AWS Elastic Beanstalk** with support for **blue/green deployments**, CNAME traffic swapping, health verification, log monitoring, and rollback.

## Implementation Steps
1. **Create Blue & Green Application Versions:** Package separate application bundles (for example `v1-blue` with `APP_COLOR=blue` and `v2-green` with `APP_COLOR=green`) and upload them as Elastic Beanstalk application versions.
2. **Configure Environments for Traffic Swapping:** Provision two Elastic Beanstalk environments (`web-app-blue` and `web-app-green`) in the same application with `/health` health checks enabled.
3. **Deploy Blue & Verify Health:** Deploy the `blue` version first and confirm `Health` is `Green` and `/health` returns HTTP `200`.
4. **Swap CNAME to Green:** Deploy `green`, verify its health and logs, then swap CNAMEs (`scripts/swap_to_green.sh` or Elastic Beanstalk console **Swap environment URLs**).
5. **Monitor Logs & Roll Back:** Inspect Elastic Beanstalk environment logs/events; if errors occur, run `scripts/rollback_to_blue.sh` or swap CNAMEs back to `blue`.

## Key CLI Commands
```bash
aws elasticbeanstalk create-application --application-name web-app-bg
aws elasticbeanstalk swap-environment-cnames \
  --source-environment-name web-app-blue \
  --destination-environment-name web-app-green
