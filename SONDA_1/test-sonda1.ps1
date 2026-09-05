<#  Arnes de teste da SONDA 1.
    Corre a sonda contra os 9 casos e compara com o veredicto esperado.
    Read-only. Nao executa nenhum .mjs - so os le como texto.       #>
$raiz  = Split-Path -Parent $MyInvocation.MyCommand.Path
$sonda = Join-Path $raiz 'sonda1.ps1'
$fx    = Join-Path $raiz 'fixtures'

$esperado = [ordered]@{
  '01-writer-literal.mjs'    = 'CURADOR_GENERICO_CANDIDATO = ENCONTRADO'
  '02-reader-only.mjs'       = 'TRANSPORTE = LE_O_ALVO_E_NAO_O_ESCREVE'
  '03-writer-computed.mjs'   = 'CURADOR_GENERICO_CANDIDATO = ENCONTRADO'
  '04-writer-aliased.mjs'    = 'CURADOR_GENERICO_CANDIDATO = ENCONTRADO'
  '05-delegator.mjs'         = 'CURADOR_GENERICO_CANDIDATO = ENCONTRADO_INDIRECTO'
  '06-writer-childproc.mjs'  = 'NAO_PROVADO = ESCRITA_VIA_SHELL (ler o ficheiro a olho)'
  '07-writer-stream.mjs'     = 'CURADOR_GENERICO_CANDIDATO = ENCONTRADO'
  '08-writer-constalias.mjs' = 'CURADOR_GENERICO_CANDIDATO = ENCONTRADO'
  '09-writer-outrofich.mjs'  = 'TRANSPORTE = LE_O_ALVO_E_NAO_O_ESCREVE'
}

$falhas = 0
foreach ($k in $esperado.Keys) {
  $saida = & $sonda -Script (Join-Path $fx $k) 2>&1
  $obtido = ($saida | Where-Object { $_ -match '^(CURADOR|TRANSPORTE|NAO_PROVADO)' } | Select-Object -First 1)
  if ("$obtido".Trim() -eq $esperado[$k]) { "PASS  $k" }
  else { $falhas++; "FALHA $k"; "      esperado: $($esperado[$k])"; "      obtido  : $obtido" }
}
''
if ($falhas -eq 0) { "9/9 OK"; exit 0 } else { "$falhas FALHA(S)"; exit 1 }
