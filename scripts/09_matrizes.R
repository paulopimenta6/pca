## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- norma
v <- c(3, 4)
norma <- sqrt(sum(v^2))
u <- v / norma
print(u)
print(sum(u^2))

## ---- ponderar
z <- centralizar_dados(folhas)
print(z["A", ] * u)
print(sum(z["A", ] * u))
print(z %*% u)

## ---- produtos_matriciais
print(t(z))
print(t(z) %*% z)
print(crossprod(z) / (nrow(z) - 1))
print(z %*% diag(2))
