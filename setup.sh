#!/bin/bash

# ==========================================
# DEVOPS PROJECT - AUTOMATED SETUP
# ==========================================

# Stop execution if any command fails
set -e

echo "======================================"
echo " Starting DevOps Project Setup"
echo "======================================"

# 1. Update package information
echo "[1/5] Updating system packages..."
sudo apt update

# 2. Install required dependencies
echo "[2/5] Installing required packages..."
sudo apt install -y python3 python3-venv python3-pip nginx git curl ufw

# 3. Navigate to project directory
echo "[3/5] Preparing project directories..."
PROJECT_DIR="/home/yuvraj-dalvi/devops-project"

mkdir -p "$PROJECT_DIR"/{app,config,scripts,logs,docs}

# 4. Create Python virtual environment if missing
echo "[4/5] Checking Python virtual environment..."

if [ ! -d "$PROJECT_DIR/venv" ]; then
    python3 -m venv "$PROJECT_DIR/venv"
fi

# 5. Install Flask
echo "[5/5] Installing Flask..."

"$PROJECT_DIR/venv/bin/pip" install flask

echo "======================================"
echo " DevOps Project Setup Completed!"
echo "======================================"

echo "Project Directory: $PROJECT_DIR"
echo "Flask Environment: Ready"
echo "======================================"
