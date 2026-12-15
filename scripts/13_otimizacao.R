## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- rayleigh
s <- cov(folhas)
v <- c(1, 1)
print(drop(t(v) %*% s %*% v) / sum(v^2))
print(var(projecao(folhas, 45)$escores))

## ---- minimos
print(sum(centralizar_dados(folhas)^2) - 4 * 4.5)
print(projecao(folhas, 45)$erro)
tema()
ver_regressao(folhas)
ver_regressao(folhas, TRUE)

## ---- retas
if (isTRUE(getOption("knitr.in.progress"))) {
  experimento("retas")
} else if (interactive()) {
  print(experimento("retas"))
}
