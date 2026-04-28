# 🖨 Generador de PDFs

Script que convierte todos los HTML del kit en **PDFs A4 imprimibles** usando Puppeteer.

> Esto es una **herramienta interna** para ti. No la incluyas en el ZIP que subes a Gumroad.

---

## ⚙️ Requisitos

- **Node.js** instalado (cualquier versión >= 16). Descarga: https://nodejs.org/
- `npx` disponible (viene con Node).
- Conexión a internet la primera vez (descarga puppeteer).

---

## 🚀 Cómo ejecutar

Desde la raíz del kit:

```bash
chmod +x 09-build-pdf/generar-pdfs.sh
bash 09-build-pdf/generar-pdfs.sh
```

O directamente:

```bash
cd kit-lash-tech-pro
./09-build-pdf/generar-pdfs.sh
```

---

## 📂 Qué genera

Crea la carpeta `pdfs-output/` con estos PDFs:

- `consentimiento-informado.pdf`
- `calculadora.pdf`
- `post-cuidados.pdf`
- `factura-template.pdf`
- `ficha-cliente.pdf`

---

## 🐛 Troubleshooting

### "command not found: node"
Instala Node.js desde nodejs.org.

### "Failed to launch the browser process"
Probablemente te falta alguna dependencia de Chromium en Linux. Ejecuta:

```bash
sudo apt-get install -y \
  libnss3 libxss1 libasound2 libxshmfence1 \
  libxcomposite1 libxdamage1 libxrandr2 \
  libgbm1 libpango-1.0-0
```

### En Mac
Suele funcionar a la primera. Si npx pide permisos, dale OK.

### En Windows
Usa **Git Bash** o **WSL**. PowerShell puro no ejecuta `.sh`.

---

## 📦 Antes de empaquetar el ZIP

1. Ejecuta este script.
2. Mueve `pdfs-output/` dentro de las carpetas correspondientes (o déjalo aparte).
3. Asegúrate de **NO incluir** la carpeta `09-build-pdf/` ni `08-marketing/` en el ZIP final.
