# ⚙️ INSTRUÇÕES PARA RODAR O SISTEMA

## ⚠️ Problema Detectado
O terminal automático está com problemas de conexão. Use o terminal manual do VS Code.

## 🔧 Como Proceder

### Passo 1: Abrir Terminal no VS Code
Pressione: **Ctrl + `** (backtick)

Isso abre um novo terminal no VS Code integrado.

### Passo 2: Rodar o Setup (Opcional)
```bash
bash /workspaces/buffetos-04/setup.sh
```

Isso vai instalar as dependências se necessário.

---

## 🚀 Iniciar o Sistema

### Terminal 1 - Backend (porta 5000)
```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend
npm start
```

**Você deve ver:**
```
✓ Conectado ao Banco de Dados
✓ CRM rodando na porta 5000
```

❗ **Se receber erro "DATABASE_URL"**: O PostgreSQL não está rodando
- Verificar se há um PostgreSQL local em `localhost:5432`
- Ou ajustar `.env` com a URL correta do banco

---

### Terminal 2 - Frontend (porta 3001)
Abra OUTRO terminal: **Ctrl + `** (novamente)

```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant
npm run dev
```

**Você deve ver:**
```
✓ ready - started server on 0.0.0.0:3001
```

---

## 🌐 Acessar a Aplicação

Abra o navegador e acesse:
```
http://localhost:3001
```

---

## 📋 Checklist

- [ ] Terminal 1 rodando Backend (porta 5000)
- [ ] Terminal 2 rodando Frontend (porta 3001)
- [ ] Navegador acessa `http://localhost:3001`
- [ ] Você vê a página de Dashboard com 4 cartões de métricas
- [ ] Menu lateral mostra: Dashboard, Eventos, Orçamento, Financeiro, Equipe

---

## 🆘 Troubleshooting

### Backend não conecta ao banco de dados
**Erro:** `DATABASE_URL não definida nas variáveis de ambiente`

**Solução:**
```bash
# Verificar o arquivo .env
cat /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend/.env

# Deve conter algo como:
# DATABASE_URL=postgresql://postgres:postgres@localhost:5432/buffetdb
```

Se tiver um PostgreSQL diferente, edite o `.env` com as credenciais corretas.

### Frontend não conecta ao backend
**Erro:** `network error` nos logs do navegador

**Solução:**
- Verificar se backend está rodando em porta 5000
- Verificar se `.env.local` contém `NEXT_PUBLIC_API_URL=http://localhost:5000`

### Porta já está em uso
**Erro:** `Error: listen EADDRINUSE :::5000`

**Solução:**
```bash
# Encontrar processo usando a porta
lsof -i :5000

# Matar o processo (substituir PID)
kill -9 <PID>

# Ou usar porta diferente
npm start -- --port 5001
```

---

## 📁 Arquivos Criados/Modificados

### Frontend
- ✅ `/app/components/Sidebar.jsx` - Removidos emojis
- ✅ `/app/buffet/Dashboard.jsx` - Novo: visão geral com métricas
- ✅ `/app/buffet/Team.jsx` - Novo: gerenciamento de equipe
- ✅ `/app/dashboard/page.jsx` - Integrado Team e Dashboard

### Backend
- ✅ `/backend/models/teamModels.js` - Novo: model da equipe
- ✅ `/backend/routes/teamRoutes.js` - Novo: rotas CRUD
- ✅ `/backend/migrations/create_team_table.sql` - Novo: tabela do banco
- ✅ `/backend/app.js` - Registrado rota `/api/team`
- ✅ `/backend/.env` - Configurações de banco

---

## ✨ Novidades Implementadas

### Dashboard
- 📊 Cartão: Total de Orçamentos
- 📅 Cartão: Total de Eventos
- 💰 Cartão: Receita Total (em R$)
- 👥 Cartão: Membros da Equipe
- 🔘 Botões de ações rápidas para navegar

### Equipe
- ➕ Formulário para adicionar membros
- 📝 Campos: Nome, CPF, RG, Email, Chave PIX, Função
- 📋 Tabela listando todos os membros
- ✏️ Botão para editar cada membro
- 🗑️ Botão para remover membros

### Menu Lateral
- ❌ Removidos emojis
- ❌ Removida opção "Agenda"
- ❌ Removida opção "Relatórios"
- ❌ Removida opção "Configurações"
- ✅ Mantidas 5 opções: Dashboard, Eventos, Orçamento, Financeiro, Equipe

---

## 🔗 Rotas de API

```
GET    /api/team              - Listar membros
GET    /api/team/:id          - Buscar membro
POST   /api/team              - Criar membro
PUT    /api/team/:id          - Atualizar membro
DELETE /api/team/:id          - Deletar membro
```

---

Qualquer dúvida ou erro, consulte este arquivo!
