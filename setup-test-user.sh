#!/bin/bash

# Script para criar usuário de teste - Execute este arquivo!
# bash /workspaces/buffetos-04/setup-test-user.sh

cd /workspaces/buffetos-04/Chronostek_BuffetOS-main/saas-multitenant/backend

echo "========================================="
echo "   👤 Criando Usuário de Teste"
echo "========================================="
echo ""

node create-test-user.js
