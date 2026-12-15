## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- ajuste
oficial <- prcomp(folhas, center = TRUE, scale. = FALSE)
str(oficial)
print(summary(oficial))

## ---- campos
print(oficial$center)
print(oficial$scale)
print(oficial$rotation)
print(oficial$sdev^2)
print(oficial$x)

## ---- comparar_metodos
a <- pca_manual(folhas)
b <- pca_svd(folhas)
print(cbind(manual = a$autovalores, svd = b$autovalores,
            oficial = oficial$sdev^2))
print(max(abs(alinhar(a$vetores, oficial$rotation) - oficial$rotation)))
print(predict(oficial, newdata = folhas[2, , drop = FALSE]))

## ---- truncar
um <- prcomp(folhas, rank. = 1)
print(dim(um$x))
print(dim(prcomp(folhas, tol = 0.5)$rotation))
