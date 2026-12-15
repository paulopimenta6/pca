## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- tabela
x <- c(4, 5, 6, 7, 8)
y <- c(1, 3, 2, 5, 4)
dados <- data.frame(comprimento = x, largura = y, row.names = LETTERS[1:5])
str(dados)
print(dados)
print(all.equal(dados, folhas))

## ---- indices
print(dados["B", "largura"])
print(dados[, 1, drop = FALSE])
print(dados[dados$largura > 3, ])
print(as.matrix(dados))

## ---- repeticao
dobrar <- function(valor) {
  2 * valor
}
resultado <- numeric(length(x))
for (i in seq_along(x)) {
  resultado[i] <- dobrar(x[i])
}
print(resultado)
print(dobrar(x))
com_falha <- c(4, NA, 6)
print(c(mean(com_falha), mean(com_falha, na.rm = TRUE)))
