#!/bin/bash
set -e

# Always run from project root
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Project root: $ROOT_DIR"

aws cloudformation deploy \
  --stack-name s3-stack \
  --template-file "$ROOT_DIR/cloudformation/s3.yaml"

aws cloudformation deploy \
  --stack-name ec2-stack \
  --template-file "$ROOT_DIR/cloudformation/ec2.yaml" \
  --parameter-overrides KeyName=cli-key


