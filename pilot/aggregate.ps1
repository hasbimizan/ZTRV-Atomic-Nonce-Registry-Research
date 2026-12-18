$b = 'postgresql'                                                                                                 
Get-ChildItem pengujian\pilot\hasil\${b}_*.csv | ForEach-Object {
  if ($_.BaseName -match "^${b}_(\d+)_(\d+)$") {
    $R = [int]$Matches[1]; $L = [int]$Matches[2]
    Import-Csv $_.FullName | Select-Object @{n='rep';e={$R}}, @{n='level';e={$L}}, *
  }
} | Export-Csv pengujian\pilot\hasil\${b}_all.csv -NoTypeInformation