helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update

helm install my-mysql bitnami/mysql \
  --namespace mysql --create-namespace \
  --set auth.rootPassword=yourRootPassword \
  --set primary.persistence.enabled=true \
  --set primary.persistence.size=5Gi \
  --set metrics.enabled=true \
  --set metrics.serviceMonitor.enabled=true \
  --set metrics.serviceMonitor.namespace="monitoring"


helm install phpmyadmin bitnami/phpmyadmin \
  --namespace mysql \
  --set db.host=my-mysql.mysql.svc.cluster.local



kubectl get secret my-mysql -n mysql \
  -o jsonpath="{.data.mysql-root-password}" | base64 --decode


kubectl apply -f phpmyadmin-ingress.yaml


















NAME: my-mysql
LAST DEPLOYED: Thu Jun 19 13:25:50 2025
NAMESPACE: mysql
STATUS: deployed
REVISION: 1
TEST SUITE: None
NOTES:
CHART NAME: mysql
CHART VERSION: 13.0.0
APP VERSION: 9.3.0

Did you know there are enterprise versions of the Bitnami catalog? For enhanced secure software supply chain features, unlimited pulls from Docker, LTS support, or application customization, see Bitnami Premium or Tanzu Application Catalog. See https://www.arrow.com/globalecs/na/vendors/bitnami for more information.

** Please be patient while the chart is being deployed **

Tip:

  Watch the deployment status using the command: kubectl get pods -w --namespace mysql

Services:

  echo Primary: my-mysql.mysql.svc.cluster.local:3306

Execute the following to get the administrator credentials:

  echo Username: root
  MYSQL_ROOT_PASSWORD=$(kubectl get secret --namespace mysql my-mysql -o jsonpath="{.data.mysql-root-password}" | base64 -d)

To connect to your database:

  1. Run a pod that you can use as a client:

      kubectl run my-mysql-client --rm --tty -i --restart='Never' --image  docker.io/bitnami/mysql:9.3.0-debian-12-r0 --namespace mysql --env MYSQL_ROOT_PASSWORD=$MYSQL_ROOT_PASSWORD --command -- bash

  2. To connect to primary service (read/write):

      mysql -h my-mysql.mysql.svc.cluster.local -uroot -p"$MYSQL_ROOT_PASSWORD"



To access the MySQL Prometheus metrics from outside the cluster execute the following commands:

    kubectl port-forward --namespace mysql svc/my-mysql-metrics 9104:9104 &
    curl http://127.0.0.1:9104/metrics




WARNING: There are "resources" sections in the chart not set. Using "resourcesPreset" is not recommended for production. For production installations, please set the following values according to your workload needs:
  - metrics.resources
  - primary.resources
  - secondary.resources
+info https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/








PHP MY ADMIN!!!!!!!!!!1!!!1111







  --namespace mysql \
  --set db.host=my-mysql.mysql.svc.cluster.local
NAME: phpmyadmin
LAST DEPLOYED: Thu Jun 19 14:03:19 2025
NAMESPACE: mysql
STATUS: deployed
REVISION: 1
TEST SUITE: None
NOTES:
CHART NAME: phpmyadmin
CHART VERSION: 18.1.8
APP VERSION: 5.2.2

Did you know there are enterprise versions of the Bitnami catalog? For enhanced secure software supply chain features, unlimited pulls from Docker, LTS support, or application customization, see Bitnami Premium or Tanzu Application Catalog. See https://www.arrow.com/globalecs/na/vendors/bitnami for more information.

** Please be patient while the chart is being deployed **

1. Get the application URL by running these commands:

  echo "phpMyAdmin URL: http://127.0.0.1:80"
  kubectl port-forward --namespace mysql svc/phpmyadmin 80:80

2. How to log in

phpMyAdmin has been configured to connect to a database in my-mysql.mysql.svc.cluster.localwith port 3306 
Please login using a database username and password.

WARNING: There are "resources" sections in the chart not set. Using "resourcesPreset" is not recommended for production. For production installations, please set the following values according to your workload needs:
  - resources
+info https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/