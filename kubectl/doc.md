
## sourcowanie bashrc wymagane w skryptach 
alias kubectl="minikube kubectl --"


curl -LO "https://dl.k8s.io/release/$(curl -sL https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/
kubectl config use-context minikube








kubectl exec -n vault -it vault-0 -- /bin/sh

kubectl delete pvc data-vault-0 -n vault
kubectl delete pod vault-0 -n vault