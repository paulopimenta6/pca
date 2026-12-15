## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- passo_dados
x <- as.matrix(folhas)
n <- nrow(x)
media <- colSums(x) / n
print(x)
print(media)

## ---- passo_cov
z <- sweep(x, 2, media, "-")
print(colSums(z))
s <- t(z) %*% z / (n - 1)
print(s)

## ---- passo_raizes
delta <- 5^2 - 4 * 2.25
valores <- (5 + c(1, -1) * sqrt(delta)) / 2
print(valores)
print(sapply(valores, function(a) det(s - a * diag(2))))

## ---- passo_direcoes
v <- cbind(CP1 = c(1, 1), CP2 = c(-1, 1)) / sqrt(2)
print(v)
print(crossprod(v))

## ---- passo_escores
escores <- z %*% v
print(escores)
print(cov(escores))

## ---- passo_reducao
fracao <- valores / sum(valores)
print(100 * fracao)
t1 <- escores[, 1, drop = FALSE]
v1 <- v[, 1, drop = FALSE]
print(t1)
tema()
ver_projecao(folhas)

## ---- folhas
if (isTRUE(getOption("knitr.in.progress"))) {
  experimento("folhas")
} else if (interactive()) {
  print(experimento("folhas"))
}

## ---- passo_retorno
aproximacao <- t1 %*% t(v1)
recuperado <- sweep(aproximacao, 2, media, "+")
print(recuperado)

## ---- passo_erro
residuos <- x - recuperado
print(round(residuos, 6))
print(rowSums(residuos^2))
print(c(soma = sum(residuos^2), media = mean(residuos^2),
        raiz = sqrt(mean(residuos^2))))
print(all.equal(z, escores %*% t(v), check.attributes = FALSE))
