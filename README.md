# blogger-tema

Tema XML do [Central do Remo](https://centralremo.blogspot.com/) para Blogger (Layouts v3): responsivo, editável pelo painel Layout, com SEO/Open Graph e modo claro/escuro.

## Arquivos

| Caminho | Conteúdo |
|---------|----------|
| [`central-do-remo.xml`](central-do-remo.xml) | Tema completo (markup, CSS, gadgets e settings) |
| [`scripts/check-theme.sh`](scripts/check-theme.sh) | Gate local: logos, seções e gadgets críticos |
| [`.cursor/skills/blogger-tema/`](.cursor/skills/blogger-tema/) | Skill do agente: padrões, docs de Layout e decisões do tema |

## Aplicar no Blogger

1. Rode o gate: `./scripts/check-theme.sh`
2. Faça backup: **Tema →** seta ao lado de Personalizar → **Fazer backup**.
3. **Tema → Restaurar** e envie `central-do-remo.xml`.
4. Atualize a página com Ctrl+F5.
5. Confira em **Layout** se logos, menu do rodapé e gadgets laterais continuam lá.

Se o Blogger avisar remoção de gadgets (ex.: Attribution), confirme só o que fizer sentido. Gadgets que você adicionou pelo Layout e que **não** estão no XML somem na restauração — por isso o arquivo do repo deve sempre incluir as configurações atuais.

## Editar sem perder logos

- **Só CSS** (cor, borda, hover): preferir **Tema → Personalizar → Avançado → Adicionar CSS**.
- **Estrutura / markup**: editar o XML do repo **preservando** os `b:widget-settings` (em especial `displayUrl` das logos e o LinkList do rodapé).
- Depois de mexer no Layout no blog: baixe um backup novo e use-o como base no Git.
- Antes de restaurar: `./scripts/check-theme.sh` (exit 0).

## O que o tema já cobre

- Seções com “Adicionar gadget” (menu, faixa, antes/depois dos posts, sidebar, rodapé)
- Logos do topo e do rodapé via gadgets Imagem no Layout
- Open Graph + Twitter Cards (imagem de destaque ou fallback da logo na capa)
- Tipografia só Inter (async); imagens responsivas nos cards; `h1` na capa (sr); menu acessível
- Opções do gadget Postagens (autor, data, marcadores, compartilhar) respeitadas no markup
- Dark mode (incluindo ajuste da caixa de comentários do Google)
- Menu do rodapé (Sobre, Privacidade, Cookies) editável no Layout — sem “Tecnologia do Blogger”

## Skill (Cursor)

Ao trabalhar neste repo, a skill `blogger-tema` orienta o agente a seguir a documentação de Layout e as regras do tema. Detalhes em:

- [SKILL.md](.cursor/skills/blogger-tema/SKILL.md)
- [reference-layout.md](.cursor/skills/blogger-tema/reference-layout.md)
- [reference-central-remo.md](.cursor/skills/blogger-tema/reference-central-remo.md)

## Changelog

### 2026-12-05

- Gate `scripts/check-theme.sh` (logos `displayUrl`, seções, Attribution)
- Tipografia: só Inter (async); meta description em todas as views
- Twitter Cards + `og:image` fallback (logo) quando não há destaque
- Markup do Blog respeita `showAuthor` / `showTimestamp` / `showLabels` / `showShareButtons`
- Header sem `h1` duplicado no includable `title`

## Documentação oficial

- [Page elements tags for layouts](https://support.google.com/blogger/answer/46888)
