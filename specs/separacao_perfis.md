# Separação dos perfis: Cliente e Empreendedor

## Regra
A tela "Escolha de Perfil" é o único ponto de ligação entre os dois perfis. Cada perfil tem o seu próprio conjunto de telas e a sua própria navegação. Não há login nem permissões (não existe back-end): a separação é de telas e de navegação.

## Perfil Cliente (toque em "Sou Cliente")
Telas: Localização, Lojas, Perfil da loja, Rota, WhatsApp, Instagram. Barra inferior do cliente (casa, balão, pessoa, calendário) nas telas que a têm no Figma.
Fluxo: Escolha de Perfil > Localização > ("Comércio Local") > Lojas > ("Info" Márcia Store) > Perfil da loja > ("Como chegar") > Rota; Perfil e Rota > Instagram ou WhatsApp.

## Perfil Empreendedor (toque em "Sou Empreendedor")
Telas: Menu, Visão Geral (indicadores), Visão Geral (tráfego e bairros), E-commerce (catálogo), Projetos. Sem a barra inferior do cliente.
Fluxo: Escolha de Perfil > Menu > ("Visão Geral") > Visão Geral > ("Continuar") > Visão Geral de tráfego; Menu > ("eCommerce") > E-commerce; Menu > ("Projetos") > Projetos.

## Critérios de aceitação
1. Nenhuma tela do perfil Cliente tem botão ou ícone que abre uma tela do perfil Empreendedor, e vice-versa.
2. No perfil Empreendedor, "Sair" no Menu volta para a Escolha de Perfil.
3. No perfil Cliente, a seta "<" da primeira tela (Localização) volta para a Escolha de Perfil.
4. Ao voltar para a Escolha de Perfil, o histórico de telas do perfil anterior é descartado: tocar na seta "<" ou no botão voltar do navegador na Escolha de Perfil não reabre telas do perfil anterior.
5. A tela Home do cliente (produtos, banners e carrinho) não faz parte do fluxo.

## Limite
Sem login, cadastro nem permissões. Não criar outras telas.
