# 1. Masukin Data
data <- read.csv("insurance.csv")

# 2. Prapemrosesan (Ubah teks jadi kategori/faktor)
data$sex <- as.factor(data$sex)
data$smoker <- as.factor(data$smoker)
data$region <- as.factor(data$region)

# 3. Bikin Model Regresi Linear
model <- lm(charges ~ ., data = data)

# 4. Cek Hasil Analisis
print(summary(model))

# 5. Bikin & Save Visualisasi Plot
png("hasil_plot.png", width = 800, height = 600)
par(mfrow = c(2, 2)) # Biar 4 grafik gabung jadi 1 gambar rapi
plot(model)
dev.off()