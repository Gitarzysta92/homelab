kubectl exec -n vault -it vault-0 -- /bin/sh
vault operator init
vault operator unseal


