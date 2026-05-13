#!/bin/bash

# =====================================================
# 🔍 SCRIPT DE VALIDAÇÃO - BuffetOS
# Verifica todos os arquivos antes de fazer push no GitHub
# =====================================================

set -e

echo ""
echo "╔══════════════════════════════════════════════════════╗"
echo "║  🔍 VALIDAÇÃO DO PROJETO - BuffetOS               ║"
echo "║  Verificando arquivos, sintaxe e conflitos...      ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""

BASE_PATH="/workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant"
ERRORS=0
WARNINGS=0

# Cores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# =====================================================
# 1. VERIFICAR ARQUIVOS CRIADOS/MODIFICADOS
# =====================================================

echo -e "${BLUE}[1/5] Verificando arquivos...${NC}"
echo ""

FILES_TO_CHECK=(
  # Backend Models
  "$BASE_PATH/backend/models/teamModels.js"
  
  # Backend Routes
  "$BASE_PATH/backend/routes/teamRoutes.js"
  
  # Backend Migrations
  "$BASE_PATH/backend/migrations/create_team_table.sql"
  
  # Backend App
  "$BASE_PATH/backend/app.js"
  
  # Backend Config
  "$BASE_PATH/backend/.env"
  "$BASE_PATH/backend/create-test-user.js"
  
  # Frontend Components
  "$BASE_PATH/app/buffet/Team.jsx"
  "$BASE_PATH/app/buffet/Dashboard.jsx"
  "$BASE_PATH/app/components/Sidebar.jsx"
  "$BASE_PATH/app/dashboard/page.jsx"
  
  # Frontend Config
  "$BASE_PATH/.env.local"
)

for file in "${FILES_TO_CHECK[@]}"; do
  if [ -f "$file" ]; then
    echo -e "${GREEN}✅ ${file##*/}${NC}"
  else
    echo -e "${RED}❌ FALTANDO: $file${NC}"
    ERRORS=$((ERRORS + 1))
  fi
done

echo ""

# =====================================================
# 2. VERIFICAR SINTAXE JS/JSX
# =====================================================

echo -e "${BLUE}[2/5] Verificando sintaxe JavaScript...${NC}"
echo ""

JS_FILES=(
  "$BASE_PATH/backend/models/teamModels.js"
  "$BASE_PATH/backend/routes/teamRoutes.js"
  "$BASE_PATH/backend/create-test-user.js"
  "$BASE_PATH/app/buffet/Team.jsx"
  "$BASE_PATH/app/buffet/Dashboard.jsx"
  "$BASE_PATH/app/components/Sidebar.jsx"
  "$BASE_PATH/app/dashboard/page.jsx"
)

for file in "${JS_FILES[@]}"; do
  if [ -f "$file" ]; then
    if node -c "$file" 2>/dev/null; then
      echo -e "${GREEN}✅ $(basename $file)${NC}"
    else
      echo -e "${RED}❌ ERRO DE SINTAXE: $(basename $file)${NC}"
      node -c "$file"
      ERRORS=$((ERRORS + 1))
    fi
  fi
done

echo ""

# =====================================================
# 3. VERIFICAR IMPORTS E DEPENDÊNCIAS
# =====================================================

echo -e "${BLUE}[3/5] Verificando imports e dependências...${NC}"
echo ""

# Verificar se teamRoutes é importado em app.js
if grep -q "require.*teamRoutes" "$BASE_PATH/backend/app.js"; then
  echo -e "${GREEN}✅ teamRoutes importado em app.js${NC}"
else
  echo -e "${YELLOW}⚠️  teamRoutes NÃO importado em app.js${NC}"
  WARNINGS=$((WARNINGS + 1))
fi

# Verificar se team está registrado nas rotas
if grep -q "app.use.*api/team" "$BASE_PATH/backend/app.js"; then
  echo -e "${GREEN}✅ Rota /api/team registrada${NC}"
else
  echo -e "${RED}❌ Rota /api/team NÃO registrada${NC}"
  ERRORS=$((ERRORS + 1))
fi

# Verificar imports no dashboard page.jsx
if grep -q "BuffetDashboard\|BuffetTeam" "$BASE_PATH/app/dashboard/page.jsx"; then
  echo -e "${GREEN}✅ Dashboard e Team importados${NC}"
else
  echo -e "${RED}❌ Dashboard ou Team NÃO importados${NC}"
  ERRORS=$((ERRORS + 1))
