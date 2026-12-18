#!/usr/bin/env bash
# InfoCasas Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/infocasas/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.infocasas.com.uy/casa-de-4-dormitorios-y-garaje-en-parque-rodo-y-punta-carretas-gran-potencial-constructivo/194547192
