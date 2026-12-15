# Executar na raiz depois de gerar o HTML.
source("tests/executar_testes.R", local = TRUE)
scripts <- list.files("scripts", "^[0-9]{2}_.*[.]R$", full.names = TRUE)
stopifnot(length(scripts) == 24)
for (script in scripts) {
  message("Sessão limpa • ", script)
  codigo <- sprintf("invisible(pdf(NULL)); source('%s', encoding='UTF-8'); invisible(dev.off())", script)
  saida <- system2(file.path(R.home("bin"), "Rscript"),
                   c("--vanilla", "-e", shQuote(codigo)), stdout = TRUE, stderr = TRUE)
  if (!is.null(attr(saida, "status"))) stop(paste(saida, collapse = "\n"))
}
source("tests/site.R", local = TRUE)
