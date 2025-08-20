helm repo add opensearch https://opensearch-project.github.io/helm-charts
helm repo update
helm search repo opensearch

kubectl create namespace opensearch

helm install opensearch opensearch/opensearch \
  --namespace opensearch \
  --set singleNode=true \
  --set persistence.enabled=true \
  --set persistence.size=10Gi \
  --set persistence.storageClass="standard" \
  --set resources.requests.memory=2Gi \
  --set resources.limits.memory=3Gi \
  --set opensearchInitialAdminPassword="YourSecurePassword123"

helm install opensearch-dashboards opensearch/opensearch-dashboards \
  --namespace opensearch \
  --set opensearchHosts="https://opensearch-cluster-master:9200" \
  --set opensearchUsername="admin" \
  --set opensearchPassword="YourSecurePassword123" \
  --set service.type=NodePort \
  --set opensearch.ssl.verificationMode=none


SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

kubectl apply -f "$SCRIPT_DIR/open-search-ingress.yaml"
