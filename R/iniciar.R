# Execute a partir da raiz de pca.Rproj. Cada aula começa aqui.
for (arquivo in c("dados", "validacao", "estatistica", "algebra_linear",
                  "pca_manual", "pca_svd", "interpretacao", "reconstrucao",
                  "visualizacoes", "interatividade")) {
  source(file.path("R", paste0(arquivo, ".R")), local = TRUE, encoding = "UTF-8")
}
rm(arquivo)
folhas <- read.csv("dados/folhas.csv", row.names = 1)
flores <- datasets::iris[, 1:4]
ambiente <- dados_ar()
ar <- ambiente[complete.cases(ambiente), ]
