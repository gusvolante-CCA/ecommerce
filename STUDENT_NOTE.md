# Student Note (TP3 – ECOMMERCE)

Este repositorio corresponde al **TP3 – ECOMMERCE (CodeCrypto Academy)**.

El proyecto implementa un flujo **end-to-end completo** sobre red local **Anvil (chainId 31337)**:
alta de empresa y productos, carrito de compras, checkout, pago con token estable **EURT** y
registro de factura como **pagada**.

El sistema incluye:
- Smart Contracts (Foundry)
- Web Admin (Next.js)
- Web Customer (Next.js)
- Pasarela de Pago (Next.js)

Por razones de seguridad y buenas prácticas:
- No se commitean archivos `.env.local`
- Las direcciones locales de contratos y wallets fueron reemplazadas por **placeholders**
- Cada ejecución local genera nuevas direcciones al levantar Anvil

Para ejecutar el proyecto:
1. Copiar cada `.env.example` a `.env.local`
2. Ejecutar `./deploy-all.sh` (despliegue completo de contratos)
3. Levantar las aplicaciones web indicadas en `QUICK_START.md`

La pasarela de pago se invoca desde el carrito mediante una URL con **query parameters**
(merchant, customer, amount, invoice, redirect), simulando un flujo real de checkout.

El **video de demostración** muestra el flujo completo funcionando en entorno local,
incluyendo validaciones on-chain y confirmación visual en la UI.

**Rama de entrega:** `practice-03-ecommerce`

## Video Demo
Loom: https://www.loom.com/share/5a0645e5b08f4cd68d935fd70ec37233

