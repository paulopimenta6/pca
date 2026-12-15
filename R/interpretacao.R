variancia_explicada <- function(valores) {
  proporcao <- valores / sum(valores)
  data.frame(eixo = paste0("CP", seq_along(valores)), autovalor = unname(valores),
             percentual = 100 * unname(proporcao), acumulada = 100 * cumsum(proporcao))
}

indicadores <- function(m) {
  if (!m$centrar) stop("Use dados centrados para interpretar correlações.")
  ativo <- m$autovalores > max(m$autovalores) * .Machine$double.eps * max(dim(m$z))
  t <- m$escores[, ativo, drop = FALSE]
  r <- suppressWarnings(cor(m$z, t))
  d2 <- rowSums(m$z^2)
  d2[d2 == 0] <- NA_real_
  list(correlacoes = r, cos2_var = r^2, cos2_obs = sweep(t^2, 1, d2, "/"),
       contrib_var = 100 * m$vetores[, ativo, drop = FALSE]^2,
       contrib_obs = 100 * sweep(t^2, 2, colSums(t^2), "/"))
}

analise_paralela <- function(x, repeticoes = 1000, semente = 2026) {
  x <- validar_dados(x, TRUE)
  set.seed(semente)
  sim <- replicate(repeticoes, {
    ruido <- matrix(rnorm(length(x)), nrow(x), ncol(x))
    eigen(cor(ruido), symmetric = TRUE, only.values = TRUE)$values
  })
  corte <- apply(sim, 1, quantile, probs = 0.95)
  observado <- eigen(cor(x), symmetric = TRUE, only.values = TRUE)$values
  data.frame(eixo = seq_along(corte), observado, corte, acima = observado > corte)
}

estabilidade <- function(x, repeticoes = 300, semente = 2026) {
  set.seed(semente)
  base <- pca_svd(x, TRUE)$vetores[, 1:2, drop = FALSE]
  sim <- replicate(repeticoes, {
    linhas <- sample.int(nrow(x), replace = TRUE)
    v <- pca_svd(x[linhas, ], TRUE)$vetores[, 1:2, drop = FALSE]
    c(distancia = distancia_subespaco(v, base), alinhar(v, base)[, 1])
  })
  t(apply(sim, 1, quantile, probs = c(0.025, 0.5, 0.975)))
}
