#!/bin/bash

# Script para iniciar o BuffetOS

set -e

WORKDIR="/workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant"

echo "========================================="
echo "   🚀 Iniciando BuffetOS"
echo "========================================="
echo ""

# Verificar Node.js
echo "✓ Verificando Node.js..."
node --version || { echo "❌ Node.js não instalado!"; exit 1; }
npm --version || { echo "❌ npm não instalado!"; exit 1; }

echo ""
echo "========================================="
echo "   📦 Backend"
echo "========================================="

cd "$WORKDIR/backend"
echo "📍 Diretório: $(pwd)"
echo "Installing dependencies..."

if [ ! -d "node_modules" ]; then
  npm install --silent
fi

echo "✓ Backend pronto!"

echo ""
echo "========================================="
echo "   🎨 Frontend"
echo "========================================="

cd "$WORKDIR"
echo "📍 Diretório: $(pwd)"
echo "Installing dependencies..."

if [ ! -d "node_modules" ]; then
  npm install --silent
fi

echo "✓ Frontend pronto!"

echo ""
echo "========================================="
echo "   ✅ Sistema Pronto!"
echo "========================================="
echo ""
echo "Para iniciar, execute em dois terminais:"
echo ""
echo "Terminal 1 (Backend):"
echo "  cd $WORKDIR/backend && npm start"
echo ""
echo "Terminal 2 (Frontend):"
echo "  cd $WORKDIR && npm run dev"
echo ""
echo "Depois acesse: http://localhost:3001"
echo ""
