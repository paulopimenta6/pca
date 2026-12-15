## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- inspecionar
str(iris)
print(summary(flores))
print(table(iris$Species))
print(colSums(is.na(flores)))
repetidas <- duplicated(flores) | duplicated(flores, fromLast = TRUE)
print(iris[repetidas, ])

## ---- distribuicoes
tema()
hist(flores$Petal.Length, breaks = 15, main = "Comprimento da pétala",
     xlab = "Centímetros", ylab = "Frequência", col = "#9acbbe")
boxplot(flores, col = "#c8dfd5", ylab = "Centímetros", cex.axis = .8)
print(boxplot.stats(flores$Sepal.Width)$out)

## ---- pares_flores
pairs(flores, pch = 16, col = "#12665d88", cex = .7)
print(round(cor(flores), 3))
print(apply(flores, 2, sd))
print(rbind(centrada = pca_svd(flores)$variancia$percentual,
            padronizada = pca_svd(flores, TRUE)$variancia$percentual))
