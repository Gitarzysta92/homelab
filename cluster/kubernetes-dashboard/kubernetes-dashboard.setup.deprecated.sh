## start kubernetes-dashboard
kubectl -n kubernetes-dashboard port-forward service/kubernetes-dashboard 8080:80 --address 0.0.0.0

## dodanie serwisu zarządzającego minicube'em
sudo ln -sf $(pwd)/kubernetes-dashboard.service /etc/systemd/system/kubernetes-dashboard.service

### Reload systemd to recognize the new/updated service
sudo systemctl daemon-reload

### Enable it to start at boot
sudo systemctl enable kubernetes-dashboard.service

### Start the service now
sudo systemctl start kubernetes-dashboard.service

systemctl status kubernetes-dashboard.service


kubectl apply -f kubernetes-dashboard-ingress.yaml