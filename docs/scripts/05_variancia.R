## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- desvios
x <- folhas$comprimento
n <- length(x)
media <- sum(x) / n
d <- x - media
print(data.frame(x, desvio = d, quadrado = d^2))
print(c(sum(d), sum(d^2)))

## ---- divisores
amostral <- sum(d^2) / (n - 1)
populacional <- sum(d^2) / n
print(c(amostral, populacional, sqrt(amostral)))
print(c(var(x), sd(x)))
