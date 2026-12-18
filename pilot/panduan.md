# Panduan analisis pilot dengan jamovi

## 0. Anda menyiapkan jamovi

1. Anda membuka **Modules → jamovi library → Rj → Install** untuk memasang modul Rj.
2. Anda membuka **⋮ → Preferences → Results → Number format** lalu memilih **16 dp** (*decimal places* atau jumlah digit setelah tanda desimal).

3. Anda membuka `pengujian/pilot/aggregate.ps1` lalu menetapkan `$b = 'postgresql'` dan menjalankan perintah berikut dari PowerShell pada akar proyek.

```powershell
.\pengujian\pilot\aggregate.ps1
```

4. Anda mengganti `$b` menjadi `'redis'` pada skrip yang sama lalu menjalankan perintah tersebut kembali.

## 1.1. Anda menghitung median per pengulangan PostgreSQL

1. Anda membuka jamovi lalu mengeklik **☰ → Open → This PC → Browse** untuk memilih `pengujian/pilot/hasil/postgresql_all.csv`.
2. Anda mengeklik dua kali judul kolom `rep` lalu memilih **Data type: Integer** dan **Measure type: Nominal**.
3. Anda mengeklik dua kali judul kolom `level` setelah mengimpor agregat lalu mengganti namanya menjadi `concurrency` dan memilih **Data type: Integer** serta **Measure type: Ordinal** agar setiap konkurensi dapat dipakai sebagai kelompok berurutan.
4. Anda mengeklik dua kali judul kolom `metric_value` lalu memilih **Data type: Decimal** dan **Measure type: Continuous**.
5. Anda membuka **Data → Filters** lalu memasukkan rumus berikut agar analisis hanya memakai sampel latensi registry.

```text
metric_name == 'registry_latency_ms'
```
6. Anda membuka **Analyses → Exploration → Descriptives**.
7. Anda memasukkan `metric_value` ke kotak **Variables**.
8. Anda memasukkan `rep` dan `concurrency` ke kotak **Split by**.
9. Anda membuka **Statistics** lalu mencentang hanya **Median** dan menonaktifkan statistik lain serta grafik.
10. Anda menyimpan analisis melalui **☰ → Save As → This PC** dengan nama `pengujian/pilot/1.1 postgresql_per_run_median_analysis.omv`.

## 1.2. Anda menyimpan median per pengulangan PostgreSQL

1. Anda mengeklik kanan tabel **Descriptives** lalu memilih **Copy** untuk menyalin tabel sebagai teks atau tabel dan bukan sebagai gambar.
2. Anda membuka lembar kerja kosong di Excel lalu menempelkan tabel pada sel A1.
3. Anda menghapus judul tabel dan label **Median** tanpa menghapus angka median lalu mempertahankan kolom `rep`, `concurrency`, dan `metric_value` pada baris pertama.
4. Anda memilih A2:A151 lalu membuka **Home → Find & Select → Go To Special → Blanks** dan mengetik `=` diikuti tombol **↑** sebelum menekan **Ctrl+Enter**.
5. Anda menyalin A2:A151 lalu memilih **Paste Special → Values** untuk menyimpan nomor pengulangan sebagai angka.
6. Anda memeriksa lembar kerja agar memuat 150 baris data dengan tiga nilai median pada setiap konkurensi.
7. Anda menyimpan lembar kerja melalui **File → Save As** dengan nama `pengujian/pilot/1.2 postgresql_run_median.xlsx`.
8. Anda membuka *file* tersebut di jamovi melalui **☰ → Open → This PC → Browse**.
9. Anda mengatur `rep` sebagai **Integer / Nominal** dan `concurrency` sebagai **Integer / Ordinal** serta `metric_value` sebagai **Decimal / Continuous** melalui klik dua kali pada masing-masing judul kolom.
## 1.3. Anda menghitung median ringkasan PostgreSQL

1. Anda membuka **Analyses → Exploration → Descriptives** pada data median per pengulangan yang baru diimpor.
2. Anda memasukkan `metric_value` ke kotak **Variables**.
3. Anda memasukkan hanya `concurrency` ke kotak **Split by** tanpa memasukkan `rep`.
4. Anda membuka **Statistics** lalu mencentang hanya **Median**.
5. Anda memeriksa tabel agar setiap konkurensi mempunyai satu median dari tiga nilai pengulangan.
6. Anda menyimpan analisis melalui **☰ → Save As → This PC** dengan nama `pengujian/pilot/1.3 postgresql_clean_median_analysis.omv`.
## 1.4. Anda menyimpan median ringkasan PostgreSQL

