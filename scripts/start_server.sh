#!/bin/bash
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin $AWS_ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com
docker pull $AWS_ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com/flask-app:latest
docker run -d --name flask-app -p 80:5000 $AWS_ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com/flask-app:latest