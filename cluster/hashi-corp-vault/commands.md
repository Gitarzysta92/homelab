helm repo add hashicorp https://helm.releases.hashicorp.com
helm repo update

kubectl create namespace vault
helm install vault hashicorp/vault -f values.yaml --namespace vault


kubectl apply -f vault-ingress.yaml