1. Anda mengeklik kanan tabel hasil lalu memilih **Copy** dan menempelkannya ke lembar kerja Excel yang baru.
2. Anda menghapus judul tabel dan label **Median** tanpa menghapus angka median agar lembar kerja hanya memuat kolom `concurrency` dan `metric_value` pada baris pertama.
3. Anda memeriksa lembar kerja agar memuat 50 baris data dengan satu baris pada setiap konkurensi 1 sampai 50.
4. Anda menyimpan lembar kerja sebagai `pengujian/pilot/1.4 postgresql_clean.xlsx`.

## 1.5. Anda mendeteksi titik perubahan PostgreSQL

1. Anda membuka `pengujian/pilot/1.4 postgresql_clean.xlsx` melalui **☰ → Open → This PC → Browse** lalu mengatur `concurrency` sebagai **Integer / Continuous** dan `metric_value` sebagai **Decimal / Continuous**.
2. Anda membuka **Analyses → R → Rj Editor**.
3. Anda mengeklik ikon roda gigi pada editor lalu memilih **jamovi R** sebagai versi R.
4. Anda mencentang **Save computed columns** lalu menempelkan skrip berikut pada editor.

```r
.libPaths(c("C:/Users/Lenovo/Desktop/SKRIPSI/sandbox/pilot-k6-jamovi/R-library", .libPaths()))
library(changepoint)

data$concurrency <- as.numeric(as.character(data$concurrency))
data <- data[order(data$concurrency), ]
changepoint <- cpts(cpt.mean(data$metric_value, method="PELT", penalty="BIC"))

changepoint
plot(metric_value ~ concurrency, data, type="l", xlab="Konkurensi", ylab="Latensi (ms)")
abline(v=data$concurrency[changepoint], col="red", lty=2)
```

5. Anda menekan **Ctrl+Shift+Enter** untuk menjalankan skrip.
6. Anda membaca daftar titik perubahan dan grafik latensi pada panel hasil.
7. Anda menyimpan analisis melalui **☰ → Save As → This PC** dengan nama `pengujian/pilot/1.5 postgre_changepoint_analysis.omv`.

## 2.1. Anda menghitung median per pengulangan Redis

1. Anda membuka jamovi lalu mengeklik **☰ → Open → This PC → Browse** untuk memilih `pengujian/pilot/hasil/redis_all.csv`.
2. Anda mengeklik dua kali judul kolom `rep` lalu memilih **Data type: Integer** dan **Measure type: Nominal**.
3. Anda mengeklik dua kali judul kolom `level` setelah mengimpor agregat lalu mengganti namanya menjadi `concurrency` dan memilih **Data type: Integer** serta **Measure type: Ordinal** agar setiap konkurensi dapat dipakai sebagai kelompok berurutan.
4. Anda mengeklik dua kali judul kolom `metric_value` lalu memilih **Data type: Decimal** dan **Measure type: Continuous**.
5. Anda membuka **Data → Filters** lalu memasukkan rumus berikut agar analisis hanya memakai sampel latensi registry.

```text
metric_name == 'registry_latency_ms'
```
6. Anda membuka **Analyses → Exploration → Descriptives**.
7. Anda memasukkan `metric_value` ke kotak **Variables**.
8. Anda memasukkan `rep` dan `concurrency` ke kotak **Split by**.
9. Anda membuka **Statistics** lalu mencentang hanya **Median** dan menonaktifkan statistik lain serta grafik.
10. Anda menyimpan analisis melalui **☰ → Save As → This PC** dengan nama `pengujian/pilot/2.1 redis_per_run_median_analysis.omv`.

## 2.2. Anda menyimpan median per pengulangan Redis

