# Kube Lab App

A simple Node.js application for learning Kubernetes deployment.

## Features

- Simple HTTP server running on port 8080
- Dockerized application
- Kubernetes deployment with 2 replicas
- NodePort service for external access
- GitHub Actions CI pipeline

## Local Development

```bash
npm install
npm start
```

Visit http://localhost:8080

## Docker

Build and run:
```bash
docker build -t kube-lab-app:v1 .
docker run -p 8080:8080 kube-lab-app:v1
```

## Kubernetes Deployment

Apply manifests:
```bash
kubectl apply -f k8s/
```

Access the service:
- Docker Desktop Kubernetes: http://localhost:30080
- Minikube: `minikube service kube-lab-service`

Check status:
```bash
kubectl get pods
kubectl get svc
```
