centralizar_dados <- function(x) {
  x <- validar_dados(x)
  sweep(x, 2, colMeans(x), "-")
}

padronizar_dados <- function(x) {
  x <- validar_dados(x, TRUE)
  sweep(centralizar_dados(x), 2, apply(x, 2, sd), "/")
}

calcular_covariancia <- function(x) {
  z <- centralizar_dados(x)
  crossprod(z) / (nrow(z) - 1)
}

imputar_mediana <- function(x) {
  for (j in seq_len(ncol(x))) {
    coluna <- x[, j]
    if (all(is.na(coluna))) stop("Coluna inteira sem dados.")
    x[is.na(coluna), j] <- median(coluna, na.rm = TRUE)
  }
  x
}
