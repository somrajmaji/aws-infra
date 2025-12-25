#!/bin/bash

set -e

echo "Deleting EC2 Stack..."
aws cloudformation delete-stack --stack-name my-ec2-stack
echo "EC2 Stack Deleted Successfully."

echo "Deleting S3 Stack..."
aws cloudformation delete-stack --stack-name my-s3-stack
echo "S3 Stack Deleted Successfully."

