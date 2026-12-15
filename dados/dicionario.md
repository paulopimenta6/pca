# Dicionário das bases

## Folhas

`folhas.csv` contém cinco observações sintéticas construídas para cálculos manuais. `folha` identifica o exemplar de A a E. `comprimento` e `largura` são medidas em centímetros. Cada coluna tem variância amostral 2,5 e a covariância é 2. Os dados não descrevem um levantamento botânico.

## Flores

`iris_exemplo.csv` reproduz `datasets::iris`, com identificador textual `id` de F001 a F150. A tabela interna `flores` contém apenas as quatro medidas.

| Campo | Interpretação |
|---|---|
| Sepal.Length | Comprimento da sépala, cm |
| Sepal.Width | Largura da sépala, cm |
| Petal.Length | Comprimento da pétala, cm |
| Petal.Width | Largura da pétala, cm |
| Species | Espécie, usada como rótulo posterior |

Fonte e atribuição em [Edgar Anderson’s Iris Data](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/iris.html). Para regenerar a cópia com IDs, execute `write.csv(data.frame(id = sprintf("F%03d", 1:150), iris), "dados/iris_exemplo.csv", row.names = FALSE)`.

## Qualidade do ar

`ambiente` é construída em R com `datasets::airquality`. Cada linha recebe uma data no formato ano-mês-dia. `ar` mantém apenas observações completas nas quatro medidas.

| Campo | Medição em 1973 | Ausências |
|---|---|---:|
| Ozone | Ozônio médio das 13 às 15 horas em Roosevelt Island, ppb | 37 |
| Solar.R | Radiação solar das 8 às 12 horas em Central Park, Langleys | 7 |
| Wind | Vento médio das leituras das 7 e 10 horas em LaGuardia, mph | 0 |
| Temp | Temperatura máxima diária em LaGuardia, °F | 0 |
| Month, Day | Mês e dia da observação, auxiliares | 0 |

Fonte e horários em [New York Air Quality Measurements](https://stat.ethz.ch/R-manual/R-devel/RHOME/library/datasets/html/airquality.html).

## CSV próprio

Use UTF-8 e uma primeira linha com nomes únicos. Selecione ao menos duas medidas numéricas. Marque lacunas com campo vazio ou NA. O arquivo pode usar `sep = ";"` e `dec = ","`. Separe identificadores, categorias e datas das medidas ativas. Todas as unidades devem se manter entre observações. Registre a origem, o período e eventuais mudanças de instrumento.
