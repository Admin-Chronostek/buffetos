# 🍽️ BuffetOS - Sistema de CRM para Buffet

## 🎯 O que foi feito?

Implementei uma redesign completa da interface com foco na visão geral do negócio:

### ✨ **Dashboard** (Nova página principal)
Mostra métricas importantes em tempo real:
- 📋 Total de Orçamentos
- 📅 Total de Eventos  
- 💰 Receita Total (em R$)
- 👥 Membros da Equipe

### 👥 **Gerenciamento de Equipe** (Novo módulo)
Cadastro simples de membros com:
- **Nome** - Nome completo do funcionário
- **CPF** - Documento de identidade
- **RG** - Registro Geral
- **Email** - Contato eletrônico
- **Chave PIX** - Para pagamentos
- **Função** - Garcom, Cozinha, Churrasqueiro, etc.

### 🎨 **Menu Lateral Simplificado**
Apenas 5 opções principais (sem emojis):
1. Dashboard
2. Eventos
3. Orçamento
4. Financeiro
5. Equipe

---

## 🚀 Como Rodar

### Pré-requisitos
- Node.js 16+ instalado
- PostgreSQL rodando (ou banco de dados configurado)

### Método 1: Manual (Recomendado)

Abra **2 terminais** no VS Code (Ctrl + `):

**Terminal 1 - Backend:**
```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend
npm install
npm start
```

**Terminal 2 - Frontend:**
```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant
npm install
npm run dev
```

**Depois acesse:** http://localhost:3001

### Método 2: Automático
```bash
bash /workspaces/buffetos-04/setup.sh
```

---

## 📁 Arquivos Criados/Modificados

### Backend
```
✅ backend/models/teamModels.js          - Model para equipe
✅ backend/routes/teamRoutes.js          - Rotas CRUD (/api/team)
✅ backend/migrations/create_team_table.sql - Tabela no banco
✅ backend/.env                          - Configurações
✅ backend/app.js                        - Integrado teamRoutes
```

### Frontend
```
✅ app/buffet/Dashboard.jsx              - Dashboard com métricas
✅ app/buffet/Team.jsx                   - Gerenciamento de equipe
✅ app/components/Sidebar.jsx            - Menu simplificado
✅ app/dashboard/page.jsx                - Integração das rotas
✅ .env.local                            - Configurações
```

---

## 📊 Banco de Dados

### Tabela: `team_members`
```sql
id (UUID) - Identificador único
tenant_id (UUID) - Tenant do usuário
nome (VARCHAR) - Nome do membro
cpf (VARCHAR) - CPF (único por tenant)
rg (VARCHAR) - RG
email (VARCHAR) - Email
chave_pix (VARCHAR) - Chave PIX
funcao (VARCHAR) - Função/Cargo
is_active (BOOLEAN) - Ativo?
created_at (TIMESTAMP) - Data de criação
updated_at (TIMESTAMP) - Última atualização
```

---

## 🔌 API Endpoints

### Equipe
```
GET    /api/team                 - Listar todos os membros
GET    /api/team/:id             - Buscar membro específico
POST   /api/team                 - Criar novo membro
PUT    /api/team/:id             - Atualizar membro
DELETE /api/team/:id             - Deletar membro
```

### Exemplo de requisição (Create)
```bash
curl -X POST http://localhost:5000/api/team \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "João Silva",
    "cpf": "123.456.789-00",
    "rg": "12.345.678-0",
    "email": "joao@buffet.com",
    "chave_pix": "joao@pix.com",
    "funcao": "Garcom"
  }'
```

---

## 🆘 Ajuda

### Dashboard não carrega métricas
- Verifique se backend está rodando (porta 5000)
- Verifique console do navegador (F12)

### Não consegue cadastrar membro
- Confirmar que está logado
- Verificar se tenant_id está correto
- Revisar console do backend para erros

### Erro de conexão ao banco
- Verificar credenciais em `backend/.env`
- Confirmar PostgreSQL está rodando
- Usar: `psql postgresql://user:pass@localhost:5432/db`

---

## 📝 Próximos Passos Sugeridos

1. [ ] Implementar autenticação (login)
2. [ ] Criar dashboard com gráficos de receita
3. [ ] Integrar Whatsapp para notificações
4. [ ] Adicionar relatórios em PDF
5. [ ] Criar integração com sistema de pagamento
6. [ ] Adicionar permissões por função

---

## 📞 Arquivos de Suporte

- **COMO_RODAR.md** - Instruções detalhadas
- **STARTUP_GUIDE.md** - Guia de inicialização
- **setup.sh** - Script de instalação
- **diagnostico.sh** - Script de diagnóstico

---

**Última atualização:** 13/05/2026
**Status:** ✅ Pronto para teste
