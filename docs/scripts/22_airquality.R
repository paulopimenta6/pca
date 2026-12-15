## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- ausencias
print(summary(ambiente))
print(colSums(is.na(ambiente)))
ok <- complete.cases(ambiente)
print(table(mes = airquality$Month, completo = ok))
print(table(ozonio = is.na(ambiente$Ozone), sol = is.na(ambiente$Solar.R)))

## ---- explorar_ar
print(apply(ar, 2, sd))
print(round(cor(ar), 3))
tema()
hist(ar$Ozone, col = "#aed7cb", main = "Ozônio nos dias completos",
     xlab = "Partes por bilhão", ylab = "Dias")
boxplot(Ozone ~ Month, airquality[ok, ], xlab = "Mês", ylab = "Ozônio em ppb")
pairs(ar, pch = 16, col = "#12665d80")

## ---- ajuste_ar
bruto <- pca_svd(ar)
modelo <- pca_svd(ar, TRUE)
print(bruto$variancia)
print(modelo$variancia)
print(modelo$vetores)
grafico_variancia(modelo)

## ---- ler_ar
tema()
ver_escores(modelo)
circulo(modelo)
print(indicadores(modelo)$correlacoes)
print(sapply(2:3, function(k) avaliar_reconstrucao(modelo, k)$rmse))
print(rowSums(indicadores(modelo)$cos2_var[, 1:2]))

## ---- sensibilidade
preenchida <- imputar_mediana(ambiente)
alternativa <- pca_svd(preenchida, TRUE)
print(alternativa$variancia)
print(distancia_subespaco(modelo$vetores[, 1:2], alternativa$vetores[, 1:2]))
print(head(sort(avaliar_reconstrucao(modelo, 2)$por_linha,
                decreasing = TRUE)))