fi

# Verificar se o Dashboard é adicionado aos modulePages
if grep -q "dashboard.*BuffetDashboard\|BuffetDashboard.*dashboard" "$BASE_PATH/app/dashboard/page.jsx"; then
  echo -e "${GREEN}✅ Dashboard adicionado aos modulePages${NC}"
else
  echo -e "${RED}❌ Dashboard NÃO adicionado aos modulePages${NC}"
  ERRORS=$((ERRORS + 1))
fi

echo ""

# =====================================================
# 4. VERIFICAR ARQUIVOS .env
# =====================================================

echo -e "${BLUE}[4/5] Verificando configurações (.env)...${NC}"
echo ""

if [ -f "$BASE_PATH/backend/.env" ]; then
  if grep -q "DATABASE_URL" "$BASE_PATH/backend/.env"; then
    echo -e "${GREEN}✅ DATABASE_URL definida${NC}"
  else
    echo -e "${YELLOW}⚠️  DATABASE_URL não definida em .env${NC}"
    WARNINGS=$((WARNINGS + 1))
  fi
  
  if grep -q "NODE_ENV" "$BASE_PATH/backend/.env"; then
    echo -e "${GREEN}✅ NODE_ENV definida${NC}"
  else
    echo -e "${YELLOW}⚠️  NODE_ENV não definida${NC}"
    WARNINGS=$((WARNINGS + 1))
  fi
else
  echo -e "${RED}❌ .env não encontrado${NC}"
  ERRORS=$((ERRORS + 1))
fi

if [ -f "$BASE_PATH/.env.local" ]; then
  if grep -q "NEXT_PUBLIC_API_URL" "$BASE_PATH/.env.local"; then
    echo -e "${GREEN}✅ NEXT_PUBLIC_API_URL definida${NC}"
  else
    echo -e "${YELLOW}⚠️  NEXT_PUBLIC_API_URL não definida${NC}"
    WARNINGS=$((WARNINGS + 1))
  fi
else
  echo -e "${YELLOW}⚠️  .env.local não encontrado (opcional)${NC}"
fi

echo ""

# =====================================================
# 5. VERIFICAR CONFLITOS COM GIT
# =====================================================

echo -e "${BLUE}[5/5] Verificando conflitos com Git...${NC}"
echo ""

cd /workspaces/buffetos-04

# Verificar se há mudanças não comitadas
if git status --porcelain | grep -q "^M\|^A\|^D"; then
  echo -e "${GREEN}✅ Existem mudanças prontas para commit${NC}"
  echo ""
  echo "Mudanças detectadas:"
  git status --short | head -20
else
  echo -e "${YELLOW}⚠️  Nenhuma mudança detectada${NC}"
fi

echo ""

# Verificar conflitos merge
if grep -r "<<<<<<< HEAD\|======\|>>>>>>>" "$BASE_PATH" 2>/dev/null | grep -E "\.(js|jsx|json|sql):" >/dev/null; then
  echo -e "${RED}❌ CONFLITOS DE MERGE DETECTADOS!${NC}"
  grep -r "<<<<<<< HEAD\|======\|>>>>>>>" "$BASE_PATH" 2>/dev/null | grep -E "\.(js|jsx|json|sql):"
  ERRORS=$((ERRORS + 1))
else
  echo -e "${GREEN}✅ Nenhum conflito de merge${NC}"
fi

echo ""

# =====================================================
# RESUMO
# =====================================================

echo "╔══════════════════════════════════════════════════════╗"
echo "║  📊 RESUMO DA VALIDAÇÃO                            ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""
echo -e "✅ Verificações OK"
echo -e "${YELLOW}⚠️  Avisos: $WARNINGS${NC}"
echo -e "${RED}❌ Erros: $ERRORS${NC}"
echo ""

if [ $ERRORS -eq 0 ]; then
  echo -e "${GREEN}✨ TUDO OK! Pronto para fazer push no GitHub!${NC}"
  echo ""
  echo "Próximos passos:"
  echo "  1. git status"
  echo "  2. git add ."
  echo "  3. git commit -m 'feat: Dashboard e Gerenciamento de Equipe'"
  echo "  4. git push origin main"
  echo ""
  exit 0
else
  echo -e "${RED}⚠️  Existem erros que precisam ser corrigidos!${NC}"
  echo ""
  exit 1
fi
