#!/bin/bash

###############################################################
#  Instalador Automático Docker – Debian 13 (Trixie)
#  Flags:
#     --verbose = imprime tudo
#     --quiet   = saída mínima
###############################################################

set -e

MODE="normal"

case "$1" in
  --verbose) MODE="verbose" ;;
  --quiet)   MODE="quiet" ;;
  "")        MODE="normal" ;;
  *) echo "Uso: $0 [--verbose | --quiet]"; exit 1 ;;
esac

log() {
  if [[ "$MODE" != "quiet" ]]; then
    echo -e "$1"
  fi
}

log_verbose() {
  if [[ "$MODE" == "verbose" ]]; then
    echo -e "$1"
  fi
}

log "==============================================="
log "  INSTALAÇÃO AUTOMATIZADA DO DOCKER - Debian 13"
log "==============================================="

log "Removendo instalações antigas..."
sudo apt-get remove -y docker docker-engine docker.io containerd runc 2>/dev/null || true

log "Atualizando repositórios..."
sudo apt-get update -y

log "Instalando dependências..."
sudo apt-get install -y \
  apt-transport-https \
  ca-certificates \
  curl \
  gnupg \
  lsb-release

log "Criando diretório /etc/apt/keyrings..."
sudo mkdir -p /etc/apt/keyrings

log "Baixando chave GPG oficial do Docker..."
curl -fsSL https://download.docker.com/linux/debian/gpg \
  | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

log "Ajustando permissões da key..."
sudo chmod a+r /etc/apt/keyrings/docker.gpg

log "Adicionando repositório do Docker..."
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
https://download.docker.com/linux/debian \
$(lsb_release -cs) stable" \
| sudo tee /etc/apt/sources.list.d/docker.list >/dev/null

log "Atualizando repositórios novamente..."
sudo apt-get update -y

log "Instalando Docker Engine + CLI + containerd + Compose plugin..."
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

log "Testando instalação via sudo..."
sudo docker run --rm hello-world || { echo "Falha ao rodar hello-world"; exit 1; }

log "Criando grupo docker (se não existir)..."
sudo groupadd docker 2>/dev/null || true

log "Adicionando usuário $USER ao grupo docker..."
sudo usermod -aG docker "$USER"

log "Criando ~/.docker..."
mkdir -p "$HOME/.docker"

log "Arrumando permissões..."
sudo chown "$USER":"$USER" "$HOME/.docker" -R
sudo chmod g+rwx "$HOME/.docker" -R

log "Ajustando permissões do socket do Docker..."
sudo chmod 666 /var/run/docker.sock 2>/dev/null || true

log "Habilitando serviços na inicialização..."
sudo systemctl enable docker.service
sudo systemctl enable containerd.service

log "==============================================="
log " INSTALAÇÃO FINALIZADA"
log " Faça LOGOUT e LOGIN para o grupo docker atualizar"
log "==============================================="

