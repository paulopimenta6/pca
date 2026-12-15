# Tabelas exportadas com IDs mesmo quando há exclusões no preparo.
exportar <- function(m, k, nome, extras, excluidos) {
  for (p in c("tabelas", "figuras", "modelos"))
    dir.create(file.path("resultados", p), recursive = TRUE, showWarnings = FALSE)
  arq <- function(p, item) file.path("resultados", p, paste0(nome, "_", item))
  csv <- function(x, item) {
    write.csv(x, arq("tabelas", paste0(item, ".csv")), fileEncoding = "UTF-8")
  }
  saveRDS(m, arq("modelos", "ajuste.rds"))
  csv(m$variancia, "espectro")
  csv(m$vetores, "direcoes")
  csv(data.frame(extras, m$escores, check.names = FALSE), "escores")
  csv(reconstruir_dados(m, k), "reconstrucao")
  csv(avaliar_reconstrucao(m, k)$residuos, "residuos")
  csv(data.frame(id = excluidos), "excluidos")
  if (m$centrar) {
    a <- indicadores(m)
    for (item in names(a)) csv(a[[item]], item)
  }
  png(arq("figuras", "plano.png"), width = 1200, height = 850, res = 150)
  on.exit(dev.off())
  tema()
  ver_escores(m)
  invisible(NULL)
}
tabela <- function(x, digitos = 3) {
  knitr::kable(x, format = "html", digits = digitos, format.args = list(decimal.mark = ","), escape = TRUE)
}
