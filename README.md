# THE CHAOS — World Builder

Projeto de construção do mundo inicial de **THE CHAOS**, pensado para um jogo Roblox colorido, acolhedor e divertido, desenvolvido e testado pelo Rustudio Android.

## Direção visual

Um mundo de jardim e vila: gramados verdes, flores grandes, árvores fofinhas, caminhos de terra, cercas de madeira, casinhas coloridas, ovos misteriosos e cantinhos secretos. A inspiração é a linguagem visual de jogos de coleção e jardinagem do Roblox — sem estética futurista ou neon.

## Estrutura

- `Plugins/MapBuilder.plugin.lua` — plugin Luau que gera o mundo dentro do editor.
- `Docs/MAP-DESIGN.md` — conceito visual e organização do cenário.
- `Docs/ANDROID-TESTING.md` — como testar no Rustudio pelo Android.

## O que o Builder cria

- Praça de entrada com spawn e letreiro THE CHAOS.
- Oito jardins individuais cercados, cada um com casinha e canteiros.
- Loja de ovos misteriosos e loja de sementes.
- Lago com ponte, bosque misterioso, árvores, cogumelos e flores.
- Iluminação diurna e paleta pastel.

O plugin cria `Workspace.TheChaos_Map`. Ao gerar novamente, substitui somente essa pasta, sem apagar construções que estejam fora dela.

## Etapa atual e limitações

Esta entrega constrói o cenário 3D. Os ovos, canteiros, lojas e jardins são elementos visuais preparados para receber sistemas de jogo depois. Ainda não existem incubação, pets funcionais, plantio/crescimento, roubo entre jogadores, economia, salvamento ou eventos automáticos. Essas mecânicas serão desenvolvidas e testadas em etapas separadas.

## Compatibilidade e segurança

- Usa Luau e instâncias nativas do Roblox.
- Não usa HTTP, arquivos externos, credenciais ou serviços de terceiros.
- Não publica a experiência automaticamente.
- O Rustudio Android informa suporte a plugins, mas a compatibilidade precisa ser validada no aparelho.
