# ðŸŽ¬ TECFLIX - Plataforma de Streaming de Video Full-Stack

**TECFLIX** es una plataforma moderna de streaming de video inspirada en TECFLIX, construida con arquitectura full-stack modular (**Node.js, Express, PostgreSQL, Google Cloud Storage, React, Vite y Tailwind CSS**). Cuenta con una identidad visual en morado oscuro, violeta profundo y acentos de neÃ³n de alto contraste.

---

## ðŸ“ 1. Estructura del Proyecto

El proyecto estÃ¡ organizado de manera modular y limpia en:
`C:\Users\eve_a\Downloads\Agosto2026 -Enero2027\SIMON\TECFLIX`

```text
TECFLIX/
â”œâ”€â”€ .vscode/                     # ConfiguraciÃ³n y tareas para Visual Studio Code
â”‚   â”œâ”€â”€ settings.json            # Ajustes de formateo y conexiÃ³n PostgreSQL
â”‚   â””â”€â”€ tasks.json               # Tareas de PowerShell para arranque en 1 clic
â”œâ”€â”€ backend/                     # API RESTful (Node.js + Express)
â”‚   â”œâ”€â”€ src/
â”‚   â”‚   â”œâ”€â”€ config/              # ConexiÃ³n a PostgreSQL (db.js) e inicializador (initDb.js)
â”‚   â”‚   â”œâ”€â”€ controllers/         # LÃ³gica de Auth, Videos, Perfiles, FacturaciÃ³n y CategorÃ­as
â”‚   â”‚   â”œâ”€â”€ middleware/          # JWT Auth Guard y validaciÃ³n de roles
â”‚   â”‚   â”œâ”€â”€ routes/              # Enrutadores API (/api/auth, /api/videos, etc.)
â”‚   â”‚   â”œâ”€â”€ services/            # Servicio Google Cloud Storage y Local fallback
â”‚   â”‚   â””â”€â”€ server.js            # Punto de entrada Express
â”‚   â”œâ”€â”€ uploads/                 # Almacenamiento local de videos y miniaturas
â”‚   â”œâ”€â”€ package.json
â”‚   â””â”€â”€ .env                     # Variables de entorno del backend
â”œâ”€â”€ frontend/                    # Cliente Web (React 18 + Vite + Tailwind CSS)
â”‚   â”œâ”€â”€ public/
â”‚   â”‚   â””â”€â”€ videos/              # Video de intro cinemático de TECFLIX (intro.mp4)
â”‚   â”œâ”€â”€ src/
â”‚   â”‚   â”œâ”€â”€ components/          # IntroScreen, Navbar, Player, Skins, Billing, Studio, Auth
â”‚   â”‚   â”œâ”€â”€ context/             # AuthContext (SesiÃ³n, Perfil activo, SuscripciÃ³n)
â”‚   â”‚   â”œâ”€â”€ pages/               # HomePage con Hero Banner y Carrousels
â”‚   â”‚   â”œâ”€â”€ services/            # Cliente HTTP api.js
â”‚   â”‚   â”œâ”€â”€ styles/              # CSS de Tailwind y animaciones de marcos de skin
â”‚   â”‚   â”œâ”€â”€ App.jsx
â”‚   â”‚   â””â”€â”€ main.jsx
â”‚   â”œâ”€â”€ package.json
â”‚   â””â”€â”€ vite.config.js
â”œâ”€â”€ database/                    # Scripts de Base de Datos PostgreSQL
â”‚   â”œâ”€â”€ schema.sql               # Esquema DDL de tablas, Ã­ndices y restricciones
â”‚   â””â”€â”€ seed.sql                 # Datos iniciales (usuarios, videos, skins, tarjetas)
â”œâ”€â”€ install-all.ps1              # Script PowerShell para instalar dependencias
â”œâ”€â”€ setup-database.ps1           # Script PowerShell para inicializar PostgreSQL
â”œâ”€â”€ start-all.ps1                # Script PowerShell para arrancar Backend y Frontend
â”œâ”€â”€ .env.example                 # Plantilla de variables de entorno
â”œâ”€â”€ .gitignore
â””â”€â”€ README.md                    # DocumentaciÃ³n tÃ©cnica completa
```

