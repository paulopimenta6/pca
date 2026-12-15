## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- reconstruir
m <- pca_svd(flores, TRUE)
rec <- reconstruir_dados(m, 2)
print(rbind(real = unlist(flores[1, ]), aproximada = rec[1, ]))
avaliacao <- avaliar_reconstrucao(m, 2)
print(avaliacao$por_variavel)
print(c(mse = avaliacao$mse, rmse = avaliacao$rmse))

## ---- erros
rmse <- sapply(1:4, function(k) avaliar_reconstrucao(m, k)$rmse)
tema()
plot(1:4, rmse, type = "b", xlab = "Componentes", ylab = "RMSE padronizado")
print(head(sort(avaliacao$por_linha, decreasing = TRUE)))

## ---- reconstrucao
if (isTRUE(getOption("knitr.in.progress"))) {
  experimento("reconstrucao")
} else if (interactive()) {
  print(experimento("reconstrucao"))
}

## ---- teste
fora <- seq(5, nrow(flores), by = 5)
treino <- flores[-fora, ]
teste <- flores[fora, ]
ajuste <- pca_svd(treino, TRUE)
novos <- projetar_dados(ajuste, teste, 2)
volta <- reconstruir_dados(ajuste, 2, novos)
print(sqrt(colMeans((as.matrix(teste) - volta)^2)))
referencia <- predict(prcomp(treino, scale. = TRUE), teste)
print(max(abs(abs(novos) - abs(referencia[, 1:2]))))
