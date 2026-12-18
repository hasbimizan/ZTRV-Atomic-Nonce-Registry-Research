# Panduan analisis pengujian utama dengan jamovi

## 0. Anda menyiapkan jamovi

1. Anda membuka **Modules → jamovi library → Rj → Install** untuk memasang modul Rj.
2. Anda membuka **⋮ → Preferences → Results → Number format** lalu memilih **16 dp** (*decimal places* atau jumlah digit setelah tanda desimal).

3. Anda membuka `pengujian/main/aggregate.ps1` lalu menetapkan `$b = 'postgresql'` dan menjalankan perintah berikut dari PowerShell pada akar proyek.

```powershell
.\pengujian\main\aggregate.ps1
```

4. Anda mengganti `$b` menjadi `'redis'` pada skrip yang sama lalu menjalankan perintah tersebut kembali.

## 1.1. Anda menghitung median per pengulangan PostgreSQL

1. Anda membuka jamovi lalu mengeklik **☰ → Open → This PC → Browse** untuk memilih `pengujian/main/hasil/postgresql_all.csv`.
2. Anda mengatur kolom `rep` sebagai **Integer / Nominal**.
3. Anda mengganti nama kolom `level` menjadi `concurrency` setelah mengimpor agregat lalu mengaturnya sebagai **Integer / Ordinal** dengan urutan 5, 15, 25, 35, dan 50.
4. Anda mengatur kolom `metric_value` sebagai **Decimal / Continuous**.
5. Anda membuka **Data → Filters** lalu memasukkan rumus berikut agar perhitungan tidak mencampurkan latensi dengan metrik k6 lainnya.

```text
metric_name == 'registry_latency_ms'
```

6. Anda membuka **Analyses → Exploration → Descriptives**.
7. Anda memasukkan `metric_value` ke kotak **Variables**.
8. Anda mengeklik dua kali kolom `rep` lalu mengubah label kategori 1 sampai 9 menjadi `01` sampai `09` sebelum memasukkan `rep` lalu `concurrency` ke **Split by**.
9. Anda membuka **Statistics** lalu memilih hanya **Median**.
10. Anda memastikan tabel mempunyai satu median untuk setiap kombinasi pengulangan dan konkurensi.
11. Anda memeriksa kelengkapan hasil agar terdapat 150 median untuk pendekatan yang sedang dianalisis.
12. Anda menyimpan analisis melalui **☰ → Save As → This PC** sebagai `pengujian/main/1.1 postgresql_per_run_median_analysis.omv`.

## 1.2. Anda menyimpan median per pengulangan PostgreSQL

1. Anda mengeklik kanan tabel **Descriptives** lalu memilih **Copy** untuk menyalin tabel dan bukan gambar.
2. Anda membuka lembar kerja kosong di Excel lalu menempelkan tabel pada sel A1.
3. Anda mempertahankan nama dan urutan kolom `rep`, `concurrency`, dan `metric_value`.
4. Anda menghapus judul tabel dan label **Median** tanpa menghapus angka median agar setiap baris data memuat tepat satu median kelompok.
5. Anda memilih A2:A151 lalu membuka **Home → Find & Select → Go To Special → Blanks** dan mengetik `=` diikuti tombol **↑** sebelum menekan **Ctrl+Enter**.
6. Anda menyalin A2:A151 lalu memilih **Paste Special → Values** untuk menyimpan nomor pengulangan sebagai angka.
7. Anda memeriksa lembar kerja agar mempunyai 150 baris data dengan 30 median pada setiap konkurensi.
8. Anda menyimpan lembar kerja sebagai `pengujian/main/1.2 postgresql_run_median.xlsx`.
9. Anda membuka lembar kerja tersebut di jamovi melalui **☰ → Open → This PC → Browse**.
10. Anda mengatur `rep` sebagai **Integer / Nominal** dan `concurrency` sebagai **Integer / Ordinal**.
11. Anda mengatur `metric_value` sebagai **Decimal / Continuous** sebelum menjalankan analisis berikutnya.
## 1.3. Anda menghitung median ringkasan PostgreSQL

1. Anda membuka **Analyses → Exploration → Descriptives** pada lembar kerja median per pengulangan.
2. Anda memasukkan `metric_value` ke kotak **Variables**.
3. Anda memasukkan hanya `concurrency` ke kotak **Split by** tanpa memasukkan `rep`.
4. Anda membuka **Statistics** lalu memilih hanya **Median** dan menonaktifkan statistik lain agar hasil latensi tetap berupa median.
5. Anda mempertahankan `concurrency` sebagai **Integer / Nominal** pada analisis median bersih.
6. Anda membuka **Plots** lalu mencentang **Box plot** dan menonaktifkan **Bar plot**.
7. Anda menyimpan analisis melalui **☰ → Save As → This PC** sebagai `pengujian/main/1.3 postgresql_clean_median_analysis.omv`.

## 1.4. Anda menyimpan median ringkasan PostgreSQL

