## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- produtos
z <- centralizar_dados(folhas)
produtos <- z[, 1] * z[, 2]
print(cbind(z, produtos))
sxy <- sum(produtos) / (nrow(z) - 1)
print(sxy)

## ---- matriz_cov
s <- cov(folhas)
print(s)
r <- sxy / (sd(folhas[, 1]) * sd(folhas[, 2]))
print(r)
print(cor(folhas))
tema()
plot(z, asp = 1, col = cores[1])
abline(h = 0, v = 0, lty = 2)
text(z, rownames(z), pos = 3)

## ---- curva
a <- -3:3
print(cor(a, a^2))
plot(a, a^2, pch = 19, main = "Relação determinística em U")
