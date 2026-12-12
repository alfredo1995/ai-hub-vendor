# AI HUB

> **Depend�ncias externas arquivadas**

O repositório principal do AI HUB contendo a interface web (Next.js/React), API própria, autenticação, orquestração e camada de controle.

---

## 🎯 Responsabilidade

- **Interface Web**: Aplicação Next.js com React, Tailwind CSS, tema escuro, layout responsivo
- **API Própria**: Endpoints REST para health, status, modelos, chat/completions, embeddings, agentes, ferramentas, providers, plugins, skills, MCP
- **Autenticação & Sessões**: Gerenciamento de usuários, sessões de chat, histórico persistente
- **Orquestração**: Roteamento entre camada de controle e camada computacional
- **Dashboard**: System status, configurações, gerenciamento de agents/models/providers/tools/plugins/skills/MCP/hooks/rules

---

## 🏗️ Arquitetura

```
ai-hub-vendor/
├── apps/
│   ├── web/                 # Next.js 14+ App Router
│   │   ├── src/
│   │   │   ├── app/         # App Router pages
│   │   │   ├── components/  # React components
│   │   │   ├── lib/         # Utilities, hooks, contexts
│   │   │   ├── styles/      # Tailwind, global styles
│   │   │   └── types/       # TypeScript types
│   │   ├── public/          # Static assets
│   │   ├── package.json
│   │   ├── tsconfig.json
│   │   ├── next.config.js
│   │   ├── tailwind.config.ts
│   │   └── .env.example
│   └── api/                 # API routes (integrated in web/app/api)
├── packages/
│   ├── contracts/           # Shared TypeScript contracts (Zod schemas)
│   │   ├── src/
│   │   │   ├── api/         # API contracts
│   │   │   ├── agent/       # Agent engine contracts
│   │   │   ├── execution/   # Execution engine contracts
│   │   │   ├── inference/   # Inference engine contracts
│   │   │   ├── model/       # Model engine contracts
│   │   │   ├── provider/    # Provider adapter contracts
│   │   │   ├── runtime/     # Native runtime contracts
│   │   │   ├── registry/    # Model/Package registry contracts
│   │   │   ├── context/     # Context engine contracts
│   │   │   ├── memory/      # Memory engine contracts
│   │   │   ├── tool/        # Tool engine contracts
│   │   │   ├── workflow/    # Workflow engine contracts
│   │   │   ├── plugin/      # Plugin engine contracts
│   │   │   ├── skill/       # Skill engine contracts
│   │   │   ├── mcp/         # MCP adapter contracts
│   │   │   ├── hook/        # Hook engine contracts
│   │   │   ├── rule/        # Rule engine contracts
│   │   │   ├── storage/     # Storage provider contracts
│   │   │   ├── compute/     # Compute provider contracts
│   │   │   └── recovery/    # Recovery engine contracts
│   │   └── package.json
│   ├── ui/                  # Shared UI components
│   │   ├── src/components/
│   │   └── package.json
│   └── config/              # Shared configuration (ESLint, Prettier, TSConfig)
├── infrastructure/
│   ├── cloudflare/          # Cloudflare Workers/Pages config
│   ├── docker/              # Docker files for local/production
│   └── github-actions/      # CI/CD workflows
├── docs/
│   ├── ARCHITECTURE.md
│   ├── API_CONTRACTS.md
│   ├── DEPLOYMENT.md
│   └── DEVELOPMENT_GUIDE.md
├── .github/
│   └── workflows/
├── .gitignore
├── .env.example
├── package.json             # Root workspace (pnpm/turbo)
├── pnpm-workspace.yaml
├── turbo.json
├── tsconfig.base.json
├── README.md
├── PROJECT_STATUS.md
├── ROADMAP.md
├── REPOSITORIES.md
├── COPYRIGHT.md
├── THIRD_PARTY_NOTICES.md
├── DEPENDENCIES.md
├── MODEL_LICENSES.md
└── LICENSE_POLICY.md
```

