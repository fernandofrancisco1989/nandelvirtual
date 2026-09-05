# SONDA 1 — quem escreve o ficheiro curado do Bossy?

Ferramenta de **leitura**. Responde a uma única pergunta:

> `build-daily-bossy-delta.mjs` **escreve/constrói** `BOSSY_DELTA_CURADO.json`,
> ou apenas o **lê/transporta**?

Não executa nenhum `.mjs`. Não arranca orchestrator, bridge nem Bossy.
Não escreve, renomeia nem apaga ficheiros. Não sincroniza. Só lê texto.

## Correr

```powershell
# localiza o script sozinho (não assume raiz) e analisa o mais recente
.\sonda1.ps1

# ou apontar directamente
.\sonda1.ps1 -Script 'C:\...\build-daily-bossy-delta.mjs'

# outro alvo / outro nome
.\sonda1.ps1 -Nome 'outro.mjs' -Alvo 'BOSSY_DELTA_CURADO'
```

## Veredictos

| Saída | Significado |
|---|---|
| `CURADOR_GENERICO_CANDIDATO = ENCONTRADO` | escreve o alvo directamente |
| `CURADOR_GENERICO_CANDIDATO = ENCONTRADO_INDIRECTO` | delega a escrita a um módulo importado |
| `TRANSPORTE = LE_O_ALVO_E_NAO_O_ESCREVE` | lê o alvo; escritas (se há) vão para outro destino |
| `NAO_PROVADO = ESCRITA_VIA_SHELL` | usa `execSync`/`spawn` — ler o ficheiro a olho |
| `NAO_PROVADO = SEM_SINAL` | nenhum sinal — ler o ficheiro a olho |
| `NAO_ENCONTRADO_NESTA_RAIZ` | não encontrado **nesta** raiz — nunca "não existe" |

Vários exemplares do script ⇒ aviso de `CAMINHOS_CONCORRENTES`; analisa o mais
recente e diz para correr nos outros.

## O que apanha

- escrita com nome literal e com **nome calculado** (`` `${prefix}_DELTA_CURADO.json` ``);
- escrita através de **variável** que aponta ao alvo;
- **aliases** (`import { writeFile as wf }` e `const save = fs.writeFileSync`);
- `createWriteStream`, `appendFile`, `rename`, `copyFile`;
- **delegação** a módulo local importado (um nível, configurável com `-Profundidade`);
- sinaliza `child_process`/shell em vez de adivinhar.

Distingue **escrita no alvo** de **escrita noutro destino** — sem isso, um
transportador que escreve um log seria classificado como curador.

## Testes

```powershell
.\test-sonda1.ps1
```

9 casos, incluindo os dois erros conhecidos de uma sonda ingénua: falso positivo
(escreve log ⇒ "é curador") e falso negativo (escrita delegada). Estado: **9/9 OK**.

## Limites

1. Análise textual, não execução. Um destino só resolúvel em tempo de execução
   dá `NAO_PROVADO` — de propósito.
2. Segue delegação **um** nível por omissão.
3. Escrita por biblioteca de terceiros fora da lista não é reconhecida.
4. Ausência aqui é ausência **nesta raiz**, nunca ausência global.
5. Responde a "quem escreve". **Não** diz se o que escreve é curadoria a sério.