1. Anda mengeklik kanan tabel **Descriptives** lalu memilih **Copy** dan menempelkan tabel di Excel dengan kolom `concurrency` dan `metric_value`.
2. Anda mempertahankan lima baris median tanpa judul tabel atau label statistik lalu menyimpan pembaruan sebagai `pengujian/main/1.4 postgresql_clean.xlsx`.

## 1.5. Anda merangkum dan mengubah bentuk keputusan PostgreSQL

1. Anda membuka jendela jamovi baru lalu memilih `pengujian/main/hasil/postgresql_all.csv` melalui **☰ → Open → This PC → Browse**.
2. Anda mengganti nama kolom `level` menjadi `concurrency` setelah mengimpor agregat lalu mengatur `concurrency` sebagai **Integer / Ordinal** dan `rep` sebagai **Integer / Nominal**.
3. Anda mengatur `metric_name` sebagai **Text / Nominal** dan `metric_value` sebagai **Decimal / Continuous**.
4. Anda membuka **Data → Filters** lalu memasukkan `metric_name == 'accepted' or metric_name == 'consumed'` agar tabel hanya memakai kedua metrik keputusan.
5. Anda membuka **Analyses → Exploration → Descriptives** lalu memasukkan `metric_value` ke **Variables**.
6. Anda memasukkan `concurrency` lalu `rep` lalu `metric_name` ke **Split by**.
7. Anda membuka **Statistics** lalu mencentang **Sum** dan menonaktifkan statistik lain yang tidak diperlukan.
8. Anda memeriksa setiap kelompok agar jumlah `accepted` sama dengan 1 dan jumlah `consumed` sama dengan konkurensi dikurangi 1.
9. Anda menyimpan analisis sebagai `pengujian/main/1.5 postgresql_consume_once_analysis.omv`.
## 1.6. Anda menyimpan dan mengubah bentuk keputusan PostgreSQL

1. Anda mengeklik kanan tabel **Descriptives** lalu memilih **Copy** dan membuka lembar kerja Excel kosong.
2. Anda mengeklik sel A1 lalu menekan **Ctrl+V** sehingga tabel memuat kolom `concurrency`, `rep`, `metric_name`, dan `metric_value` dengan `accepted` dan `consumed` pada dua baris berbeda per kelompok.
3. Anda menghapus baris judul **Descriptives** dan baris **Sum** melalui klik kanan nomor baris lalu **Delete** agar A1:D1 hanya memuat `concurrency`, `rep`, `metric_name`, dan `metric_value` serta data pertama berada pada baris 2.
4. Anda menyimpan lembar kerja melalui **File → Save As** sebagai `pengujian/main/1.6 postgresql_consume_once.xlsx`.
5. Anda mengeklik kotak alamat sel di kiri bilah rumus lalu mengetik `A1:D301` dan menekan **Enter** untuk memilih judul kolom beserta 300 baris keputusan.
6. Anda memilih **Data → From Table/Range** lalu mencentang **My table has headers** dan mengeklik **OK** sehingga Power Query Editor menampilkan empat kolom sumber.
7. Anda mengeklik judul `concurrency` lalu menahan **Ctrl** sambil mengeklik judul `rep` dan memilih **Transform → Fill → Down** sehingga kedua kolom mempunyai label pada seluruh baris.
8. Anda mengeklik ikon tipe pada judul `metric_value` lalu memilih **Decimal Number** agar nilai keputusan diperlakukan sebagai angka.
9. Anda mengeklik judul `metric_name` lalu memilih **Transform → Pivot Column** untuk membuka pengaturan perubahan bentuk tabel.
10. Anda memilih `metric_value` pada **Values Column** lalu membuka **Advanced options** dan memilih **Sum** sebelum mengeklik **OK** sehingga hasil mempunyai kolom `concurrency`, `rep`, `accepted`, dan `consumed` dengan 150 baris.
11. Anda memilih **Home → Close & Load → Close & Load To → Table → New worksheet → OK** lalu memindahkan lembar hasil ke posisi pertama dan menyimpan workbook.
## 1.7. Anda menyimpan keputusan lebar PostgreSQL

1. Anda memilih empat judul kolom beserta seluruh 150 baris pada tabel hasil lalu menekan **Ctrl+C** untuk menyalin tabel tanpa baris kosong di luarnya.
2. Anda membuat workbook kosong melalui **Ctrl+N** lalu mengeklik A1 dan menekan **Ctrl+Alt+V** sebelum memilih **Values → OK** sehingga workbook baru hanya memuat tabel keputusan dengan satu baris per repetisi.
3. Anda menyimpan workbook baru melalui **File → Save As** sebagai `pengujian/main/1.7 postgresql_consume_once_wide.xlsx`.

## 1.8. Anda menghitung persentase keberhasilan PostgreSQL

1. Anda membuka jendela jamovi baru lalu memilih **☰ → Open → This PC → Browse** untuk membuka workbook `pengujian/main/1.7 postgresql_consume_once_wide.xlsx` sehingga lembar kerja menampilkan empat kolom dan 150 baris.
2. Anda mengeklik dua kali judul `concurrency`, `rep`, `accepted`, dan `consumed` lalu memilih **Integer / Nominal**.
3. Anda memilih **Data → Add → Computed variables → Append** lalu mengetik `consume_once_success` pada nama kolom dan memasukkan rumus berikut.

