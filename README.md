# 🖥️ PHILCO PHN14001 Retro Performance Setup

Script de otimização e personalização para o notebook **Philco PHN14001**, focado em **máximo desempenho**, **baixo consumo de memória** e uma estética **retro inspirada nos desktops clássicos dos anos 90 e 2000**.

## 📋 Objetivo

Este projeto transforma uma instalação mínima do Arch Linux em um ambiente leve e funcional para hardware antigo.

O script realiza automaticamente:

* Atualização completa do sistema
* Correção de problemas comuns do Pacman
* Atualização das chaves do Arch Linux
* Instalação do IceWM
* Instalação do PCManFM
* Instalação do XTerm
* Configuração do NetworkManager
* Configuração do PipeWire
* Ativação de ZRAM
* Ajustes de desempenho para sistemas com pouca memória
* Criação automática das configurações do IceWM
* Download de papel de parede padrão
* Geração de logs de instalação

---

# 💻 Hardware Alvo

O script foi projetado para funcionar especialmente bem em equipamentos semelhantes ao:

**Philco PHN14001**

| Componente | Especificação               |
| ---------- | --------------------------- |
| CPU        | Intel Celeron M560 2.13 GHz |
| Núcleos    | 1                           |
| Cache      | 1 MB                        |
| RAM        | 2 GB DDR2                   |
| GPU        | SiS Mirage 3                |
| Disco      | HDD SATA 160 GB             |
| Tela       | 1280x800                    |
| Sistema    | Arch Linux x86_64           |

---

# 🚀 Recursos Instalados

## Ambiente Gráfico

* IceWM
* Xorg
* LXAppearance

## Utilitários

* PCManFM
* XTerm
* Nano
* Htop
* Curl
* Wget
* Git

## Áudio

* PipeWire
* WirePlumber
* ALSA

## Rede

* NetworkManager

## Otimização

* ZRAM
* Swappiness otimizada
* Cache otimizado
* Ajustes para HDDs antigos

---

# 📦 Instalação

Primeiro faça o download do script:

```bash
wget https://SEU-LINK-AQUI/philco-retro.sh
```

Dê permissão de execução:

```bash
chmod +x philco-retro.sh
```

Execute como root:

```bash
sudo ./philco-retro.sh
```

ou

```bash
sudo bash philco-retro.sh
```

---

# ▶ Iniciando o Ambiente Gráfico

Após concluir a instalação:

```bash
startx
```

O IceWM será iniciado automaticamente.

---

# 📈 Consumo Esperado

Valores aproximados após iniciar o IceWM:

| Recurso     | Consumo         |
| ----------- | --------------- |
| RAM         | 180 MB ~ 250 MB |
| CPU em Idle | 0% ~ 2%         |

Isso deixa a maior parte da memória disponível para aplicações.

---

# 🔧 Arquivos Modificados

O script cria ou modifica:

```text
/etc/systemd/zram-generator.conf
/etc/sysctl.d/99-philco-performance.conf
~/.xinitrc
~/.icewm/preferences
~/.icewm/startup
```

---

# 📝 Logs

Todas as operações são registradas em:

```text
/tmp/philco-setup.log
```

Caso ocorra algum erro, consulte este arquivo.

---

# ⚠ Observações

## SSD Recomendado

Embora o script melhore significativamente o desempenho, a melhor atualização possível para este notebook é substituir o HD mecânico por um SSD SATA.

O ganho de desempenho será muito maior que qualquer otimização de software.

## Memória RAM

Se possível, aumentar para:

* 3 GB DDR2
* 4 GB DDR2

proporcionará uma experiência muito melhor em navegadores modernos.

## Navegadores Recomendados

Para hardware antigo:

* Pale Moon
* SeaMonkey
* Falkon

Evite abrir muitas abas simultaneamente.

---

# 🎨 Filosofia do Projeto

Este projeto busca:

* Máximo desempenho
* Baixo uso de RAM
* Baixo uso de CPU
* Simplicidade
* Estética retro
* Compatibilidade com hardware legado

Sem efeitos gráficos pesados, sem compositores e sem ambientes gráficos modernos que consumam recursos desnecessários.

---

# 📜 Licença

Este projeto é distribuído livremente para estudo, modificação e uso pessoal.

Arch Linux © seus respectivos mantenedores.
