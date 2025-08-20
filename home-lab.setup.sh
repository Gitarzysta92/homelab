#!/bin/bash

set -e

echo "🔧 Starting full home lab setup..."

# Install Minikube and Kubernetes
echo "🚀 Installing Minikube..."
./kubernetes/minicube/minicube.install.sh

echo "🧰 Starting Minikube..."
./kubernetes/minicube/minicube.setup.sh

# Vault
echo "🔐 Setting up HashiCorp Vault..."
./cluster/hashi-corp-vault/hash-corp-vault.setup.sh

# Prometheus + Grafana
echo "📊 Setting up Prometheus & Grafana..."
./cluster/kube-prometheus-stack/prometheus.setup.sh

# Kubernetes Dashboard
echo "📋 Setting up Kubernetes Dashboard..."
#./cluster/kubernetes-dashboard/kubernetes-dashboard.setup.sh

# OpenSearch & Dashboards
echo "🔍 Setting up OpenSearch..."
./cluster/open-search/open-search.setup.sh

# RabbitMQ
echo "📬 Setting up RabbitMQ..."
./cluster/rabbit-mq/rabbit-mq.setup.sh

# Node Exporter (optional external)
echo "📡 Setting up Ubuntu Node Exporter..."
sudo cp ubuntu-node-exporter/ubuntu-node-exporter.service /etc/systemd/system/
sudo systemctl daemon-reexec
sudo systemctl enable --now ubuntu-node-exporter

# DNSMasq
echo "🌐 Setting up DNSMasq..."
./linux-server/dnsmasq/dnsmasq.setup.sh

echo "✅ Home lab setup completed!"