```text
IF(accepted == 1 and consumed == concurrency - 1, 1, 0) * 100
```

4. Anda mengeklik area di luar kotak formula lalu mengatur kolom keberhasilan yang dibuat sebagai **Integer / Continuous** sehingga nilai 100 menandai repetisi berhasil dan nilai 0 menandai repetisi gagal.
5. Anda membuka **Data → Filters** lalu menonaktifkan seluruh *filter* yang masih aktif sehingga kelima konkurensi tetap masuk dalam analisis.
6. Anda membuka **Analyses → Exploration → Descriptives** lalu menyeret `consume_once_success` ke **Variables** dan `concurrency` ke **Split by** tanpa memasukkan `rep`, `accepted`, atau `consumed`.
7. Anda memilih **Variables across columns** lalu membuka **Statistics** dan mencentang hanya **N** serta **Mean** dengan **Box plot** dicentang dan **Frequency tables**, **Histogram**, serta **Bar plot** tidak dicentang.
8. Anda memeriksa tabel agar konkurensi 5, 15, 25, 35, dan 50 masing-masing menampilkan **N = 30** serta **Mean = 100.00** dan membaca **Mean** langsung sebagai persentase keberhasilan.
9. Anda menyimpan kelima hasil melalui **☰ → Save As → This PC** dalam satu analisis bernama `pengujian/main/1.8 postgresql_consume_once_success_rate_analysis.omv`.

## 2.1. Anda menghitung median per pengulangan Redis

1. Anda membuka jamovi lalu mengeklik **☰ → Open → This PC → Browse** untuk memilih `pengujian/main/hasil/redis_all.csv`.
2. Anda mengatur kolom `rep` sebagai **Integer / Nominal**.
3. Anda mengganti nama kolom `level` menjadi `concurrency` setelah mengimpor agregat lalu mengaturnya sebagai **Integer / Ordinal** dengan urutan 5, 15, 25, 35, dan 50.
4. Anda mengatur kolom `metric_value` sebagai **Decimal / Continuous**.
5. Anda membuka **Data → Filters** lalu memasukkan rumus berikut agar perhitungan tidak mencampurkan latensi dengan metrik k6 lainnya.

```text
metric_name == 'registry_latency_ms'
```

6. Anda membuka **Analyses → Exploration → Descriptives**.
7. Anda memasukkan `metric_value` ke kotak **Variables**.
8. Anda mengeklik dua kali kolom `rep` lalu mengubah label kategori 1 sampai 9 menjadi `01` sampai `09` sebelum memasukkan `rep` lalu `concurrency` ke **Split by**.
9. Anda membuka **Statistics** lalu memilih hanya **Median**.
10. Anda memastikan tabel mempunyai satu median untuk setiap kombinasi pengulangan dan konkurensi.
11. Anda memeriksa kelengkapan hasil agar terdapat 150 median untuk pendekatan yang sedang dianalisis.
12. Anda menyimpan analisis melalui **☰ → Save As → This PC** sebagai `pengujian/main/2.1 redis_per_run_median_analysis.omv`.

## 2.2. Anda menyimpan median per pengulangan Redis

1. Anda mengeklik kanan tabel **Descriptives** lalu memilih **Copy** untuk menyalin tabel dan bukan gambar.
2. Anda membuka lembar kerja kosong di Excel lalu menempelkan tabel pada sel A1.
3. Anda mempertahankan nama dan urutan kolom `rep`, `concurrency`, dan `metric_value`.
4. Anda menghapus judul tabel dan label **Median** tanpa menghapus angka median agar setiap baris data memuat tepat satu median kelompok.
5. Anda memilih A2:A151 lalu membuka **Home → Find & Select → Go To Special → Blanks** dan mengetik `=` diikuti tombol **↑** sebelum menekan **Ctrl+Enter**.
6. Anda menyalin A2:A151 lalu memilih **Paste Special → Values** untuk menyimpan nomor pengulangan sebagai angka.
7. Anda memeriksa lembar kerja agar mempunyai 150 baris data dengan 30 median pada setiap konkurensi.
8. Anda menyimpan lembar kerja sebagai `pengujian/main/2.2 redis_run_median.xlsx`.
9. Anda membuka lembar kerja tersebut di jamovi melalui **☰ → Open → This PC → Browse**.
10. Anda mengatur `rep` sebagai **Integer / Nominal** dan `concurrency` sebagai **Integer / Ordinal**.
11. Anda mengatur `metric_value` sebagai **Decimal / Continuous** sebelum menjalankan analisis berikutnya.
## 2.3. Anda menghitung median ringkasan Redis

