## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- sombra
x <- c(-1, 0)
v <- c(1, 1) / sqrt(2)
escore <- sum(x * v)
sombra <- escore * v
residuo <- x - sombra
print(list(escore = escore, sombra = sombra, residuo = residuo))
print(sum(residuo * v))

## ---- girar
angulos <- seq(0, 180, by = 1)
variancias <- sapply(angulos, function(a) projecao(folhas, a)$variancia)
print(angulos[which.max(variancias)])
tema()
plot(angulos, variancias, type = "l", lwd = 3, col = cores[1],
     xlab = "Ângulo em graus", ylab = "Variância projetada")
ver_projecao(folhas, 45)

## ---- angulo
if (isTRUE(getOption("knitr.in.progress"))) {
  experimento("angulo")
} else if (interactive()) {
  print(experimento("angulo"))
}
