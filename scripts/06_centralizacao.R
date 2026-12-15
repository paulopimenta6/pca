## ---- inicio
source("R/iniciar.R", local = TRUE, encoding = "UTF-8")

## ---- subtrair
x <- as.matrix(folhas)
mu <- colMeans(x)
z <- x
for (j in seq_len(ncol(x))) {
  z[, j] <- x[, j] - mu[j]
}
print(mu)
print(z)
print(colMeans(z))

## ---- conferir
print(all.equal(z, sweep(x, 2, mu, "-")))
print(all.equal(z, scale(x, scale = FALSE), check.attributes = FALSE))
print(all.equal(dist(x), dist(z)))
tema()
plot(x, asp = 1, xlim = c(-3, 9), ylim = c(-3, 6), col = cores[2])
points(z, col = cores[1])
arrows(x[, 1], x[, 2], z[, 1], z[, 2], length = .07)

## ---- centro
if (isTRUE(getOption("knitr.in.progress"))) {
  experimento("centro")
} else if (interactive()) {
  print(experimento("centro"))
}