1. Anda membuka **Analyses → Exploration → Descriptives** pada lembar kerja median per pengulangan.
2. Anda memasukkan `metric_value` ke kotak **Variables**.
3. Anda memasukkan hanya `concurrency` ke kotak **Split by** tanpa memasukkan `rep`.
4. Anda membuka **Statistics** lalu memilih hanya **Median** dan menonaktifkan statistik lain agar hasil latensi tetap berupa median.
5. Anda mempertahankan `concurrency` sebagai **Integer / Nominal** pada analisis median bersih.
6. Anda membuka **Plots** lalu mencentang **Box plot** dan menonaktifkan **Bar plot**.
7. Anda menyimpan analisis melalui **☰ → Save As → This PC** sebagai `pengujian/main/2.3 redis_clean_median_analysis.omv`.

## 2.4. Anda menyimpan median ringkasan Redis

1. Anda mengeklik kanan tabel **Descriptives** lalu memilih **Copy** dan menempelkan tabel di Excel dengan kolom `concurrency` dan `metric_value`.
2. Anda mempertahankan lima baris median tanpa judul tabel atau label statistik lalu menyimpan pembaruan sebagai `pengujian/main/2.4 redis_clean.xlsx`.

## 2.5. Anda merangkum dan mengubah bentuk keputusan Redis

1. Anda membuka jendela jamovi baru lalu memilih `pengujian/main/hasil/redis_all.csv` melalui **☰ → Open → This PC → Browse**.
2. Anda mengganti nama kolom `level` menjadi `concurrency` setelah mengimpor agregat lalu mengatur `concurrency` sebagai **Integer / Ordinal** dan `rep` sebagai **Integer / Nominal**.
3. Anda mengatur `metric_name` sebagai **Text / Nominal** dan `metric_value` sebagai **Decimal / Continuous**.
4. Anda membuka **Data → Filters** lalu memasukkan `metric_name == 'accepted' or metric_name == 'consumed'` agar tabel hanya memakai kedua metrik keputusan.
5. Anda membuka **Analyses → Exploration → Descriptives** lalu memasukkan `metric_value` ke **Variables**.
6. Anda memasukkan `concurrency` lalu `rep` lalu `metric_name` ke **Split by**.
7. Anda membuka **Statistics** lalu mencentang **Sum** dan menonaktifkan statistik lain yang tidak diperlukan.
8. Anda memeriksa setiap kelompok agar jumlah `accepted` sama dengan 1 dan jumlah `consumed` sama dengan konkurensi dikurangi 1.
9. Anda menyimpan analisis sebagai `pengujian/main/2.5 redis_consume_once_analysis.omv`.
## 2.6. Anda menyimpan dan mengubah bentuk keputusan Redis

1. Anda mengeklik kanan tabel **Descriptives** lalu memilih **Copy** dan membuka lembar kerja Excel kosong.
2. Anda mengeklik sel A1 lalu menekan **Ctrl+V** sehingga tabel memuat kolom `concurrency`, `rep`, `metric_name`, dan `metric_value` dengan `accepted` dan `consumed` pada dua baris berbeda per kelompok.
3. Anda menghapus baris judul **Descriptives** dan baris **Sum** melalui klik kanan nomor baris lalu **Delete** agar A1:D1 hanya memuat `concurrency`, `rep`, `metric_name`, dan `metric_value` serta data pertama berada pada baris 2.
4. Anda menyimpan lembar kerja melalui **File → Save As** sebagai `pengujian/main/2.6 redis_consume_once.xlsx`.
5. Anda mengeklik kotak alamat sel di kiri bilah rumus lalu mengetik `A1:D301` dan menekan **Enter** untuk memilih judul kolom beserta 300 baris keputusan.
6. Anda memilih **Data → From Table/Range** lalu mencentang **My table has headers** dan mengeklik **OK** sehingga Power Query Editor menampilkan empat kolom sumber.
7. Anda mengeklik judul `concurrency` lalu menahan **Ctrl** sambil mengeklik judul `rep` dan memilih **Transform → Fill → Down** sehingga kedua kolom mempunyai label pada seluruh baris.
8. Anda mengeklik ikon tipe pada judul `metric_value` lalu memilih **Decimal Number** agar nilai keputusan diperlakukan sebagai angka.
9. Anda mengeklik judul `metric_name` lalu memilih **Transform → Pivot Column** untuk membuka pengaturan perubahan bentuk tabel.
10. Anda memilih `metric_value` pada **Values Column** lalu membuka **Advanced options** dan memilih **Sum** sebelum mengeklik **OK** sehingga hasil mempunyai kolom `concurrency`, `rep`, `accepted`, dan `consumed` dengan 150 baris.
11. Anda memilih **Home → Close & Load → Close & Load To → Table → New worksheet → OK** lalu memindahkan lembar hasil ke posisi pertama dan menyimpan workbook.
## 2.7. Anda menyimpan keputusan lebar Redis

1. Anda memilih empat judul kolom beserta seluruh 150 baris pada tabel hasil lalu menekan **Ctrl+C** untuk menyalin tabel tanpa baris kosong di luarnya.
2. Anda membuat workbook kosong melalui **Ctrl+N** lalu mengeklik A1 dan menekan **Ctrl+Alt+V** sebelum memilih **Values → OK** sehingga workbook baru hanya memuat tabel keputusan dengan satu baris per repetisi.
3. Anda menyimpan workbook baru melalui **File → Save As** sebagai `pengujian/main/2.7 redis_consume_once_wide.xlsx`.

