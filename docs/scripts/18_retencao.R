## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- espectro
m <- pca_svd(flores, TRUE)
print(m$variancia)
grafico_variancia(m)
screeplot(prcomp(flores, scale. = TRUE), type = "lines",
          main = "Queda da variância por eixo")

## ---- criterios
print(which(m$variancia$acumulada >= 95)[1])
print(which(m$autovalores > 1))
print(sapply(1:4, function(k) avaliar_reconstrucao(m, k)$rmse))

## ---- ruido
print(analise_paralela)
comparacao <- analise_paralela(flores, repeticoes = 1000, semente = 2026)
print(comparacao)
