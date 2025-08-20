###### not working -outdated

helm repo add banzaicloud-stable https://kubernetes-charts.banzaicloud.com
helm repo update
helm install vault banzaicloud-stable/vault -f values.yaml

### new approach

kubectl create secret generic vault-unseal \
  --namespace vault \
  --from-literal=key1='<your-unseal-key-1>' \
  --from-literal=key2='<your-unseal-key-2>' \
  --from-literal=key3='<your-unseal-key-3>'

kubectl apply -f vault-unsealer-job.yaml


kubectl apply -f vault-init-rbac.yaml











