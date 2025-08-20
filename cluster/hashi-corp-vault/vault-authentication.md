kubectl logs store-app-scrapper-once-4cfbb-2wwrz -n scrapper -c vault-agent-init


kubectl exec -n vault -it vault-0 -- /bin/sh


`export VAULT_ADDR=http://127.0.0.1:8200
vault login <your-root-token>`

vault auth list

vault auth enable kubernetes

vault write auth/kubernetes/config \
  token_reviewer_jwt="$(cat /var/run/secrets/kubernetes.io/serviceaccount/token)" \
  kubernetes_host="https://kubernetes.default.svc" \
  kubernetes_ca_cert=@/var/run/secrets/kubernetes.io/serviceaccount/ca.crt


vault write auth/kubernetes/role/rabbitmq-role \
  bound_service_account_names=vault-auth \
  bound_service_account_namespaces=scrapper \
  policies=rabbitmq-policy \
  ttl=1h