# Referência — Layout e tema Blogger (oficial)

**A documentação do Google é a fonte da verdade.** Este arquivo é só atalho operacional. Se algo aqui, na skill, num tutorial ou no Blogger Kit divergir do Google, **siga o Google**.

## Fontes

### Oficiais (autoridade)

- [Page elements tags for layouts](https://support.google.com/blogger/answer/46888) — `b:section`, widgets, `showaddelement`, `growth`, `maxwidgets`
- [Ajuda do Blogger](https://support.google.com/blogger) — Layout, Tema, Personalizar

### Comunitárias (secundárias — validar sempre)

- [Root attributes (layoutsVersion)](https://blogger.fineshop.app/docs/theme-xml/reference/root-attributes)
- [b:section](https://blogger.fineshop.app/docs/theme-xml/layout/sections)
- [Layout editor](https://blogger.fineshop.app/docs/theme-xml/guides/layout-editor)

Não implementar comportamento de Layout “de cabeça”: consultar a doc oficial (ou este resumo + o link) antes de alterar seções, `growth` ou `b:template-skin`.

## Root do tema (Layouts v3)

No `<html>` deste projeto:

| Atributo | Valor típico | Função |
|----------|--------------|--------|
| `b:layoutsVersion` | `3` | Tema Layouts v3 (editor e recursos atuais) |
| `b:defaultwidgetversion` | `2` | Markup/dados padrão dos gadgets v2 |
| `b:responsive` | `true` | Tema responsivo |
| `b:css` | `false` | CSS controlado pelo tema (`b:skin`), não pelo default genérico |

Também: namespaces `xmlns:b`, `xmlns:data`, `xmlns:expr`.

## `b:section`

Áreas do Layout. Só podem conter `b:widget`. HTML em volta fica **fora** da seção.

| Atributo | Obrigatório | Notas |
|----------|-------------|--------|
| `id` | Sim | Único; letras/números (hífen/underscore ok na prática). Não usar só `expr:id` |
| `class` | Não | `header`, `main`, `sidebar`, `footer`, etc. ajudam migração |
| `name` | Não | Título no painel Layout |
| `maxwidgets` | Não | Limite de gadgets na seção |
| `showaddelement` | Não | `yes`/`true` = mostra “Adicionar gadget”; `no`/`false` = oculta |
| `growth` | Não | `vertical` (padrão) ou `horizontal` — arranjo dos **widgets dentro** da seção no editor ([docs](https://support.google.com/blogger/answer/46888)) |
| `preferred` | Não | Marca seção principal (ex.: barra lateral) |

### Como o painel Layout espelha o site

1. **`growth`**: só empilha/lado a lado os gadgets **de uma** seção — não posiciona seções irmãs.
2. **HTML em volta** das seções: permitido e recomendado (wrapper de colunas, pilha do rodapé, etc.).
3. **`b:template-skin`** com seletores `body#layout …`: é o lugar oficial para o editor ficar parecido com o blog.

**Armadilhas do editor:**
- Blogger aplica `float` nas `.section` — rodapé sem `clear`/`float:none` sobe ao lado da sidebar.
- Não usar `display:flex` no `<main>` sem `flex-direction:column !important`: Antes|Postagens|Depois viram **3 colunas**. Preferir `main`/`sidebar` com float clássico e seções internas em `block` 100%.

Rodapé deste tema: `footer-stack` (coluna: logo → título → texto → menu) + `footer-cols` (grid 3 colunas opcionais).

Ao salvar o tema, o Blogger grava quais widgets estão em cada seção. Restaurar XML **sem** esses widgets remove o que o usuário adicionou pelo Layout.

## `b:widget`

| Atributo | Notas |
|----------|--------|
| `id` | Único no tema (ex.: `Image1`, `Blog1`) |
| `type` | `Header`, `Blog`, `Image`, `PageList`, `LinkList`, `PopularPosts`, `Profile`, `Label`, `BlogArchive`, `Text`, `AdSense`, `BlogSearch`, … |
| `title` | Título editável; o markup customizado deve respeitar `data:title` quando fizer sentido |
| `locked` | `true` = não move/exclui pelo Layout |
| `visible` | Visibilidade |
| `version` | Versão do gadget (alinhar com `b:defaultwidgetversion`) |

### `b:widget-settings`

Configurações do painel (URLs de imagem, período de Mais lidas, links do menu, etc.). **Incluir no XML** se restauração/backup deve mantê-las. Exemplos críticos:

- Image: `displayUrl`, `displayWidth`, `displayHeight`, `link`, `shrinkToFit`
- PopularPosts: `timeRange`, `numItemsToShow`, `showThumbnails`
- LinkList: `text-N` / `link-N`

## O que o Layout controla vs o tema

| Painel Layout / gadget | Tema (XML/CSS) |
|------------------------|----------------|
| Adicionar/mover gadgets em seções com `showaddelement` | Posição das seções, HTML ao redor, CSS |
| Título e opções nativas do gadget | Markup `b:includable` pode ignorar opções se for 100% custom |
| Imagem do gadget Image | Estilo (tamanho, `border-radius`, hover) |
| Header: título/descrição/imagem nativa | Pode divergir do design; este tema usa texto + seção de logo separada |

Gadget **Blog** (`Postagens`): com visual personalizado, opções como autor/data/share no painel podem **não** refletir no front até o includable respeitar `data:` correspondente.

## Personalizar vs Restaurar

| Caminho | Efeito |
|---------|--------|
| `Personalizar → Avançado → Adicionar CSS` | CSS extra; não substitui gadgets |
| `Tema → Restaurar` / colar HTML completo | Substitui o tema; gadgets ausentes no arquivo somem |
| `Tema → Fazer backup` | XML com tema + widgets atuais — base correta para editar |

## Inclusões úteis do Blogger

- `<b:include data='blog' name='all-head-content'/>` — meta, feeds, dados que o Blogger injeta
- `resizeImage(url, width, ratio)` — redimensionamento de imagens do Blogger
- Condicionais: `data:view.isHomepage`, `data:view.isPost`, `data:view.featuredImage`, `data:view.description`

## Boas práticas de seção (checklist)

1. `id` estável e único
2. `name` claro em português no painel
3. `showaddelement='true'` só onde o dono deve adicionar gadgets
4. `maxwidgets='1'` em slots de logo única
5. Gadgets estruturais (`Blog`, `Header`, busca) com `locked='true'` se não devem ser removidos
6. Ao alterar includables, manter títulos/`data:` alinhados ao que o Layout edita
