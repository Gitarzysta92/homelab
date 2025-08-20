# Create a dedicated user
sudo useradd --no-create-home --shell /bin/false node_exporter

1.9.1 / 2025-04-01

cd /tmp
wget https://github.com/prometheus/node_exporter/releases/latest/download/node_exporter-1.9.1.linux-amd64.tar.gz
tar -xzf node_exporter-1.9.1.linux-amd64.tar.gz
cd node_exporter-1.9.1.linux-amd64


sudo systemctl daemon-reexec
sudo systemctl enable --now ubuntu-node-exporter

sudo ln -sf $(pwd)/ubuntu-node-exporter.service /etc/systemd/system/ubuntu-node-exporter.service