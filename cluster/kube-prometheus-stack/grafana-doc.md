Get Grafana 'admin' user password by running:

  kubectl --namespace monitoring get secrets prom-grafana -o jsonpath="{.data.admin-password}" | base64 -d ; echo

Access Grafana local instance:

  export POD_NAME=$(kubectl --namespace monitoring get pod -l "app.kubernetes.io/name=grafana,app.kubernetes.io/instance=prom" -oname)
  kubectl --namespace monitoring port-forward $POD_NAME 3000








  linux server dashboard -> Go to Dashboards > New > Import

Enter one of these dashboard IDs:

📊 ID 1860 – "Node Exporter Full" (most popular!)

Preview on Grafana.com