# Physical Fitness Linear Regression

Projeto em **R** para regressão linear simples entre tempo e volume máximo de oxigênio (VO₂máx), com diagnósticos completos do modelo.

## Problema resolvido

Modelar a relação entre uma medida de desempenho físico e um indicador fisiológico, validando o ajuste com diagnósticos clássicos de regressão.

## O que o script entrega

- ajuste de modelo linear simples (`VolMaxO2 ~ Tempo`);
- ANOVA e resumo estatístico do modelo;
- testes de normalidade (Shapiro-Wilk), heterocedasticidade (Breusch-Pagan) e autocorrelação (Durbin-Watson);
- gráfico de ajuste e painel de diagnóstico de resíduos.

## Stack

- R (>= 4.0)
- corrplot
- lmtest

## Estrutura

```text
physical-fitness-linear-regression/
├── README.md
├── packages.R
├── data/
│   └── raw/
│       └── physical_fitness.txt   # colunas Tempo e VolMaxO2 (decimal com vírgula)
├── outputs/
└── src/
    └── physical_fitness_linear_regression.R
```

## Dados

A base (`data/raw/physical_fitness.txt`) acompanha o projeto e é versionada — não é preciso baixar nada.

## Como executar

A partir da **raiz do projeto**:

```bash
Rscript src/physical_fitness_linear_regression.R
```

O `packages.R` instala automaticamente os pacotes necessários (`corrplot`, `lmtest`) a partir do CRAN.

## Resultado esperado

Arquivos gerados em `outputs/`:

- `correlation_matrix.csv`, `model_summary.txt`, `model_anova.txt`;
- `shapiro_test.txt`, `breusch_pagan_test.txt`, `durbin_watson_test.txt`;
- `tempo_vs_vo2.png` — dispersão com reta ajustada;
- `residual_diagnostics.png` — painel de diagnóstico dos resíduos.

## Licença

Código sob a [licença MIT](LICENSE). Dados, enunciados e outros materiais de terceiros seguem os termos de origem.
