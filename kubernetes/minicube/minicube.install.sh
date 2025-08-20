#!/bin/bash

set -e

# Minimum version to install
MINIKUBE_VERSION="v1.35.0"

# Binary location
INSTALL_DIR="/usr/local/bin"

# Check if Minikube is already installed
if command -v minikube &> /dev/null; then
    echo "✅ Minikube is already installed: $(minikube version | head -n 1)"
else
    echo "🔧 Minikube not found. Installing Minikube ${MINIKUBE_VERSION}..."

    # Download the latest Minikube binary
    curl -Lo minikube https://storage.googleapis.com/minikube/releases/${MINIKUBE_VERSION}/minikube-linux-amd64

    # Make it executable
    chmod +x minikube

    # Move it to /usr/local/bin (requires sudo)
    sudo mv minikube ${INSTALL_DIR}/minikube

    echo "✅ Minikube ${MINIKUBE_VERSION} installed at ${INSTALL_DIR}/minikube"
fi
