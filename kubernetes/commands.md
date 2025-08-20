## ingress controller
minikube addons enable ingress

kubectl get pods -n ingress-nginx

minikube ip

🧾 3. Add entries to /etc/hosts (on your local machine)
You’ll use friendly URLs like grafana.local and prometheus.local.

Add this line to your /etc/hosts:
192.168.49.2 grafana.local prometheus.local

