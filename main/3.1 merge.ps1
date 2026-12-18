$ErrorActionPreference = 'Stop'
$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$excel.DisplayAlerts = $false

try {
  $gabungan = $excel.Workbooks.Add()
  $lembar = $gabungan.Worksheets.Item(1)
  $lembar.Cells.Item(1, 1) = 'database'
  $lembar.Cells.Item(1, 2) = 'rep'
  $lembar.Cells.Item(1, 3) = 'concurrency'
  $lembar.Cells.Item(1, 4) = 'metric_value'
  $baris = 2

  foreach ($database in @('postgresql', 'redis')) {
    $kelompok = if ($database -eq 'postgresql') { 1 } else { 2 }
    $sumber = $excel.Workbooks.Open((Join-Path $PSScriptRoot "${kelompok}.2 ${database}_run_median.xlsx"), 0, $true)
    try {
      $data = $sumber.Worksheets.Item(1).UsedRange.Value2
      $rep = $null
      for ($i = 2; $i -le $data.GetLength(0); $i++) {
        if ($null -ne $data[$i, 1]) { $rep = $data[$i, 1] }
        $lembar.Cells.Item($baris, 1) = $database
        $lembar.Cells.Item($baris, 2) = $rep
        $lembar.Cells.Item($baris, 3) = $data[$i, 2]
        $lembar.Cells.Item($baris, 4) = $data[$i, 3]
        $baris++
      }
    }
    finally {
      $sumber.Close($false)
    }
  }

  $gabungan.SaveAs((Join-Path $PSScriptRoot '3.2 combined_per_run.xlsx'), 51)
}
finally {
  $excel.Quit()
  [void][System.Runtime.InteropServices.Marshal]::FinalReleaseComObject($excel)
}
