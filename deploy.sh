#!/bin/bash

echo "Stopping old container..."
docker stop devops-site

echo "Removing old container..."
docker rm devops-site

echo "Building new Docker image..."
docker build -t devops-site .

echo "Running new container..."
docker run -d -p 80:80 --name devops-site devops-site

echo "Deployment Successful 🚀"
