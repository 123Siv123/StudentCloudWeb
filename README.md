\# 🎓 StudentCloud (Cloud-ready Student Management System)

A cloud-ready version of a classic **Java Servlet + JSP + MySQL** CRUD app, packaged as a **WAR** and designed to run the same way in **dev/stage/prod** using **environment-based configuration**.

## What makes it “Cloud Computing” here?
- **Containerized runtime**: app + MySQL run as services (Docker Compose), similar to a real cloud deployment.
- **12-factor config**: DB + admin credentials come from **environment variables** (no hardcoded secrets).
- **Health endpoint**: `GET /health` returns service status for monitoring.
- **Security hardening**: centralized session auth (`AuthFilter`), delete is **POST + CSRF token**, and JDBC moved out of JSP into DAO/service.

## Features
- **Login**: session-based (roles: Admin/Staff)
- **Dashboard analytics**: total students + department counts
- **Student management**:
  - Add Student
  - View Students (server-side search + pagination)
  - Student details + edit/update + validation
  - Soft delete + audit log

## Tech stack
- **Java 21**
- **Tomcat 9** (`javax.servlet.*`)
- **JSP + Servlets**
- **MySQL 8**
- **Maven** (WAR build)
- **Docker + Docker Compose**

## Architecture

```mermaid
flowchart TD
  Browser[Browser] --> Jsp[JSP_pages]
  Jsp --> Servlets[Servlets_Controller]
  AuthFilter[AuthFilter_session_csrf] --> Servlets
  Servlets --> Service[StudentService]
  Service --> Dao[StudentDao]
  Dao --> DB[(MySQL)]
```

## Run locally (recommended: Docker)

### Prereqs
- Install **Docker Desktop** and ensure the engine is running.

### Start

```bash
docker compose up --build
```

### Open
- App: `http://localhost:8080/login.jsp`
- Health (ready): `http://localhost:8080/health?mode=ready`
- Health (live): `http://localhost:8080/health?mode=live`

Demo login (default):
- Username: `admin`
- Password: `admin`

Optional staff demo user (if seeded in DB):
- Username: `staff`
- Password: `staff`

### Stop

```bash
docker compose down
```

## Run without Docker (Tomcat)
1) Build the WAR:

```bash
mvn -DskipTests package
```

2) Set environment variables (example):
- `DB_HOST=localhost`
- `DB_PORT=3306`
- `DB_NAME=student_cloud_db`
- `DB_USER=...`
- `DB_PASSWORD=...`
- `ADMIN_USERNAME=admin`
- `ADMIN_PASSWORD=admin`

3) Deploy `target/StudentCloudWeb.war` to **Tomcat 9**.

## Database
- Docker auto-initializes schema/data via `db/init.sql`.

## Optional AWS deployment (outline)
If you have an AWS account, internship-friendly options:

### Option A (simplest): EC2 + Docker Compose
- **Goal**: run the same containers you run locally, on a cloud VM.
- **Steps**:
  - Launch an Ubuntu EC2 instance (t3.micro is fine for demo)
  - Open inbound ports **22** (SSH) and **8080** (HTTP) in the Security Group
  - Install Docker + Docker Compose on the instance
  - Copy the project to the server (git clone or zip upload)
  - Run:
    - `docker compose up --build -d`
  - Visit: `http://<EC2_PUBLIC_IP>:8080/login.jsp`
- **Shutdown**: stop and terminate the EC2 instance after demo to avoid costs.

### Option B (more “cloud-native”): ECS Fargate + RDS
- **Goal**: serverless containers + managed database.
- **High level**:
  - Create an RDS MySQL instance
  - Build and push the app image to ECR
  - Create an ECS service (Fargate) using the image
  - Configure environment variables (`DB_HOST`, `DB_USER`, `DB_PASSWORD`, etc.) to point to RDS
  - Put the service behind an ALB (load balancer)

## Demo script (internship presentation)
1) `docker compose up --build`
2) Show `GET /health?mode=ready` → `UP`
3) Login
4) Add a student → success
5) View students → search → pagination
6) View details → edit student → updated
7) Delete student (soft delete) → list updates
8) Dashboard counts update

## API (optional demo)
Admin-only endpoints:
- `GET /api/students?page=1&pageSize=10`
- `GET /api/students/1`
- `PUT /api/students/1`
- `DELETE /api/students/1`

