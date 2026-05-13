# 🚀 Como Rodar o Sistema BuffetOS

## Pré-requisitos
- Node.js 16+ instalado
- PostgreSQL rodando (verifique a porta e credenciais em `.env`)

## Passos para Iniciar

### 1️⃣ Terminal 1 - Backend
```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend
npm install
npm start
```
Você deve ver:
```
✓ Conectado ao Banco de Dados  
✓ CRM rodando na porta 5000
```

### 2️⃣ Terminal 2 - Frontend
```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant
npm install
npm run dev
```
Você deve ver:
```
✓ ready - started server on 0.0.0.0:3001
```

### 3️⃣ Acessar a Aplicação
Abra no navegador:
```
http://localhost:3001
```

## O que foi criado/modificado:

### ✅ Frontend (saas-multitenant/app)
- **Sidebar.jsx**: Removidos emojis e itens desnecessários
  - Agora mostra: Dashboard, Eventos, Orçamento, Financeiro, Equipe
  
- **buffet/Dashboard.jsx** (NOVO): 
  - Visão geral com 4 cartões de métricas
  - Mostra: Total de Orçamentos, Eventos, Receita, Membros da Equipe
  - Botões de ações rápidas
  
- **buffet/Team.jsx** (NOVO):
  - Formulário para cadastrar membros
  - Campos: Nome, CPF, RG, Email, Chave PIX, Função
  - Lista, edita e remove membros

- **dashboard/page.jsx**: Atualizado com novas rotas
  - Adicionado tab 'dashboard' como padrão
  - Integrado Team e Dashboard

### ✅ Backend (backend)
- **models/teamModels.js** (NOVO): Model para gerenciar equipe
- **routes/teamRoutes.js** (NOVO): Rotas CRUD para equipe
- **migrations/create_team_table.sql** (NOVO): Tabela team_members
- **app.js**: Registrado route `/api/team`

## Endpoints da API (Equipe)

```
GET    /api/team              - Listar todos os membros
GET    /api/team/:id          - Buscar membro específico
POST   /api/team              - Criar novo membro
PUT    /api/team/:id          - Atualizar membro
DELETE /api/team/:id          - Deletar membro
```

## Estrutura da Tabela team_members
```sql
id (UUID)
tenant_id (UUID)
nome (VARCHAR)
cpf (VARCHAR) - Unique por tenant
rg (VARCHAR)
email (VARCHAR)
chave_pix (VARCHAR)
funcao (VARCHAR)
is_active (BOOLEAN)
created_at (TIMESTAMP)
updated_at (TIMESTAMP)
```

## Troubleshooting

**Erro: "Tenant não identificado"**
- Certifique-se de fazer login antes de acessar o dashboard

**Erro: "Conectar ao Banco de Dados"**
- Verifique a conexão PostgreSQL no arquivo `.env` do backend

**Erro: "CORS"**
- Verifique se ambos estão nas portas corretas (5000 backend, 3001 frontend)
