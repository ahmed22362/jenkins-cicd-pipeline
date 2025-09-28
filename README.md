# Jenkins CI/CD Pipeline Project

[![Jenkins](https://img.shields.io/badge/Jenkins-D33833?style=for-the-badge&logo=jenkins&logoColor=white)](https://www.jenkins.io/) [![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com/) [![AWS](https://img.shields.io/badge/AWS-FF9900?style=for-the-badge&logo=amazon-aws&logoColor=white)](https://aws.amazon.com/) [![Terraform](https://img.shields.io/badge/Terraform-623CE4?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/) [![Ansible](https://img.shields.io/badge/Ansible-EE0000?style=for-the-badge&logo=ansible&logoColor=white)](https://www.ansible.com/) [![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=node.js&logoColor=white)](https://nodejs.org/)

A complete DevOps solution featuring automated CI/CD pipeline implementation with Jenkins, Docker containerization, and AWS cloud deployment using Infrastructure as Code (IaC) practices.

## Project Overview

This project demonstrates a comprehensive CI/CD pipeline implementation that automates the entire software development lifecycle from code commit to production deployment. It showcases modern DevOps practices using industry-standard tools and cloud services.

### Key Features

- **Automated CI/CD Pipeline** - Complete automation from source to production
- **Docker Containerization** - Consistent deployment across environments
- **AWS Cloud Infrastructure** - Scalable and reliable cloud deployment
- **Infrastructure as Code** - Terraform for resource provisioning
- **Configuration Management** - Ansible for automated server setup
- **Modern Web Interface** - Beautiful dashboard showcasing the pipeline
- **Security Best Practices** - Secure deployment with proper access controls

## Architecture

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│   GitHub    │───▶│   Jenkins   │───▶│   Docker    │───▶│     AWS     │
│  Repository │    │   Pipeline  │    │   Build     │    │ Deployment  │
└─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘
       │                   │                   │                   │
       ▼                   ▼                   ▼                   ▼
   Source Code         Build & Test        Container Image      Production
   Management          Automation          Creation             Environment
```

## Project Structure

```
jenkins-deploy/
├── node_app/                 # Node.js Application
│   ├── public/               # Static web files
│   │   ├── index.html        # Main HTML page
│   │   ├── styles.css        # CSS styles
│   │   ├── script.js         # JavaScript functionality
│   │   └── *.svg             # SVG icons
│   ├── server.js             # Express server
│   ├── package.json          # Node dependencies
│   └── Dockerfile            # Container configuration
├── aws_agent/                # AWS Infrastructure
│   ├── terraform/            # Infrastructure as Code
│   │   ├── terraform_file.tf # Main Terraform config
│   │   ├── variables.tf      # Variable definitions
│   │   └── output.tf         # Output values
│   └── ansible/              # Configuration Management
│       ├── inventory.ini     # Ansible inventory
│       └── setup_ec2.yaml    # EC2 setup playbook
├── docker_agent/             # Docker Configuration
│   ├── agent-dockerfile      # Docker agent config
│   └── docker_command.sh     # Docker commands
├── Jenkinsfile               # Jenkins pipeline config
└── README.md                 # This file
```

## Quick Start

### Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** (v18+) and **npm**
- **Docker** and **Docker Compose**
- **Jenkins** (v2.400+)
- **Terraform** (v1.0+)
- **Ansible** (v2.9+)
- **AWS CLI** configured with appropriate credentials

### Local Development Setup

1. **Clone the repository**

   ```bash
   git clone https://github.com/ahmed22362/jinkens_deploy.git
   cd jinkens_deploy
   ```

2. **Set up the Node.js application**

   ```bash
   cd node_app
   npm install
   npm start
   ```

3. **Access the application**
   ```
   Web Interface: http://localhost:8081
   Health Check: http://localhost:8081/health
   API Endpoint: http://localhost:8081/api/project-info
   ```

### Docker Deployment

1. **Build the Docker image**

   ```bash
   cd node_app
   docker build -t jenkins-deploy-app .
   ```

2. **Run the container**
   ```bash
   docker run -p 8081:8081 jenkins-deploy-app
   ```

## CI/CD Pipeline

The Jenkins pipeline automates the following stages:

### 1. **Source Stage**

- Pull latest code from GitHub
- Validate code syntax and structure

### 2. **Build Stage**

- Install Node.js dependencies
- Run unit tests
- Generate build artifacts

### 3. **Docker Stage**

- Build Docker container image
- Run container security scans
- Push to container registry

### 4. **Deploy Stage**

- Provision AWS infrastructure with Terraform
- Configure servers with Ansible
- Deploy application to production

### Pipeline Configuration

The pipeline is defined in `Jenkinsfile`:

```groovy
pipeline {
    agent any
    stages {
        stage('Checkout') { ... }
        stage('Build') { ... }
        stage('Test') { ... }
        stage('Docker Build') { ... }
        stage('Deploy') { ... }
    }
}
```

## AWS Infrastructure

### Terraform Resources

- **EC2 Instances** - Application servers
- **Security Groups** - Network security rules
- **Load Balancer** - Traffic distribution
- **Auto Scaling Group** - Automatic scaling
- **RDS Database** - Managed database service
- **S3 Buckets** - Static asset storage

### Infrastructure Deployment

1. **Initialize Terraform**

   ```bash
   cd aws_agent/terraform
   terraform init
   ```

2. **Plan deployment**

   ```bash
   terraform plan
   ```

3. **Apply infrastructure**
   ```bash
   terraform apply
   ```

## Ansible Configuration

Ansible playbooks automate server configuration:

- **System Updates** - Keep servers current
- **Docker Installation** - Container runtime setup
- **Application Deployment** - Service deployment
- **Security Hardening** - Security best practices

### Run Ansible Playbook

```bash
cd aws_agent/ansible
ansible-playbook -i inventory.ini setup_ec2.yaml
```

## Web Interface

The project includes a modern, responsive web interface that showcases:

- **Pipeline Visualization** - Interactive pipeline flow
- **Project Features** - Technology stack overview
- **Deployment Status** - Real-time system status
- **Performance Metrics** - System statistics
- **Documentation** - Complete project guide

### Features

- **Modern Design** - Clean, professional UI
- **Responsive Layout** - Works on all devices
- **Fast Performance** - Optimized loading times
- **Interactive Elements** - Smooth animations
- **SEO Optimized** - Search engine friendly

## Development

### Available Scripts

In the `node_app` directory:

- `npm start` - Start the production server
- `npm test` - Run the test suite
- `npm run dev` - Start development server with hot reload
- `npm run build` - Build for production
- `npm run lint` - Run code linter

### Environment Variables

Create a `.env` file in the `node_app` directory:

```env
NODE_ENV=production
PORT=8081
AWS_REGION=us-east-1
DATABASE_URL=your_database_url
```

## Security

- **Container Security** - Regular image scanning
- **Network Security** - Proper security group configuration
- **Access Control** - Role-based permissions
- **Secrets Management** - Secure credential handling
- **SSL/TLS** - Encrypted communication

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Jenkins community for the amazing CI/CD platform
- Docker for containerization technology
- AWS for reliable cloud infrastructure
- HashiCorp for Terraform IaC tooling
- Red Hat for Ansible automation platform
