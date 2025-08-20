# Repeat per repo
sudo mkdir -p /opt/gha/<repo-name> && cd /opt/gha/<repo-name>
curl -fsSL -o runner.tgz https://github.com/actions/runner/releases/download/v2.322.0/actions-runner-linux-x64-2.322.0.tar.gz
tar -xzf runner.tgz

# Fetch a registration token for THIS repo from GitHub UI (or API)
./config.sh --unattended \
  --url https://github.com/<USER>/<REPO> \
  --token <REG_TOKEN> \
  --name homelab-<repo-name> \
  --labels self-hosted,linux,homelab,minikube-homelab \
  --work _work

sudo ./svc.sh install
sudo ./svc.sh start

