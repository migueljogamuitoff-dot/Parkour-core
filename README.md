# Parkour Legends — Builder

Ferramenta inicial para construir o mapa de **Parkour Legends** no Rustudio Android.

## Visão da primeira versão

Um arquipélago suspenso sobre as nuvens, com um lobby central de pedra clara, detalhes turquesa e dourados, cachoeiras, vegetação tropical e uma rota de parkour com 30 obstáculos progressivos.

## Estrutura

- `Plugins/MapBuilder.plugin.lua` — plugin Luau que gera o cenário dentro do editor.
- `Docs/MAP-DESIGN.md` — conceito visual e organização do mapa.
- `Docs/ANDROID-TESTING.md` — como testar no Rustudio pelo Android.

## Como funciona

O plugin cria uma pasta chamada `ParkourLegends_Map` no Workspace. Ao gerar novamente, ele substitui somente essa pasta, sem apagar construções que estejam fora dela.

A primeira versão cria o cenário e os pontos de checkpoint como peças identificadas por atributos. A lógica de progresso, salvamento e recompensas será adicionada em uma etapa separada, depois de validar a construção no Rustudio.

## Compatibilidade

O projeto usa Luau e APIs comuns do Roblox Studio. O Rustudio Android informa suporte à execução de plugins, mas a compatibilidade de cada API deve ser testada no aparelho. Nenhuma publicação no Roblox é feita automaticamente.

## Segurança

- O plugin só remove a pasta que ele próprio criou.
- Não usa HTTP, arquivos externos, credenciais ou serviços de terceiros.
- Não altera projetos na nuvem nem publica experiências.
