# Student Note (TP3 – ECOMMERCE)

Este repositorio implementa el TP3 “Ecommerce” solicitado: un flujo end-to-end on-chain con Anvil (chainId 31337), contrato principal EcommerceMain + módulos (CompanyRegistry, ProductCatalog, ShoppingCart, InvoiceSystem y PaymentGateway) y un token estable EURT (ERC20, 6 decimales) para pagos. 
La demo grabada muestra: creación/gestión desde Web Admin, navegación/compra desde Web Customer, checkout que genera invoice, y pago vía pasarela (Next.js) con approve + processPayment, marcando la invoice como pagada.  
Por seguridad, no se commitean `.env.local`; se incluyen `.env.example` con placeholders. Las direcciones reales dependen del deploy local de cada evaluador (Anvil genera nuevas direcciones). 
Para ejecutar la evaluación: levantar Anvil, correr `./deploy-all.sh` y luego iniciar `web-admin`, `web-customer` y la pasarela; el detalle está en QUICK_START.md. 
Se sanitizaron direcciones hardcodeadas en docs para evitar “leaks” en el repo público. 

# VIdeo Demo
Video demo (Loom): https://www.loom.com/share/5a0645e5b08f4cd68d935fd70ec37233