---

## 📋 Contratos Principais

### API Endpoints (v1)

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| GET | `/api/health` | Health check básico |
| GET | `/api/status` | Status detalhado do sistema |
| GET | `/v1/models` | Listar modelos disponíveis |
| POST | `/v1/chat/completions` | Chat completion (streaming) |
| POST | `/v1/embeddings` | Gerar embeddings |
| GET | `/v1/agents` | Listar agentes |
| POST | `/v1/agents/execute` | Executar agente |
| GET | `/v1/tools` | Listar ferramentas |
| POST | `/v1/tools/execute` | Executar ferramenta |
| GET | `/v1/providers` | Listar providers |
| GET | `/v1/plugins` | Listar plugins |
| GET | `/v1/skills` | Listar skills |
| GET | `/v1/mcp` | Listar servidores MCP |

### Internal Contracts (packages/contracts)

- **AgentEngine**: `plan()`, `execute()`, `observe()`, `reflect()`
- **ExecutionEngine**: `runCommand()`, `readFile()`, `writeFile()`, `editFile()`
- **InferenceEngine**: `complete()`, `stream()`, `embed()`, `cancel()`
- **ModelEngine**: `load()`, `unload()`, `list()`, `getInfo()`
- **ModelProvider**: `fetchModels()`, `resolveModel()`, `validateLicense()`
- **NativeRuntime**: `init()`, `loadModel()`, `infer()`, `unload()`
- **ModelRegistry**: `register()`, `resolve()`, `verifyChecksum()`, `getManifest()`
- **PackageRegistry**: `cache()`, `resolve()`, `verify()`, `buildOffline()`
- **ContextEngine**: `build()`, `compress()`, `retrieve()`, `summarize()`
- **MemoryEngine**: `store()`, `recall()`, `search()`, `consolidate()`
- **ToolEngine**: `register()`, `execute()`, `validate()`, `list()`
- **WorkflowEngine**: `define()`, `execute()`, `pause()`, `resume()`
- **PluginEngine**: `load()`, `unload()`, `registerHook()`, `executeHook()`
- **SkillEngine**: `load()`, `execute()`, `validate()`
- **McpEngine**: `connect()`, `listTools()`, `callTool()`, `disconnect()`
- **HookEngine**: `register()`, `trigger()`, `unregister()`
- **RuleEngine**: `evaluate()`, `register()`, `list()`
- **StorageProvider**: `read()`, `write()`, `delete()`, `list()`
- **ComputeProvider**: `allocate()`, `deallocate()`, `execute()`, `status()`
- **RecoveryEngine**: `backup()`, `restore()`, `verify()`, `schedule()`

---

## 🚀 Quick Start

### Pré-requisitos

- Node.js 20+
- pnpm 9+
- Git

### Instalação

```bash
# Clone
git clone https://github.com/alfredo1995/ai-hub-vendor.git
cd ai-hub-vendor

# Install dependencies
pnpm install

# Build all packages
pnpm build

# Development
pnpm dev

# Production build
pnpm build:prod
```

### Variáveis de Ambiente

```bash
cp apps/web/.env.example apps/web/.env.local
# Edite apps/web/.env.local com suas configurações
```

---

## 🧪 Testes

```bash
# Unit tests
pnpm test

# Integration tests
pnpm test:integration

# E2E tests
pnpm test:e2e

# Type checking
pnpm typecheck

# Linting
pnpm lint
```

---

## 📦 Deploy

### Cloudflare Pages (Camada de Controle)

```bash
# Build
pnpm build:cloudflare

# Deploy
pnpm deploy:cloudflare
```

### Docker (Camada Computacional)

```bash
docker build -t ai-hub-vendor-runtime ./infrastructure/docker
docker run -d -p 8080:8080 ai-hub-vendor-runtime
```

---

