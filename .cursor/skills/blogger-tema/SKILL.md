---
name: blogger-tema
description: >-
  Mantém qualidade e conformidade do tema Blogger Central do Remo (XML Layouts
  v3, seções, gadgets, logos, SEO via código, Open Graph, dark mode). Use ao
  editar central-do-remo.xml, Layout, widgets/gadgets, logos do topo/rodapé,
  comentários, PopularPosts, ou boas práticas oficiais de tema Blogger.
---

# Blogger Tema — Central do Remo

Padrão de qualidade para editar o tema em [`central-do-remo.xml`](../../../central-do-remo.xml). Seguir a documentação oficial de Layout e preservar gadgets do backup.

## Fonte da verdade

1. Partir **sempre** do XML atual do repositório (já inclui settings de gadgets).
2. **Nunca** regenerar um “tema limpo” sem os `b:widget` / `b:widget-settings` — isso apaga logos, menus e configs do Layout.
3. IDs de seção (`logo_topo`, `header`, `page_body`, `logo_rodape`, etc.) são estáveis: não renomear sem necessidade.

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
- `Header1`, `Blog1`, `PopularPosts1`, `Profile1`, `Text1` e demais widgets já configurados

## Layout (regras oficiais)

- Tema: `b:layoutsVersion='3'`, `b:defaultwidgetversion='2'`, `b:responsive='true'`
- `b:section`: `id` único (obrigatório); `name` legível no painel; `showaddelement` controla “Adicionar gadget”; `maxwidgets` quando a seção deve ter limite; `locked='true'` só em gadgets que não devem ser movidos/excluídos
- Seção **só** contém widgets; HTML/wrappers ficam **fora** da seção
- Classes comuns (`header`, `main`, `sidebar`, `footer`) ajudam migração entre temas

Detalhes e links oficiais: [reference-layout.md](reference-layout.md)

## Qualidade via código do tema

Fazer no XML o que o tema controla; o resto fica com o autor do blog.

- **Heading**: um `h1` por página (capa: `h1.sr` com nome + assunto; matéria: título; marcador/busca/arquivo: contexto). Cards da capa em `h2`
- **Open Graph / Twitter**: `og:*` + `twitter:title|description|card|image`; com destaque usar 1200×630; sem destaque, fallback da logo (`Image1` `displayUrl`)
- **Blog (Layout)**: no markup de `artigo`/`cartao`, respeitar `data:this.showAuthor`, `showTimestamp`, `showLabels`, `showShareButtons`
- **Imagens**: `resizeImage` + `srcset` (400/800/1200/1600); primeiro card `fetchpriority=high` / eager; demais lazy; `alt` = título; dimensões explícitas
- **Fontes**: só pesos usados no CSS (Barlow 700/800, Inter 400/600/700)
- **A11y**: skip link, `nav` no menu principal, textos `.sr` fiéis (sem keyword stuffing); Header sem `h1` (o `h1` fica no Blog)
- **Dark mode / comentários**: não forçar fundo branco no editor de comentários; CSS de rodapé não pode vazar para `#comments`
- Dados estruturados: preferir os nativos do Blogger (`all-head-content`); evitar JSON-LD duplicado

Decisões e armadilhas deste tema: [reference-central-remo.md](reference-central-remo.md)

## Gate local

Após editar o XML e **antes** de sugerir Restaurar:

```bash
./scripts/check-theme.sh
```

Exit 0 obrigatório. O script valida seções/widgets críticos, `displayUrl` das logos, links do menu do rodapé e ausência de Attribution.

## Fora do escopo (não resolver na skill)

Search Console, `robots.txt`, texto dos posts, meta descrição preenchida no editor, Visível para mecanismos de pesquisa — orientar o usuário em uma linha e seguir.

## Checklist antes de entregar

- [ ] `./scripts/check-theme.sh` passou
- [ ] XML bem formado (tags Blogger/`b:` fechadas; CDATA intacto)
- [ ] Seções com `id` estável e `name` úteis no Layout
- [ ] Gadgets críticos presentes com settings (logos com `displayUrl`)
- [ ] `showaddelement` / `locked` / `maxwidgets` coerentes com a intenção
- [ ] Sem regressão: Attribution do Blogger no rodapé, logo só no Header, fundo branco forçado nos comentários, `h1` no Header
- [ ] Se a mudança for só CSS e o usuário teme perder Layout: oferecer CSS no Personalizar

## Como o usuário aplica

1. `./scripts/check-theme.sh`
2. Backup atual (se mexeu no Layout).
3. `Tema → Restaurar` com o XML (ou colar HTML só se souber o risco).
4. Ctrl+F5; conferir Layout (logos, menu do rodapé).
5. Open Graph: Sharing Debugger do Facebook + scrape again no link da **matéria**.
