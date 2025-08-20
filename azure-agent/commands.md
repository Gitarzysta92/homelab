AGENT_VERSION=3.236.0
wget https://vstsagentpackage.azureedge.net/agent/${AGENT_VERSION}/vsts-agent-linux-x64-${AGENT_VERSION}.tar.gz
tar zxvf vsts-agent-linux-x64-${AGENT_VERSION}.tar.gz

./config.sh
sudo ./svc.sh install
sudo ./svc.sh start


serverUrl -> https://dev.azure.com/michallukasiewicz
PAT -> 
Agent pool -> Local server pool
Agen name -> homelab-services