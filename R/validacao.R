validar_dados <- function(x, padronizar = FALSE, minimo = 2L) {
  if ((!is.matrix(x) && !is.data.frame(x)) || !is.numeric(as.matrix(x)))
    stop("Use somente colunas numéricas.")
  x <- as.matrix(x)
  if (nrow(x) < minimo || ncol(x) < 1) stop("Número insuficiente de observações ou variáveis.")
  if (any(!is.finite(x))) stop("Existem valores ausentes ou infinitos. Revise os dados.")
  if (anyDuplicated(colnames(x))) stop("Os nomes das variáveis devem ser únicos.")
  if (padronizar && any(apply(x, 2, sd) == 0)) stop("Variável constante não pode ser padronizada.")
  x
}

validar_k <- function(k, limite) {
  if (!is.numeric(k) || length(k) != 1 || !is.finite(k) || k != floor(k) ||
      k < 1 || k > limite) stop("k deve ser um inteiro entre 1 e ", limite, ".")
  seq_len(k)
}