1. Anda mengeklik kanan tabel **Descriptives** lalu memilih **Copy** untuk menyalin tabel sebagai teks atau tabel dan bukan sebagai gambar.
2. Anda membuka lembar kerja kosong di Excel lalu menempelkan tabel pada sel A1.
3. Anda menghapus judul tabel dan label **Median** tanpa menghapus angka median lalu mempertahankan kolom `rep`, `concurrency`, dan `metric_value` pada baris pertama.
4. Anda memilih A2:A151 lalu membuka **Home → Find & Select → Go To Special → Blanks** dan mengetik `=` diikuti tombol **↑** sebelum menekan **Ctrl+Enter**.
5. Anda menyalin A2:A151 lalu memilih **Paste Special → Values** untuk menyimpan nomor pengulangan sebagai angka.
6. Anda memeriksa lembar kerja agar memuat 150 baris data dengan tiga nilai median pada setiap konkurensi.
7. Anda menyimpan lembar kerja melalui **File → Save As** dengan nama `pengujian/pilot/2.2 redis_run_median.xlsx`.
8. Anda membuka *file* tersebut di jamovi melalui **☰ → Open → This PC → Browse**.
9. Anda mengatur `rep` sebagai **Integer / Nominal** dan `concurrency` sebagai **Integer / Ordinal** serta `metric_value` sebagai **Decimal / Continuous** melalui klik dua kali pada masing-masing judul kolom.
## 2.3. Anda menghitung median ringkasan Redis

1. Anda membuka **Analyses → Exploration → Descriptives** pada data median per pengulangan yang baru diimpor.
2. Anda memasukkan `metric_value` ke kotak **Variables**.
3. Anda memasukkan hanya `concurrency` ke kotak **Split by** tanpa memasukkan `rep`.
4. Anda membuka **Statistics** lalu mencentang hanya **Median**.
5. Anda memeriksa tabel agar setiap konkurensi mempunyai satu median dari tiga nilai pengulangan.
6. Anda menyimpan analisis melalui **☰ → Save As → This PC** dengan nama `pengujian/pilot/2.3 redis_clean_median_analysis.omv`.
## 2.4. Anda menyimpan median ringkasan Redis

1. Anda mengeklik kanan tabel hasil lalu memilih **Copy** dan menempelkannya ke lembar kerja Excel yang baru.
2. Anda menghapus judul tabel dan label **Median** tanpa menghapus angka median agar lembar kerja hanya memuat kolom `concurrency` dan `metric_value` pada baris pertama.
3. Anda memeriksa lembar kerja agar memuat 50 baris data dengan satu baris pada setiap konkurensi 1 sampai 50.
4. Anda menyimpan lembar kerja sebagai `pengujian/pilot/2.4 redis_clean.xlsx`.

## 2.5. Anda mendeteksi titik perubahan Redis

1. Anda membuka `pengujian/pilot/2.4 redis_clean.xlsx` melalui **☰ → Open → This PC → Browse** lalu mengatur `concurrency` sebagai **Integer / Continuous** dan `metric_value` sebagai **Decimal / Continuous**.
2. Anda membuka **Analyses → R → Rj Editor**.
3. Anda mengeklik ikon roda gigi pada editor lalu memilih **jamovi R** sebagai versi R.
4. Anda mencentang **Save computed columns** lalu menempelkan skrip berikut pada editor.

```r
.libPaths(c("C:/Users/Lenovo/Desktop/SKRIPSI/sandbox/pilot-k6-jamovi/R-library", .libPaths()))
library(changepoint)

data$concurrency <- as.numeric(as.character(data$concurrency))
data <- data[order(data$concurrency), ]
changepoint <- cpts(cpt.mean(data$metric_value, method="PELT", penalty="BIC"))

changepoint
plot(metric_value ~ concurrency, data, type="l", xlab="Konkurensi", ylab="Latensi (ms)")
abline(v=data$concurrency[changepoint], col="red", lty=2)
```

5. Anda menekan **Ctrl+Shift+Enter** untuk menjalankan skrip.
6. Anda membaca daftar titik perubahan dan grafik latensi pada panel hasil.
7. Anda menyimpan analisis melalui **☰ → Save As → This PC** dengan nama `pengujian/pilot/2.5 redis_changepoint_analysis.omv`.

## 3.1. Anda menggabungkan hasil PostgreSQL dan Redis

1. Anda menutup keempat workbook `1.2 postgresql_run_median.xlsx` dan `2.2 redis_run_median.xlsx` serta `1.4 postgresql_clean.xlsx` dan `2.4 redis_clean.xlsx` sebelum menjalankan skrip dengan Microsoft Excel yang sudah terpasang.
2. Anda menjalankan perintah berikut dari PowerShell pada akar proyek untuk menggabungkan kedua pasangan workbook tanpa menghitung ulang median.

