# Kit Lash Tech Pro — Guía interna para la creadora

> Producto digital de @pinkwinklz · Calima Digital
> Todo lo que necesita una lash tech para llevar su negocio como una pro.

Este README es **para ti** (la creadora). NO se vende. Es la guía para montar el kit, empaquetarlo y subirlo a Gumroad.

---

## 🗂 Qué contiene cada carpeta

| Carpeta | Para qué sirve | ¿Va dentro del ZIP de Gumroad? |
|---|---|---|
| `01-notion/` | Markdown listo para pegar en Notion (estructura, ficha cliente, tracker, calendario) | ✅ Sí |
| `02-contratos/` | Consentimiento informado en `.md` y `.html` (printable A4) | ✅ Sí |
| `03-whatsapp/` | 10 plantillas de mensajes copy/paste | ✅ Sí |
| `04-calculadora-precios/` | Calculadora HTML interactiva + fórmula explicada | ✅ Sí |
| `05-canva-content/` | Plantillas HTML imprimibles (post-cuidados, factura, ficha) | ✅ Sí |
| `06-captions/` | 50 captions en `.md` y `.json` | ✅ Sí |
| `07-tiktok-scripts/` | 3 guiones TikTok listos para grabar | ✅ Sí (opcional, también puedes guardártelos para tu propio TikTok) |
| `08-marketing/` | Copy de Gumroad, email de bienvenida, estrategia de tiers | ❌ NO — esto es para ti |
| `09-build-pdf/` | Script para convertir los HTML a PDF | ❌ NO — herramienta interna |

> Antes de empaquetar el ZIP, ejecuta `09-build-pdf/generar-pdfs.sh` para que el cliente reciba **también** versiones en PDF (no solo HTML).

---

## 🏃 Orden de ejecución — fin de semana

### Sábado mañana (3-4h) — Notion
1. Abre Notion, crea una página nueva llamada **"Kit Lash Tech Pro"**.
2. Copia el contenido de `01-notion/estructura-notion.md` y pégalo en la página.
3. Convierte cada bloque de tabla en una **base de datos** de Notion (botón `/database`).
4. Ajusta colores con la paleta de la marca (rosa pastel #FCE4EC, acento #E91E63).
5. Comparte la página como **plantilla pública duplicable** (botón "Share" → "Publish to web" → activa "Allow duplicate as template").
6. **Copia el link de la plantilla** — lo necesitarás para el email de bienvenida.

### Sábado tarde (2h) — Canva
1. Abre los 3 HTML de `05-canva-content/` en navegador y haz capturas como referencia visual.
2. En Canva, crea 3 plantillas **A4** replicando el diseño:
   - Post-cuidados
   - Factura
   - Ficha cliente
3. Sustituye placeholder de logo por **tu logo @pinkwinklz**.
4. Publica como plantilla pública (link público de Canva → "Compartir" → "Plantilla").
5. **Copia los 3 links** — van también al email de bienvenida.

### Domingo (3h) — Grabar y subir
1. Lee los 3 guiones en `07-tiktok-scripts/` y grábalos en bloque.
2. Comprime las carpetas marcadas con ✅ arriba en un único `kit-lash-tech-pro.zip`.
3. Antes del ZIP: ejecuta el script de PDFs (ver `09-build-pdf/`).
4. Sube a Gumroad. Usa el copy de `08-marketing/descripcion-gumroad.md`.
5. Configura el email automático con `08-marketing/email-bienvenida.md`.
6. Precio inicial: **27€** (luego subes a 47€ y 97€, ver `08-marketing/precios-y-tiers.md`).

### Lunes — Lanzamiento
1. Publica el primer TikTok (Guion 1, storytime).
2. Pin "Kit Lash Tech Pro" en bio.
3. Stories en Instagram con el link directo de Gumroad.
4. Avisa a tu lista de WhatsApp Business si la tienes.

---

## ✅ Checklist completa

### Antes de empezar
- [ ] Tengo cuenta de Notion (free vale)
- [ ] Tengo cuenta de Canva (free vale)
- [ ] Tengo cuenta de Gumroad creada
- [ ] Tengo logo @pinkwinklz exportado en PNG transparente
- [ ] Tengo Node.js y npx disponibles (para los PDFs)

### Sábado
- [ ] Notion montado y publicado como plantilla
- [ ] 3 plantillas Canva diseñadas y publicadas
- [ ] Links de Notion y Canva guardados
- [ ] Logo y colores aplicados a todo

### Domingo
- [ ] PDFs generados (`bash 09-build-pdf/generar-pdfs.sh`)
- [ ] 3 vídeos TikTok grabados y editados
- [ ] ZIP empaquetado (sin `08-marketing/` ni `09-build-pdf/`)
- [ ] Producto subido a Gumroad
- [ ] Email automático configurado
- [ ] Thumbnail de Gumroad diseñado en Canva

### Lunes
- [ ] Vídeo 1 subido a TikTok
- [ ] Bio actualizada con link a Gumroad
- [ ] Stories en Instagram avisando del lanzamiento
- [ ] Reposteado el TikTok como Reel y como Short

---

## 📦 Cómo subirlo a Gumroad — paso a paso

1. **Login** en gumroad.com → Products → New product → "Digital product".
2. **Nombre:** Kit Lash Tech Pro.
3. **Precio:** 27€ (versión básica). Activa también versiones con "Versions" para tiers de 47€ y 97€ (ver `08-marketing/precios-y-tiers.md`).
4. **Descripción:** copia y pega de `08-marketing/descripcion-gumroad.md`.
5. **Cover:** sube tu thumbnail de Canva (1280x720 recomendado).
6. **Content:** sube el ZIP `kit-lash-tech-pro.zip`.
7. **Receipt note:** copia el subject + cuerpo de `08-marketing/email-bienvenida.md`.
8. **Custom domain (opcional):** si tienes uno, conéctalo. Si no, usa `pinkwinklz.gumroad.com/l/lashkit`.
9. **Publish.**

---

## 💸 Estructura de PDFs (lo que generes con `09-build-pdf`)

El script convierte los HTML a PDF y los deja en `pdfs-output/`. Son los archivos "premium printable" que aporta más valor:

- `consentimiento-informado.pdf`
- `calculadora.pdf` (visual de referencia, la versión usable es el HTML)
- `post-cuidados.pdf`
- `factura-template.pdf`
- `ficha-cliente.pdf`

> Mete tanto los HTML como los PDFs en el ZIP final. Algunas clientas preferirán imprimir directamente el PDF; otras querrán editar el HTML.

---

## 🚫 Lo que NO debes incluir en el ZIP

- `08-marketing/` (es tu estrategia interna)
- `09-build-pdf/` (es la herramienta para generar los PDFs)
- Este `README.md` (es para ti)

Tip: crea un script `empaquetar.sh` o simplemente arrastra solo las carpetas correctas al ZIP.

---

## ⚠️ Avisos legales

El contrato de `02-contratos/` está marcado como **orientativo**. Antes de cobrar dinero por el kit, te recomiendo encarecidamente:

1. Pasar el contrato por una **gestoría o abogada** (50-100€ una vez).
2. Revisar que tu actividad esté dada de alta (autónoma, módulos, RETA…).
3. Si vas a vender en Gumroad como persona física en España, declara los ingresos como rendimientos de actividades económicas.

Cualquier punto del kit donde haya dudas legales está marcado con `[REVISAR CON GESTORÍA]`.

---

Hecho con cariño para que tu negocio crezca 💕
**@pinkwinklz · Calima Digital**
