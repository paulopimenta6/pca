## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- testar_setas
s <- cov(folhas)
print(s)
print(s %*% c(1, 0))
print(s %*% c(1, 1))

## ---- decompor
v <- cbind(c(1, 1), c(-1, 1)) / sqrt(2)
lambda <- c(4.5, 0.5)
print(crossprod(v))
print(v %*% diag(lambda) %*% t(v))
print(eigen(s, symmetric = TRUE))
