#!/bin/bash

# Diagnóstico do Sistema BuffetOS

echo "========================================="
echo "   🔍 DIAGNÓSTICO DO SISTEMA"
echo "========================================="
echo ""

# Node.js
echo "1️⃣  Node.js"
echo "   Versão: $(node --version 2>/dev/null || echo '❌ Não instalado')"
echo "   npm: $(npm --version 2>/dev/null || echo '❌ Não instalado')"
echo ""

# Diretórios
echo "2️⃣  Diretórios"
BACKEND_PATH="/workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend"
FRONTEND_PATH="/workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant"

if [ -d "$BACKEND_PATH" ]; then
    echo "   ✅ Backend: $BACKEND_PATH"
    echo "   📦 node_modules: $([ -d \"$BACKEND_PATH/node_modules\" ] && echo '✅ Instalado' || echo '❌ Não instalado')"
else
    echo "   ❌ Backend não encontrado"
fi

if [ -d "$FRONTEND_PATH" ]; then
    echo "   ✅ Frontend: $FRONTEND_PATH"
    echo "   📦 node_modules: $([ -d \"$FRONTEND_PATH/node_modules\" ] && echo '✅ Instalado' || echo '❌ Não instalado')"
else
    echo "   ❌ Frontend não encontrado"
fi
echo ""

# Arquivos .env
echo "3️⃣  Arquivos de Configuração"
BACKEND_ENV="$BACKEND_PATH/.env"
if [ -f "$BACKEND_ENV" ]; then
    echo "   ✅ Backend .env encontrado"
    echo "   DATABASE_URL: $(grep DATABASE_URL $BACKEND_ENV || echo 'Não definido')"
else
    echo "   ❌ Backend .env não encontrado"
fi

FRONTEND_ENV="$FRONTEND_PATH/.env.local"
if [ -f "$FRONTEND_ENV" ]; then
    echo "   ✅ Frontend .env.local encontrado"
else
    echo "   ⚠️  Frontend .env.local não encontrado (opcional)"
fi
echo ""

# Portas
echo "4️⃣  Portas"
echo "   Verificando se portas estão disponíveis..."
if command -v lsof &> /dev/null; then
    BACKEND_USED=$(lsof -i :5000 2>/dev/null | wc -l)
    FRONTEND_USED=$(lsof -i :3001 2>/dev/null | wc -l)
    echo "   Porta 5000: $([ $BACKEND_USED -gt 1 ] && echo '⚠️  Em uso' || echo '✅ Disponível')"
    echo "   Porta 3001: $([ $FRONTEND_USED -gt 1 ] && echo '⚠️  Em uso' || echo '✅ Disponível')"
else
    echo "   ℹ️  lsof não disponível, não é possível verificar"
fi
echo ""

# Arquivos recém-criados
echo "5️⃣  Arquivos Criados Recentemente"
echo "   ✅ $([ -f \"$BACKEND_PATH/models/teamModels.js\" ] && echo 'teamModels.js' || echo '❌ teamModels.js')"
echo "   ✅ $([ -f \"$BACKEND_PATH/routes/teamRoutes.js\" ] && echo 'teamRoutes.js' || echo '❌ teamRoutes.js')"
echo "   ✅ $([ -f \"$FRONTEND_PATH/app/buffet/Team.jsx\" ] && echo 'Team.jsx' || echo '❌ Team.jsx')"
echo "   ✅ $([ -f \"$FRONTEND_PATH/app/buffet/Dashboard.jsx\" ] && echo 'Dashboard.jsx' || echo '❌ Dashboard.jsx')"
echo ""

echo "========================================="
echo "   ✅ Diagnóstico Concluído"
echo "========================================="
echo ""
echo "Próximas etapas:"
echo "1. Ensure Node.js está instalado"
echo "2. Rodar: bash /workspaces/buffetos-04/setup.sh"
echo "3. Seguir instruções em /workspaces/buffetos-04/COMO_RODAR.md"
