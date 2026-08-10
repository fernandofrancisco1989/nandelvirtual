# MISSÃO — DAR GPU AO MACAQUINHO

Este ficheiro define o contexto e as regras para a sessão Claude Code que
correr **localmente no Windows** onde está a GeForce 920MX e o Ollama.
Copia este ficheiro para a pasta de trabalho local antes de iniciares a
sessão (`claude` na mesma pasta) — o Claude Code carrega-o automaticamente.

## Objetivo

Diagnosticar e, se for seguro e compatível, instalar o driver NVIDIA
oficial adequado à GeForce 920MX deste Windows, para depois testar se o
Ollama consegue usar GPU.

## Estado já provado (não voltar a assumir, mas não confiar cegamente — reconfirmar no Passo 0)

- GPU: NVIDIA GeForce 920MX
- VRAM reportada: 2 GB
- Intel HD Graphics 520 também presente
- qwen3:1.7b funciona atualmente no Ollama
- `ollama ps` mostrou 100% CPU
- contexto atual do Qwen: 16384
- `nvidia-smi` não está atualmente disponível
- existe uma distribuição NVIDIA antiga numa USB com DriverVer 12/21/2015 —
  **NÃO INSTALAR essa versão por defeito**
- Ollama foi recentemente reparado/reinstalado após ausência de
  `llama-server.exe`

## LIMITES ABSOLUTOS

**NÃO TOCAR:**

- OSA
- QWEN_ESCOLA
- relatórios/checkpoints existentes
- modelos Ollama guardados em D:
- SQLite existente
- backups
- configuração do contexto do Qwen
- ficheiros da Riana/Codex
- BIOS

Não apagar nem mover nada fora da frente NVIDIA/driver.

## Princípio central

**NÃO SACRIFICAR PROVA PARA TERMINAR.**

Nunca declarar um passo concluído, ou "GPU resolvida", sem output real e
reproduzível colado/registado. Nunca inventar valores de VRAM, tokens/s, ou
estados de dispositivo.

---

## PASSO 0 — PROVA ANTES

Antes de alterar qualquer coisa, recolher e guardar:

1. versão exacta do Windows;
2. modelo/device ID da GeForce 920MX;
3. driver NVIDIA actualmente visível no Windows, se existir;
4. estado do dispositivo no Device Manager / equivalente;
5. saída de:
   ```
   ollama ps
   ```
6. verificar:
   ```
   nvidia-smi
   ```
7. espaço livre relevante.

## PASSO 1 — IDENTIFICAR DRIVER

Encontrar o driver correto para ESTA GeForce 920MX + ESTE Windows.

Requisitos:

- fonte oficial NVIDIA sempre que possível;
- confirmar explicitamente que a versão suporta a 920MX;
- não assumir que "driver mais recente NVIDIA" = compatível;
- não instalar drivers de sites terceiros;
- não usar automaticamente a cópia antiga da USB.

Antes de instalar, apresentar:

```
DRIVER_CANDIDATO
versão:
data:
fonte:
compatibilidade 920MX:
tamanho aproximado:
componentes que pretende instalar:
razão da escolha:
```

## PASSO 2 — INSTALAÇÃO MÍNIMA

Se a compatibilidade estiver provada:

- instalar apenas o necessário para o driver gráfico/CUDA disponível nessa
  geração;
- evitar software extra não necessário;
- não usar DDU ou limpeza agressiva sem primeiro pedir autorização;
- não reiniciar o PC sem avisar e receber autorização.

## PASSO 3 — PROVA DEPOIS

Após instalação e eventual reinício autorizado, provar:

1. ```
   nvidia-smi
   ```
2. ```
   ollama ps
   ```
3. iniciar qwen3:1.7b e executar um teste curto e reproduzível;
4. voltar a:
   ```
   ollama ps
   ```

Registar claramente:

- CPU/GPU antes;
- CPU/GPU depois;
- VRAM utilizada, se observável;
- se houve offload parcial ou total;
- tokens/s ou tempo do mesmo microteste, se conseguirmos medir sem
  inventar precisão.

### Nota importante

A GeForce 920MX só tem 2 GB de VRAM. Não declarar "GPU resolvida" apenas
porque `nvidia-smi` funciona. A pergunta a responder é:

**OLLAMA CONSEGUE OU NÃO UTILIZAR ESTA GPU NESTA CONFIGURAÇÃO?**

Se usar apenas parcialmente, isso também é resultado válido.

---

## SE FALHAR

Não improvisar alterações grandes. Separar a causa em uma destas
categorias (com prova para a categoria escolhida):

- driver incompatível;
- GPU não suportada pelo Ollama;
- VRAM insuficiente;
- problema CUDA;
- problema de instalação;
- outra causa ainda não provada.

## CHECKPOINT

Se o limite de contexto/uso aparecer:

1. guardar estado;
2. guardar comandos e outputs relevantes;
3. escrever `NEXT_STEP` exacto;
4. STOP.
