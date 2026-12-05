#!/usr/bin/env bash
# Gate local: falha se o XML perder gadgets críticos (logos, menu, Blog, etc.).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
XML="${1:-$ROOT/central-do-remo.xml}"

if [[ ! -f "$XML" ]]; then
  echo "erro: arquivo não encontrado: $XML" >&2
  exit 1
fi

fail=0

ok() { printf '  ok  %s\n' "$1"; }
bad() { printf '  FAIL %s\n' "$1" >&2; fail=1; }

echo "Checando: $XML"

# Estrutura mínima do tema
if grep -q "b:layoutsVersion='3'" "$XML"; then
  ok "b:layoutsVersion=3"
else
  bad "falta b:layoutsVersion='3'"
fi

if grep -q "b:defaultwidgetversion='2'" "$XML"; then
  ok "b:defaultwidgetversion=2"
else
  bad "falta b:defaultwidgetversion='2'"
fi

# Seções críticas
for id in logo_topo logo_rodape header page_body menu_rodape sidebar_bottom; do
  if grep -q "id='$id'" "$XML"; then
    ok "seção #$id"
  else
    bad "seção #$id ausente"
  fi
done

# Widgets críticos
for wid in Image1 Image2 Header1 Blog1 LinkList1 PopularPosts1 Text1; do
  if grep -q "id='$wid'" "$XML"; then
    ok "widget $wid"
  else
    bad "widget $wid ausente"
  fi
done

# Profile opcional (pode estar hidden; autor vive no card da matéria)
if grep -q "id='Profile1'" "$XML"; then
  ok "widget Profile1 (opcional / pode estar oculto)"
fi

if grep -q "id='apos_materia'" "$XML"; then
  ok "seção #apos_materia"
else
  bad "seção #apos_materia ausente"
fi

# Logos: displayUrl não vazio (bloco Image1 / Image2)
extract_display_url() {
  local widget_id="$1"
  awk -v id="$widget_id" '
    $0 ~ "id=\x27" id "\x27" { in_w=1 }
    in_w && /<\/b:widget>/ { in_w=0 }
    in_w && /name=\x27displayUrl\x27/ {
      if (match($0, />https?:\/\/[^<]+</)) {
        url = substr($0, RSTART+1, RLENGTH-2)
        print url
        exit
      }
      if ($0 ~ /displayUrl\x27\/>/ || $0 ~ /displayUrl\x27><\/b:widget-setting>/) {
        print ""
        exit
      }
    }
  ' "$XML"
}

for img in Image1 Image2; do
  url="$(extract_display_url "$img" || true)"
  if [[ -n "${url:-}" ]]; then
    ok "$img displayUrl (${url:0:48}…)"
  else
    bad "$img sem displayUrl (logo sumiria no Restaurar)"
  fi
done

# Menu do rodapé: três links legais
for needle in 'politica-de-privacidade' 'politica-de-cookies' '/p/sobre' 'feeds/posts/default' 'sitemap.xml'; do
  if grep -q "$needle" "$XML"; then
    ok "menu rodapé: $needle"
  else
    bad "menu rodapé sem link contendo $needle"
  fi
done

# Regressões
if grep -qi 'Tecnologia do Blogger\|powered by Blogger' "$XML"; then
  bad "Attribution / Tecnologia do Blogger voltou ao tema"
else
  ok "sem Attribution do Blogger"
fi

if grep -q "id='Attribution1'" "$XML" || grep -q "type='Attribution'" "$XML"; then
  bad "gadget Attribution presente"
else
  ok "sem gadget Attribution"
fi

if [[ "$fail" -ne 0 ]]; then
  echo >&2
  echo "check-theme: FALHOU — corrija antes de Restaurar no Blogger." >&2
  exit 1
fi

echo
echo "check-theme: OK"
exit 0
