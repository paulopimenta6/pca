projetar_dados <- function(m, novos, k = ncol(m$vetores)) {
  i <- validar_k(k, ncol(m$vetores))
  x <- validar_dados(novos, minimo = 1L)
  nomes <- rownames(m$vetores)
  if (ncol(x) != nrow(m$vetores) || (!is.null(nomes) && !setequal(nomes, colnames(x))))
    stop("Colunas incompatíveis com o ajuste.")
  if (!is.null(nomes)) x <- x[, nomes, drop = FALSE]
  z <- sweep(sweep(x, 2, m$centro, "-"), 2, m$escala, "/")
  z %*% m$vetores[, i, drop = FALSE]
}

reconstruir_dados <- function(m, k, escores = m$escores) {
  i <- validar_k(k, ncol(m$vetores))
  z <- tcrossprod(escores[, i, drop = FALSE], m$vetores[, i, drop = FALSE])
  sweep(sweep(z, 2, m$escala, "*"), 2, m$centro, "+")
}

avaliar_reconstrucao <- function(m, k) {
  i <- validar_k(k, ncol(m$vetores))
  erro <- m$z - tcrossprod(m$escores[, i, drop = FALSE], m$vetores[, i, drop = FALSE])
  original <- sweep(erro, 2, m$escala, "*")
  list(residuos = original, mse = mean(erro^2), rmse = sqrt(mean(erro^2)),
       por_variavel = sqrt(colMeans(original^2)), por_linha = rowSums(erro^2))
}
