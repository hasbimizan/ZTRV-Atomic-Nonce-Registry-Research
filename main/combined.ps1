$folder = Join-Path $PSScriptRoot 'hasil'
$input = @(@{ jalur = (Join-Path $folder 'postgresql_all.csv'); database = 'postgresql' }, @{ jalur = (Join-Path $folder 'redis_all.csv'); database = 'redis' })
$output = Join-Path $folder 'combined_all.csv'
$db = $input[0].database
$gabung = foreach ($m in $input) {
  $db = $m.database
  Import-Csv $m.jalur | Select-Object @{ n = 'database'; e = { $db } }, *
}
$gabung | Export-Csv $output -NoTypeInformation