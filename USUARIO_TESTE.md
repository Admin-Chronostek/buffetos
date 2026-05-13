# 👤 Usuário de Teste para o Dashboard

## ⚡ Método Rápido (Recomendado)

Se o backend já está rodando, execute em **Terminal 3**:

```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend
node create-test-user.js
```

Você verá:
```
✨ USUÁRIO DE TESTE CRIADO COM SUCESSO!
========================================
📊 Tenant ID: xxx-xxx-xxx
👤 Usuário: Admin Teste
📧 Email: admin@teste.com
🔑 Senha: Teste123!
🎯 Role: admin

🌐 Acesse: http://localhost:3001
📧 Digite o email: admin@teste.com
🔑 Digite a senha: Teste123!
```

---

## 📝 Credentials de Teste

| Campo | Valor |
|-------|-------|
| **Email** | `admin@teste.com` |
| **Senha** | `Teste123!` |
| **Role** | Admin |
| **Tenant** | Buffet Teste |

---

## 🎁 O que é Criado

Quando você executa o script, ele cria:

✅ **1 Tenant** (Empresa)
- Nome: "Buffet Teste"
- Email: buffet@teste.com

✅ **1 Usuário Admin**
- Nome: "Admin Teste"
- Email: admin@teste.com
- Papel: Admin (acesso total)

✅ **3 Membros da Equipe de Exemplo**
1. João da Silva (Garcom)
2. Maria da Cozinha (Cozinha)
3. Carlos Churrasco (Churrasqueiro)

---

## 🚀 Como Usar

### 1. Iniciar o Backend
```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend
npm start
```

### 2. Criar Usuário de Teste (em outro terminal)
```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend
node create-test-user.js
```

### 3. Iniciar o Frontend (em terceiro terminal)
```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant
npm run dev
```

### 4. Acessar a Aplicação
- Abra: **http://localhost:3001**
- Email: **admin@teste.com**
- Senha: **Teste123!**

---

## ✨ O que Você Verá

Ao fazer login, você acessa:

🎨 **Dashboard Principal**
- 📊 Cartão: Orçamentos
- 📅 Cartão: Eventos
- 💰 Cartão: Receita Total
- 👥 Cartão: Membros da Equipe (mostrará 3)

📋 **Menu Lateral**
1. Dashboard ← você está aqui
2. Eventos
3. Orçamento
4. Financeiro
5. Equipe

👥 **Página de Equipe**
Você verá os 3 membros criados automaticamente:
- João da Silva (Garcom)
- Maria da Cozinha (Cozinha)
- Carlos Churrasco (Churrasqueiro)

Você pode adicionar mais membros, editar ou remover!

---

## 🔧 Alternativas

### Se o script não funcionar:

#### Opção 1: Usar SQL direto (PostgreSQL)
```bash
psql postgresql://postgres:postgres@localhost:5432/buffetdb
```

Execute:
```sql
-- 1. Criar tenant
INSERT INTO tenants (name, email, phone, is_active) 
VALUES ('Buffet Teste', 'buffet@teste.com', '(11) 99999-9999', true)
RETURNING id;

-- 2. Copie o ID do tenant acima e use na query abaixo

-- 3. Criar usuário (com senha: Teste123!)
-- IMPORTANTE: Use o tenant_id da query anterior
INSERT INTO users (name, email, password_hash, tenant_id, role, is_active)
VALUES (
  'Admin Teste',
  'admin@teste.com',
  '$2a$10$L9...',  -- Hash de 'Teste123!'
  'TENANT_ID_AQUI',
  'admin',
  true
);
```

#### Opção 2: Usar a API de Registro
```bash
curl -X POST http://localhost:5000/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "tenantName": "Buffet Teste",
    "name": "Admin Teste",
    "email": "admin@teste.com",
    "password": "Teste123!"
  }'
```

---

## 🆘 Troubleshooting

### ❌ "Database connection error"
**Problema:** PostgreSQL não está rodando
**Solução:** 
```bash
# Verificar PostgreSQL
pg_isready -h localhost -p 5432

# Se não estiver rodando, iniciar:
# Em um novo terminal
docker run -d -p 5432:5432 -e POSTGRES_PASSWORD=postgres postgres
```

### ❌ "Tabelas não existem"
**Problema:** Migrations não foram executadas
**Solução:**
1. Verifique se o arquivo `.env` está correto
2. Ejecute as migrations manualmente:
```sql
psql postgresql://postgres:postgres@localhost:5432/buffetdb < \
  /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend/migrations/initial_core_schema.sql
```

### ❌ "ECONNREFUSED"
**Problema:** Backend não está rodando
**Solução:**
```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend
npm start
```

### ❌ "Email already exists"
**Problema:** Usuário já foi criado
**Solução:** Use um email diferente no script

---

## 📊 Database Schema (Referência)

### Tabela: `tenants`
```
id (UUID)
name (VARCHAR)
email (VARCHAR)
phone (VARCHAR)
is_active (BOOLEAN)
```

### Tabela: `users`
```
id (UUID)
tenant_id (UUID)
name (VARCHAR)
email (VARCHAR)
password_hash (TEXT)
role (VARCHAR) - 'admin' ou 'seller'
is_active (BOOLEAN)
```

### Tabela: `team_members`
```
id (UUID)
tenant_id (UUID)
nome (VARCHAR)
cpf (VARCHAR)
rg (VARCHAR)
email (VARCHAR)
chave_pix (VARCHAR)
funcao (VARCHAR)
is_active (BOOLEAN)
```

---

## 🎯 Próximas Ações

Após fazer login, você pode:

1. ✅ Ver o Dashboard com métricas
2. ✅ Acessar a página de Equipe
3. ✅ Cadastrar novos membros
4. ✅ Editar membros existentes
5. ✅ Remover membros

---

**Dúvidas?** Consulte `COMO_RODAR.md` ou `README_NOVO.md`