## 2.8. Anda menghitung persentase keberhasilan Redis

1. Anda membuka jendela jamovi baru lalu memilih **☰ → Open → This PC → Browse** untuk membuka workbook `pengujian/main/2.7 redis_consume_once_wide.xlsx` sehingga lembar kerja menampilkan empat kolom dan 150 baris.
2. Anda mengeklik dua kali judul `concurrency`, `rep`, `accepted`, dan `consumed` lalu memilih **Integer / Nominal**.
3. Anda memilih **Data → Add → Computed variables → Append** lalu mengetik `consume-once success` pada nama kolom dan memasukkan rumus berikut.

```text
IF(accepted == 1 and consumed == concurrency - 1, 1, 0) * 100
```

4. Anda mengeklik area di luar kotak formula lalu mengatur kolom keberhasilan yang dibuat sebagai **Integer / Continuous** sehingga nilai 100 menandai repetisi berhasil dan nilai 0 menandai repetisi gagal.
5. Anda membuka **Data → Filters** lalu menonaktifkan seluruh *filter* yang masih aktif sehingga kelima konkurensi tetap masuk dalam analisis.
6. Anda membuka **Analyses → Exploration → Descriptives** lalu menyeret `consume-once success` ke **Variables** dan `concurrency` ke **Split by** tanpa memasukkan `rep`, `accepted`, atau `consumed`.
7. Anda memilih **Variables across columns** lalu membuka **Statistics** dan mencentang hanya **N** serta **Mean** dengan **Box plot** dicentang dan **Frequency tables**, **Histogram**, serta **Bar plot** tidak dicentang.
8. Anda memeriksa tabel agar konkurensi 5, 15, 25, 35, dan 50 masing-masing menampilkan **N = 30** serta **Mean = 100.00** dan membaca **Mean** langsung sebagai persentase keberhasilan.
9. Anda menyimpan kelima hasil melalui **☰ → Save As → This PC** dalam satu analisis bernama `pengujian/main/2.8 redis_consume_once_success_rate_analysis.omv`.

## 3.1. Anda menggabungkan median PostgreSQL dan Redis

1. Anda memastikan `pengujian/main/1.2 postgresql_run_median.xlsx` dan `pengujian/main/2.2 redis_run_median.xlsx` tersedia lalu menutup kedua *file* di Excel sebelum menjalankan skrip.
2. Anda menjalankan perintah berikut dari PowerShell pada akar proyek dengan Microsoft Excel yang sudah terpasang.

```powershell
& ".\pengujian\main\3.1 merge.ps1"
```

## 3.2. Anda mengubah bentuk median gabungan

1. Anda membuka `pengujian/main/3.2 combined_per_run.xlsx` di Excel lalu memilih lembar sumber panjang yang memuat `database`, `rep`, `concurrency`, dan `metric_value` serta 300 baris data.
2. Anda mengetik `A1:D301` pada kotak alamat sel lalu menekan **Enter** untuk memilih empat judul kolom beserta 300 baris sumber.
3. Anda memilih **Data → From Table/Range** lalu mencentang **My table has headers** dan mengeklik **OK** untuk membuka Power Query Editor.
4. Anda mengeklik ikon tipe pada judul `concurrency` dan `rep` lalu memilih **Whole Number** serta mengatur `database` sebagai **Text** dan `metric_value` sebagai **Decimal Number**.
5. Anda mengeklik judul `concurrency` lalu memilih **Transform → Pivot Column** untuk membuka pengaturan perubahan konkurensi menjadi kolom.
6. Anda memilih `metric_value` pada **Values Column** lalu membuka **Advanced options** dan memilih **Don't aggregate** sebelum mengeklik **OK** agar setiap median dipindahkan tanpa dihitung ulang.
7. Anda memeriksa pratinjau agar memuat `database`, `rep`, dan lima kolom concurrency dengan satu baris per pasangan pendekatan dan pengulangan tanpa kolom `concurrency` atau `metric_value` asli.
8. Anda mengeklik dua kali setiap judul kolom konkurensi lalu menggantinya sesuai tabel berikut dan menekan **Enter** setelah setiap nama baru.

| Judul awal | Judul baru |
|---|---|
| `5` | `metric_value_5` |
| `15` | `metric_value_15` |
| `25` | `metric_value_25` |
| `35` | `metric_value_35` |
| `50` | `metric_value_50` |

9. Anda menyeret judul kolom bila diperlukan agar urutannya menjadi `database`, `rep`, `metric_value_5`, `metric_value_15`, `metric_value_25`, `metric_value_35`, dan `metric_value_50` lalu memilih kelima kolom median dan menetapkan **Transform → Data Type → Decimal Number**.
10. Anda memeriksa pratinjau agar setiap baris memuat lima median sejajar dari pengulangan yang sama tanpa baris tambahan untuk konkurensi lain.
11. Anda memilih **Home → Close & Load → Close & Load To → Table → New worksheet → OK** lalu memindahkan lembar hasil ke posisi pertama dan menyimpan workbook.
## 3.3. Anda menyimpan median gabungan lebar

