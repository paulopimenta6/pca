# Teste opcional em Chrome local. Automatização apenas via API do chromote.
testar_navegador <- function() {
  s <- chromote::ChromoteSession$new(width = 1300, height = 950)
  on.exit(s$close())
  abrir <- function(pagina) {
    s$go_to(paste0("file://", normalizePath(pagina)))
    Sys.sleep(0.05)
  }
  itens <- function(seletor) {
    raiz <- s$DOM$getDocument()$root$nodeId
    s$DOM$querySelectorAll(nodeId = raiz, selector = seletor)$nodeIds
  }
  clicar <- function(id, x = .5) {
    s$DOM$scrollIntoViewIfNeeded(nodeId = id)
    caixa <- unlist(s$DOM$getBoxModel(nodeId = id)$model$border)
    px <- caixa[1] + x * (caixa[3] - caixa[1])
    py <- mean(caixa[c(2, 6)])
    for (tipo in c("mousePressed", "mouseReleased"))
      s$Input$dispatchMouseEvent(type = tipo, x = px, y = py,
                                 button = "left", clickCount = 1)
    Sys.sleep(.2)
  }
  paginas <- list.files("docs", "^[0-9]{2}.*[.]html$", full.names = TRUE)
  for (largura in c(1300, 390)) {
    s$set_viewport_size(width = largura, height = 900)
    for (f in c("docs/index.html", paginas, "docs/apendices.html",
                "docs/glossario.html", "docs/pratica.html", "docs/modelo_pca.html",
                "docs/referencias.html", "docs/analise_airquality.html", "docs/analise_iris.html")) {
      abrir(f)
      dim <- s$Page$getLayoutMetrics()
      if (dim$cssContentSize$width > dim$cssLayoutViewport$clientWidth + 1)
        stop("Conteúdo largo em ", f, " • ", largura)
      if (grepl("^([0-9]{2})_", basename(f))) {
        stopifnot(length(itens("details summary")) == 1)
        if (grepl("^(03|06|08|10|13|14|20|21|23)_", basename(f))) {
          n <- length(itens(".plotly.html-widget"))
          if (n > 0) stopifnot(length(itens(".plotly .main-svg")) >= n)
        }
      }
      if (grepl("03_dimensionalidade|10_projecoes|20_graficos", f) && nzchar(Sys.getenv("PCA_CAPTURAS"))) {
        id <- itens(".plotly.html-widget")[[1]]
        s$DOM$scrollIntoViewIfNeeded(nodeId = id)
        Sys.sleep(.4)
        captura <- s$Page$captureScreenshot(format = "png")$data
        arquivo <- paste0(largura, "-", basename(f), ".png")
        writeBin(jsonlite::base64_dec(captura), file.path(Sys.getenv("PCA_CAPTURAS"), arquivo))
      }
      if (grepl("10_projecoes", f)) {
        message("Testando controle • ", largura)
        clicar(itens("details summary")[[1]])
        stopifnot(length(itens("details[open]")) == 1)
        clicar(itens(".slider-rail-touch-rect")[[1]], .25)
        titulo <- s$DOM$getOuterHTML(nodeId = itens(".gtitle")[[1]])$outerHTML
        if (!grepl("4.50", titulo, fixed = TRUE)) stop("Falha no controle angular • ", titulo)
      }
      if (grepl("03_dimensionalidade", f)) {
        pontos <- function() itens(".plotly .scatterlayer path.point")
        stopifnot(length(pontos()) == 150)
        antes <- s$DOM$getOuterHTML(nodeId = pontos()[[1]])$outerHTML
        clicar(itens(".slider-rail-touch-rect")[[1]], .25)
        depois <- s$DOM$getOuterHTML(nodeId = pontos()[[1]])$outerHTML
        stopifnot(length(pontos()) == 150, !identical(antes, depois))
      }
    }
    message("Navegação verificada em ", largura, " px.")
  }
}
testar_navegador()
