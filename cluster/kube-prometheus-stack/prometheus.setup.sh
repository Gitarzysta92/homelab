helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

kubectl create namespace monitoring

helm install prom prometheus-community/kube-prometheus-stack --namespace monitoring
kubectl --namespace monitoring get secrets prom-grafana -o jsonpath="{.data.admin-password}" | base64 -d ; echo

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

kubectl apply -f "$SCRIPT_DIR/prometheus-ingress.yaml"
kubectl apply -f "$SCRIPT_DIR/grafana-ingress.yaml"