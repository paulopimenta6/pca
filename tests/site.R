checar_site <- function(pasta) {
  paginas <- list.files(pasta, "[.]html$", full.names = TRUE)
  aulas <- grepl("^[0-9]{2}_", basename(paginas))
  stopifnot(sum(aulas) == 24)
  total <- interacoes <- 0
  ids <- list()
  for (f in paginas) {
    x <- xml2::read_html(f, encoding = "UTF-8", options = c("RECOVER", "NOERROR", "NOWARNING", "HUGE"))
    ids[[basename(f)]] <- xml2::xml_attr(xml2::xml_find_all(x, "//*[@id]"), "id")
    texto <- xml2::xml_text(xml2::xml_find_all(x, "//pre"))
    if (any(grepl("## (Warning|Error|Erro|Aviso)|/home/paulo", texto)))
      stop("Saída inesperada em ", f)
    if (grepl("^[0-9]{2}_", basename(f))) {
      perguntas <- xml2::xml_find_all(x, "//*[@id='pratique']/ol/li")
      respostas <- xml2::xml_find_all(x, "//details//strong")
      if (length(perguntas) != 5 || length(respostas) < 5) stop("Exercícios em ", f)
      total <- total + length(perguntas)
      interacoes <- interacoes + length(xml2::xml_find_all(x, "//div[contains(@class,'plotly html-widget')]"))
    }
  }
  for (f in paginas) {
    x <- xml2::read_html(f, encoding = "UTF-8", options = c("RECOVER", "NOERROR", "NOWARNING", "HUGE"))
    links <- xml2::xml_text(xml2::xml_find_all(x, "//@href | //@src"))
    for (link in unique(links[!grepl("^(https?:|data:|mailto:|//)", links)])) {
      partes <- strsplit(link, "#", fixed = TRUE)[[1]]
      alvo <- if (nzchar(partes[1])) partes[1] else basename(f)
      if (!file.exists(file.path(pasta, alvo))) stop("Destino ausente em ", f, " • ", link)
      if (length(partes) == 2 && !partes[2] %in% ids[[alvo]])
        stop("Âncora ausente em ", f, " • ", link)
    }
  }
  stopifnot(interacoes == 10, total == 120, length(paginas) >= 32)
  message(length(paginas), " páginas, ", total, " exercícios, ", interacoes, " interações.")
}
checar_site("docs")
