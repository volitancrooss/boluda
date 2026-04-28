#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
# Kit Lash Tech Pro — Generador de PDFs
# Convierte todos los HTML del kit a PDFs A4 con puppeteer (vía npx).
# @pinkwinklz · Calima Digital
# ─────────────────────────────────────────────────────────────

set -euo pipefail

# Colores
PINK='\033[0;35m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Detecta la raíz del kit (este script vive en kit-lash-tech-pro/09-build-pdf/)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KIT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
OUTPUT_DIR="$KIT_ROOT/pdfs-output"

echo -e "${PINK}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${PINK}  Kit Lash Tech Pro — Generador de PDFs${NC}"
echo -e "${PINK}  @pinkwinklz · Calima Digital${NC}"
echo -e "${PINK}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo

# Comprobaciones
if ! command -v node &> /dev/null; then
  echo -e "${RED}❌ Error: Node.js no está instalado.${NC}"
  echo -e "   Instálalo desde: https://nodejs.org/"
  exit 1
fi

if ! command -v npx &> /dev/null; then
  echo -e "${RED}❌ Error: npx no está disponible.${NC}"
  exit 1
fi

# Crear directorio de salida
mkdir -p "$OUTPUT_DIR"
echo -e "${GREEN}✓${NC} Directorio de salida: ${OUTPUT_DIR}"
echo

# Lista de HTML a convertir (rutas relativas a KIT_ROOT)
declare -a FILES=(
  "02-contratos/consentimiento-informado.html"
  "04-calculadora-precios/calculadora.html"
  "05-canva-content/post-cuidados.html"
  "05-canva-content/factura-template.html"
  "05-canva-content/ficha-cliente.html"
)

# Crea el script Node temporal
NODE_SCRIPT=$(mktemp /tmp/lash-pdf-XXXXXX.js)
trap 'rm -f "$NODE_SCRIPT"' EXIT

cat > "$NODE_SCRIPT" << 'JSEOF'
const puppeteer = require('puppeteer');
const path = require('path');
const fs = require('fs');

const [,, inputHtml, outputPdf] = process.argv;

(async () => {
  const browser = await puppeteer.launch({
    headless: 'new',
    args: ['--no-sandbox', '--disable-setuid-sandbox']
  });
  const page = await browser.newPage();
  const fileUrl = 'file://' + path.resolve(inputHtml);
  await page.goto(fileUrl, { waitUntil: 'networkidle0', timeout: 60000 });
  await page.pdf({
    path: outputPdf,
    format: 'A4',
    printBackground: true,
    margin: { top: '0mm', right: '0mm', bottom: '0mm', left: '0mm' },
    preferCSSPageSize: true
  });
  await browser.close();
})().catch(err => {
  console.error('PDF generation error:', err);
  process.exit(1);
});
JSEOF

# Convertir cada HTML
TOTAL=${#FILES[@]}
COUNT=0
FAILED=0

for FILE in "${FILES[@]}"; do
  COUNT=$((COUNT + 1))
  INPUT="$KIT_ROOT/$FILE"
  BASENAME="$(basename "$FILE" .html)"
  OUTPUT="$OUTPUT_DIR/${BASENAME}.pdf"

  echo -e "${YELLOW}[$COUNT/$TOTAL]${NC} Convirtiendo: ${BASENAME}.html → ${BASENAME}.pdf"

  if [ ! -f "$INPUT" ]; then
    echo -e "${RED}    ✗ No encontrado: $INPUT${NC}"
    FAILED=$((FAILED + 1))
    continue
  fi

  if npx --yes puppeteer node "$NODE_SCRIPT" "$INPUT" "$OUTPUT" 2>/dev/null; then
    echo -e "${GREEN}    ✓ Generado:${NC} $OUTPUT"
  else
    echo -e "${RED}    ✗ Falló${NC}"
    FAILED=$((FAILED + 1))
  fi
done

echo
echo -e "${PINK}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
SUCCESS=$((TOTAL - FAILED))
echo -e "${GREEN}✓ ${SUCCESS}/${TOTAL} PDFs generados${NC}"
if [ $FAILED -gt 0 ]; then
  echo -e "${RED}✗ ${FAILED} fallaron${NC}"
fi
echo -e "${PINK}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo
echo -e "📂 PDFs disponibles en: ${OUTPUT_DIR}"
echo
