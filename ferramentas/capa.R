# Ilustração feita a partir da projeção real, com coordenadas cartesianas iguais.
desenhar_capa <- function() {
  z <- centralizar_dados(folhas)
  p <- projecao(folhas, 45)$pontos
  svg("curso/capa.svg", width = 5.4, height = 5.4, bg = "#eef3eb")
  on.exit(dev.off())
  par(mar = rep(.4, 4))
  plot.new()
  plot.window(xlim = c(-2.85, 2.85), ylim = c(-2.85, 2.85), asp = 1)
  abline(h = -3:3, v = -3:3, col = "#d5e2d9")
  abline(h = 0, v = 0, col = "#a6bbb2")
  arrows(-2.55, -2.55, 2.57, 2.57, col = cores[2], lwd = 3, length = .13)
  segments(z[, 1], z[, 2], p[, 1], p[, 2], col = cores[3], lwd = 2, lty = 2)
  points(p, pch = 21, cex = 2, bg = "#eef3eb", col = cores[2], lwd = 2)
  points(z, pch = 19, col = cores[1], cex = 1.7)
  text(z, labels = rownames(z), pos = c(3, 2, 1, 3, 4), col = cores[1],
       font = 2, offset = .7, cex = 1.15)
  text(-2.5, 2.25, "CP1", adj = 0, font = 2, cex = 1.6, col = cores[2])
  text(-2.5, 1.83, "45°", adj = 0, col = "#49606a", cex = 1.3)
}