1. Anda memilih `A1:G61` pada lembar hasil lalu menekan **Ctrl+C** dan membuat workbook kosong melalui **Ctrl+N** sebelum menempelkan tabel pada A1 melalui **Ctrl+Alt+V → Values → OK** agar masukan jamovi hanya memuat satu lembar hasil tanpa tabel sumber.
2. Anda memeriksa tabel hasil agar memuat 60 baris data dengan 30 pengulangan PostgreSQL dan 30 pengulangan Redis serta lima nilai median pada setiap baris tanpa sel kosong.
3. Anda menyimpan workbook hasil melalui **File → Save As** sebagai `pengujian/main/3.3 combined_per_run_wide.xlsx`.

## 3.3b. Anda memeriksa normalitas Shapiro-Wilk

1. Anda membuka `pengujian/main/3.3 combined_per_run_wide.xlsx` di jamovi lalu mengatur `database` sebagai **Text / Nominal** dan kelima kolom median (`metric_value_5` hingga `metric_value_50`) sebagai **Decimal / Continuous**.
2. Anda membuka **Analyses → Exploration → Descriptives** lalu memasukkan kelima kolom median ke **Variables** dan `database` ke **Split by**.
3. Anda membuka **Statistics** lalu mencentang **Shapiro-Wilk** pada bagian **Normality** untuk memeriksa nilai statistik `W` dan nilai `p` setiap kelompok.
4. Anda menyimpan analisis sebagai `pengujian/main/0. Tes asumsi klasik.omv` dan menyalin ringkasan nilai `p` ke `pengujian/main/0. Tes asumsi klasik.xlsx`.

## 3.4. Anda menjalankan uji Mann-Whitney U

1. Anda membuka `pengujian/main/3.3 combined_per_run_wide.xlsx` melalui **☰ → Open → This PC → Browse** lalu mengatur `database` sebagai **Text / Nominal** dengan urutan `postgresql` lalu `redis` serta `rep` sebagai **Integer / Nominal** dan kelima kolom median sebagai **Decimal / Continuous**.
2. Anda membuka **Data → Filters** lalu menonaktifkan seluruh *filter* agar 60 baris tetap tersedia untuk kelima uji.
3. Anda membuka **Analyses → T-Tests → Independent Samples T-Test**.
4. Anda memasukkan `metric_value_5`, `metric_value_15`, `metric_value_25`, `metric_value_35`, dan `metric_value_50` ke **Dependent Variables** serta `database` ke **Grouping Variable**.
5. Anda mencentang hanya **Mann-Whitney U** pada **Tests** serta membiarkan **Student's**, **Welch's**, dan **Bayes factor** tidak dicentang dengan **Prior = 0.707** tetap tidak aktif.
6. Anda memilih **Group 1 ≠ Group 2** pada **Alternative hypothesis** untuk melakukan uji dua arah.
7. Anda memilih **Exclude cases analysis by analysis** pada **Missing values** dan membiarkan **Exclude cases listwise** tidak dipilih.
8. Anda mencentang **Mean difference**, **Effect size**, **Descriptives**, dan **Descriptives plots** pada **Additional Statistics** agar hasil menampilkan ukuran efek beserta tabel dan grafik deskriptif sesuai konfigurasi yang dipakai.
9. Anda membiarkan kedua **Confidence interval** (*interval kepercayaan*) tidak dicentang dengan nilai **95%** tetap tidak aktif pada **Mean difference** dan **Effect size**.
10. Anda membiarkan **Homogeneity test**, **Normality test**, dan **Q-Q plot** (*quantile-quantile plot* atau grafik perbandingan kuantil) tidak dicentang pada **Assumption Checks**.
11. Anda membaca estimator selisih lokasi Hodges-Lehmann pada kolom **Mean difference** dan membaca *rank-biserial correlation* atau korelasi peringkat biserial pada kolom **Effect Size** dalam tabel hasil uji.
12. Anda memeriksa tabel uji agar menampilkan lima baris hasil sesuai nama kelima kolom dan memeriksa **Group Descriptives** agar setiap kolom mempunyai 30 sampel per pendekatan.
13. Anda membuka **Analyses → R → Rj Editor** pada lembar kerja yang sama.
14. Anda memilih **jamovi R** lalu mencentang **Save computed columns** dan menempelkan seluruh kode berikut ke kotak editor.

