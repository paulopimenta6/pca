# A projeção é calculada no sistema centrado, em graus.
projecao <- function(x, graus) {
  z <- centralizar_dados(x)
  stopifnot(ncol(z) == 2)
  angulo <- graus * pi / 180
  v <- c(cos(angulo), sin(angulo))
  t1 <- drop(z %*% v)
  ajuste <- outer(t1, v)
  list(v = v, escores = t1, pontos = ajuste, variancia = var(t1),
       erro = sum((z - ajuste)^2))
}

# Distância entre projetores. Invariante a sinais e rotações internas.
distancia_subespaco <- function(v, w) {
  norm(tcrossprod(v) - tcrossprod(w), "F")
}

alinhar <- function(v, referencia) {
  sinais <- ifelse(colSums(v * referencia) < 0, -1, 1)
  sweep(v, 2, sinais, "*")
}
