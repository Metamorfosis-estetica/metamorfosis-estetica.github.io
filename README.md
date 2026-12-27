# Metamorfosis Estética – Reservas online

Página estática (un solo `index.html`) para GitHub Pages. Los turnos se guardan en **Supabase** (gratis), así que lo que reserva una clienta desde su casa lo ves vos en el panel desde la tuya.

## Puesta en marcha

1. Creá un proyecto en <https://supabase.com>.
2. **SQL Editor** → pegá y ejecutá todo `supabase.sql`.
3. **Authentication → Providers → Email**: desactivá **"Allow new users to sign up"** (importante: si queda activado, cualquiera podría crearse una cuenta y entrar al panel).
4. **Authentication → Users → Add user**: creá tu usuario (correo y contraseña) con "Auto Confirm User". Esa es tu cuenta de administración.
5. **Project Settings → API**: copiá la **Project URL** y la clave **anon public**. Pegalas en `index.html`, en la línea `const SB={url:"...",key:"..."}`.
6. Subí `index.html` a un repositorio de GitHub y activá **Settings → Pages → Deploy from a branch → main / root**.

## Usarla

- **Clientas:** abren el enlace de GitHub Pages y reservan.
- **Vos:** tocá 5 veces seguidas el logo (o agregá `#admin` al enlace) e ingresá con tu correo y contraseña. Ahí ves reservas, calendario, horarios y servicios (con fotos).
- Los turnos nuevos llegan como **Pendiente**; los confirmás o escribís por WhatsApp desde el panel. La vista se actualiza sola cada pocos segundos.

## Notas

- La clave `anon` es pública por diseño: la seguridad la dan las reglas del SQL (las clientas solo pueden crear turnos pendientes y ver horarios ocupados, nunca datos personales).
- La base impide por sí sola que dos turnos se superpongan.
- El PIN 2000 de la versión anterior ya no existe: con un servidor real hace falta una cuenta de verdad.
- En el plan gratuito, Supabase pausa el proyecto tras una semana sin uso; se reactiva desde su panel.
