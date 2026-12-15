## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- coeficientes
m <- pca_svd(flores, TRUE)
print(m$vetores)
print(m$z[1, ])
parcelas <- m$z[1, ] * m$vetores[, 1]
print(parcelas)
print(c(sum(parcelas), m$escores[1, 1]))

## ---- associacao
a <- indicadores(m)
print(a$correlacoes)
print(sweep(m$vetores, 2, sqrt(m$autovalores), "*"))
print(rowSums(a$cos2_var[, 1:2]))

## ---- contribuicoes
print(a$contrib_var)
print(colSums(a$contrib_obs))
print(head(a$contrib_obs[, 1:2]))
print(head(rowSums(a$cos2_obs[, 1:2])))
