#!/bin/bash
BUCKET="cercy-resume-site-0123"
DISTRIBUTION_ID="E12AJB4LGY7WQB"

# Upload changed files to S3
aws s3 sync . s3://$BUCKET --exclude ".git/*" --exclude "deploy.sh" --exclude "NOTES.md" --exclude ".gitignore"

# Tell CloudFront to drop its cached copy (MSYS_NO_PATHCONV stops Git Bash from turning "/*" into a Windows path)
MSYS_NO_PATHCONV=1 aws cloudfront create-invalidation --distribution-id $DISTRIBUTION_ID --paths "/*"

echo "Deployed!"