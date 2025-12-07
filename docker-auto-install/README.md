# Instalador Automático do Docker – Debian 13 (Trixie)

Este script fornece uma instalação **completa**, **idempotente** e **automatizada** do Docker Engine, Docker CLI, Containerd e Docker Compose Plugin no **Debian 13 (Trixie)**.

Além disso, o script remove instalações antigas, configura repositórios oficiais, ajusta permissões, adiciona o usuário ao grupo `docker` e executa testes de validação.

## 📦 Recursos

- Remove instalações antigas do Docker
- Instala todas as dependências necessárias
- Adiciona o repositório oficial do Docker
- Instala Docker Engine, CLI, Containerd e Compose Plugin
- Configura permissões e grupo `docker`
- Executa teste `hello-world`
- Habilita os serviços na inicialização
- Possui modos:
  - `--verbose` → saída detalhada
  - `--quiet` → saída mínima
  - modo padrão → saída normal

## 🧰 Requisitos

- Debian 13 (Trixie)
- Usuário com permissão de `sudo`
- Conexão com a internet

## 🚀 Como usar

### 1. Torne o script executável:
chmod +x install-docker.sh

### 2. Execute em modo padrão:
./install-docker.sh

### 3. Modo verbose:
./install-docker.sh --verbose

### 4. Modo quiet:
./install-docker.sh --quiet

## 🧪 Testando a instalação
docker run --rm hello-world

> Caso receba "permission denied", faça logout e login novamente.

## 🔧 O que o script faz

- Remove versões antigas do Docker
- Instala dependências
- Adiciona chave GPG e repositório oficial
- Instala Docker Engine + CLI + Containerd + Compose Plugin
- Configura permissões e grupo docker
- Executa teste hello-world
- Habilita serviços no boot

## ⚠️ Observações

1. Faça logout/login após a instalação.
2. No WSL2 o systemctl pode não ter efeito.
3. Para remover totalmente:
   sudo apt remove --purge -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
   sudo rm -rf /var/lib/docker /var/lib/containerd

## 📄 Licença
MIT