## 📁 Estrutura de Diretórios Inicial

```
ai-hub-vendor/
├── apps/web/src/
│   ├── app/
│   │   ├── (auth)/
│   │   │   ├── login/
│   │   │   └── register/
│   │   ├── (dashboard)/
│   │   │   ├── chat/
│   │   │   ├── history/
│   │   │   ├── agents/
│   │   │   ├── models/
│   │   │   ├── providers/
│   │   │   ├── tools/
│   │   │   ├── plugins/
│   │   │   ├── skills/
│   │   │   ├── mcp/
│   │   │   ├── hooks/
│   │   │   ├── rules/
│   │   │   ├── infrastructure/
│   │   │   ├── system-status/
│   │   │   └── settings/
│   │   ├── api/
│   │   │   ├── health/
│   │   │   ├── status/
│   │   │   └── v1/
│   │   │       ├── models/
│   │   │       ├── chat/
│   │   │       ├── embeddings/
│   │   │       ├── agents/
│   │   │       ├── tools/
│   │   │       ├── providers/
│   │   │       ├── plugins/
│   │   │       ├── skills/
│   │   │       └── mcp/
│   │   ├── layout.tsx
│   │   ├── page.tsx
│   │   └── globals.css
│   ├── components/
│   │   ├── ui/
│   │   ├── chat/
│   │   ├── sidebar/
│   │   ├── layout/
│   │   └── forms/
│   ├── lib/
│   │   ├── api/
│   │   ├── auth/
│   │   ├── hooks/
│   │   ├── contexts/
│   │   └── utils/
│   └── types/
├── packages/contracts/src/
│   └── (contracts conforme listado acima)
└── packages/ui/src/components/
```

---

## 🔗 Repositórios Relacionados

| Repositório | Responsabilidade |
|-------------|------------------|
| [ai-hub-vendor-core](https://github.com/alfredo1995/ai-hub-vendor-core) | Motor próprio do agente |
| [ai-hub-vendor-runtime](https://github.com/alfredo1995/ai-hub-vendor-runtime) | Runtime nativo e inferência |
| [ai-hub-vendor-models](https://github.com/alfredo1995/ai-hub-vendor-models) | Registro e gerenciamento de modelos |
| [ai-hub-vendor-vendor](https://github.com/alfredo1995/ai-hub-vendor-vendor) | Dependências externas arquivadas |
| [ai-hub-vendor-tools](https://github.com/alfredo1995/ai-hub-vendor-tools) | Ferramentas de execução |
| [ai-hub-vendor-extensions](https://github.com/alfredo1995/ai-hub-vendor-extensions) | Plugins, Skills, MCP, Hooks, Rules, Agents |
| [ai-hub-vendor-sdk](https://github.com/alfredo1995/ai-hub-vendor-sdk) | SDK e contratos públicos |
| [ai-hub-vendor-infrastructure](https://github.com/alfredo1995/ai-hub-vendor-infrastructure) | Infraestrutura e deploy |
| [ai-hub-vendor-recovery](https://github.com/alfredo1995/ai-hub-vendor-recovery) | Backups e recuperação operacional |
| [ai-hub-vendor-packages](https://github.com/alfredo1995/ai-hub-vendor-packages) | Registro de pacotes e dependências |
| [ai-hub-vendor-survival-tests](https://github.com/alfredo1995/ai-hub-vendor-survival-tests) | Testes de independência tecnológica |

---

## 📄 Licenciamento

Código original: **Proprietário** — Todos os direitos reservados.

Componentes de terceiros: Ver [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) e [DEPENDENCIES.md](DEPENDENCIES.md).

---

## 📊 Status do Projeto

Ver [PROJECT_STATUS.md](PROJECT_STATUS.md) para o estado atual de implementação.

---

## 🗺️ Roadmap

Ver [ROADMAP.md](ROADMAP.md) para o cronograma oficial das etapas 00-06.
