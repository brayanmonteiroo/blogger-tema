# Referência — decisões do tema Central do Remo

Não reverter estas escolhas sem pedido explícito. Arquivo canônico: `central-do-remo.xml`.

Para **como** o Blogger trata seções/Layout/widgets, a fonte da verdade continua sendo a [documentação oficial](https://support.google.com/blogger/answer/46888) — este arquivo só registra decisões deste tema em cima dessa base.

## Identidade visual

- Cores: `--navy` (`#071a3d`), `--accent` (`#1e5eff`); variáveis no `b:skin` (grupo “Cores do Remo”)
- Tipografia: Barlow Condensed (títulos) + Inter (corpo)
- Tema claro/escuro: `data-theme` + `localStorage` chave `tema`
- Controle `logoRadius` (grupo “Logos”): `0px` quadrada → `~16px` cantos → `100px` redonda (padrão)
- Painel **Layout** (`b:template-skin`): cabeçalho em flex (linha); meio com **float clássico** (`main` 66% left, sidebar 32% right) e Antes/Posts/Depois em `display:block` 100% (nunca `flex` row no `<main>` — vira 3 colunas); rodapé `clear:both` empilhado; só `#rodape_1/2/3` com `float:left` lado a lado.

## Logos (Layout)

| Seção | id | Widget | Uso |
|-------|-----|--------|-----|
| Logo do topo | `logo_topo` | `Image1` | Ao lado do título; max-height ~52px |
| Logo do rodapé | `logo_rodape` | `Image2` | Acima de “Central do Remo”; max-height ~96px |

- CSS das logos (topo e rodapé) = **mesmo anel do Quem sou eu**: borda clara + `box-shadow: 0 0 0 2px var(--accent)`; hover scale + brilho; `border-radius: var(--logo-radius)`
- Seção sem widget: `.logo:not(:has(.widget)){display:none}`
- **Cabeçalho** (`Header1`): título em texto; `useImage=false` — não depender da imagem nativa do Header
- Armadilha: XML sem `displayUrl` dos Image → logos somem ao Restaurar

## Seções do Layout (mapa)

| name no painel | id | showaddelement | Notas |
|----------------|-----|----------------|--------|
| Logo do topo | `logo_topo` | true | maxwidgets=1 |
| Cabeçalho | `header` | false | Header locked |
| Busca | `search_top` | false | |
| Menu | `page_list_top` | true | PageList |
| Faixa abaixo do menu | `destaque_topo` | true | banner/aviso |
| Antes das postagens | `antes_posts` | true | |
| Postagens | `page_body` | false | Blog locked |
| Depois das postagens | `depois_posts` | true | |
| Barra lateral | `sidebar_bottom` | true | preferred; PopularPosts, Label, Profile, AdSense, Archive |
| Logo do rodapé | `logo_rodape` | true | maxwidgets=1 |
| Rodapé colunas 1–3 | `rodape_1..3` | true | |
| Texto do rodapé | `sobre_rodape` | true | Text1 editável |
| Menu do rodapé | `menu_rodape` | true | LinkList1 |

## Rodapé

- **Sem** “Tecnologia do Blogger” / Attribution
- Texto: gadget Text (“Notícias e opinião…”)
- Menu: LinkList com Sobre, Política de Privacidade, Política de Cookies  
  URLs: `/p/sobre.html`, `/p/politica-de-privacidade.html`, `/p/politica-de-cookies.html`

## Sidebar

- **Mais lidas** (`PopularPosts1`): `timeRange=LAST_WEEK`, miniaturas no markup do tema (`resizeImage` 144, 1:1). Ordem pode diferir do painel de estatísticas (períodos/atraso de recálculo)
- **Marcadores** / **Arquivo**: hovers alinhados ao restante do tema
- **Profile (Quem sou eu)**:
  - Nome (`Equipe Central do Remo` / display name) = **texto**, não link
  - Foto = sem `<a>` em volta
  - **Um único link**: “Ver meu perfil completo” (`.visit-profile`, botão pill)
  - Foto 96px, redonda, anel surface + accent (mesmo visual das logos)

## SEO e compartilhamento (só código)

- Meta description reserva na capa se `!data:view.description`
- Open Graph + Twitter (`twitter:title|description|card|image`)
- Com featured image: `og:image` / `twitter:image` 1200×630 + `summary_large_image`
- Sem destaque: fallback = `displayUrl` do Image1 (logo) + `twitter:card=summary`
- Se trocar a logo no Layout, atualizar também a URL hardcoded do fallback OG no `<head>`
- `h1.sr` só na capa: “Central do Remo – notícias e opinião sobre o Clube do Remo”
- Header `title` **não** usa `h1` (evita dois h1)
- Cards: srcset 400–1600; alt = título; width/height para CLS
- Fontes: Barlow 700/800 + Inter 400/600/700 apenas
- Manter `all-head-content`; não duplicar structured data nativo sem necessidade
- Facebook: testar link da **matéria** no Sharing Debugger; scrape again por cache

## Opções do gadget Blog (Layout)

No markup de `artigo` / `cartao`, respeitar:

| Setting | Efeito |
|---------|--------|
| `showAuthor` | “Por …” na matéria |
| `showTimestamp` | data na matéria |
| `showLabels` | tag do topo + lista `#marcadores` + tags nos cards |
| `showShareButtons` | bloco Compartilhe |

Defaults no XML: autor/data/marcadores/share ligados (`showAuthor=true`).

## Comentários (dark mode)

- `#comment-editor`: modo claro com fundo branco; em dark: `filter: invert(1) hue-rotate(180deg); mix-blend-mode: screen` (conteúdo interno é do Google)
- Efeito colateral: botão de login e avatars dentro da caixa podem ter cores alteradas
- Estilos de rodapé **não** devem atingir `#comments`

## UX

- Skip link `.sr` → `#conteudo`
- Botão voltar ao topo: aparece após ~**200px** de scroll; também verifica na carga (página aberta no meio)
- Hovers em links de arquivo, popular, labels, profile, botões

## Analytics (Umami)

- Script no **tema** (antes de `</body>`) — cobre **todas** as páginas que usam o tema (capa, post, marcador, estáticas, busca, arquivo). Não colocar no admin do Blogger.
- `!data:view.isLayoutMode` — não dispara no editor Layout.
- Instance: `https://umami.brayan.dev/script.js`
- Atributos (doc oficial):
  - `data-website-id` — site no Umami
  - `data-performance='true'` — Core Web Vitals (aba Performance)
  - `data-errors='true'` — erros JS / promises (aba Errors); requer Umami ≥ 3.5
  - `data-domains` — só `centralremo.blogspot.com` (evita staging/outros hosts)
  - `data-environment='production'`
- Docs: https://docs.umami.is/docs/tracker-configuration · https://docs.umami.is/docs/performance · https://docs.umami.is/docs/error-tracking

## Aplicar mudanças sem perder Layout

1. Só CSS → Personalizar → Adicionar CSS (quando possível)
2. Estrutura → editar este XML com gadgets intactos → `./scripts/check-theme.sh` → Restaurar
3. Depois de mudanças no painel Layout → novo backup antes da próxima edição estrutural

## Regressões conhecidas a evitar

1. Entregar XML sem `Image1`/`Image2` (ou sem `displayUrl`) — o gate pega
2. Reintroduzir Attribution / “Tecnologia do Blogger”
3. Voltar imagem pelo Header em vez das seções de logo
4. Forçar `background:#fff` nos comentários no dark mode
5. Threshold do “voltar ao topo” alto demais (ex.: 600px) em páginas curtas
6. PopularPosts só no “último ano” quando o produto esperado é semana
7. Remover `h1.sr` da capa ou criar segundo `h1` (Header `title` ou matéria)
8. Ignorar `data:this.show*` no Blog depois de customizar o markup
9. Fallback OG da capa desatualizado após trocar a logo
