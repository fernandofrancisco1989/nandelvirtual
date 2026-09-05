<#  SONDA 1 - READ ONLY
    Responde a UMA pergunta: este script ESCREVE/CONSTROI o ficheiro
    curado, ou apenas o LE/TRANSPORTA?
    Nao executa nada. Nao escreve nada. So le texto.  #>
param(
  [string]$Script,
  [string]$Nome = 'build-daily-bossy-delta.mjs',
  [string]$Alvo = 'BOSSY_DELTA_CURADO',
  [int]$Profundidade = 1
)

# --- LOCALIZADOR (nao assume raiz) -------------------------------
if (-not $Script) {
  $raizes = @("$env:USERPROFILE\Documents","$env:USERPROFILE\Desktop","$env:USERPROFILE","D:\") |
            Where-Object { Test-Path $_ }
  $hits = foreach ($r in $raizes) {
    Get-ChildItem $r -Recurse -Force -File -Filter $Nome -ErrorAction SilentlyContinue }
  if (-not $hits) {
    'A varrer C:\ (demora)...'
    $hits = Get-ChildItem C:\ -Recurse -Force -File -Filter $Nome -ErrorAction SilentlyContinue }
  $hits = @($hits)
  '===== EXEMPLARES ====='
  if ($hits.Count -eq 0) { "NAO_ENCONTRADO_NESTA_RAIZ: $Nome  (nao concluir 'nao existe')"; return }
  $hits | Select-Object FullName, LastWriteTime, Length | Format-Table -AutoSize
  if ($hits.Count -gt 1) {
    "AVISO: $($hits.Count) exemplares = CAMINHOS_CONCORRENTES. A analisar o mais recente."
    "Correr tambem nos outros com -Script <caminho>." }
  $Script = ($hits | Sort-Object LastWriteTime -Descending)[0].FullName
}
"ALVO ANALISADO: $Script"


$WRITE_BASE = @('writeFileSync','writeFile','appendFileSync','appendFile',
                'createWriteStream','copyFileSync','copyFile','renameSync',
                'rename','cpSync','outputFile','writeJson','writeJsonSync')
$READ_BASE  = @('readFileSync','readFile','createReadStream','readJson')
$ALVO_RE    = [regex]::Escape($Alvo) + '|_DELTA_CURADO'

$global:Achados = @()

function Scan([string]$p, [int]$d, [string]$via) {
  if (-not (Test-Path $p)) { $global:Achados += [pscustomobject]@{
      Ficheiro=$p; Tipo='NAO_LEGIVEL'; Linha=0; Texto=''; Via=$via }; return }
  $lines = @(Get-Content -LiteralPath $p)

  # (a) aliases de escrita: import {writeFile as wf} / const save = fs.writeFileSync
  $alias = @()
  foreach ($l in $lines) {
    if ($l -match 'import\s*\{[^}]*?\b(' + ($WRITE_BASE -join '|') + ')\s+as\s+([A-Za-z_$][\w$]*)') {
      $alias += $Matches[2] }
    if ($l -match '(?:const|let|var)\s+([A-Za-z_$][\w$]*)\s*=\s*(?:fs\.|fsp\.|await\s+)?(' + ($WRITE_BASE -join '|') + ')\s*;?\s*$') {
      $alias += $Matches[1] }
  }
  $WRITE = $WRITE_BASE + $alias | Select-Object -Unique

  # (b) variaveis que apontam ao alvo
  $vars = @()
  foreach ($l in $lines) {
    if ($l -match $ALVO_RE -and $l -match '(?:const|let|var)\s+([A-Za-z_$][\w$]*)\s*=') { $vars += $Matches[1] }
  }
  $vars = $vars | Select-Object -Unique
  $refAlvo = @($ALVO_RE) + ($vars | ForEach-Object { '\b' + [regex]::Escape($_) + '\b' }) -join '|'

  for ($i=0; $i -lt $lines.Count; $i++) {
    $l = $lines[$i]; $n = $i+1
    foreach ($w in $WRITE) {
      if ($l -match ('\b' + [regex]::Escape($w) + '\s*\(')) {
        $tipo = if ($l -match $refAlvo) { 'ESCRITA_NO_ALVO' } else { 'ESCRITA_NOUTRO_DESTINO' }
        $global:Achados += [pscustomobject]@{ Ficheiro=$p; Tipo=$tipo; Linha=$n; Texto=$l.Trim(); Via=$via }
      }
    }
    foreach ($r in $READ_BASE) {
      if ($l -match ('\b' + [regex]::Escape($r) + '\s*\(') -and $l -match $refAlvo) {
        $global:Achados += [pscustomobject]@{ Ficheiro=$p; Tipo='LEITURA_DO_ALVO'; Linha=$n; Texto=$l.Trim(); Via=$via }
      }
    }
    # (c) shell / redireccao
    if ($l -match 'execSync|exec\(|spawnSync|spawn\(|child_process' ) {
      $tipo = if ($l -match $ALVO_RE) { 'ESCRITA_VIA_SHELL_SUSPEITA' } else { 'SHELL_SEM_ALVO' }
      $global:Achados += [pscustomobject]@{ Ficheiro=$p; Tipo=$tipo; Linha=$n; Texto=$l.Trim(); Via=$via }
    }
  }

  # (d) delegacao: seguir imports locais
  if ($d -gt 0) {
    foreach ($l in $lines) {
      if ($l -match 'from\s+[''"](\.[^''"]+)[''"]' -or $l -match 'require\(\s*[''"](\.[^''"]+)[''"]') {
        $rel = $Matches[1]
        $cand = Join-Path (Split-Path -Parent $p) $rel
        if (-not (Test-Path $cand)) { foreach ($e in '.mjs','.js','.cjs') { if (Test-Path "$cand$e") { $cand = "$cand$e"; break } } }
        if (Test-Path $cand) { Scan $cand ($d-1) "importado por $(Split-Path -Leaf $p)" }
      }
    }
  }
}

Scan $Script $Profundidade 'directo'

$esc  = @($global:Achados | Where-Object Tipo -eq 'ESCRITA_NO_ALVO')
$escI = @($esc | Where-Object Via -ne 'directo')
$shell= @($global:Achados | Where-Object Tipo -eq 'ESCRITA_VIA_SHELL_SUSPEITA')
$ler  = @($global:Achados | Where-Object Tipo -eq 'LEITURA_DO_ALVO')
$out  = @($global:Achados | Where-Object Tipo -eq 'ESCRITA_NOUTRO_DESTINO')

'';'===== PROVAS ====='
if ($global:Achados) { $global:Achados | Format-Table Tipo, Linha, Via, Texto -Wrap -AutoSize } else { '(nenhuma)' }
'===== VEREDICTO ====='
if     ($esc.Count -gt 0 -and $escI.Count -eq $esc.Count) { 'CURADOR_GENERICO_CANDIDATO = ENCONTRADO_INDIRECTO' }
elseif ($esc.Count -gt 0)                                 { 'CURADOR_GENERICO_CANDIDATO = ENCONTRADO' }
elseif ($shell.Count -gt 0)                               { 'NAO_PROVADO = ESCRITA_VIA_SHELL (ler o ficheiro a olho)' }
elseif ($ler.Count -gt 0)                                 { 'TRANSPORTE = LE_O_ALVO_E_NAO_O_ESCREVE' }
else                                                      { 'NAO_PROVADO = SEM_SINAL (ler o ficheiro a olho)' }
"  escritas no alvo: $($esc.Count)  (indirectas: $($escI.Count))"
"  leituras do alvo: $($ler.Count)   escritas noutro destino: $($out.Count)   shell: $($shell.Count)"
