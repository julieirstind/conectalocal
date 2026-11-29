# Tela "Lojas" (lista de lojas)

## Elementos (de cima para baixo)
1. Cabeçalho: seta "<" verde-água à esquerda e, ao lado, campo de busca com o texto cinza claro "Procure sua loja ou produto favorito" e ícone de lupa à direita. (Barra de status do celular não é implementada.)
2. Linha de ordenação: texto pequeno "Ordenar", botão preto arredondado "A-Z", dois ícones redondos claros e, à direita, o título "Lojas" em verde-água, grande.
3. Quatro cartões verde-água claro, com cantos arredondados, um embaixo do outro, nesta ordem. Cada cartão tem: logo quadrado à esquerda; à direita, nome em negrito e descrição pequena; abaixo, um botão preto arredondado "Info" e 4 ícones redondos de contorno (Instagram, "i", "?", coração).
   - Márcia Store — "Loja de roupas femininas"
   - Avalia Car — "Mecânico, especialista em carros"
   - UrbanFix — "Loja de materiais de construção"
   - Prime Food — "Restaurante americano"
4. Barra inferior: pílula verde-água escuro com 4 ícones claros, nesta ordem: casa, balão de conversa, pessoa, calendário. Sem texto.

## Critérios de aceitação
1. Ao abrir a tela, aparecem os elementos 1 a 4 com os textos exatamente como acima.
2. Ao tocar em "Info" do cartão "Márcia Store", abre a tela Perfil da loja (Márcia Store).
3. Ao tocar em "Info" dos outros três cartões, aparece o aviso "Tela ainda não disponível" na parte de baixo da tela.
4. Ao tocar na seta "<", volta para a tela anterior.
5. Ao tocar no ícone da casa da barra inferior, abre a tela Localização (início do cliente). Ao tocar nos outros 3 ícones (balão, pessoa, calendário), aparece o aviso "Tela ainda não disponível".
6. Ao tocar nos ícones redondos dos cartões, no campo de busca, em "A-Z" ou nos dois ícones da linha de ordenação, aparece o aviso "Tela ainda não disponível".

## Limite
Nada além disso é tocável (a busca e a ordenação não funcionam). A lista tem 4 lojas fixas. Não criar outras telas.

## Dados fixos (sem back-end)
Os textos das lojas acima e os 4 logos exportados do Figma (assets/).

## Visual de referência
Cartões e botões em verde-água claro (~#B9E2DF); título e seta ~#2BA39B; barra inferior em verde-água mais escuro (~#2E9B90); botões "Info" e "A-Z" pretos com texto branco.
