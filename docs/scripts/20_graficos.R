## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- mapa
m <- pca_svd(flores, TRUE)
tema()
ver_escores(m)
ver_escores(m, iris$Species)

## ---- especies
if (isTRUE(getOption("knitr.in.progress"))) {
  experimento("especies")
} else if (interactive()) {
  print(experimento("especies"))
}

## ---- outras_vistas
tema()
ver_escores(m, eixos = c(2, 3))
scatterplot3d::scatterplot3d(m$escores[, 1:3], color = cores[as.integer(iris$Species)],
                            pch = 16, main = "As três primeiras componentes")

## ---- pares
if (isTRUE(getOption("knitr.in.progress"))) {
  experimento("pares")
} else if (interactive()) {
  print(experimento("pares"))
}

## ---- variaveis
tema()
circulo(m)
mapa_qualidade(m)
a <- indicadores(m)
barplot(a$contrib_var[, 1], col = cores, cex.names = .8,
        ylab = "Contribuição percentual para CP1")
abline(h = 25, lty = 2)

## ---- conjunto
ajuste <- prcomp(flores, scale. = TRUE)
biplot(ajuste, scale = 0, cex = c(.5, .8), main = "Ênfase nas observações")
biplot(ajuste, scale = 1, cex = c(.5, .8), main = "Ênfase nas variáveis")
