# Testar THE CHAOS no Rustudio Android

## Objetivo

Validar que o plugin aparece no menu Plugins, executa e cria o mundo sem travar o editor.

## Passos

1. Baixe `Plugins/MapBuilder.plugin.lua` deste repositório.
2. No Rustudio, abra o gerenciador/menu de Plugins e procure a opção para instalar ou carregar um plugin local.
3. Selecione o arquivo Luau baixado, caso essa opção esteja disponível na sua versão.
4. Abra um place de teste vazio e salve uma cópia antes de executar.
5. No menu **Plugins**, escolha **THE CHAOS → Build World**.
6. No Explorer, confirme que existe `Workspace > TheChaos_Map`.
7. Confira a praça, os oito jardins, as casinhas, as lojas, o lago e o bosque.
8. Salve como um novo arquivo `.rbxlx` ou `.rbxl`.

## Se não aparecer opção para plugin local

Não renomeie arquivos do sistema nem altere pastas protegidas do aplicativo. Informe o que aparece no menu Plugins/gerenciador de plugins; o método de instalação será ajustado à versão do Rustudio.

## Limitações desta primeira versão

- Esta versão cria o cenário visual; ainda não implementa as mecânicas de ovos, pets, plantio, roubo, moedas ou salvamento.
- O mapa ainda precisa ser aberto e validado no Rustudio Android antes de ser considerado testado.
- Se o editor ficar lento, podemos reduzir a quantidade de flores e objetos decorativos.
