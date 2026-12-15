dados_ar <- function() {
  d <- datasets::airquality
  rownames(d) <- sprintf("1973-%02d-%02d", d$Month, d$Day)
  d[, c("Ozone", "Solar.R", "Wind", "Temp")]
}

# A seleção é explícita para não incluir identificadores numéricos por engano.
ler_csv <- function(caminho, variaveis, id = "", auxiliares = character(),
                    sep = ",", dec = ".", ausentes = "completos") {
  dados <- read.table(caminho, header = TRUE, sep = sep, dec = dec,
                      check.names = FALSE, comment.char = "", fileEncoding = "UTF-8",
                      colClasses = if (nzchar(id)) setNames("character", id) else NA,
                      na.strings = c("", "NA"), stringsAsFactors = FALSE)
  campos <- c(variaveis, auxiliares, if (nzchar(id)) id)
  if (anyDuplicated(campos) || anyDuplicated(names(dados)) ||
      !all(campos %in% names(dados)) || length(variaveis) < 2)
    stop("Confira os nomes e separe pelo menos duas medidas de ID e auxiliares.")
  if (nzchar(id)) {
    if (anyNA(dados[[id]]) || any(!nzchar(trimws(dados[[id]]))) || anyDuplicated(dados[[id]]))
      stop("Cada ID precisa ser único e preenchido.")
    rownames(dados) <- dados[[id]]
  }
  x <- dados[, variaveis, drop = FALSE]
  if (!all(vapply(x, is.numeric, logical(1)))) stop("Confira as colunas numéricas e dec.")
  if (!ausentes %in% c("completos", "mediana", "erro")) stop("Modo de ausentes inválido.")
  manter <- rep(TRUE, nrow(x))
  if (ausentes == "completos") manter <- complete.cases(x)
  bruto <- x
  if (ausentes == "mediana") x <- imputar_mediana(x)
  x <- x[manter, , drop = FALSE]
  validar_dados(x)
  list(x = x, bruto = bruto, extras = dados[manter, auxiliares, drop = FALSE],
       excluidos = rownames(bruto)[!manter])
}
