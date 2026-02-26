<div align="center">

# 📊 Monitoring Stack — Zabbix + VictoriaMetrics + Grafana

**Stack completa de monitoramento containerizada com Docker Compose**

[![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)](https://docs.docker.com/compose/)
[![Zabbix](https://img.shields.io/badge/Zabbix-7.0-CC0000?logo=zabbix&logoColor=white)](https://www.zabbix.com/)
[![Grafana](https://img.shields.io/badge/Grafana-Latest-F46800?logo=grafana&logoColor=white)](https://grafana.com/)
[![VictoriaMetrics](https://img.shields.io/badge/VictoriaMetrics-Latest-621AFF)](https://victoriametrics.com/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-4169E1?logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

</div>

---

## 📋 Sobre o Projeto

Stack de monitoramento completa e pronta para uso, com:

- 🔴 **Zabbix** — coleta, alertas e gerenciamento de hosts
- 📈 **VictoriaMetrics** — banco de séries temporais de alta performance (compatível com Prometheus)
- 📊 **Grafana** — dashboards interativos com datasources pré-configurados via provisionamento
- � **Windows Exporter** — coleta de métricas do host Windows (CPU, RAM, Disco, Rede, Serviços)

> Tudo sobe com **um único comando** — datasources e dashboards já provisionados automaticamente.

---

## 🏗️ Arquitetura

```
┌─────────────────────────────────────────────────────────────────┐
│                        Host Windows                             │
│                                                                 │
│  Windows Exporter :9182  ──────────────────────────────────┐   │
│                                                             │   │
│  ┌─────────────────────────────────────────────────────┐   │   │
│  │                 Docker Compose                      │   │   │
│  │                                                     │   │   │
│  │  ┌────────────┐    ┌──────────────────────────┐    │   │   │
│  │  │ PostgreSQL │◄───│     Zabbix Server        │    │   │   │
│  │  │  (config)  │    └──────────────────────────┘    │   │   │
│  │  └────────────┘              │                     │   │   │
│  │                              ▼                     │   │   │
│  │                    ┌──────────────────┐            │   │   │
│  │                    │   Zabbix Web     │            │   │   │
│  │                    │  :8080           │            │   │   │
│  │                    └──────────────────┘            │   │   │
│  │                                                     │   │   │
│  │  ┌─────────────────────────────────┐               │   │   │
│  │  │       VictoriaMetrics :8428     │◄──────────────┘   │   │
│  │  │  (scrape Windows Exporter)      │                   │   │
│  │  └────────────────┬────────────────┘                   │   │
│  │                   │                                     │   │
│  │                   ▼                                     │   │
│  │  ┌─────────────────────────────────┐                   │   │
│  │  │         Grafana :3000           │                   │   │
│  │  │  • Datasource: VictoriaMetrics  │                   │   │
│  │  │  • Datasource: Zabbix API       │                   │   │
│  │  │  • Dashboard: Windows Host      │                   │   │
│  │  │  • Dashboard: Zabbix Overview   │                   │   │
│  │  └─────────────────────────────────┘                   │   │
│  └─────────────────────────────────────────────────────┘   │   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📁 Estrutura do Projeto

```
.
├── docker-compose.yml
├── .env                              # Variáveis de ambiente
├── iniciar.bat                       # Script: sobe a stack
├── parar.bat                         # Script: para a stack
├── status.bat                        # Script: status dos containers
├── victoriametrics/
│   └── prometheus.yml                # Configuração de scrape (Windows Exporter)
└── grafana/
    ├── provisioning/
    │   ├── datasources/
    │   │   └── zabbix.yml            # Datasources pré-configurados
    │   └── dashboards/
    │       └── dashboards.yml        # Provisionamento de dashboards
    └── dashboards/
        ├── windows-host.json         # Dashboard: Windows Host (CPU, RAM, Disco, Rede)
        └── zabbix-overview.json      # Dashboard: Zabbix Visão Geral
```

---

## ⚙️ Pré-requisitos

| Requisito | Versão mínima |
|---|---|
| [Docker Desktop](https://www.docker.com/products/docker-desktop/) | 4.x+ |
| Docker Compose | v2+ (incluído no Docker Desktop) |
| [Windows Exporter](https://github.com/prometheus-community/windows_exporter) *(opcional)* | 0.25+ |

---

## 🚀 Início Rápido

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/monitoring-stack.git
cd monitoring-stack
```

### 2. Configure as variáveis de ambiente

Edite o arquivo `.env`:

```env
# PostgreSQL
POSTGRES_PASSWORD=zabbix_pass

# Grafana
GRAFANA_ADMIN_PASSWORD=admin123

# VictoriaMetrics — retenção de métricas em meses
VM_RETENTION=12

# Timezone
TZ=America/Sao_Paulo
```

### 3. Suba a stack

```bash
docker compose up -d
```

> ⏳ Aguarde **2–3 minutos** na primeira execução — o Zabbix popula o banco PostgreSQL.

### 4. Acesse os serviços

| Serviço | URL | Usuário | Senha |
|---|---|---|---|
| Grafana | http://localhost:3000 | `admin` | `admin123` |
| Zabbix Web | http://localhost:8080 | `Admin` | `zabbix` |
| VictoriaMetrics | http://localhost:8428 | — | — |

---

## 📊 Dashboards incluídos

### Windows Host — Métricas em Tempo Real

Dashboard com atualização automática a cada **10 segundos**:

| Painel | Descrição |
|---|---|
| CPU — Uso Total | Percentual de uso agregado |
| CPU por Modo | user, privileged, dpc, interrupt |
| Memória — Gauge | % de uso de RAM com thresholds |
| Memória Disponível | GB disponível com alerta por cor |
| Espaço por Volume | Barras horizontais por letra (C:, D:...) |
| Disco I/O | Leitura e Escrita em MB/s |
| Download / Upload | Velocidade atual da internet em tempo real |
| Tráfego por Interface | Desagregado por NIC |
| Serviços Rodando | Contagem de serviços ativos |
| Serviços Parados | Contagem com alerta vermelho |
| Lista de Serviços | Tabela completa com estado por serviço |

### Zabbix — Visão Geral

Painel com problemas ativos e hosts monitorados.

---

## � Integrações

### Windows Exporter (métricas do host)

O VictoriaMetrics faz scrape automático do Windows Exporter via `host.docker.internal:9182`.

Instale o Windows Exporter no host:

```powershell
winget install prometheus-community.windows_exporter
```

Ou baixe o instalador em: [github.com/prometheus-community/windows_exporter/releases](https://github.com/prometheus-community/windows_exporter/releases)

Configure o arquivo `victoriametrics/prometheus.yml` para ajustar o endpoint se necessário:

```yaml
scrape_configs:
  - job_name: "windows_exporter"
    static_configs:
      - targets:
          - "host.docker.internal:9182"
```

### Ativação do plugin Zabbix no Grafana

Após o primeiro login:
1. Vá em **Administration → Plugins → Zabbix**
2. Clique em **Enable**

---

## 🛠️ Scripts de Gerenciamento

Clique duplo nos scripts `.bat` na raiz do projeto:

| Script | Ação |
|---|---|
| `iniciar.bat` | Sobe toda a stack |
| `parar.bat` | Para os containers *(dados preservados)* |
| `status.bat` | Mostra status de cada container |

Ou via terminal:

```bash
# Iniciar
docker compose up -d

# Parar (preserva dados)
docker compose stop

# Ver status
docker ps

# Ver logs em tempo real
docker compose logs -f

# Parar E remover containers (volumes preservados)
docker compose down

# ⚠️ REMOVE TUDO incluindo dados
docker compose down -v
```

---

## �️ Serviços e Portas

| Container | Imagem | Porta |
|---|---|---|
| `zabbix-postgres` | `postgres:15-alpine` | — |
| `victoriametrics` | `victoriametrics/victoria-metrics:latest` | `8428` |
| `zabbix-server` | `zabbix/zabbix-server-pgsql:alpine-7.0-latest` | `10051` |
| `zabbix-web` | `zabbix/zabbix-web-nginx-pgsql:alpine-7.0-latest` | `8080` |
| `grafana` | `grafana/grafana:latest` | `3000` |

---

## 🔧 Personalização

### Alterar versão do Zabbix

```yaml
# docker-compose.yml
zabbix-server:
  image: zabbix/zabbix-server-pgsql:alpine-7.2-latest

zabbix-web:
  image: zabbix/zabbix-web-nginx-pgsql:alpine-7.2-latest
```

### Adicionar mais dashboards

Coloque arquivos `.json` exportados do Grafana em `grafana/dashboards/` — eles serão carregados automaticamente.

### Adicionar mais targets de scrape

Edite `victoriametrics/prometheus.yml` e adicione novos `scrape_configs`. Reinicie o VictoriaMetrics:

```bash
docker compose restart victoriametrics
```

---

## 📄 Licença

Distribuído sob a licença MIT. Veja [LICENSE](LICENSE) para mais informações.

---

<div align="center">

Feito com ❤️ usando Docker, Zabbix, VictoriaMetrics e Grafana

</div>
