## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- receita
minha_pca <- function(x, escalar = FALSE) {
  z <- if (escalar) padronizar_dados(x) else centralizar_dados(x)
  s <- crossprod(z) / (nrow(z) - 1)
  e <- eigen(s, symmetric = TRUE)
  list(variancias = e$values, direcoes = e$vectors,
       coordenadas = z %*% e$vectors)
}
a <- minha_pca(folhas)
print(a)

## ---- funcoes
print(preparar_pca)
print(pca_manual)
print(montar_pca)
m <- pca_manual(folhas)
print(m$variancia)

## ---- metodo_svd
print(pca_svd)
b <- pca_svd(folhas)
print(all.equal(m$autovalores, b$autovalores))
print(alinhar(b$vetores, m$vetores))
print(round(reconstruir_dados(b, 1), 3))
