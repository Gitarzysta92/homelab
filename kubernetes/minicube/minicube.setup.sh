# addonsy
minikube addons enable ingress
minikube addons enable default-storageclass
minikube addons enable storage-provisioner
minikube addons enable metrics-server
minikube config set memory 10240
minikube config set cpus 4
minikube config set driver docker
#expose minikube directly
#minikube config set listen-address 0.0.0.0

## dodanie serwisu zarządzającego minicube'em
sudo ln -sf $(pwd)/minikube.service /etc/systemd/system/minikube.service

### Reload systemd to recognize the new/updated service
sudo systemctl daemon-reload

### Enable it to start at boot
sudo systemctl enable minikube.service

### Start the service now
sudo systemctl start minikube.service

### Chekck minikube
minikube status
