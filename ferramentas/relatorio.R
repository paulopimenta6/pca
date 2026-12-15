# Os relatórios usam somente os dados fornecidos nesta chamada.
gerar_relatorio <- function(arquivo = "dados/iris_exemplo.csv",
                            variaveis = names(datasets::iris)[1:4],
                            id = "id", auxiliares = "Species", sep = ",", dec = ".",
                            ausentes = "completos", centrar = TRUE, padronizar = TRUE,
                            k = 2, nome = "minha_analise", pergunta = "Como resumir as medidas?",
                            unidades = NULL) {
  if (length(nome) != 1 || !grepl("^[a-zA-Z0-9_-]+$", nome))
    stop("Use letras, números, hífen ou sublinhado no nome de saída.")
  if (nome %in% c("analise_iris", "analise_airquality"))
    stop("Escolha um nome distinto dos relatórios do curso.")
  if (!is.null(unidades) && length(unidades) != length(variaveis))
    stop("Informe uma unidade por medida, na ordem das variáveis.")
  op <- list(arquivo = normalizePath(arquivo, mustWork = TRUE),
             variaveis = variaveis, id = id, auxiliares = auxiliares,
             sep = sep, dec = dec, ausentes = ausentes, centrar = centrar,
             padronizar = padronizar, k = k, nome = nome, pergunta = pergunta,
             unidades = unidades)
  renderizar_relatorio("modelo_pca", nome, list(opcoes = op))
}

renderizar_relatorio <- function(modelo, nome = modelo, parametros = NULL) {
  dir.create("resultados", showWarnings = FALSE)
  pasta <- normalizePath("resultados")
  raiz <- normalizePath(".")
  estilo <- normalizePath("curso/estilo.css")
  fuso <- Sys.getenv("TZ", unset = NA_character_)
  if (is.na(fuso)) {
    Sys.setenv(TZ = "UTC")
    on.exit(Sys.unsetenv("TZ"))
  }
  destino <- rmarkdown::render(file.path("relatorios", paste0(modelo, ".Rmd")),
    output_dir = pasta, output_file = paste0(nome, ".html"),
    output_options = list(css = estilo),
    params = parametros, knit_root_dir = raiz,
    envir = new.env(parent = globalenv()), quiet = TRUE)
  message("Relatório criado em ", destino)
  invisible(destino)
}
