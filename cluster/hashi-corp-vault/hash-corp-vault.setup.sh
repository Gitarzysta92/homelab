helm repo add hashicorp https://helm.releases.hashicorp.com
helm repo update

kubectl create namespace vault


SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

helm install vault hashicorp/vault -f "$SCRIPT_DIR/values.yaml" --namespace vault





kubectl apply -f "$SCRIPT_DIR/vault-ingress.yaml"