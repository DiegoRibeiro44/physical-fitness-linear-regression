source("packages.R")

dir.create("outputs", showWarnings = FALSE, recursive = TRUE)

fitness <- read.delim(file.path("data", "raw", "physical_fitness.txt"), dec = ",", encoding = "UTF-8")

model <- lm(VolMaxO2 ~ Tempo, data = fitness)
residuals_model <- model$residuals
fitted_values <- model$fitted.values
correlation_matrix <- cor(fitness)

write.csv(correlation_matrix, file.path("outputs", "correlation_matrix.csv"))
capture.output(summary(model), file = file.path("outputs", "model_summary.txt"))
capture.output(anova(model), file = file.path("outputs", "model_anova.txt"))
capture.output(shapiro.test(residuals_model), file = file.path("outputs", "shapiro_test.txt"))
capture.output(lmtest::bptest(model), file = file.path("outputs", "breusch_pagan_test.txt"))
capture.output(lmtest::dwtest(model), file = file.path("outputs", "durbin_watson_test.txt"))

png(file.path("outputs", "tempo_vs_vo2.png"), width = 1200, height = 800)
plot(fitness$Tempo, fitness$VolMaxO2, pch = 19, col = "steelblue", xlab = "Tempo", ylab = "VolMaxO2")
abline(model, col = "firebrick", lwd = 2)
dev.off()

png(file.path("outputs", "residual_diagnostics.png"), width = 1400, height = 1000)
par(mfrow = c(2, 2))
plot(residuals_model, main = "Residuos", pch = 19, col = "firebrick")
plot(fitted_values, residuals_model, main = "Residuos x Ajustados", pch = 19, col = "steelblue")
hist(residuals_model, main = "Histograma dos Residuos", col = "gray80", border = "white")
qqnorm(residuals_model, main = "QQ-Plot")
qqline(residuals_model, col = "firebrick")
par(mfrow = c(1, 1))
dev.off()

cat("Regressao linear simples concluida. Saidas em outputs/.\n")
