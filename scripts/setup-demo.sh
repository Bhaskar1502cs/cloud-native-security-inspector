#!/bin/bash

echo "Creating namespace..."
kubectl create namespace demo-security

echo "Deploying demo workload..."
kubectl apply -f demo-workloads/nginx-demo.yaml

echo "Applying custom security policy..."
kubectl apply -f policies/demo-scan-policy.yaml

echo "Setup complete! Narrows will start scanning the workload."
