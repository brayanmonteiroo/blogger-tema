---
name: blogger-tema
description: >-
  Mantém o tema Blogger Central do Remo alinhado à documentação oficial do
  Google (seções, widgets, Layout, template-skin) e ao XML do repo. Use ao
  editar central-do-remo.xml, Layout, gadgets, logos, SEO/Open Graph, dark mode
  ou qualquer dúvida de tema Blogger — consultar a doc oficial antes de inventar.
---

# Blogger Tema — Central do Remo

Padrão de qualidade para editar o tema em [`central-do-remo.xml`](../../../central-do-remo.xml).

## Fonte da verdade (ordem obrigatória)

1. **Documentação oficial do Blogger (Google)** — autoridade máxima para XML de tema, `b:section`, widgets, Layout e atributos (`showaddelement`, `growth`, `maxwidgets`, `locked`, etc.).
   - [Page elements tags for layouts](https://support.google.com/blogger/answer/46888)
   - [Ajuda do Blogger](https://support.google.com/blogger)
2. **Este repositório** — `central-do-remo.xml` + [reference-central-remo.md](reference-central-remo.md) para decisões e gadgets já configurados.
3. **Resumo operacional** — [reference-layout.md](reference-layout.md) (atalho; se conflitar com o Google, prevalece o Google).
4. **Fontes comunitárias** (Blogger Kit, blogs, Stack Overflow) — só apoio. **Nunca** substituem a doc oficial. Validar no blog real antes de confiar.

### Regras anti-merda

- Dúvida sobre Layout/seções/widgets → **abrir/ler a doc oficial** (ou o resumo em `reference-layout.md` + o link do Google) **antes** de editar.
- Não “adivinhar” atributos nem reinventar o painel Layout com gambiarra sem checar `growth`, HTML em volta das seções e `b:template-skin` / `body#layout`.
- Partir **sempre** do XML atual do repo (já inclui settings de gadgets).
- **Nunca** regenerar um “tema limpo” sem os `b:widget` / `b:widget-settings` — apaga logos, menus e configs do Layout.
- IDs de seção (`logo_topo`, `header`, `page_body`, `logo_rodape`, etc.) são estáveis: não renomear sem necessidade.

## Workflow de mudança

| Tipo | Como aplicar |
|------|----------------|
| Só visual (cor, borda, hover) | Preferir orientar `Tema → Personalizar → Avançado → Adicionar CSS` se o usuário não quiser restaurar o XML |
| Estrutura / markup / novos gadgets | Editar o XML **preservando** todos os `b:widget-settings` existentes; rodar `./scripts/check-theme.sh` |
| Após o usuário mexer no Layout | Pedir backup (`Tema → Fazer backup`) e usar esse arquivo como base |

### Preservar gadgets críticos

Ao editar o XML, **não remover nem esvaziar**:

- `Image1` em `#logo_topo` e `Image2` em `#logo_rodape` (`displayUrl`, link, shrinkToFit)
- `LinkList1` em `#menu_rodape` (Sobre, Privacidade, Cookies)
- `Header1`, `Blog1`, `PopularPosts1`, `Text1` e demais widgets já configurados
- `Profile1` pode ficar `visible=false` (autor vai no card da matéria)

## Layout (resumo; doc Google manda)

- Tema: `b:layoutsVersion='3'`, `b:defaultwidgetversion='2'`, `b:responsive='true'`
- `b:section`: `id` único; `name` no painel; `showaddelement`; `maxwidgets`; `growth` = widgets **dentro** da seção; `locked` nos gadgets que não saem
- Seção **só** widgets; HTML/wrappers **fora** da seção
- Painel Layout ≠ site automático: espelhar com HTML em volta + `b:template-skin` (`body#layout`)
- **Layout validado (não regredir):** float clássico no meio (`main` 66% / sidebar 32%); Antes→Posts→Depois em bloco 100%; rodapé empilhado; só `#rodape_1/2/3` lado a lado; **nunca** `display:flex` row no `<main>`
- **Profile:** nome em texto; só “Ver meu perfil completo” é link
- **Logos:** mesmo anel accent do Quem sou eu (não voltar ao ring branco genérico)

Antes de mudar estrutura de Layout: reler [reference-layout.md](reference-layout.md) e a [doc oficial](https://support.google.com/blogger/answer/46888).

## Qualidade via código do tema

Fazer no XML o que o tema controla; o resto fica com o autor do blog.

- **Heading**: um `h1` por página (capa: `h1.sr`; matéria: título; filtros: contexto). Cards em `h2`
- **Meta description**: sempre (`view.description` ou fallback) — não só na capa
- **Open Graph / Twitter**: com destaque 1200×630; sem destaque, logo
- **Blog (Layout)**: respeitar `data:this.showAuthor|showTimestamp|showLabels|showShareButtons`
- **Matéria**: meta (sem resumo) → destaque → corpo → share → prev/next → relacionadas 2×2 → **card do autor**; seções Layout `antes_posts`/`depois_posts` (home) e `apos_materia` (post)
- **Dedupe destaque/corpo**: só imagem solta (sem legenda); nunca `.tr-caption-container`; sem CSS `:first-of-type` em `.separator`
- **Imagens do tema**: `alt` real; `width`/`height`; cards com srcset; Mais lidas com alt=título
- **Fontes**: só **Inter** (async: preload + `media=print` onload + noscript); pesos 400/600/700/800 — não misturar segunda família; tamanhos de título ~25% menores que com Barlow Condensed
- **A11y**: skip link, `nav`, iframes de comentário com `title`; Profile `dl` só com `dt`/`dd`
- **Dark mode / comentários**: não forçar branco no editor; CSS do rodapé não vaza para `#comments`
- **PageSpeed**: não gastar ciclo tentando remover JS/TBT do Blogger/AdSense — ver [reference-central-remo.md](reference-central-remo.md)
- Dados estruturados: nativos (`all-head-content`); evitar JSON-LD duplicado

Decisões e armadilhas deste tema: [reference-central-remo.md](reference-central-remo.md)

## Gate local

Após editar o XML e **antes** de sugerir Restaurar:

```bash
./scripts/check-theme.sh
```

Exit 0 obrigatório. O script valida seções/widgets críticos, `displayUrl` das logos, links do menu do rodapé e ausência de Attribution.

## Fora do escopo (não resolver na skill)

Search Console, `robots.txt`, texto/alt das imagens **dentro** do post, CSP/HSTS do host, JS não usado do Blogger, Visível para mecanismos de pesquisa — uma linha ao usuário e seguir. Meta description **fallback** é do tema; descrição boa por post continua sendo do autor no painel.

## Checklist antes de entregar

- [ ] `./scripts/check-theme.sh` passou
- [ ] XML bem formado (tags Blogger/`b:` fechadas; CDATA intacto)
- [ ] Seções com `id` estável e `name` úteis no Layout
- [ ] Gadgets críticos presentes com settings (logos com `displayUrl`)
- [ ] `showaddelement` / `locked` / `maxwidgets` / `growth` coerentes com a doc oficial
- [ ] Mudança de Layout conferida contra a doc Google (não só “achismo” / CSS solto)
- [ ] Sem regressão: Attribution do Blogger no rodapé, logo só no Header, fundo branco forçado nos comentários, `h1` no Header
- [ ] Se a mudança for só CSS e o usuário teme perder Layout: oferecer CSS no Personalizar

## Como o usuário aplica

1. `./scripts/check-theme.sh`
2. Backup atual (se mexeu no Layout).
3. `Tema → Restaurar` com o XML (ou colar HTML só se souber o risco).
4. Ctrl+F5; conferir Layout (logos, menu do rodapé).
5. Open Graph: Sharing Debugger do Facebook + scrape again no link da **matéria**.
