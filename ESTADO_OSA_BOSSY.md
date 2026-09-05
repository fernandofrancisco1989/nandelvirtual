# FRENTE OSA/Core → Bossy — estado desta superfície

Corte: **2026-09-05**. Superfície: sessão Claude Code na cloud (contentor Linux efémero).
Autoridade final: **Fernando Nandel**. Nada aqui é decisão tomada.

Este ficheiro existe porque a auditoria vivia só num transcript de chat, num
contentor que desaparece. Passa a existir em disco versionado.

---

## 1. Estado que transita

```
RAIZ_CANONICA_ACTIVA          = NÃO_PROVADO
CURADOR_GENERICO_EXISTE       = NÃO_PROVADO
BOSSY_ELEGIVEL                = NÃO_PROVADO
DEGRAU_REAL_EM_FALTA          = NÃO_DECIDIVEL
COPIAS_TOTAIS_DO_SISTEMA_VIVO = NÃO_PROVADO
CONTRA_HIPOTESE_PRIORITARIA   = build-daily-bossy-delta.mjs
PROXIMO_GATE                  = INSPECCAO_READ_ONLY_NO_PC (ver SONDA_1/)
```

## 2. Provado nesta superfície

- Contentor Linux sem disco Windows montado. Nenhum artefacto Bossy/OSA em todo
  o sistema de ficheiros. O estado vivo é **inalcançável daqui, por construção**.
- Os 4 repositórios GitHub acessíveis têm `pushed_at` ≤ **2026-08-10**:
  `nandelvirtual` (08-10), `ame1ia-…-site` (07-03), `adoptanartist-landing` (06-05),
  `adopt-an-artist` (05-22). ⇒ `ARQUITECTURA_BOSSY_24_25_08_NOS_REPOS_GITHUB_ACESSIVEIS = NÃO_ENCONTRADA`.
- `claude/osa-core-bossy-step-i8yvzv` **não existia no origin** neste corte.
  `git ls-remote --heads origin` devolvia só `claude/nvidia-gpu-ollama-920mx-5dgd7p`
  e `main`. Os refs locais com esse nome foram plantados pelo contentor no arranque
  (reflog: `0000…` → `bf678f9`, "Created from HEAD").
- `refs/pull/1/head` = o ramo NVIDIA, integrado em `main` como `bf678f9` (10/08).

### No arquivo histórico (18/05), não no sistema vivo

- A doutrina de 18/05 (`ideia própria` ×7, `Man Ray` ×3, `maior obra` ×3 em
  `NANDEL_OS_ALPHA_v0_1`) tem **0 ocorrências** em `KNOWLEDGE_06_AAA.html` e nos
  9 `SYSTEM_PROMPT_*.txt`.
- `KNOWLEDGE_01_CORE.html` é byte a byte igual a `01_PESSOAL_NANDEL_CORE.html`
  (md5 `d35db9de24a4ddb7e4c940aa9f1f3012`, 4 cópias).
- 347 ficheiros / 261 md5 únicos = 86 cópias (24,8%).
- O protocolo §7 do OS Alpha tem 8 passos e nenhum regenera `KNOWLEDGE`/`SYSTEM_PROMPT`.

**Isto é indício de padrão, não prova do estado actual.** Não promover.

## 3. Contra-hipótese prioritária

A ATA de 05/09 lista `build-daily-bossy-delta.mjs` entre os que **lêem/transportam**
`BOSSY_DELTA_CURADO.json`. O nome diz `build` + `daily` + `bossy-delta` — descrição
literal de um curador genérico recorrente.

Se escrever o ficheiro curado, **o degrau não existe** e `integrar_prova_bossy_20260825.js`
era injecção pontual ao lado de um circuito que já funciona.

Resolver isto **antes** de qualquer outra pergunta: `SONDA_1/`.

## 4. Regras de método (custo zero, evitam erros já cometidos)

| Regra | Porquê |
|---|---|
| `EM_FALTA` ≠ `NÃO_PROVADO` | estados distintos; não colapsar com barra |
| Ausência nesta superfície ≠ ausência global | vale para repo, disco, cópias |
| `git branch -a` = **não autoritativo** para estado remoto neste contentor | mostra refs plantados pela sessão |
| `git ls-remote origin` = **autoritativo** para refs remotos observados | prova real |
| Prova de transporte ≠ curadoria ≠ assimilação | recibo prova chegada, não compreensão |
| Não proteger a hipótese | procurar o que a derruba primeiro |

### Erros cometidos nesta sessão, para não se repetirem

1. Ausência do vocabulário nos ZIPs lida como ausência global. Corrigido.
2. `git branch -a` usado para afirmar estado remoto ⇒ afirmei que o ramo existia
   no origin. **Falso.** Corrigido por `git ls-remote`.
3. "Não está em nenhum repo GitHub" promovido a "existe num único disco".
   Não vejo Drive nem outros backups. Corrigido.
4. Ramo classificado `INCOMPLETO` ("criado e nunca pushed") quando o ref era
   sintético — classificar assim inventava um autor. Corrigido.

## 5. Perguntas abertas

1. Qual é a raiz canónica activa? (`C:\Users\adopt\Documents\OSA` vs raiz nova)
2. `build-daily-bossy-delta.mjs` lê ou escreve? ← **primeiro**
3. `integrar_prova_bossy_20260825.js` é órfão ou está agendado?
4. `Bossy-elegível` é regra escrita, decisão humana ou híbrido?
5. `BOSSY_DELTA_CURADO.json` tem campo de aprovação/proveniência?
6. Quantas cópias do sistema vivo existem?
7. FILE_ONLY, PACOTES_MESA, pins, ritual, os 17 itens, os 4 pausados: sem definição.

## 6. Não fazer

- Não criar `CURADORIA/INDEX_CURADORIA.tsv`. Perante `INDICE` e `MANIFESTO` locais,
  a hipótese mais provável é redundante. Só a inspecção dos campos reais de
  `BOSSY_DELTA_CURADO.json` decide.
- Não implementar curador nenhum antes da Sonda 1.
- Não tocar em OSA, pins, manifestos, PACOTES_MESA, nos 17 itens nem nos 4 pausados.

## 7. Nota sobre `CLAUDE.md`

`CLAUDE.md` na raiz é a missão NVIDIA/Ollama de 10/08, **concluída** (PR #1 integrado).
Carrega automaticamente em qualquer sessão que arranque aqui e é o único sítio onde
`OSA` aparece — como proibição, sem definição. Contribuiu para a leitura arqueológica
da primeira ronda desta missão. Não foi alterado.
