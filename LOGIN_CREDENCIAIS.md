# 🎯 CREDENCIAIS DE TESTE - ACESSO RÁPIDO

## ⚡ Para Acessar o Dashboard

### URL
```
http://localhost:3001
```

### Credenciais

| Campo | Valor |
|-------|-------|
| 📧 Email | `admin@teste.com` |
| 🔑 Senha | `Teste123!` |

---

## 🚀 Passos para Entrar

1. Abra: **http://localhost:3001**
2. Clique em "Fazer Login" ou "Entrar"
3. Digite o **Email**: `admin@teste.com`
4. Digite a **Senha**: `Teste123!`
5. Clique em "Entrar" ou "Login"

---

## 📌 IMPORTANTE

Se você vir erro de "Credenciais inválidas", significa que o usuário ainda não foi criado.

### Para Criar o Usuário de Teste

Abra um terminal (Ctrl + `) e execute:

```bash
cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend
node create-test-user.js
```

Você verá:
```
✨ USUÁRIO DE TESTE CRIADO COM SUCESSO!
```

---

## ✅ Checklist para Usar

- [ ] Backend rodando em porta 5000 (`npm start`)
- [ ] Frontend rodando em porta 3001 (`npm run dev`)
- [ ] Executei `node create-test-user.js`
- [ ] Abri `http://localhost:3001`
- [ ] Digitei `admin@teste.com`
- [ ] Digitei `Teste123!`

---

## 🎨 O que Você Verá Após Entrar

### Dashboard (Página Inicial)
```
┌─────────────────────────────────────┐
│  📊 Visão Geral                     │
├─────────────────────────────────────┤
│ ┌──────────┐ ┌──────────┐          │
│ │ 📋  0    │ │ 📅  0    │          │
│ │Orçamentos│ │ Eventos  │          │
│ └──────────┘ └──────────┘          │
│ ┌──────────┐ ┌──────────┐          │
│ │ 💰  R$0  │ │ 👥  3    │          │
│ │ Receita  │ │ Equipe   │          │
│ └──────────┘ └──────────┘          │
│                                     │
│ [Ver Orçamentos] [Ver Eventos]     │
│ [Financeiro]     [Gerenciar Equipe]│
└─────────────────────────────────────┘
```

### Menu Lateral
```
🍽️ ChronosTek
CRM Buffet
─────────────────
Dashboard ← Você está aqui
Eventos
Orçamento
Financeiro
Equipe
─────────────────
Suporte
```

### Se Clicar em "Equipe"
```
┌─────────────────────────────────────┐
│  👥 Equipe                          │
│  [+ Adicionar Membro]               │
├─────────────────────────────────────┤
│ Nome              Função    Ações    │
├─────────────────────────────────────┤
│ João da Silva     Garcom    [✏️] [🗑️] │
│ Maria da Cozinha  Cozinha   [✏️] [🗑️] │
│ Carlos Churrasco  Churras.  [✏️] [🗑️] │
└─────────────────────────────────────┘
```

---

## 🔐 Segurança

⚠️ **ATENÇÃO!** Estas são credenciais de **TESTE APENAS**.

- ❌ Não use em produção
- ❌ Não compartilhe a senha
- ✅ Crie novos usuários para cada pessoa

---

## 🆘 Se Algo Deu Errado

### Erro: "Credenciais inválidas"
→ Execute: `node create-test-user.js`

### Erro: "Cannot connect to backend"
→ Verifique se backend está rodando na porta 5000

### Erro: "Database connection error"
→ Verifique se PostgreSQL está rodando

---

## 📞 Precisa de Mais?

- **Como Rodar o Sistema**: Veja `COMO_RODAR.md`
- **Instruções Detalhadas**: Veja `USUARIO_TESTE.md`
- **Visão Geral do Projeto**: Veja `README_NOVO.md`

---

**Pronto! Você está com tudo que precisa para começar! 🎉**
