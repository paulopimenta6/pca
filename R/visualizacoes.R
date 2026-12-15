cores <- c("#12665d", "#b74822", "#4654a3", "#866327")
tema <- function() {
  par(mar = c(4.3, 4.2, 2.6, 1.1), las = 1, bty = "l", col.axis = "#364861",
      col.lab = "#132d3d", col.main = "#132d3d", fg = "#829595", pch = 19)
}

ver_projecao <- function(x, graus = 45) {
  z <- centralizar_dados(x)
  p <- projecao(x, graus)
  limite <- max(abs(z)) * 1.35
  plot(z, asp = 1, xlim = c(-limite, limite), ylim = c(-limite, limite),
       main = sprintf("%d°  |  Variância %.2f  |  Erro %.2f", graus, p$variancia, p$erro),
       xlab = "Comprimento centrado", ylab = "Largura centrada", col = cores[1])
  abline(h = 0, v = 0, col = "gray85")
  lines(outer(c(-5, 5), p$v), col = cores[2], lwd = 2)
  segments(z[, 1], z[, 2], p$pontos[, 1], p$pontos[, 2], lty = 2)
  points(p$pontos, pch = 1, col = cores[2], cex = 1.6)
  text(z, labels = rownames(z), pos = 3)
}

ver_escores <- function(m, grupos = NULL, eixos = 1:2) {
  etiquetas <- sprintf("CP%d (%.1f%%)", eixos, m$variancia$percentual[eixos])
  coord <- m$escores[, eixos, drop = FALSE]
  g <- if (is.null(grupos)) factor(rep("A", nrow(coord))) else factor(grupos)
  plot(coord, xlab = etiquetas[1], ylab = etiquetas[2], asp = 1,
       col = cores[as.integer(g)], pch = c(16, 17, 15, 18)[as.integer(g)],
       main = "Observações no espaço das componentes")
  abline(h = 0, v = 0, col = "grey75", lty = 3)
  if (nlevels(g) > 1) legend("topright", levels(g), pch = c(16, 17, 15),
                             col = cores, bty = "n", cex = 0.8)
}

circulo <- function(m) {
  r <- indicadores(m)$correlacoes[, 1:2, drop = FALSE]
  a <- seq(0, 2 * pi, length.out = 361)
  plot(cos(a), sin(a), type = "l", asp = 1, xlim = c(-1.35, 1.35),
       ylim = c(-1.2, 1.2), col = "grey50", xlab = "Correlação com CP1",
       ylab = "Correlação com CP2", main = "Círculo de correlações")
  abline(h = 0, v = 0, col = "grey75", lty = 2)
  arrows(0, 0, r[, 1], r[, 2], length = 0.08, col = cores, lwd = 2)
  text(r, labels = rownames(r), pos = ifelse(r[, 2] >= 0, 3, 1), cex = 0.85)
}

grafico_variancia <- function(m) {
  d <- m$variancia
  print(ggplot2::ggplot(d, ggplot2::aes(x = eixo, y = percentual)) +
          ggplot2::geom_col(fill = cores[1], width = .6) +
          ggplot2::geom_line(ggplot2::aes(y = acumulada, group = 1), colour = cores[2]) +
          ggplot2::geom_point(ggplot2::aes(y = acumulada), colour = cores[2], size = 3) +
          ggplot2::labs(x = NULL, y = "Percentual", title = "Variância explicada",
                        subtitle = "Barras por eixo e linha acumulada") +
          ggplot2::theme_minimal(base_size = 13))
}

mapa_qualidade <- function(m) {
  d <- indicadores(m)$cos2_var
  matplot(t(d), type = "b", col = cores, lty = 1, pch = 1:4,
          xlab = "Componente", ylab = "Correlação ao quadrado", xaxt = "n")
  axis(1, seq_len(ncol(d)), colnames(d))
  legend("topright", rownames(d), col = cores, pch = 1:4, cex = .8, bty = "n")
}

ver_regressao <- function(x, pca = FALSE) {
  z <- centralizar_dados(x)
  y <- z[, 2]
  u <- z[, 1]
  direcao <- pca_svd(x)$vetores[, 1]
  previsto <- if (pca) outer(drop(z %*% direcao), direcao) else cbind(u, fitted(lm(y ~ u)))
  plot(z, asp = 1, col = cores[1], main = if (pca) "PCA" else "Regressão")
  if (pca && abs(direcao[1]) < 1e-12) {
    abline(v = 0, col = cores[2])
  } else {
    abline(0, if (pca) direcao[2] / direcao[1] else coef(lm(y ~ u))[2], col = cores[2])
  }
  segments(u, y, previsto[, 1], previsto[, 2], lty = 2)
}
