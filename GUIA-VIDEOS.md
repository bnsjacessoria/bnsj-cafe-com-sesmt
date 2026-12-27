# Vídeos verticais: área segura (Instagram e TikTok)

Referência para toda edição de Reels, TikTok e Shorts. Origem: cortes vistos no celular em 27/12/2026
(título sob o topo do Instagram; laterais cortadas no TikTok).

## Medidas (quadro 1080 x 1920; em 720 x 1280, multiplicar por 2/3)
| Borda | Deixar livre | Motivo |
|---|---|---|
| Topo | 300 px | barra do celular, "Reels/Amigos", busca; o feed 4:5 também corta o topo |
| Laterais | 100 px de cada lado | TikTok corta os lados em celular comprido |
| Base | 420 px | nome, legenda e barra de pesquisa |
| Direita, metade de baixo | 150 px | botões de curtir, comentar e salvar |

Título, crédito, legendas, cards, selo, logo e @ ficam dentro de x 100–980 e y 300–1500.
O fundo pode ir até as bordas.

## Regras
1. Nunca cobrir o texto do vídeo original; se o título descer, descer o vídeo junto.
2. Antes de entregar, simular o corte lateral (recortar a 886 x 1920) e conferir 2 quadros.
3. Já publicado fica como está; ajustar só o que ainda vai sair.

## Molde dos reacts (`react-figurinha.py`, 720 x 1280): valores propostos, ainda não testados
| Item | Antes | Depois |
|---|---|---|
| Título, linha 1 / linha 2 / crédito (y) | 26 / 80 / 132 | 210 / 264 / 316 |
| Degradê do topo (altura) | 230 | 420 |
| `legenda_original` destino padrão | 175 | 360 |
| Card (`yfim`) | `H - ch - 40` | `H - ch - 280` |
| Card (`X`) | `W - 410 - 24` | `W - 410 - 70` |

## Vídeo já renderizado
`./ajustar_area_segura.sh entrada.mp4 saida.mp4` reduz o quadro a 82%, desce e completa com fundo desfocado.
Resolve topo e laterais. Não garante a base: um card muito baixo continua sob a legenda.
