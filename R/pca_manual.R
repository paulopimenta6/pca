# A matriz Z é a que efetivamente será decomposta.
preparar_pca <- function(x, padronizar, centrar) {
  if (!is.logical(centrar) || length(centrar) != 1 || is.na(centrar) ||
      !is.logical(padronizar) || length(padronizar) != 1 || is.na(padronizar))
    stop("Use TRUE ou FALSE para centrar e padronizar.")
  x <- validar_dados(x, padronizar)
  if (padronizar && !centrar) stop("Neste curso, padronizar inclui centrar.")
  centro <- if (centrar) colMeans(x) else rep(0, ncol(x))
  escala <- if (padronizar) apply(x, 2, sd) else rep(1, ncol(x))
  z <- sweep(sweep(x, 2, centro, "-"), 2, escala, "/")
  if (sum(z^2) == 0) stop("Não há variação para analisar.")
  list(z = z, centro = centro, escala = escala, centrar = centrar,
       padronizar = padronizar)
}

montar_pca <- function(base, valores, vetores) {
  colnames(vetores) <- names(valores) <- paste0("CP", seq_along(valores))
  rownames(vetores) <- colnames(base$z)
  c(base, list(autovalores = valores, vetores = vetores,
               escores = base$z %*% vetores,
               variancia = variancia_explicada(valores)))
}

pca_manual <- function(x, padronizar = FALSE, centrar = TRUE) {
  base <- preparar_pca(x, padronizar, centrar)
  s <- crossprod(base$z) / (nrow(base$z) - 1)
  decomp <- eigen(s, symmetric = TRUE)
  # Para p > n, alinhar a dimensão à SVD econômica.
  i <- seq_len(min(dim(base$z)))
  montar_pca(base, pmax(decomp$values[i], 0), decomp$vectors[, i, drop = FALSE])
}