---

## ðŸŽ¨ 2. Identidad Visual y Experiencia de Intro

- **Paleta de Colores:**
  - Fondo espacial: `#080312` y `#120726` (Morado oscuro / carbÃ³n)
  - Superficies y tarjetas: `#16092d` y `#1d0c3d` (Violeta profundo)
  - Bordes y lÃ­neas: `#3b1875`
  - Acentos de neÃ³n: `#a855f7` (NeÃ³n Violeta), `#c084fc` (Glow NeÃ³n), `#8b5cf6` (PÃºrpura ElÃ©ctrico)
- **intro cinemática de TECFLIX en Video:**
  - Al abrir la aplicaciÃ³n se reproduce un video cinemÃ¡tico (`frontend/public/videos/intro.mp4`) acompaÃ±ado de un acorde de sintetizador espacial generado con Web Audio API.
  - Incluye botÃ³n **"Saltar intro"** en la esquina inferior derecha y control de audio.
  - Al concluir o saltar, navega a la pantalla de autenticaciÃ³n con selector de rol o al catÃ¡logo principal si ya existe una sesiÃ³n activa.

---

## ðŸ‘¥ 3. Roles, Accesos y ContraseÃ±as Separadas

La autenticaciÃ³n estÃ¡ estrictamente dividida por rol, cada uno con credenciales y contraseÃ±as independientes:

### ðŸŒŸ Creador de Contenido (`role = 'creator'`)
- Portal propio para login y registro de creadores.
- Acceso a **Creator Studio**:
  - Subida de videos a **Google Cloud Storage** con metadata en PostgreSQL.
  - GestiÃ³n de videos propios publicados y conteo de visualizaciones en tiempo real.
  - ConfiguraciÃ³n de tarjeta de dÃ©bito o crÃ©dito para liquidaciÃ³n de regalÃ­as ($0.05 USD por reproducciÃ³n).

### ðŸ¿ Suscriptor / Espectador (`role = 'subscriber'`)
- Portal propio para login y registro de espectadores.
- Acceso al catÃ¡logo completo de streaming con Hero Banner interactivo y carrousels.
- Selector de perfiles familiares y personalizador de skins.
- Reproductor de video cinema con controles personalizados.
- Panel de suscripciÃ³n y registro de tarjetas de crÃ©dito/dÃ©bito.

---

## ðŸŽ­ 4. Perfiles y Skins de Perfil

Cada cuenta puede tener mÃºltiples perfiles (por ejemplo: "Principal", "Pekes Kids", etc.).
- **CatÃ¡logo de Skins Oficiales:**
  - *Violeta NeÃ³n Imperial* (Borde morado brillante con pulso)
  - *Matriz CuÃ¡ntica Cian* (Efecto resplandor cian)
  - *Corona Dorada VIP* (Acento dorado de lujo)
  - *Llama CarmesÃ­ Estelar* (NeÃ³n rojo fuego)
  - *Nebulosa HologrÃ¡fica* (Gradiente animado multicolor)
  - *Sombra Obsidiana* (Estilo minimalista oscuro)
- **Creador de Skins Personalizadas:**
  - Los usuarios pueden crear sus propias skins seleccionando su avatar favorito, estilo de marco, color de glow neÃ³n interactivo y nombre personalizado. Se guarda en la base de datos y se aplica inmediatamente.

---

## â˜ï¸ 5. Subida y Almacenamiento en Google Cloud Storage

- Backend integrado con `@google-cloud/storage`.
- Los videos subidos desde el Creator Studio se envÃ­an a travÃ©s de `POST /api/videos/upload`.
- **Modo HÃ­brido:**
  - Si se proporciona un archivo de credenciales de Google Cloud (`GCS_KEY_FILE` o `GOOGLE_APPLICATION_CREDENTIALS`), los videos se transfieren al bucket de Google Cloud Storage.
  - Si se trabaja en entorno local sin credenciales en la nube, opera con fallback local en `backend/uploads/` con soporte nativo de **HTTP Range Requests** (`bytes=...`), permitiendo adelantar y retrasar el video sin interrupciones.

