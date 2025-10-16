#!/bin/bash

set -e

echo "🔄 Reiniciando todo el sistema..."

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color
PRIVATE_KEY="0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80"

# Directorio base
BASE_DIR="/Users/joseviejo/2025/cc/30_eth_database_ecommerce"

echo -e "${YELLOW}📦 Paso 1: Deteniendo aplicaciones...${NC}"

# Matar procesos en puertos específicos
for port in 6001 6002 6003 6004; do
    echo "Deteniendo aplicación en puerto $port..."
    lsof -ti:$port | xargs kill -9 2>/dev/null || echo "  No hay proceso en puerto $port"
done

# Matar Anvil
echo "Deteniendo Anvil..."
pkill -f "anvil" 2>/dev/null || echo "  Anvil no estaba corriendo"

sleep 2

echo -e "${YELLOW}📦 Paso 2: Iniciando Anvil...${NC}"
cd "$BASE_DIR"
anvil > /dev/null 2>&1 &
ANVIL_PID=$!
echo "  Anvil iniciado (PID: $ANVIL_PID)"
sleep 3

echo -e "${YELLOW}📦 Paso 3: Limpiando builds anteriores...${NC}"
cd "$BASE_DIR/stablecoin/sc"
forge clean
cd "$BASE_DIR/sc-ecommerce"
forge clean

echo -e "${YELLOW}📦 Paso 4: Desplegando Stablecoin...${NC}"
cd "$BASE_DIR/stablecoin/sc"
DEPLOY_OUTPUT=$(forge script script/DeployEuroToken.s.sol:DeployEuroToken \
  --rpc-url http://localhost:8545 \
  --broadcast \
  --private-key $PRIVATE_KEY \
  -vv 2>&1)

# Obtener la dirección del contrato desplegado buscando "EuroToken deployed at:"
EURO_TOKEN_ADDRESS=$(echo "$DEPLOY_OUTPUT" | grep "EuroToken deployed at:" | grep -oE '0x[a-fA-F0-9]{40}')
echo "  EuroToken desplegado en: $EURO_TOKEN_ADDRESS"

echo -e "${YELLOW}📦 Paso 5: Desplegando Ecommerce...${NC}"
cd "$BASE_DIR/sc-ecommerce"
DEPLOY_OUTPUT=$(EURO_TOKEN_ADDRESS=$EURO_TOKEN_ADDRESS forge script script/DeployEcommerce.s.sol:DeployEcommerceScript \
  --rpc-url http://localhost:8545 \
  --broadcast \
  --private-key $PRIVATE_KEY \
  -vv 2>&1)

# Obtener la dirección del contrato Ecommerce buscando "Ecommerce deployed at:"
ECOMMERCE_ADDRESS=$(echo "$DEPLOY_OUTPUT" | grep "Ecommerce deployed at:" | grep -oE '0x[a-fA-F0-9]{40}')
echo "  Ecommerce desplegado en: $ECOMMERCE_ADDRESS"

echo -e "${YELLOW}📦 Paso 6: Actualizando variables de entorno...${NC}"

# Actualizar .env.local en compra-stableboin
echo "NEXT_PUBLIC_EUROTOKEN_CONTRACT_ADDRESS=$EURO_TOKEN_ADDRESS" > "$BASE_DIR/stablecoin/compra-stableboin/.env.local"
echo "  Actualizado compra-stableboin/.env.local"

# Actualizar .env.local en pasarela-de-pago
cat > "$BASE_DIR/stablecoin/pasarela-de-pago/.env.local" <<EOF
NEXT_PUBLIC_EUROTOKEN_CONTRACT_ADDRESS=$EURO_TOKEN_ADDRESS
NEXT_PUBLIC_ECOMMERCE_CONTRACT_ADDRESS=$ECOMMERCE_ADDRESS
EOF
echo "  Actualizado pasarela-de-pago/.env.local"

# Actualizar .env.local en web-admin
cat > "$BASE_DIR/web-admin/.env.local" <<EOF
NEXT_PUBLIC_ECOMMERCE_CONTRACT_ADDRESS=$ECOMMERCE_ADDRESS
NEXT_PUBLIC_EUROTOKEN_CONTRACT_ADDRESS=$EURO_TOKEN_ADDRESS
EOF
echo "  Actualizado web-admin/.env.local"

# Actualizar .env.local en web-customer
cat > "$BASE_DIR/web-customer/.env.local" <<EOF
NEXT_PUBLIC_ECOMMERCE_CONTRACT_ADDRESS=$ECOMMERCE_ADDRESS
NEXT_PUBLIC_EUROTOKEN_CONTRACT_ADDRESS=$EURO_TOKEN_ADDRESS
EOF
echo "  Actualizado web-customer/.env.local"

echo -e "${YELLOW}📦 Paso 7: Iniciando aplicaciones...${NC}"

# Iniciar compra-stableboin en puerto 6001
echo "Iniciando compra-stableboin (puerto 6001)..."
cd "$BASE_DIR/stablecoin/compra-stableboin"
PORT=6001 npm run dev > /dev/null 2>&1 &
echo "  compra-stableboin iniciado"

# Iniciar pasarela-de-pago en puerto 6002
echo "Iniciando pasarela-de-pago (puerto 6002)..."
cd "$BASE_DIR/stablecoin/pasarela-de-pago"
PORT=6002 npm run dev > /dev/null 2>&1 &
echo "  pasarela-de-pago iniciado"

# Iniciar web-admin en puerto 6003
echo "Iniciando web-admin (puerto 6003)..."
cd "$BASE_DIR/web-admin"
PORT=6003 npm run dev > /dev/null 2>&1 &
echo "  web-admin iniciado"

# Iniciar web-customer en puerto 6004
echo "Iniciando web-customer (puerto 6004)..."
cd "$BASE_DIR/web-customer"
PORT=6004 npm run dev > /dev/null 2>&1 &
echo "  web-customer iniciado"

sleep 5

echo -e "${GREEN}✅ Sistema reiniciado exitosamente!${NC}"
echo ""
echo "📋 Resumen:"
echo "  - Anvil: http://localhost:8545"
echo "  - EuroToken: $EURO_TOKEN_ADDRESS"
echo "  - Ecommerce: $ECOMMERCE_ADDRESS"
echo ""
echo "  - Compra Stablecoin: http://localhost:6001"
echo "  - Pasarela de Pago: http://localhost:6002"
echo "  - Web Admin: http://localhost:6003"
echo "  - Web Customer: http://localhost:6004"
echo ""
echo -e "${YELLOW}💡 Tip: Espera unos segundos para que las aplicaciones estén completamente listas${NC}"
