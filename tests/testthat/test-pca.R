igual <- function(a, b) expect_equal(unname(a), unname(b), tolerance = 1e-8)
test_that("o exemplo manual preserva exatamente 90 por cento", {
  m <- pca_manual(folhas)
  igual(m$centro, c(6, 3))
  igual(m$autovalores, c(4.5, 0.5))
  igual(m$variancia$percentual, c(90, 10))
  igual(projecao(folhas, 45)$erro, 2)
  igual(projecao(folhas, 135)$variancia, .5)
  igual(reconstruir_dados(m, 1)[2, ], c(5.5, 2.5))
  igual(calcular_covariancia(folhas), cov(folhas))
  igual(colMeans(centralizar_dados(folhas)), c(0, 0))
  igual(apply(padronizar_dados(folhas), 2, var), c(1, 1))
})
test_that("espectro, SVD, projeção e reconstrução são consistentes", {
  for (x in list(folhas, flores, ar, cbind(folhas, copia = folhas[, 1]),
                 t(as.matrix(folhas)), rbind(diag(3), -diag(3)))) {
    for (escala in c(FALSE, TRUE)) {
      if (escala && any(apply(x, 2, sd) == 0)) next
      p <- prcomp(x, scale. = escala)
      for (m in list(pca_manual(x, escala), pca_svd(x, escala))) {
        d <- m$autovalores
        v <- m$vetores
        s <- cov(m$z)
        igual(colMeans(m$z), rep(0, ncol(x)))
        if (escala) igual(diag(s), rep(1, ncol(x)))
        igual(s, t(s))
        igual(crossprod(v), diag(length(d)))
        igual(s %*% v, v %*% diag(d))
        igual(sum(d), sum(diag(s)))
        igual(cov(m$escores), diag(d))
        igual(tail(m$variancia$acumulada, 1), 100)
        igual(d, p$sdev^2)
        igual(reconstruir_dados(m, length(d)), as.matrix(x))
        erros <- sapply(seq_along(d), function(k) avaliar_reconstrucao(m, k)$rmse)
        expect_true(all(diff(erros) < 1e-8))
        for (k in which(-diff(c(d, 0)) > 1e-8)) {
          i <- seq_len(k)
          igual(distancia_subespaco(v[, i, drop = FALSE],
                                    p$rotation[, i, drop = FALSE]), 0)
        }
      }
    }
  }
})
test_that("projeção fora da amostra mantém a referência e os nomes", {
  x <- flores[-(1:5), ]
  m <- pca_manual(x, TRUE)
  p <- prcomp(x, scale. = TRUE)
  z <- projetar_dados(m, flores[1:5, 4:1])
  igual(abs(z), abs(predict(p, flores[1:5, ])))
  igual(projetar_dados(m, flores[1, ], 1)[1, 1], z[1, 1])
  igual(reconstruir_dados(m, 4, z), as.matrix(flores[1:5, ]))
  expect_error(projetar_dados(m, flores[1, 1:3]), "incompatíveis")
  expect_error(projetar_dados(m, setNames(flores, letters[1:4])), "incompatíveis")
})
test_that("dados reais reproduzem marcos e indicadores", {
  expect_equal(dim(ar), c(111L, 4L))
  igual(pca_svd(flores, TRUE)$variancia$acumulada[2], 95.8132072)
  igual(round(pca_manual(ar, TRUE)$variancia$acumulada[2], 4), 81.3644)
  m <- pca_manual(flores, TRUE)
  a <- indicadores(m)
  igual(colSums(a$contrib_obs), rep(100, 4))
  igual(colSums(a$contrib_var), rep(100, 4))
  igual(rowSums(a$cos2_var), rep(1, 4))
  igual(rowSums(a$cos2_obs), rep(1, 150))
  igual(analise_paralela(flores, 50)$corte, analise_paralela(flores, 50)$corte)
  igual(pca_svd(folhas, FALSE, FALSE)$autovalores, prcomp(folhas, center = FALSE)$sdev^2)
})
test_that("entradas inadequadas recebem diagnósticos", {
  for (valor in c(NA_real_, NaN, Inf, -Inf))
    expect_error(pca_manual(replace(as.matrix(folhas), 1, valor)), "infinitos")
  expect_error(pca_svd(data.frame(folhas, a = 0), TRUE), "constante")
  expect_error(pca_svd(iris), "numéricas")
  expect_error(pca_manual(folhas[1, ]), "insuficiente")
  expect_error(pca_svd(matrix(3, 4, 2)), "variação")
  expect_error(pca_manual(folhas, TRUE, FALSE), "centrar")
  for (k in list(0, -1, 1.2, 3, NA, c(1, 2)))
    expect_error(reconstruir_dados(pca_manual(folhas), k), "inteiro")
  expect_error(imputar_mediana(data.frame(a = c(NA, NA))), "inteira")
})
test_that("importação e tratamento de ausentes preservam rótulos", {
  arquivo <- tempfile(fileext = ".csv")
  write.csv(data.frame(id = rownames(ambiente), ambiente, mes = airquality$Month),
            arquivo, row.names = FALSE)
  d <- ler_csv(arquivo, names(ar), "id", "mes")
  expect_equal(nrow(d$extras), 111)
  expect_equal(d$x, ar)
  expect_equal(nrow(ler_csv(arquivo, names(ar), ausentes = "mediana")$x), 153)
  expect_error(ler_csv(arquivo, names(ar), ausentes = "erro"), "ausentes")
  expect_error(ler_csv(arquivo, c("xxx", "Wind")), "nomes")
  expect_error(ler_csv(arquivo, names(ar), "mes"), "único")
})

test_that("CSV brasileiro conserva zeros à esquerda e decimais", {
  caminho <- tempfile(fileext = ".csv")
  writeLines(c("id;x;y", "001;1,5;3", "002;4,5;8"), caminho)
  dados <- ler_csv(caminho, c("x", "y"), id = "id", sep = ";", dec = ",")
  expect_identical(rownames(dados$x), c("001", "002"))
  igual(dados$x$x, c(1.5, 4.5))
  expect_equal(nrow(dados$extras), 2L)
})

test_that("a reta de variância máxima também minimiza a perda", {
  angulos <- seq(0, 180, by = 15)
  cenarios <- lapply(angulos, function(g) projecao(folhas, g))
  varian <- vapply(cenarios, function(p) p$variancia, numeric(1))
  perdas <- vapply(cenarios, function(p) p$erro, numeric(1))
  igual(angulos[which.max(varian)], 45)
  igual(angulos[which.min(perdas)], 45)
  igual(perdas + 4 * varian, rep(20, length(angulos)))
})
