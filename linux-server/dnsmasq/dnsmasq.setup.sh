sudo cp ./homelab.conf /etc/dnsmasq.d/homelab.conf
sudo systemctl restart dnsmasq
systemctl status dnsmasq