---

## ðŸ’³ 6. MÃ©todos de Pago y Reglas de Cobro

- Soporte para **Tarjetas de CrÃ©dito** y **Tarjetas de DÃ©bito** para ambos roles:
  - Creadores: Tarjeta vinculada para recibir transferencias por visualizaciones.
  - Suscriptores: Tarjeta vinculada para cobro de membresÃ­a mensual ($9.99 USD).
- **Reglas del Suscriptor:**
  1. El suscriptor inicia en periodo de prueba con cuota de hasta **2 videos permitidos**.
  2. Su periodo de prueba dura **1 dÃ­a** (`trial_ends_at = NOW() + INTERVAL '1 day'`).
  3. **Paywall Gatekeeper:** Al intentar reproducir un 3er video o una vez transcurrido el primer dÃ­a, el reproductor bloquea la visualizaciÃ³n y muestra el modal de cobro para activar la MembresÃ­a VIP ($9.99 USD) con su tarjeta de crÃ©dito o dÃ©bito registrada.
  4. Una vez cobrado y activado el plan (`status = 'active'`), el acceso a todo el catÃ¡logo pasa a ser ilimitado.

---

## ðŸ—„ï¸ 7. Base de Datos PostgreSQL

Archivo de esquema: `database/schema.sql`  
Archivo de datos iniciales: `database/seed.sql`

### Tablas Principales:
1. `users`: Creadores y suscriptores con contraseÃ±as hasheadas en bcrypt.
2. `profile_skins`: Skins predefinidas y personalizadas con marcos y colores.
3. `profiles`: Perfiles de usuario asociados a una cuenta.
4. `payment_methods`: Tarjetas de crÃ©dito y dÃ©bito tokenizadas (tipo, marca, last4, exp).
5. `subscriptions`: Estado de membresÃ­a, cuota de videos vistos (`videos_watched_count`), fechas de cobro (`trial_ends_at`, `billing_starts_at`).
6. `billing_transactions`: Historial de facturas y cobros procesados.
7. `categories`: GÃ©neros y clasificaciones de streaming.
8. `videos`: TÃ­tulo, sinopsis, duraciÃ³n, miniaturas, URLs y almacenamiento GCS/Local.
9. `user_video_views`: Registro de reproducciones y contador para paywall.
10. `creator_payouts`: Liquidaciones para creadores de contenido.

---

## âš¡ 8. GuÃ­a RÃ¡pida de EjecuciÃ³n en Visual Studio Code

### OpciÃ³n A: Mediante Tareas de Visual Studio Code
1. Abre la carpeta `C:\Users\eve_a\Downloads\Agosto2026 -Enero2027\SIMON\TECFLIX` en **Visual Studio Code**.
2. Presiona `Ctrl + Shift + P` y escribe **Tasks: Run Task**.
3. Selecciona **ðŸš€ Iniciar TECFLIX Fullstack (Backend + Frontend)**.

### OpciÃ³n B: Mediante PowerShell en Windows

1. **Instalar Dependencias:**
   ```powershell
   .\install-all.ps1
   ```

2. **Inicializar Base de Datos PostgreSQL:**
   ```powershell
   .\setup-database.ps1
   ```

3. **Arrancar la Plataforma:**
   ```powershell
   .\start-all.ps1
   ```

- Frontend Cliente: **http://localhost:3000**
- Backend API REST: **http://localhost:5000/api**

---

## ðŸ”‘ 9. Cuentas de DemostraciÃ³n para Pruebas

| Rol | Correo ElectrÃ³nico | ContraseÃ±a | Estado de Cuenta |
| :--- | :--- | :--- | :--- |
| **Creador** | `creador@tecflix.com` | `TecflixCreator2026!` | Panel de Creator Studio con videos en GCS y ganancias |
| **Suscriptor VIP** | `suscriptor@tecflix.com` | `TecflixUser2026!` | MembresÃ­a Activa (VisualizaciÃ³n ilimitada) |
| **Suscriptor Prueba** | `nuevo@tecflix.com` | `TecflixUser2026!` | En Periodo de Prueba (1 de 2 videos vistos) |

