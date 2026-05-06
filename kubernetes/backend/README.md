
 MuchTodo - Containerized Golang Backend
A modernized DevOps deployment of the MuchTodo Golang API using Docker for local development and Kubernetes (Kind) for container orchestration.
 Prerequisites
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
Build & Run with Docker Compose
bash
12345
Verify
bash
123
Cleanup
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
