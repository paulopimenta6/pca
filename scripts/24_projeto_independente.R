## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- importar
arquivo <- "dados/iris_exemplo.csv"
print(readLines(arquivo, n = 3))
variaveis <- c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width")
entrada <- ler_csv(arquivo, variaveis, id = "id", auxiliares = "Species",
                   sep = ",", dec = ".", ausentes = "completos")
str(entrada)

## ---- diagnostico
print(colSums(is.na(entrada$bruto)))
print(apply(entrada$x, 2, sd))
print(cor(entrada$x))
print(entrada$excluidos)

## ---- analisar
modelo <- pca_svd(entrada$x, padronizar = TRUE)
print(modelo$variancia)
print(modelo$vetores)
print(avaliar_reconstrucao(modelo, 2)$por_variavel)
tema()
ver_escores(modelo)

## ---- gerar_relatorio
if (interactive()) {
  source("ferramentas/relatorio.R")
  gerar_relatorio(arquivo, variaveis, id = "id", auxiliares = "Species",
                  k = 2, nome = "minha_analise")
}
