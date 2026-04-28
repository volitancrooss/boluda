# Kit Lash Tech Pro — Espacio Notion

> Hola guapa, bienvenida 💕
> Esta es la estructura completa para que la dupliques en tu Notion.
> Botón **"Duplicate"** arriba a la derecha y ya es tuya.

---

## 🚀 Cómo usar este espacio

1. Duplica esta página en tu Notion (botón **Duplicate** arriba a la derecha).
2. Cambia el emoji y el título a tu marca.
3. Convierte cada tabla de este documento en una **base de datos** (`/database`).
4. Empieza a usarlo con tu próxima clienta. **No esperes a tenerlo perfecto.**

---

## 📚 Contenido del espacio

- 👤 **Ficha de cliente** → base de datos con todas tus clientas
- 💸 **Tracker de ingresos** → cada sesión, beneficio neto, vista por mes
- 📅 **Calendario de contenido** → 30 ideas listas para Reels y TikTok
- 📋 **Plantillas WhatsApp** → 10 mensajes copy/paste
- 💰 **Calculadora de precios** → fórmula y ejemplo
- 📑 **Contrato de consentimiento** → versión imprimible
- 🧴 **Post-cuidados** → guía para mandar a clientas
- 📸 **50 captions Instagram** → organizadas por categoría
- 🛍 **Lista de proveedores** → con espacio para tus afiliados Amazon

---

## 👤 Ficha de cliente

Crea una base de datos en Notion con estos campos:

| Campo | Tipo | Notas |
|---|---|---|
| Nombre completo | Title | — |
| Fecha de nacimiento | Date | Útil para felicitar 🎂 |
| DNI | Text | Para el contrato |
| Teléfono | Phone | — |
| Email | Email | — |
| Instagram | URL | Para etiquetar al subir foto |
| Cómo nos conoció | Select | Instagram / TikTok / Recomendación / Google / Otro |
| Alergias | Multi-select | Cianoacrilato / Látex / Níquel / Otras |
| Sensibilidad ocular | Checkbox | — |
| Lentillas | Checkbox | — |
| Tratamiento médico en curso | Text | — |
| Embarazo o lactancia | Checkbox | — |
| Primera vez | Checkbox | — |
| Volumen anterior | Select | Clásico / Híbrido / Volumen / Mega volumen |
| Pegamento previo | Text | — |
| Reacciones previas | Text | — |
| Mapa elegido | Select | Cat eye / Doll eye / Squirrel / Natural |
| Curvatura | Multi-select | B / C / CC / D / L |
| Grosor (mm) | Multi-select | 0.03 / 0.05 / 0.07 / 0.10 |
| Longitud (mm) | Multi-select | 8-16 |
| Frecuencia relleno | Select | 2 sem / 3 sem / 4 sem |
| Última sesión | Date | — |
| Foto antes | Files | — |
| Foto después | Files | — |
| Notas privadas | Text | Carácter, bebida favorita, alergia a olores |
| Consentimiento firmado | Checkbox | — |
| Fecha consentimiento | Date | — |

**Vistas que tienes que crear:**
- 📋 **Todas** (default, tabla)
- 🆕 **Nuevas este mes** (filtro fecha primera sesión)
- 👑 **Top clientas** (ordenado por nº sesiones, descendente)
- ⚠️ **Sin consentimiento firmado** (filtro `Consentimiento firmado = no`)

---

## 💸 Tracker de ingresos

Base de datos `Servicios` — cada fila es **una sesión**.

| Campo | Tipo | Ejemplo |
|---|---|---|
| Fecha | Date | 12/05/2026 |
| Clienta | Relation (a Ficha cliente) | María G. |
| Servicio | Select | Volumen / Híbrido / Relleno / Clásico / Set nuevo |
| Precio cobrado | Number (€) | 65 |
| Forma de pago | Select | Bizum / Cash / Transferencia / Tarjeta |
| Coste material | Number (€) | 3 |
| Beneficio neto | Formula | `prop("Precio cobrado") - prop("Coste material")` |
| Tipo clienta | Select | Nueva / Recurrente |
| Notas | Text | — |

**Vistas que tienes que crear:**
- 📅 **Calendario** (vista mes)
- 📊 **Por mes** (agrupado por mes con suma de Precio cobrado y Beneficio neto)
- 👑 **Top clientas** (agrupado por clienta, contador de sesiones)
- 💸 **Solo cash** (filtro `Forma de pago = Cash`)
- 🆕 **Solo nuevas** (filtro `Tipo clienta = Nueva`)

**Te tiene que decir 4 cosas cada mes:**
1. Cuánto facturé.
2. Cuánto gasté en material.
3. Cuánto saqué limpio (beneficio neto).
4. Cuántas clientas únicas vs recurrentes.

---

## 📅 Calendario de contenido

Base de datos `Contenido` con 30 ideas precargadas (ver `calendario-contenido.md` con todo el detalle).

Campos:

| Campo | Tipo |
|---|---|
| Idea | Title |
| Día | Number (1-30) |
| Tipo | Select (Reel / Educativo / Lifestyle / Testimonio / Engagement / Venta) |
| Estado | Status (Idea / Grabado / Editado / Publicado) |
| Fecha publicación | Date |
| Plataforma | Multi-select (TikTok / Reels / Shorts) |
| Audio sugerido | Text |
| Notas guion | Text |

---

## 📋 Plantillas WhatsApp

Mira `03-whatsapp/plantillas-mensajes.md` para los 10 mensajes copy/paste.

Pásalos a las **respuestas rápidas** de WhatsApp Business:
- Configuración → Herramientas para empresas → Respuestas rápidas
- Atajos: `/bienvenida`, `/cita`, `/recordatorio`, etc.

---

## 💰 Calculadora de precios

Mira `04-calculadora-precios/calculadora.html` para usar la versión interactiva.
Mira `formula-explicada.md` para la teoría.

> **TL;DR:**
> `Precio = (Material + Tu tiempo + Gastos fijos prorrateados) × Margen`

---

## 📑 Contrato

Versión `.md` editable y `.html` printable A4 en `02-contratos/`.

> Personalízalo con tu nombre, NIF y dirección antes de imprimirlo.

---

## 🧴 Post-cuidados

Versión `.html` lista para mandar por WhatsApp en `05-canva-content/post-cuidados.html`.

---

## 📸 Captions

50 captions organizadas por categoría en `06-captions/50-captions.md`.

---

## 🛍 Proveedores

Crea una base de datos `Proveedores` con tus links de afiliado Amazon Associates:

| Campo | Tipo |
|---|---|
| Producto | Title |
| Marca | Text |
| Categoría | Select (Pegamento / Pestañas / Higiene / Material cabina) |
| Link afiliado | URL |
| Comisión aproximada | Number (%) |
| Notas | Text |

---

Hecho con cariño 💕 **@pinkwinklz · Calima Digital**
