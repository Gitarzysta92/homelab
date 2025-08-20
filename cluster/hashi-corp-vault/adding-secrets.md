vault secrets enable -path=secret kv-v2
vault kv put secret/rabbitmq username="admin" password="secretpassword"

## create file
path "secret/data/rabbitmq" {
  capabilities = ["read"]
}

## apply file
vault policy write rabbitmq-policy rabbitmq-policy.hcl


vault write auth/kubernetes/role/rabbitmq-role \
  bound_service_account_names=vault-auth \
  bound_service_account_namespaces=scrapper \
  policies=rabbitmq-policy \
  ttl=1h