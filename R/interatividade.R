# Um controle de visibilidade seleciona o cenário já calculado em R.
seletor <- function(cenarios, eixo_x, eixo_y, prefixo, igual = TRUE) {
  g <- plotly::plot_ly()
  tamanhos <- lengths(cenarios)
  quadros <- rep(seq_along(cenarios), tamanhos)
  for (i in seq_along(cenarios)) {
    for (serie in cenarios[[i]]) {
      g <- plotly::add_trace(g, x = serie$x, y = serie$y, type = "scatter",
                             mode = serie$modo, name = serie$nome, visible = i == 1,
                             text = serie$texto, hoverinfo = "x+y+text+name",
                             marker = if (grepl("markers", serie$modo)) list(size = 9, color = serie$cor),
                             line = if (grepl("lines", serie$modo)) list(width = 2, color = serie$cor))
    }
  }
  passos <- lapply(seq_along(cenarios), function(i) {
    list(label = names(cenarios)[i], value = names(cenarios)[i], method = "restyle",
         args = list("visible", as.list(quadros == i)))
  })
  g <- plotly::layout(g, showlegend = FALSE, margin = list(b = 110, t = 20),
                      xaxis = list(title = eixo_x),
                      yaxis = list(title = eixo_y, scaleanchor = if (igual) "x" else NULL),
                      sliders = list(list(active = 0, steps = passos, y = -0.22,
                                          currentvalue = list(prefix = prefixo))))
  plotly::config(g, displayModeBar = FALSE, responsive = TRUE)
}

serie <- function(z, nome, cor = 1, modo = "markers", texto = NULL) {
  list(x = as.numeric(z[, 1]), y = as.numeric(z[, 2]), nome = nome,
       modo = modo, cor = cores[cor], texto = texto)
}

