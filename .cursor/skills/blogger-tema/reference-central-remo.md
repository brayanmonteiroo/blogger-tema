# Referência — decisões do tema Central do Remo

Não reverter estas escolhas sem pedido explícito. Arquivo canônico: `central-do-remo.xml`.

Para **como** o Blogger trata seções/Layout/widgets, a fonte da verdade continua sendo a [documentação oficial](https://support.google.com/blogger/answer/46888) — este arquivo só registra decisões deste tema em cima dessa base.

## Identidade visual

- Cores: `--navy` (`#071a3d`), `--accent` (`#1e5eff`); variáveis no `b:skin` (grupo “Cores do Remo”)
- Tipografia: **só Inter** (400/600/700/800) — mesma URL no preload e no stylesheet; fallback `system-ui` (async mantido)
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
| Home — antes das postagens | `antes_posts` | true | some na matéria |
| Postagens | `page_body` | false | Blog locked |
| Home — depois das postagens | `depois_posts` | true | some na matéria |
| Matéria — abaixo do artigo | `apos_materia` | true | só post |
| Barra lateral | `sidebar_bottom` | true | preferred; PopularPosts, Label, Archive; Profile oculto |
| Logo do rodapé | `logo_rodape` | true | maxwidgets=1 |
| Rodapé colunas 1–3 | `rodape_1..3` | true | |
| Texto do rodapé | `sobre_rodape` | true | Text1 editável |
| Menu do rodapé | `menu_rodape` | true | LinkList1 |

## Rodapé

- **Sem** “Tecnologia do Blogger” / Attribution
- Texto: gadget Text (“Notícias e opinião…”)
- Menu: LinkList — Sobre, Privacidade, Cookies, **Feed** (Atom), **Sitemap**
  - Páginas: `/p/sobre.html`, `/p/politica-de-privacidade.html`, `/p/politica-de-cookies.html`
  - Feed Atom ([doc Google](https://support.google.com/blogger/answer/97933)): `/feeds/posts/default` (RSS: `?alt=rss`)
  - Sitemap: `/sitemap.xml` (o Blogger **já gera**; só linkar — enviar no Search Console se quiser)
  - Feed precisa estar ligado em Configurações → Feed de site (não “Nenhum”)

## Sidebar

- **Mais lidas** (`PopularPosts1`): `timeRange=LAST_WEEK`, miniaturas no markup do tema (`resizeImage` 144, 1:1). Ordem pode diferir do painel de estatísticas (períodos/atraso de recálculo)
- **Categorias** (`Label1`): sempre `<span class='label-count'><data:label.count/></span>` (sem `b:if` em `showFreqNumbers` — o Layout guarda `false` e sobrescreve o XML); parênteses no CSS, igual Arquivo
- **Arquivo** (`BlogArchive1`): `.post-count` com `(N)`
- **Lightbox** (clique em img do post): `.CSS_LIGHTBOX{z-index:100!important}` — o bundle do Blogger usa `10`, abaixo do `.topbar` (`50`)
- **Profile1**: `visible=false` na sidebar — o “Quem sou eu” saiu; autor aparece no **card da matéria** (`author.name`, `aboutMe`, foto, `profileUrl`). Rede social do autor **não** existe na API do Blogger (só link do perfil).

## Layout: capa vs artigo (limitação do Blogger)

O Blogger tem **um único** canvas Layout — **não** existem duas telas “editar capa” / “editar artigo”. O gadget **«Capa e artigo — editar opções»** (`Blog1`) controla as duas views (marque autor/data/marcadores/share no lápis do gadget).

Para **adicionar gadgets** extras, seções numeradas:

| Seção no painel | id | No site |
|-----------------|-----|---------|
| 1) Capa — gadgets acima da grade | `antes_posts` | só listas |
| 2) Postagens (capa + artigo) | `page_body` | Blog locked |
| 3) Capa — gadgets abaixo da grade | `depois_posts` | só listas |
| 4) Artigo — gadgets abaixo do conteúdo | `apos_materia` | só artigo |
| Barra lateral | `sidebar_bottom` | todas |

No editor Layout as quatro aparecem. Classes `home-view` / `post-view` no `<body>`.

**Formato de data nos cards:** `format … "d MMM yyyy"` (fixo). Formato “nativo” do blog: Configurações → Idioma e formatação.

## Matéria (`artigo`) — ordem fixa

1. Tag → `h1` → meta (autor, data, leitura, cats) — sem resumo  
2. Destaque → corpo → marcadores → Compartilhe  
3. **Card do autor** → **Nav** → **Relacionadas** → comentários  

## Cards da home (`cartao`)

Categoria → título → snippet → **autor · data** (sempre, se houver dados).

## Imagens no corpo da matéria

- Destaque (`article__hero`): se o corpo **começa** com bloco de mídia (`.tr-caption-container` / `.separator` / `img`), esconde o bloco inteiro (URLs externas ≠ arquivo do hero — ex. `blogger_img_proxy` vs `gstatic`)
- Mesmo arquivo “solto” mais abaixo: esconde; com legenda no meio do texto: **mantém**
- CSS: `max-width:100%!important` em imgs do body — HTML colado traz `max-width` inline gigante e estoura o layout
- **Não** usar CSS `:first-of-type` em `.separator` para dedupe

## SEO e compartilhamento (só código)

- `meta name="description"`: `data:view.description` **ou** fallback do blog (capa **e** matéria)
- Open Graph + Twitter (`twitter:title|description|card|image`)
- Com featured image: `og:image` / `twitter:image` 1200×630 + `summary_large_image`
- Sem destaque: fallback = `displayUrl` do Image1 (logo) + `twitter:card=summary`
- Se trocar a logo no Layout, atualizar também a URL hardcoded do fallback OG no `<head>`
- `h1.sr` só na capa; Header `title` **não** usa `h1`
- Cards / hero / Mais lidas / logos: `alt=""` quando o nome já está no link/`h1` adjacente (evita alt redundante no Lighthouse)
- Fontes: só Inter; preload + `media=print`/`onload` + noscript; pesos 400/600/700/800
- Iframes de comentário do tema: `title` acessível
- Manter `all-head-content`; Facebook Debugger na **matéria**

## PageSpeed: tema vs plataforma

**Corrigível no tema:** meta description, alts/dims/titles do markup nosso, fontes async, CLS das imagens do tema, anel/a11y Profile.

**Não corrigível no tema (Blogger/terceiros):** JS não usado ~centenas de KiB, TBT/long tasks, AdSense/comentários Google, cache de terceiros, CSP/HSTS/COOP, alt/compressão de imagens **dentro** de `data:post.body`.

## Opções do gadget Blog (Layout)

No markup de `artigo` / `cartao`, respeitar:

| Setting | Efeito |
|---------|--------|
| `showAuthor` | “Por …” na meta da matéria |
| `showTimestamp` | data (+ atualização se houver) na meta |
| `showLabels` | tag do topo + cats na meta + `#marcadores` + tags nos cards |
| `showShareButtons` | no Layout; no `artigo` o share é **sempre** exibido (`data:this` = post e a flag some) |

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
  - `data-domains` — `www.centraldoremo.com.br,centraldoremo.com.br` (canônico + apex do redirect); sem o host atual o tracker ignora a visita em silêncio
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
