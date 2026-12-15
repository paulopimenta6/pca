pca_svd <- function(x, padronizar = FALSE, centrar = TRUE) {
  base <- preparar_pca(x, padronizar, centrar)
  f <- svd(base$z, nu = 0)
  montar_pca(base, f$d^2 / (nrow(base$z) - 1), f$v)
}