```powershell
& ".\pengujian\pilot\3.1 combined.ps1"
```

## 3.2. Anda membuka median gabungan

1. Anda membuka `pengujian/pilot/3.2 combined_run_median.xlsx` di jamovi melalui **☰ → Open → This PC → Browse** sehingga lembar kerja memuat kolom `database`, `rep`, `concurrency`, dan `metric_value` dengan 300 baris data.
2. Anda mengeklik dua kali setiap judul kolom lalu mengatur `database` sebagai **Text / Nominal** dan `rep` sebagai **Integer / Nominal** serta `concurrency` sebagai **Integer / Ordinal** dan `metric_value` sebagai **Decimal / Continuous**.
3. Anda membuka **Data → Filters** lalu menonaktifkan seluruh *filter* agar kedua pendekatan tetap masuk dalam analisis.
## 3.3. Anda menganalisis median gabungan

1. Anda membuka **Analyses → Exploration → Descriptives** lalu memasukkan `metric_value` ke **Variables** dan memasukkan `database` lalu `concurrency` ke **Split by** tanpa memasukkan `rep`.
2. Anda membuka **Statistics** lalu mencentang hanya **Median** serta menonaktifkan statistik lain dan grafik agar tabel menampilkan median setiap pendekatan pada setiap konkurensi.
3. Anda memeriksa tabel agar mempunyai satu median pada setiap kombinasi pendekatan dan konkurensi.
4. Anda membuka **Analyses → R → Rj Editor** pada lembar kerja yang sama.
5. Anda memilih **jamovi R** melalui ikon roda gigi dan membiarkan **Save computed columns** tidak dicentang lalu menempelkan skrip berikut untuk membuat grafik garis median gabungan.

```r
data$concurrency <- as.numeric(as.character(data$concurrency))
data <- aggregate(metric_value ~ database + concurrency, data, median)
data <- data[order(data$concurrency), ]

postgresql <- data[data$database == "postgresql", ]
redis <- data[data$database == "redis", ]

{
  plot(metric_value ~ concurrency, postgresql, type="l", col="#4C72B0", lwd=2,
       ylim=range(data$metric_value), xlab="Concurrency", ylab="Latency (ms)")
  lines(metric_value ~ concurrency, redis, col="#C44E52", lwd=2)
  legend("topleft", legend=c("PostgreSQL", "Redis"), col=c("#4C72B0", "#C44E52"),
         lty=1, lwd=2, bty="n", inset=0.04, cex=0.85, y.intersp=2)
}
```

6. Anda menekan **Ctrl+Shift+Enter** lalu memeriksa satu grafik dengan garis PostgreSQL berwarna biru dan garis Redis berwarna merah pada konkurensi 1 sampai 50.
7. Anda menyimpan tabel median beserta grafik garis melalui **☰ → Save As → This PC** sebagai `pengujian/pilot/3.3 combined_clean_median_analysis.omv`.

## 3.4. Anda membuka median ringkasan gabungan

1. Anda membuka `pengujian/pilot/3.4 combined_clean.xlsx` di jamovi melalui **☰ → Open → This PC → Browse** lalu mengatur `database` sebagai **Text / Nominal** dan `concurrency` sebagai **Integer / Continuous** serta `metric_value` sebagai **Decimal / Continuous**.
2. Anda membuka **Data → Filters** lalu menonaktifkan seluruh *filter* agar lembar kerja tetap memuat 100 baris data.
## 3.5. Anda mendeteksi titik perubahan gabungan

1. Anda membuka **Analyses → R → Rj Editor** lalu memilih **jamovi R** melalui ikon roda gigi dan membiarkan **Save computed columns** tidak dicentang.
2. Anda menempelkan skrip berikut pada editor untuk menjalankan deteksi secara terpisah bagi setiap pendekatan dalam satu analisis.

