## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- unidades
mm <- folhas
mm$comprimento <- 10 * mm$comprimento
print(cov(mm))
print(cor(mm))
print(cor(folhas))

## ---- padronizar
z <- padronizar_dados(mm)
print(z)
print(apply(z, 2, sd))
print(all.equal(cov(z), cor(folhas)))
print(all.equal(z, scale(folhas), check.attributes = FALSE))
tema()
barplot(rbind(diag(cov(folhas)), diag(cov(mm))), beside = TRUE,
        col = cores[1:2], legend.text = c("Em cm", "Comprimento em mm"),
        ylab = "Variância na unidade de cada coluna ao quadrado")

## ---- escala
if (isTRUE(getOption("knitr.in.progress"))) {
  experimento("escala")
} else if (interactive()) {
  print(experimento("escala"))
}
