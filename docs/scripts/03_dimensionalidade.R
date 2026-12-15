## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- duas_vistas
tema()
plot(folhas$comprimento, rep(0, 5), yaxt = "n", ylab = "",
     xlab = "Comprimento (cm)", col = cores[1], main = "Uma coordenada")
text(folhas$comprimento, 0, rownames(folhas), pos = 3)
plot(folhas, asp = 1, col = cores[1], main = "Duas coordenadas em cm")
text(folhas, labels = rownames(folhas), pos = 3)

## ---- espaco
print(dim(flores))
print(head(flores, 3))
scatterplot3d::scatterplot3d(flores[, c(1, 3, 4)], pch = 16,
  color = cores[as.integer(iris$Species)], main = "Três medidas de flores")

## ---- 3d
if (isTRUE(getOption("knitr.in.progress"))) {
  experimento("3d")
} else if (interactive()) {
  print(experimento("3d"))
}
