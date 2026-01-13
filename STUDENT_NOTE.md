# Student Note (TP3 – ECOMMERCE)

Este repositorio corresponde al TP3 – ECOMMERCE (CodeCrypto Academy).
El proyecto implementa un flujo end-to-end en red local Anvil (chainId 31337): alta de empresa/producto, carrito, checkout, pago con EURT y factura pagada.
Incluye Smart Contracts (Foundry), Web Admin (Next.js), Web Customer (Next.js) y Pasarela de Pago (Next.js).
Por seguridad, no se commitean .env.local y las direcciones locales se reemplazan por placeholders.
Para ejecutar, copiar .env.example → .env.local en cada app y correr ./deploy-all.sh.
La pasarela se invoca desde el carrito vía URL con query params (merchant, customer, amount, invoice, redirect).
El video de demostración del flujo completo está disponible en Loom (link provisto en la entrega).
Rama de entrega: practice-03-ecommerce. 

# VIdeo Demo
Video demo (Loom): https://www.loom.com/share/5a0645e5b08f4cd68d935fd70ec37233
