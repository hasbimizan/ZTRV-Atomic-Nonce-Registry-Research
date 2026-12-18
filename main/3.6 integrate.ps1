$ErrorActionPreference = 'Stop'
$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$excel.DisplayAlerts = $false

try {
  $gabungan = $excel.Workbooks.Add()
  try {
    $lembar = $gabungan.Worksheets.Item(1)
    $judul = @('database', 'concurrency', 'rep', 'accepted', 'consumed')
    for ($kolom = 0; $kolom -lt $judul.Count; $kolom++) {
      $lembar.Cells.Item(1, $kolom + 1) = $judul[$kolom]
    }
    $baris = 2

    foreach ($database in @('postgresql', 'redis')) {
      $kelompok = if ($database -eq 'postgresql') { 1 } else { 2 }
      $sumber = $excel.Workbooks.Open((Join-Path $PSScriptRoot "${kelompok}.7 ${database}_consume_once_wide.xlsx"), 0, $true)
      try {
        $data = $sumber.Worksheets.Item(1).UsedRange.Value2
        for ($i = 2; $i -le $data.GetLength(0); $i++) {
          $lembar.Cells.Item($baris, 1) = $database
          for ($kolom = 1; $kolom -le 4; $kolom++) {
            $lembar.Cells.Item($baris, $kolom + 1) = $data[$i, $kolom]
          }
          $baris++
        }
      }
      finally {
        $sumber.Close($false)
      }
    }

    $gabungan.SaveAs((Join-Path $PSScriptRoot '3.7 combined_consume_once_wide.xlsx'), 51)
  }
  finally {
    $gabungan.Close($false)
  }
}
finally {
  $excel.Quit()
  [void][System.Runtime.InteropServices.Marshal]::FinalReleaseComObject($excel)
}
