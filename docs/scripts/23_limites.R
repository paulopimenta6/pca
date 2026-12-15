## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- influencia
mudada <- folhas
mudada["E", "largura"] <- 10
comparar <- function(x) {
  m <- pca_svd(x)
  c(inclinacao = m$vetores[2, 1] / m$vetores[1, 1],
    parcela = m$variancia$percentual[1])
}
print(rbind(original = comparar(folhas), alterada = comparar(mudada)))
tema()
for (x in list(folhas, mudada)) {
  v <- pca_svd(x)$vetores[, 1]
  plot(centralizar_dados(x), asp = 1, main = "Sensibilidade da direção")
  abline(0, v[2] / v[1], col = cores[2], lwd = 2)
}

## ---- extremo
if (isTRUE(getOption("knitr.in.progress"))) {
  experimento("extremo")
} else if (interactive()) {
  print(experimento("extremo"))
}

## ---- limites
u <- seq(-2, 2, length.out = 101)
curva <- cbind(u, u^2)
plot(curva, pch = 16, col = cores[1], main = "Uma curva com correlação nula")
print(cor(curva))
print(pca_svd(curva, TRUE)$variancia)
print(svd(centralizar_dados(cbind(curva, dobro = 2 * u)))$d)

## ---- repeticoes
print(estabilidade)
print(estabilidade(flores, repeticoes = 300, semente = 2026))
