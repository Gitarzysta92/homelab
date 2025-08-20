sudo useradd --no-create-home --shell /bin/false node_exporter


cd /tmp
wget https://github.com/prometheus/node_exporter/releases/latest/download/node_exporter-1.8.1.linux-amd64.tar.gz
tar -xzf node_exporter-1.8.1.linux-amd64.tar.gz
cd node_exporter-1.8.1.linux-amd64

sudo cp node_exporter /usr/local/bin/
sudo chown node_exporter:node_exporter /usr/local/bin/node_exporter


sudo systemctl daemon-reexec
sudo systemctl enable --now node_exporter

sudo systemctl status node_exporter

curl http://localhost:9100/metrics

##prometheus config
scrape_configs:
  - job_name: 'ubuntu-server'
    static_configs:
      - targets: ['localhost:9100']