# Interface de sobrevivência

Importe os nove PNGs da pasta PNG no Roblox Studio. Use os IDs reais das imagens na experiência. Referencia.png é apenas o guia visual.

## Prompt para o Codex

Analise a interface existente e preserve combate, dados de XP e lógica de seleção. Use os arquivos deste pacote. Centralize os IDs em um módulo com chaves iguais aos nomes dos PNGs sem extensão. Se faltarem IDs, indique as chaves pendentes. Preserve a interface anterior até os IDs estarem disponíveis.

Monte três cartas com Carta.png na proporção 2:3. Sobreponha Agilidade, Mira e Cura em suas respectivas cartas, com ScaleType Fit, centro em (50%, 30%) e altura de 36%. Use Cristal no topo a 6% da altura, tamanho de 10% da altura e tonalidade da habilidade. Mantenha textos dinâmicos. Centralize nome, tipo/nível e bônus a 55%, 67% e 75% da altura. Use Botao em ImageButton a 86%, largura 62%, com o texto ESCOLHER sobreposto. Faça o cristal pulsar suavemente e use UIScale de 1 até 1,035 no foco. Preserve toque, teclado e controle. Ajuste a composição em telas pequenas.

Instale BarraXP.luau como ModuleScript e use no cliente. Reserve um Frame transparente na proporção 1774:212, sem rotação. Use as chaves Azul, Ouro e Moldura com valores no formato rbxassetid://ID. Sobreponha níveis em 8% e 92% da largura e XP em 50%, altura 53%, ZIndex do painel + 5. Use a cor original das ondas inicialmente. Para mudanças de fase, faça transição gradual de paleta com versões de textura apropriadas. Remova os antigos quadradinhos.

Exemplo de uso no LocalScript, adaptando os caminhos e eventos ao projeto

```lua
local montar = require(script.Parent.BarraXP)
local atualizar, remover = montar(painel, ids, xp / math.max(meta,1))
-- Ao receber XP
atualizar(xp / math.max(meta,1))
-- Ao trocar de nível, reposicione sem animar para trás
atualizar(novoXP / math.max(novaMeta,1), true)
-- Ao desmontar a interface, chame remover()
```

Teste no Studio em 0%, 1%, 50%, 95% e 100%, ganhos rápidos, mudança de nível, reabertura do menu e tela de celular. Verifique limites da energia e legibilidade. O módulo cobre apenas a animação da barra. A montagem das cartas, integração de dados e transições entre fases ficam a cargo do projeto.
