# 💸 Tracker de ingresos mensual

> Te tiene que decir 4 cosas cada mes:
> 1. Cuánto **facturé**.
> 2. Cuánto **gasté** en material.
> 3. Cuánto saqué **limpio** (beneficio neto).
> 4. Cuántas **clientas únicas vs recurrentes** tuve.

---

## Base de datos `Servicios` — cada fila = una sesión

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
| Notas | Text | "Vino con su amiga, posible recomendación" |

---

## Vistas que tienes que crear

### 📅 Calendario
- Vista tipo **Calendar** sobre el campo `Fecha`.
- Sirve para ver tu agenda de un vistazo.

### 📊 Por mes
- Vista **Table** agrupada por mes.
- **Sum** sobre `Precio cobrado` y `Beneficio neto`.
- Aquí ves de un golpe lo que facturaste y lo que ganaste limpio.

### 👑 Top clientas
- Vista **Board** o tabla agrupada por `Clienta`.
- Contador de sesiones.
- Te dice quiénes son tus VIPs (las que repiten más).

### 💸 Solo cash
- Filtro `Forma de pago = Cash`.
- Útil para conciliar caja al final del mes.

### 🆕 Solo nuevas
- Filtro `Tipo clienta = Nueva`.
- Mide tu crecimiento real.

---

## Métricas que tienes que mirar cada mes

| Métrica | Cómo se calcula | Objetivo realista mes 6 |
|---|---|---|
| Facturación bruta | Suma de `Precio cobrado` | 1.500 - 2.500 € |
| Gasto en material | Suma de `Coste material` | < 10% facturación |
| Beneficio neto | Suma de `Beneficio neto` | > 80% facturación |
| Nº de clientas únicas | Conteo `Clienta` distinct | 25-40 |
| Tasa de recurrencia | (Recurrentes / Total) × 100 | > 60% |
| Ticket medio | Facturación / Nº servicios | 50-75 € |

> Si tu **tasa de recurrencia es < 50%**, tienes un problema de retención (calidad o seguimiento), no de captación. No metas más dinero en publicidad: arregla la experiencia.

---

## Tip pro: el "miniresumen del lunes"

Cada lunes por la mañana, mira la vista **Por mes** y escríbete a ti misma estas 3 frases:

> "La semana pasada facturé X €.
> Mi clienta favorita (la que más beneficio dejó) fue Y.
> Tengo Z citas confirmadas para esta semana."

Hazlo durante 4 semanas seguidas. Vas a ver patrones que jamás verías solo mirando el banco.
