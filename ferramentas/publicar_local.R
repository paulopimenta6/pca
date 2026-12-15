# Somente relatórios públicos de exemplo integram o curso.
dir.create("docs/scripts", recursive = TRUE, showWarnings = FALSE)
copiar <- function(itens, pasta) {
  if (!all(file.copy(itens, pasta, recursive = TRUE, overwrite = TRUE)))
    stop("Falha ao copiar para ", pasta)
}
copiar(list.files("curso/_site", full.names = TRUE), "docs")
copiar(list.files("scripts", pattern = "[.]R$", full.names = TRUE), "docs/scripts")
copiar(file.path("resultados", c("analise_iris.html", "analise_airquality.html",
                                 "modelo_pca.html")), "docs")
message("Curso local em docs/index.html")
