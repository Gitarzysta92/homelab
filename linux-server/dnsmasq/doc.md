1. Set up dnsmasq on your Ubuntu host
Let’s say your Ubuntu IP is 192.168.1.10.

Create a file at /etc/dnsmasq.d/homelab.conf:
address=/grafana.lab/192.168.49.2
address=/prometheus.lab/192.168.49.2


Restart dnsmasq:
sudo systemctl restart dnsmasq

systemctl status dnsmasq


Test it locally:
dig grafana.lab @127.0.0.1