```r
concurrency <- c(5, 15, 25, 35, 50)
columns <- paste0("metric_value_", concurrency)

postgresql <- data[data$database == "postgresql", columns]
redis <- data[data$database == "redis", columns]

{
  boxplot(c(postgresql, redis), at=c(seq(1, 9, 2), seq(2, 10, 2)),
          col=rep(c("#4C72B0", "#C44E52"), each=5), xaxt="n", xlim=c(0.5, 10.5),
          ylim=c(0, max(unlist(postgresql), unlist(redis)) * 1.1),
          xlab="Concurrency", ylab="Latency (ms)")
  axis(1, at=seq(1.5, 9.5, 2), labels=concurrency)
  box()
  legend("topleft", legend=c("PostgreSQL", "Redis"), fill=c("#4C72B0", "#C44E52"),
         border=NA, bty="n", inset=0.04, cex=0.85, y.intersp=2)
}
```

15. Anda menekan **Ctrl+Shift+Enter** lalu memeriksa lima pasangan *boxplot* dari median per pengulangan dengan PostgreSQL biru di kiri dan Redis merah di kanan pada konkurensi 5 lalu 15 lalu 25 lalu 35 lalu 50.
16. Anda menyimpan seluruh hasil uji beserta *boxplot* melalui **☰ → Save As → This PC** sebagai `pengujian/main/3.4 mann_whitney_all_concurrency_analysis.omv`.
17. Anda mengeklik kanan tabel uji dan **Group Descriptives** lalu memilih **Copy** untuk menempelkannya secara berurutan pada lembar Excel baru.
18. Anda menyimpan lembar tersebut melalui **File → Save As** sebagai `pengujian/main/3.4 mann_whitney_all_concurrency_analysis.xlsx`.

## 3.5. Anda merangkum median gabungan

1. Anda membuka jamovi lalu memilih **☰ → Open → This PC → Browse** untuk membuka `pengujian/main/3.3 combined_per_run_wide.xlsx` dalam jendela baru.
2. Anda memeriksa lembar kerja agar memuat 60 baris data dengan kolom `database` dan `rep` serta `metric_value_5` hingga `metric_value_50`.
3. Anda mengeklik dua kali judul kolom `database` lalu memilih **Text / Nominal** serta mengatur `rep` sebagai **Integer / Nominal**.
4. Anda mengatur kelima kolom median sebagai **Decimal / Continuous** melalui klik dua kali pada masing-masing judul kolom.
5. Anda membuka **Data → Filters** lalu menonaktifkan seluruh *filter* agar 30 pengulangan setiap pendekatan tetap tersedia.
6. Anda membuka **Analyses → Exploration → Descriptives** lalu memasukkan `metric_value_5`, `metric_value_15`, `metric_value_25`, `metric_value_35`, dan `metric_value_50` ke **Variables**.
7. Anda memasukkan hanya `database` ke **Split by** tanpa memasukkan `rep` karena setiap kolom median sudah mewakili satu konkurensi.
8. Anda memilih **Variables across columns** lalu membuka **Statistics** dan mencentang hanya **Median** serta menonaktifkan statistik lain.
9. Anda memeriksa hasil agar kelima kolom menampilkan median PostgreSQL dan Redis secara terpisah pada setiap kombinasi pendekatan dan konkurensi.
10. Anda membuka **Plots** lalu menonaktifkan **Bar plot**.
11. Anda membuka **Analyses → R → Rj Editor** pada lembar kerja yang sama.
12. Anda memilih **jamovi R** melalui ikon roda gigi dan mencentang **Save computed columns** lalu menempelkan skrip berikut untuk membuat *boxplot* median per pengulangan bersandingan.

```r
concurrency <- c(5, 15, 25, 35, 50)
columns <- paste0("metric_value_", concurrency)

postgresql <- data[data$database == "postgresql", columns]
redis <- data[data$database == "redis", columns]

{
  boxplot(c(postgresql, redis), at=c(seq(1, 9, 2), seq(2, 10, 2)),
          col=rep(c("#4C72B0", "#C44E52"), each=5), xaxt="n", xlim=c(0.5, 10.5),
          ylim=c(0, max(unlist(postgresql), unlist(redis)) * 1.1),
          xlab="Concurrency", ylab="Latency (ms)")
  axis(1, at=seq(1.5, 9.5, 2), labels=concurrency)
  box()
  legend("topleft", legend=c("PostgreSQL", "Redis"), fill=c("#4C72B0", "#C44E52"),
         border=NA, bty="n", inset=0.04, cex=0.85, y.intersp=2)
}
```

13. Anda menekan **Ctrl+Shift+Enter** lalu memeriksa satu grafik dengan *boxplot* PostgreSQL berwarna biru dan Redis berwarna merah yang bersandingan pada konkurensi 5 lalu 15 lalu 25 lalu 35 lalu 50.
14. Anda menyimpan tabel median beserta *boxplot* melalui **☰ → Save As → This PC** sebagai `pengujian/main/3.5 combined_clean_median_analysis.omv`.

## 3.6. Anda menggabungkan keputusan PostgreSQL dan Redis

1. Anda menutup `1.7 postgresql_consume_once_wide.xlsx` dan `2.7 redis_consume_once_wide.xlsx` serta `3.7 combined_consume_once_wide.xlsx` jika sedang terbuka di Excel.
2. Anda menjalankan perintah berikut dari PowerShell pada akar proyek dengan Microsoft Excel yang sudah terpasang untuk membuat `pengujian/main/3.7 combined_consume_once_wide.xlsx` tanpa mengubah kedua workbook sumber.