```r
.libPaths(c("C:/Users/Lenovo/Desktop/SKRIPSI/sandbox/pilot-k6-jamovi/R-library", .libPaths()))
library(changepoint)

data$concurrency <- as.numeric(as.character(data$concurrency))
data <- data[order(data$concurrency), ]

postgresql <- data[data$database == "postgresql", ]
redis <- data[data$database == "redis", ]

postgresql_changepoint <- cpts(cpt.mean(postgresql$metric_value, method="PELT", penalty="BIC"))
redis_changepoint <- cpts(cpt.mean(redis$metric_value, method="PELT", penalty="BIC"))
postgresql_changepoint <- postgresql_changepoint[postgresql_changepoint < nrow(postgresql)]
redis_changepoint <- redis_changepoint[redis_changepoint < nrow(redis)]

postgresql$concurrency[postgresql_changepoint]
redis$concurrency[redis_changepoint]

{
  plot(metric_value ~ concurrency, postgresql, type="l", col="#4C72B0", lwd=2,
       main="PostgreSQL", ylim=range(data$metric_value), xlab="Concurrency", ylab="Latency (ms)")
  abline(v=postgresql$concurrency[postgresql_changepoint], col="#4C72B0", lty=2)
}
{
  plot(metric_value ~ concurrency, redis, type="l", col="#C44E52", lwd=2,
       main="Redis", ylim=range(data$metric_value), xlab="Concurrency", ylab="Latency (ms)")
  abline(v=redis$concurrency[redis_changepoint], col="#C44E52", lty=2)
}
{
  plot(metric_value ~ concurrency, postgresql, type="l", col="#4C72B0", lwd=2,
       main="Combined", ylim=range(data$metric_value), xlab="Concurrency", ylab="Latency (ms)")
  lines(metric_value ~ concurrency, redis, col="#C44E52", lwd=2)
  abline(v=postgresql$concurrency[postgresql_changepoint], col="#4C72B0", lty=2)
  abline(v=redis$concurrency[redis_changepoint], col="#C44E52", lty=2)
  legend("topleft", legend=c("PostgreSQL", "Redis"), col=c("#4C72B0", "#C44E52"),
         lty=1, lwd=2, bg="white", box.col="white", inset=0.04, cex=0.85, y.intersp=2)
}
test_concurrency <- c(5, 15, 25, 35, 50)
postgresql_end <- c(postgresql$concurrency[postgresql_changepoint], max(postgresql$concurrency))
redis_end <- c(redis$concurrency[redis_changepoint], max(redis$concurrency))
intersection <- data.frame(
  start=pmax(c(1, head(postgresql_end, -1) + 1), c(1, head(redis_end, -1) + 1)),
  end=pmin(postgresql_end, redis_end))
intersection <- intersection[intersection$start <= intersection$end, ]
intersection
{
  plot(metric_value ~ concurrency, postgresql, type="n",
       main="Combined + paired intersections", ylim=c(min(data$metric_value), max(data$metric_value) + 5), xlab="Concurrency", ylab="Latency (ms)")
  for (segment in seq_len(nrow(intersection))) {
    rect(intersection$start[segment] - 0.5, par("usr")[3], intersection$end[segment] + 0.5, par("usr")[4],
         col=adjustcolor("#8172B3", alpha.f=0.12), border=NA)
  }
  abline(v=unique(c(intersection$start - 0.5, intersection$end + 0.5)), col="#8172B3", lty=3)
  lines(metric_value ~ concurrency, postgresql, col="#4C72B0", lwd=2)
  lines(metric_value ~ concurrency, redis, col="#C44E52", lwd=2)
  abline(v=postgresql$concurrency[postgresql_changepoint] + 0.5, col=adjustcolor("#4C72B0", alpha.f=0.3), lty=2)
  abline(v=redis$concurrency[redis_changepoint] + 0.5, col=adjustcolor("#C44E52", alpha.f=0.3), lty=2)
  points(metric_value ~ concurrency, postgresql[postgresql$concurrency %in% test_concurrency, ], col="gray40", pch=16, cex=1.2)
  points(metric_value ~ concurrency, redis[redis$concurrency %in% test_concurrency, ], col="gray40", pch=16, cex=1.2)
  legend("topleft", legend=c("PostgreSQL", "Redis", "Test levels"), col=c("#4C72B0", "#C44E52", "gray40"),
         lty=c(1, 1, NA), pch=c(NA, NA, 16), lwd=2, bg="white", box.col="white", inset=0.04, cex=0.85, y.intersp=2)
}
```

3. Anda menekan **Ctrl+Shift+Enter** lalu membaca daftar titik perubahan PostgreSQL dan Redis secara berurutan beserta empat grafik pada hasil Rj.
4. Anda menyimpan hasil melalui **☰ → Save As → This PC** sebagai `pengujian/pilot/3.5 combined_changepoint_analysis.omv`.
