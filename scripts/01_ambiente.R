## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- localizacao
# getwd mostra a pasta que o R considera atual.
print(basename(getwd()))
print(file.exists("dados/folhas.csv"))
print(R.version.string)

## ---- primeira
comprimentos <- c(4, 5, 6, 7, 8)
print((4 + 5 + 6 + 7 + 8) / 5)
print(mean(comprimentos))
