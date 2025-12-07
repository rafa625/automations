# 🚀 Automations

Coleção de **scripts de automação pós-instalação** para Linux, organizados em repositórios individuais.  
Cada automação é modular, idempotente e focada em **Debian 13 (Trixie)** por enquanto, mas a estrutura permite expansão para outros sistemas e versões.

---

## 📂 Estrutura

Este repositório funciona como um **hub** que referencia automações específicas hospedadas em subrepositórios separados.  
Cada automação possui seu próprio README, instruções de uso e manutenção independente.

### Subrepositórios atuais

- 🐳 [docker-auto-install](https://github.com/rafa625/docker-auto-install)  
  Script completo para instalação e configuração do **Docker Engine + Compose plugin** em Debian 13.  
  Inclui:

  - Remoção de versões antigas
  - Configuração de repositório oficial
  - Criação do grupo `docker` e permissões
  - Teste com `hello-world`

- 💻 [zsh-ohmyzsh-auto-install](https://github.com/rafa625/zsh-ohmyzsh-auto-install)  
  Script para instalação e configuração do **Zsh + Oh My Zsh** com plugins essenciais.  
  Inclui:
  - Instalação do Zsh e definição como shell padrão
  - Instalação do Oh My Zsh
  - Plugins: `zsh-syntax-highlighting`, `zsh-autosuggestions`
  - Configuração de tema e plugins no `.zshrc`

---

## 🔧 Como usar

Cada automação deve ser clonada e executada individualmente.  
Exemplo:

```bash
git clone https://github.com/rafa625/docker-auto-install.git
cd docker-auto-install
./docker-install-debian13.sh --verbose
```
