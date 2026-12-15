## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- indice
tamanho <- (folhas$comprimento + folhas$largura) / 2
forma <- (folhas$comprimento - folhas$largura) / 2
print(data.frame(folhas, tamanho, forma))

## ---- recuperar
print(cbind(comprimento = tamanho + forma, largura = tamanho - forma))
tema()
plot(tamanho, forma, asp = 1, main = "Mesmo tamanho, formas diferentes")
text(tamanho, forma, labels = rownames(folhas), pos = 3)

## ---- comparar
print(c(var(tamanho), var(forma)))
print(c(var(tamanho), var(1000 * tamanho)))
