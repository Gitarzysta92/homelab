sudo apt update && sudo apt install nginx -y

sudo ln -s /etc/nginx/sites-available/minikube-proxy /etc/nginx/sites-enabled/
sudo ln -s $(pwd)/nginx/minikube.nginx.conf /etc/nginx/sites-enabled/
sudo nginx -t && sudo systemctl reload nginx

sudo systemctl enable nginx


sudo systemctl status nginx








sudo nano /etc/nginx/nginx.conf


stream {
    # MySQL upstream
    upstream mysql_backend {
        server 192.168.49.2:30306;
    }

    server {
        listen 3306;
        proxy_pass mysql_backend;
    }

    # RabbitMQ upstream
    upstream rabbitmq_backend {
        server 192.168.49.2:30067;  # Minikube IP + NodePort for RabbitMQ
    }

    server {
        listen 5672;  # Standard AMQP port
        proxy_pass rabbitmq_backend;
    }
}










// ############################# Websockets
proxy_http_version 1.1;
proxy_set_header Upgrade $http_upgrade;
proxy_set_header Connection "upgrade";