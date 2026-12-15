# PCA em R, da primeira medida à análise completa

**[Abrir o curso](docs/index.html)** · [Primeira aula](docs/01_ambiente.html) · [PCA manual](docs/14_pca_manual.html) · [Projetos e relatórios](docs/pratica.html)

Curso em português para quem começa do zero. As 24 aulas combinam exemplos numéricos, figuras, demonstrações, scripts em R e 120 exercícios resolvidos. O exemplo inicial é uma tabela sintética de cinco folhas. Os estudos de caso usam `iris` e `airquality`.

## Comece por aqui

1. Para ler sem instalar nada, abra `docs/index.html` em um navegador moderno. Mantenha a pasta `docs` completa. Os gráficos, os controles e as fórmulas usam arquivos locais e MathML. As leituras externas precisam de internet.
2. Para programar, abra `pca.Rproj` no RStudio com a pasta completa. Trabalhe a partir da raiz e comece em uma sessão limpa. No RStudio, desative a restauração automática do espaço de trabalho.
3. Execute as duas primeiras linhas abaixo. A instalação usa o CRAN apenas se faltarem pacotes. O terceiro comando abre o HTML pelo R.

```r
source("ferramentas/instalar_pacotes.R")
source("scripts/01_ambiente.R")
browseURL(normalizePath("docs/index.html"))
```

Use Ctrl+Enter ou Cmd+Enter para avançar uma linha por vez. Cada arquivo em `scripts/` é independente. Sua primeira linha de código carrega `R/iniciar.R`, que lê os dados e as funções do projeto. O arquivo de uma aula baixado isoladamente precisa dessas pastas. No terminal, `Rscript --vanilla scripts/14_pca_manual.R` executa o cálculo sem restaurar objetos. Gráficos estáticos podem ir para `Rplots.pdf`. Para usar os controles, abra o HTML ou execute pelo RStudio.

## Trilha sugerida

| Aulas | Pergunta a responder | Evidência de aprendizagem |
|---|---|---|
| [01–04](docs/01_ambiente.html) | Quantas medidas descrevem uma observação? | Construir uma tabela e comparar dois índices |
| [05–08](docs/05_variancia.html) | O que muda com a unidade? | Calcular a covariância e justificar a escala |
| [09–12](docs/09_matrizes.html) | Como encontrar uma direção? | Projetar pontos e relacionar SVD e autovalores |
| [13–16](docs/13_otimizacao.html) | Por que a solução é ótima? | Resolver a PCA à mão e verificar com `prcomp` |
| [17–21](docs/17_exploracao.html) | Quantos eixos manter? | Interpretar flores e reconstruir amostras reservadas |
| [22–24](docs/22_airquality.html) | Como relatar incertezas e limitações? | Comparar dias completos, imputação e dados próprios |

Resolva os cinco exercícios de cada página antes de abrir o gabarito. Ao fim de cada módulo, faça a atividade integradora. Volte ao [glossário](docs/glossario.html), aos [apêndices](docs/apendices.html) e às [referências](docs/referencias.html) sempre que precisar.

## Reproduza os resultados

```r
source("R/iniciar.R")
m <- pca_manual(folhas)
m$variancia
reconstruir_dados(m, k = 1)
avaliar_reconstrucao(m, k = 1)$rmse
```

A primeira componente retém 90% e a raiz do erro médio quadrático vale aproximadamente 0,447 cm. Com os dois eixos a reconstrução é exata até o arredondamento da máquina. Os sinais das direções podem mudar entre versões do R.

| Estudo | Preparo | Resultado para conferir |
|---|---|---|
| [Flores](docs/analise_iris.html) | Quatro medidas padronizadas, 150 linhas | 95,81% em dois eixos |
| [Qualidade do ar](docs/analise_airquality.html) | Quatro medidas padronizadas, 111 dias completos | 81,36% em dois eixos e 93,26% em três |
| [Modelo para CSV](docs/modelo_pca.html) | Colunas, ID, separadores e k configuráveis | Mesmos valores de flores com o CSV fornecido |

## Aplique a seus dados

O [dicionário](dados/dicionario.md) detalha o formato de entrada. A [aula 24](docs/24_projeto_independente.html) explica como trocar os argumentos.

```r
source("ferramentas/relatorio.R")
gerar_relatorio(
  arquivo = "dados/iris_exemplo.csv",
  variaveis = c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width"),
  id = "id", auxiliares = "Species", unidades = rep("cm", 4),
  sep = ",", dec = ".", ausentes = "completos",
  centrar = TRUE, padronizar = TRUE, k = 2, nome = "minha_analise"
)
```

Abra `resultados/minha_analise.html`. O mesmo prefixo identifica os CSVs em `resultados/tabelas`, o PNG em `resultados/figuras` e o ajuste RDS em `resultados/modelos`. Repetir um nome atualiza seus arquivos. Use outro nome para comparar cenários. Para dados sem identificador ou auxiliares, informe `id = ""` e `auxiliares = character()`. O relatório e o ajuste contêm informações das linhas. Revise o material antes de compartilhá-lo.

Para projetar um novo registro com as mesmas medidas nas mesmas unidades, use o ajuste salvo.

```r
source("R/iniciar.R")
ajuste <- readRDS("resultados/modelos/minha_analise_ajuste.rds")
nova <- data.frame(Sepal.Length = 5.2, Sepal.Width = 3.4,
                   Petal.Length = 1.6, Petal.Width = 0.3)
projetar_dados(ajuste, nova, k = 2)
```

## Edite, reconstrua e teste

O projeto foi verificado com R 4.6.2 e Pandoc 3.8. O RStudio inclui uma distribuição do Pandoc. O arquivo `renv.lock` registra as versões. Para reproduzi-las em biblioteca isolada, use `renv::restore()` em uma cópia de trabalho com renv ativado. O curso não altera o perfil de inicialização.

- Edite os blocos `## ---- nome` em `scripts/`. Cada R Markdown de `curso/` importa esses blocos com `knitr::read_chunk`. Os exercícios e soluções ficam em `exercicios/`.
- As implementações ficam em `R/`. O método manual usa `eigen`. A alternativa usa `svd`. Os testes comparam ambos com `stats::prcomp` e verificam invariantes independentemente de sinais.
- Os três documentos em `relatorios/` compartilham a análise de `_analise.Rmd`. A geração só inclui os três exemplos em `docs/`. Não há publicação na internet.
- O material histórico em `src/` permanece intacto e não participa da geração. Os arquivos locais de sessão, como `.RData` e `.Rhistory`, são dispensáveis.

```r
source("tests/executar_testes.R")          # Testes matemáticos e de importação
source("ferramentas/renderizar_curso.R")   # HTML, scripts, estudos e exportações
source("ferramentas/verificar_projeto.R") # Testes, scripts limpos, links e contagens
source("tests/navegador.R")               # Opcional, requer Chrome ou Chromium
```

As aulas são renderizadas em sessões R independentes. A pasta `curso/_site` é intermediária. A versão para leitura fica em `docs/`. Se editar apenas uma aula, execute `rmarkdown::render_site("curso/14_pca_manual.Rmd")` com o nome correspondente e depois `source("ferramentas/publicar_local.R")`. Para alterações em funções compartilhadas, gere o curso inteiro.
