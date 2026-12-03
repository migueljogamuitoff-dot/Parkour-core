# Testar no Rustudio Android

## Objetivo
Validar que o plugin aparece no menu Plugins, executa e cria o mapa sem travar o editor.

## Passos
1. Baixe `Plugins/MapBuilder.plugin.lua` deste repositório.
2. No Rustudio, abra o gerenciador/menu de Plugins e procure a opção para instalar ou carregar um plugin local.
3. Selecione o arquivo Luau baixado, caso essa opção esteja disponível na sua versão.
4. Abra um place de teste vazio e salve uma cópia antes de executar.
5. No menu **Plugins**, escolha **Parkour Legends → Build Map**.
6. No Explorer, confirme que existe `Workspace > ParkourLegends_Map`.
7. Confira o spawn, a praça, os checkpoints e a ilha final.
8. Salve como um novo arquivo `.rbxlx` ou `.rbxl`.

## Se não aparecer opção para plugin local
Não renomeie arquivos do sistema nem altere pastas protegidas do aplicativo. Envie o que aparece no menu Plugins/gerenciador de plugins; o método de instalação será ajustado à versão do Rustudio.

## Limitações desta primeira versão
- Os checkpoints são marcadores no mapa, ainda não salvam o progresso do jogador.
- Os obstáculos vermelhos são marcadores visuais, ainda não causam dano.
- Não há moedas, loja, mina, PvP ou persistência nesta primeira entrega.
- O mapa ainda precisa ser aberto e validado no Rustudio Android antes de ser considerado testado.
