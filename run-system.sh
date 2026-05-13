#!/bin/bash

# Cores para output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

BASE_PATH="/workspaces/buffet/Chronostek_BuffetOS-main/saas-multitenant"

echo -e "${BLUE}Starting backend...${NC}"
cd "$BASE_PATH/backend"
echo -e "${GREEN}Backend directory: $(pwd)${NC}"
npm start &
BACKEND_PID=$!

sleep 3

echo -e "${BLUE}Starting frontend...${NC}"
cd "$BASE_PATH"
echo -e "${GREEN}Frontend directory: $(pwd)${NC}"
npm run dev &
FRONTEND_PID=$!

echo -e "${GREEN}Backend PID: $BACKEND_PID${NC}"
echo -e "${GREEN}Frontend PID: $FRONTEND_PID${NC}"

# Keep script running
wait
