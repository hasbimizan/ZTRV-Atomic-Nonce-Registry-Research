$ErrorActionPreference = 'Stop'
$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$excel.DisplayAlerts = $false

try {
  foreach ($jenis in @('run_median', 'clean')) {
    $gabungan = $excel.Workbooks.Add()
    try {
      $lembar = $gabungan.Worksheets.Item(1)
      $judul = if ($jenis -eq 'run_median') { @('database', 'rep', 'concurrency', 'metric_value') } else { @('database', 'concurrency', 'metric_value') }
      for ($kolom = 0; $kolom -lt $judul.Count; $kolom++) {
        $lembar.Cells.Item(1, $kolom + 1) = $judul[$kolom]
      }
      $baris = 2

      foreach ($database in @('postgresql', 'redis')) {
        $kelompok = if ($database -eq 'postgresql') { 1 } else { 2 }
        $tahap = if ($jenis -eq 'run_median') { 2 } else { 4 }
        $sumber = $excel.Workbooks.Open((Join-Path $PSScriptRoot "${kelompok}.${tahap} ${database}_${jenis}.xlsx"), 0, $true)
        try {
          $data = $sumber.Worksheets.Item(1).UsedRange.Value2
          $rep = $null
          for ($i = 2; $i -le $data.GetLength(0); $i++) {
            $lembar.Cells.Item($baris, 1) = $database
            if ($jenis -eq 'run_median') {
              if ($null -ne $data[$i, 1] -and $data[$i, 1] -ne '') { $rep = $data[$i, 1] }
              $lembar.Cells.Item($baris, 2) = $rep
              $lembar.Cells.Item($baris, 3) = $data[$i, 2]
              $lembar.Cells.Item($baris, 4) = $data[$i, 3]
            }
            else {
              $lembar.Cells.Item($baris, 2) = $data[$i, 1]
              $lembar.Cells.Item($baris, 3) = $data[$i, 2]
            }
            $baris++
          }
        }
        finally {
          $sumber.Close($false)
        }
      }

      $tahap = if ($jenis -eq 'run_median') { 2 } else { 4 }
      $gabungan.SaveAs((Join-Path $PSScriptRoot "3.${tahap} combined_${jenis}.xlsx"), 51)
    }
    finally {
      $gabungan.Close($false)
    }
  }
}
finally {
  $excel.Quit()
  [void][System.Runtime.InteropServices.Marshal]::FinalReleaseComObject($excel)
}
