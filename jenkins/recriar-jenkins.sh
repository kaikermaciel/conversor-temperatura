#!/usr/bin/env bash
# Recria o container do Jenkins com acesso ao Docker do host.
# Os dados (jobs, plugins, usuários) ficam no volume jenkins_home e NÃO são perdidos.
set -euo pipefail
cd "$(dirname "$0")"
docker build -t jenkins-docker:lts .
docker stop jenkins || true
docker rm jenkins || true
docker run -d --name jenkins \
  --restart on-failure \
  -p 8080:8080 \
  -e JAVA_OPTS=-Duser.timezone=America/Sao_Paulo \
  -v jenkins_home:/var/jenkins_home \
  -v /var/run/docker.sock:/var/run/docker.sock \
  --group-add "$(stat -c '%g' /var/run/docker.sock)" \
  jenkins-docker:lts
echo "Jenkins recriado. Teste: docker exec jenkins docker ps"