```powershell
& ".\pengujian\main\3.6 integrate.ps1"
```

## 3.7. Anda membuka keputusan gabungan

1. Anda membuka `pengujian/main/3.7 combined_consume_once_wide.xlsx` di jamovi melalui **☰ → Open → This PC → Browse** lalu mengatur `database` sebagai **Text / Nominal** dan `concurrency` sebagai **Integer / Nominal** dengan urutan 5 lalu 15 lalu 25 lalu 35 lalu 50.
2. Anda mengatur `rep` sebagai **Integer / Nominal** dan `accepted` serta `consumed` sebagai **Integer / Nominal** melalui klik dua kali pada judul kolomnya.
3. Anda membuka **Data → Filters** lalu menonaktifkan seluruh *filter* agar semua kelompok keputusan tetap masuk dalam perhitungan.
## 3.8. Anda menghitung keberhasilan gabungan

1. Anda memilih **Data → Add → Computed variables → Append** lalu mengetik `consume_once_success` pada nama kolom dan memasukkan rumus berikut.

```text
IF(accepted == 1 and consumed == concurrency - 1, 1, 0) * 100
```

2. Anda mengeklik area di luar kotak formula lalu mengatur `consume_once_success` sebagai **Integer / Continuous** sehingga setiap kelompok mempunyai nilai 100 jika berhasil atau 0 jika gagal.
3. Anda membuka **Analyses → Exploration → Descriptives** lalu memasukkan `consume_once_success` ke **Variables** dan memasukkan `concurrency` lalu `database` ke **Split by** tanpa memasukkan `rep`.
4. Anda memilih **Variables across columns** lalu membuka **Statistics** dan mencentang hanya **N** serta **Mean** dengan **Frequency tables** tidak dicentang.
5. Anda memeriksa tabel agar mempunyai sepuluh kombinasi pendekatan dan konkurensi dengan **N = 30** pada setiap kombinasi lalu membaca **Mean** langsung sebagai persentase keberhasilan tanpa mengalikannya lagi dengan 100.
6. Anda membuka **Plots** lalu menonaktifkan **Bar plot** agar grafik bawaan tidak muncul.
7. Anda membuka **Analyses → R → Rj Editor** lalu memilih **jamovi R** dan membiarkan **Save computed columns** tidak dicentang sebelum menempelkan kode berikut.

```r
data$concurrency <- as.numeric(as.character(data$concurrency))
data <- data[order(data$concurrency), ]
concurrency <- sort(unique(data$concurrency))

postgresql <- data[data$database == "postgresql", ]
redis <- data[data$database == "redis", ]
postgresql <- split(postgresql$consume_once_success, postgresql$concurrency)
redis <- split(redis$consume_once_success, redis$concurrency)

{
  boxplot(c(postgresql, redis), at=c(seq(1, 9, 2), seq(2, 10, 2)),
          col=rep(c("#4C72B0", "#C44E52"), each=5), xaxt="n", xlim=c(0.5, 10.5),
          ylim=c(0, 105), yaxs="i", xlab="Concurrency", ylab="Consume-once success (%)")
  axis(1, at=seq(1.5, 9.5, 2), labels=concurrency)
  box()
  legend("top", legend=c("PostgreSQL", "Redis"), fill=c("#4C72B0", "#C44E52"),
         border=NA, bty="n", inset=c(0, -0.25), xpd=NA, cex=0.85,
         text.width=strwidth("PostgreSQL", cex=0.85) * 1.5,
         x.intersp=1, y.intersp=1, horiz=TRUE)
}
```

8. Anda menekan **Ctrl+Shift+Enter** lalu memeriksa lima pasangan *boxplot* dengan PostgreSQL biru di kiri dan Redis merah di kanan.
9. Anda menyimpan tabel beserta grafik melalui **☰ → Save As → This PC** sebagai `pengujian/main/3.8 combined_consume_once_success_rate_analysis.omv`.

## 3.9. Anda merangkum statistika deskriptif dan boxplot di Excel

1. Anda menjalankan `& ".\pengujian\main\combined.ps1"` bila membutuhkan gabungan CSV mentah `pengujian/main/hasil/combined_all.csv` untuk pemeriksaan silang pada `pengujian/main/3.9 descriptive_statistics.xlsx`.
2. Anda menyusun rekapitulasi keputusan *consume-once* beserta *mean*, *median*, nilai minimum, nilai maksimum, *variance*, IQR, simpangan baku, dan kesalahan baku dari 30 median pengulangan per tingkat konkurensi pada `pengujian/Statistika Deskriptif.xlsx`.
3. Anda menyusun grafik *boxplot* perbandingan latensi verifikasi pada lembar `Latency` dan keberhasilan *consume-once* pada lembar `Consume-once success` di dalam `pengujian/main/3.10 boxplots.xlsx` dengan warna `#4C72B0` untuk PostgreSQL dan `#C44E52` untuk Redis.
