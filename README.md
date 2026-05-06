
 MuchTodo - Containerized Golang Backend
A modernized DevOps deployment of the MuchTodo Golang API using Docker for local development and Kubernetes (Kind) for container orchestration.
📦 Prerequisites
Tool
Version/Requirement
Docker Desktop
20.10+
Docker Compose
v2.x
Kind
v0.20+
kubectl
1.28+
Git Bash (Windows)
Recommended for .sh scripts
Go (optional)
1.21+ (for local testing)
Phase 1: Local Docker Setup
# Build the backend image
docker build -t muchtodo-backend:latest .

# Start services (MongoDB + Backend)
docker compose up -d
bash
docker compose ps
curl http://localhost:8080/health
# Expected: {"status":"healthy"}

Cleanup
docker compose down -v
bash
1
️ Phase 2: Kubernetes Deployment (Kind)
1. Create Kind Cluster
bash
1
2. Install Ingress Controller
bash
12345
3. Load Docker Image into Kind
bash
1
4. Deploy Application
bash
12
5. Verify Deployment
bash
12
6. Access the API
Option A: Port-Forward (Recommended for local testing)
bash
12
Option B: Via Ingress
bash
12
Cleanup
bash
12
Project Structure
container-assessment/
── Dockerfile                 # Multi-stage, non-root Go build
├── docker-compose.yml         # Local dev environment (API + MongoDB)
├── .dockerignore              # Excludes build context clutter
├── main.go                    # Golang backend source
├── go.mod / go.sum            # Go dependencies
├── README.md                  # This file
├── kubernetes/                # K8s manifests
│   ├── namespace.yaml
│   ├── ingress.yaml
│   ├── mongodb/
│   │   ├── mongodb-secret.yaml
│   │   ├── mongodb-configmap.yaml
│   │   ├── mongodb-pvc.yaml
│   │   ├── mongodb-deployment.yaml
│   │   ── mongodb-service.yaml
│   └── backend/
│       ├── backend-secret.yaml
│       ├── backend-configmap.yaml
│       ├── backend-deployment.yaml
│       └── backend-service.yaml
── scripts/                   # Automation scripts
│   ├── docker-build.sh
│   ├── docker-run.sh
│   ├── k8s-deploy.sh
│   ── k8s-cleanup.sh
└── evidence/                  # Deployment screenshots