experimento <- function(tipo) {
  if (tipo == "3d") {
    # Projeções ortográficas de uma nuvem 3D, sem exigir WebGL.
    pontos <- centralizar_dados(iris[, c(1, 3, 4)])
    azimutes <- seq(0, 360, by = 15)
    elevacao <- pi / 8
    vistas <- lapply(azimutes * pi / 180, function(a) {
      direita <- c(cos(a), sin(a), 0)
      cima <- c(-sin(a) * sin(elevacao), cos(a) * sin(elevacao), cos(elevacao))
      tela <- pontos %*% cbind(direita, cima)
      lapply(1:3, function(j) {
        i <- which(as.integer(iris$Species) == j)
        serie(tela[i, ], levels(iris$Species)[j], j, texto = paste("Flor", i))
      })
    })
    names(vistas) <- paste0(azimutes, "°")
    g <- seletor(vistas, "Horizontal (cm)", "Vertical (cm)", "Rotação • ")
    return(plotly::layout(g, xaxis = list(range = c(-4, 4)),
                          yaxis = list(range = c(-3, 3))))
  }
  z <- centralizar_dados(folhas)
  eixo <- function(v) outer(c(-3, 3), v)
  nuvem <- function(x) serie(x, "Observações", texto = rownames(x))
  if (tipo == "angulo") {
    a <- seq(0, 180, 15)
    cenas <- lapply(a, function(g) {
      p <- projecao(folhas, g)
      segmentos <- cbind(as.vector(rbind(z[, 1], p$pontos[, 1], NA)),
                         as.vector(rbind(z[, 2], p$pontos[, 2], NA)))
      list(serie(eixo(p$v), "Direção", 2, "lines"), serie(segmentos, "Resíduos", 3, "lines"),
           nuvem(z), serie(p$pontos, "Projeções", 2, texto = rownames(z)))
    })
    names(cenas) <- paste0(a, "°")
    g <- seletor(cenas, "Comprimento centrado", "Largura centrada", "")
    for (i in seq_along(a)) {
      p <- projecao(folhas, a[i])
      passo <- g$x$layoutAttrs[[1]]$sliders[[1]]$steps[[i]]
      passo$method <- "update"
      passo$args <- list(list(visible = passo$args[[2]]),
                          list(title = sprintf("Variância %.2f • Erro %.2f", p$variancia, p$erro)))
      g$x$layoutAttrs[[1]]$sliders[[1]]$steps[[i]] <- passo
    }
    return(plotly::layout(g, title = "Variância 2.50 • Erro 10.00", margin = list(t = 55)))
  }
  if (tipo == "centro") {
    return(seletor(list(Original = list(nuvem(folhas)), Centrada = list(nuvem(z))),
                   "Comprimento", "Largura", "Dados • "))
  }
  if (tipo == "escala") {
    mm <- z
    mm[, 1] <- mm[, 1] * 10
    cenarios <- lapply(list(cm = z, mm = mm, Padronizado = padronizar_dados(mm)),
                       function(x) list(nuvem(x), serie(eixo(pca_svd(x)$vetores[, 1]) *
                                                        max(abs(x)) / 2, "CP1", 2, "lines")))
    return(seletor(cenarios, "Comprimento", "Largura", "Unidade da primeira medida • "))
  }
  if (tipo == "retas") {
    u <- z[, 1]
    y <- z[, 2]
    v <- pca_svd(folhas)$vetores[, 1]
    cenarios <- lapply(list(Regressão = cbind(u, fitted(lm(y ~ u))),
                            PCA = outer(drop(z %*% v), v)), function(p) {
      seg <- cbind(as.vector(rbind(u, p[, 1], NA)), as.vector(rbind(y, p[, 2], NA)))
      list(nuvem(z), serie(p, "Ajuste", 2, "lines+markers"), serie(seg, "Resíduos", 3, "lines"))
    })
    return(seletor(cenarios, "Comprimento centrado", "Largura centrada", "Método • "))
  }
  if (tipo == "extremo") {
    casos <- lapply(c(4, 6, 8, 10, 12), function(l) {
      x <- folhas
      x[5, 2] <- l
      list(nuvem(centralizar_dados(x)), serie(eixo(pca_svd(x)$vetores[, 1]) * 2, "CP1", 2, "lines"))
    })
    names(casos) <- c("4", "6", "8", "10", "12")
    return(seletor(casos, "Comprimento centrado", "Largura centrada", "Largura de E • "))
  }
  if (tipo == "folhas") {
    p <- projecao(folhas, 45)
    return(seletor(list(Original = list(nuvem(z)), Projetada = list(nuvem(p$pontos))),
                   "Comprimento centrado", "Largura centrada", "Plano • "))
  }
  m <- pca_svd(flores, TRUE)
  if (tipo == "reconstrucao") {
    cenas <- lapply(1:4, function(k) {
      d <- reconstruir_dados(m, k)
      list(serie(as.matrix(flores[, 1:2]), "Original", 3),
           serie(d[, 1:2], "Reconstrução", 2))
    })
    names(cenas) <- as.character(1:4)
    return(seletor(cenas, "Comprimento da sépala", "Largura da sépala", "Componentes • "))
  }
  if (tipo == "especies") {
    g <- plotly::plot_ly(x = m$escores[, 1], y = m$escores[, 2], type = "scatter",
                         mode = "markers", text = paste("Flor", seq_len(nrow(flores))),
                         color = iris$Species, colors = cores[1:3])
    g <- plotly::layout(g, xaxis = list(title = "CP1 (72,96%)"),
                        yaxis = list(title = "CP2 (22,85%)", scaleanchor = "x"),
                        legend = list(orientation = "h", y = -0.15))
    return(plotly::config(g, displayModeBar = FALSE))
  }
  stopifnot(tipo == "pares")
  pares <- combn(4, 2, simplify = FALSE)
  casos <- lapply(pares, function(i) list(nuvem(m$escores[, i])))
  names(casos) <- sapply(pares, paste, collapse = " × ")
  seletor(casos, "Primeiro eixo escolhido", "Segundo eixo escolhido", "CP • ")
}
