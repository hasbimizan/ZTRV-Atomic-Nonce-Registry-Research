$env:TOKEN = (Get-Content -Encoding UTF8 ztrv\mcp\.env | Where-Object { $_.StartsWith('MCP_TOKEN=') }) -replace '^MCP_TOKEN=', ''
foreach ($L in @(5, 15, 25, 35, 50)) {
foreach ($rep in 1..30) {
  docker compose -f ztrv/docker-compose.yml exec -T payment python -c "import asyncio,json,verifier; print(json.dumps(asyncio.run(verifier.issue_nonce(10000,'BCA','1234567890'))))" | Set-Content -Encoding ascii pengujian\main\issued.json
  $d = Get-Content pengujian\main\issued.json | ConvertFrom-Json
  @{nonce=$d.nonce; transaction_id=$d.transaction_id; amount=10000; bank_code='BCA'; destination='1234567890'} | ConvertTo-Json | Set-Content -Encoding ascii pengujian\main\mandate.json
  $env:LEVEL = $L
  k6 run --quiet --out csv=pengujian\main\hasil-alt\${b}_${rep}_$L.csv pengujian\main\main.js
}
}