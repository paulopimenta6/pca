## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- fatores
z <- centralizar_dados(folhas)
f <- svd(z)
print(dim(f$u))
print(f$d)
print(dim(f$v))
print(f$u %*% diag(f$d) %*% t(f$v))

## ---- ponte
print(f$d^2 / (nrow(z) - 1))
print(eigen(cov(z), symmetric = TRUE)$values)
print(round(z %*% f$v - f$u %*% diag(f$d), 10))
print(qr(z)$rank)
