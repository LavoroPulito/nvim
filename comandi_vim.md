# Comandi Neovim

> Apri/chiudi questo file con `<leader>?` (spazio + ?) oppure `:Comandi`.
> `<leader>` = **spazio**. `<CR>` = Invio. `C-x` = Ctrl+x.

---

## Indice

1. [Basi che si dimenticano](#basi-che-si-dimenticano)
2. [Text objects](#text-objects)
3. [Surround (virgolette, parentesi, tag)](#surround)
4. [Macro](#macro)
5. [Registri](#registri)
6. [Sostituzione](#sostituzione)
7. [Ricerca](#ricerca)
8. [Folding (comprimere blocchi)](#folding)
9. [Selezione a blocchi e modifiche su più righe](#selezione-a-blocchi)
10. [Marks e salti](#marks-e-salti)
11. [Finestre, tab e buffer](#finestre-tab-e-buffer)
12. [Telescope](#telescope)
13. [File explorer (nvim-tree)](#file-explorer)
14. [LSP e completamento](#lsp-e-completamento)
15. [VimTeX](#vimtex)
16. [Typst](#typst)
17. [Notebook Jupyter](#notebook-jupyter)
18. [Line wrap, spelling e opzioni utili](#opzioni-utili)
19. [Sessioni, tema e varie](#varie)

---

## Basi che si dimenticano

| Comando | Cosa fa |
|---|---|
| `.` | ripete l'ultima modifica (il comando più potente di vim) |
| `u` / `C-r` | annulla / ripristina |
| `U` (visual) / `u` (visual) | rende maiuscolo / minuscolo |
| `~` | inverte maiuscole/minuscole del carattere |
| `gUiw` / `guiw` | parola in maiuscolo / minuscolo |
| `J` | unisce la riga sotto a quella corrente |
| `>>` / `<<` | indenta / deindenta la riga (in visual: `>` / `<`) |
| `=ip` / `gg=G` | reindenta il paragrafo / tutto il file |
| `xp` | scambia due caratteri |
| `ddp` | scambia due righe |
| `C-a` / `C-x` | incrementa / decrementa il numero sotto il cursore (anche `<leader>+` / `<leader>-`) |
| `gv` | riseleziona l'ultima selezione visuale |
| `o` (visual) | salta all'altro capo della selezione |
| `%` | salta alla parentesi corrispondente |
| `gi` | torna in insert mode nel punto dell'ultima modifica |
| `:earlier 5m` / `:later 5m` | torna allo stato del file di 5 minuti fa / avanti |
| `jk` (insert) | esce dalla insert mode (come `Esc`) |
| `C-o` (insert) | esegue un solo comando normal e torna in insert |
| `C-w` / `C-u` (insert) | cancella la parola / la riga prima del cursore |

**Movimenti rapidi**

| Comando | Cosa fa |
|---|---|
| `w` / `b` / `e` | parola avanti / indietro / fine parola (`W B E` ignorano la punteggiatura) |
| `0` / `^` / `$` | inizio riga / primo carattere non vuoto / fine riga |
| `f{c}` / `t{c}` | va al carattere `c` / subito prima (`;` e `,` ripetono avanti/indietro) |
| `{` / `}` | paragrafo precedente / successivo |
| `gg` / `G` / `42G` | inizio file / fine file / riga 42 |
| `C-d` / `C-u` | mezza pagina giù / su |
| `H` / `M` / `L` | cima / centro / fondo dello schermo |

---

## Text objects

Si combinano con un operatore: `d` (cancella), `c` (cambia), `y` (copia), `v` (seleziona), `gU`, `>`…
`i` = **inner** (solo il contenuto), `a` = **around** (contenuto + delimitatori/spazi).

| Text object | Cosa seleziona |
|---|---|
| `iw` / `aw` | parola |
| `is` / `as` | frase |
| `ip` / `ap` | paragrafo |
| `i"` `i'` `` i` `` | dentro le virgolette |
| `i(` `i[` `i{` `i<` | dentro le parentesi (anche `ib` = `i(`, `iB` = `i{`) |
| `it` / `at` | dentro / intorno a un tag HTML |

Esempi: `ciw` cambia la parola, `di(` svuota le parentesi, `ya"` copia la stringa con le virgolette, `vip` seleziona il paragrafo.
Funzionano anche se il cursore è *prima* del delimitatore sulla stessa riga (`ci"` salta alla prima stringa).

---

## Surround

Plugin **nvim-surround**. Tre verbi: **`ys`** aggiunge, **`ds`** cancella, **`cs`** cambia.

### Aggiungere

| Comando | Prima → Dopo |
|---|---|
| `ysiw"` | `parola` → `"parola"` |
| `ysiw)` | `parola` → `(parola)` |
| `ysiw(` | `parola` → `( parola )` (la parentesi **aperta** aggiunge spazi) |
| `ysa")` | `"ciao"` → `("ciao")` |
| `yss]` | racchiude **tutta la riga**: `a b c` → `[a b c]` |
| `ys$"` | dal cursore a fine riga |
| `ysiwt` + `div<CR>` | `parola` → `<div>parola</div>` |
| `ysiwf` + `print<CR>` | `x` → `print(x)` (chiamata a funzione) |
| `ySiw}` | mette il contenuto su una riga a parte, tra `{` e `}` |

**Testo selezionato (visual mode):** seleziona con `v`/`V`, poi premi **`S`** seguito dal carattere.
Es.: `vee` poi `S"` → due parole tra virgolette. `V` poi `S}` → riga dentro un blocco `{}`.

### Cancellare

| Comando | Prima → Dopo |
|---|---|
| `ds"` | `"ciao"` → `ciao` |
| `ds)` | `(ciao)` → `ciao` |
| `dst` | `<b>ciao</b>` → `ciao` |
| `dsf` | `print(x)` → `x` |

### Cambiare

| Comando | Prima → Dopo |
|---|---|
| `cs"'` | `"ciao"` → `'ciao'` |
| `cs)]` | `(ciao)` → `[ciao]` |
| `cs]{` | `[ciao]` → `{ ciao }` |
| `cst` + `span<CR>` | `<b>ciao</b>` → `<span>ciao</span>` |

Alias utili: `b` = `)`, `B` = `}`, `r` = `]`, `a` = `>`, `q` = qualsiasi virgoletta (es. `dsq`, `csq'`).
In LaTeX: `ysiw$` → `$x$`.

---

## Macro

Una macro registra una sequenza di tasti in un registro (`a`–`z`) e la riesegue.

### Registrare

1. `qa` → inizia a registrare nel registro `a` (in basso compare `recording @a`)
2. esegui i comandi
3. `q` → ferma la registrazione

### Usare

| Comando | Cosa fa |
|---|---|
| `@a` | esegue la macro `a` |
| `@@` | ripete l'ultima macro eseguita |
| `10@a` | esegue la macro `a` 10 volte |
| `:'<,'>normal @a` | esegue la macro su **ogni riga selezionata** |
| `:%normal @a` | esegue la macro su ogni riga del file |
| `:g/pattern/normal @a` | esegue la macro solo sulle righe che contengono `pattern` |

### Consultare e modificare

| Comando | Cosa fa |
|---|---|
| `:reg` | mostra tutti i registri (macro incluse) |
| `:reg a` | mostra il contenuto della macro `a` |
| `qA` | **aggiunge** comandi in coda alla macro `a` (maiuscola = append) |
| `"ap` | incolla la macro `a` nel testo per modificarla |
| `0"ay$` | dopo averla modificata, la ricopia nel registro `a` (riga senza a capo) |
| `qaq` | svuota la macro `a` |

### Consigli

- Inizia la macro con un movimento "assoluto" (`0`, `^`) e finiscila spostandoti sulla riga successiva (`j`): così `10@a` lavora su 10 righe di fila.
- Se un comando dentro la macro fallisce (es. una ricerca senza risultati), la macro si ferma: utile per non andare oltre la fine.
- Macro ricorsiva: `qaqqa ... @aq` → si richiama da sola finché non fallisce.
- Le macro si salvano nello shada, quindi restano anche dopo aver chiuso nvim.

---

## Registri

| Comando | Cosa fa |
|---|---|
| `"ayy` / `"ap` | copia nel registro `a` / incolla dal registro `a` |
| `"0p` | incolla l'ultima cosa **copiata** (non cancellata con `d`) |
| `"_d` | cancella senza sovrascrivere i registri ("buco nero") |
| `".` / `":` / `"/` | ultimo testo inserito / ultimo comando / ultima ricerca |
| `C-r a` (insert/cmdline) | incolla il registro `a` mentre scrivi |
| `C-r C-w` (cmdline) | incolla la parola sotto il cursore nella riga di comando |

Nella config `clipboard=unnamedplus`: `y` e `p` usano direttamente gli appunti di macOS.

---

## Sostituzione

### 1. Nell'intero file

```vim
:%s/vecchio/nuovo/g
```

- `%` = tutte le righe del file.
- `g` = tutte le occorrenze sulla riga (senza `g` solo la prima di ogni riga).

### 2. Con conferma

```vim
:%s/vecchio/nuovo/gc
```

Per ogni occorrenza: `y` sì, `n` salta, `a` tutte le restanti, `q` esci, `l` sostituisci questa ed esci.

### 3. Solo nella selezione

Seleziona con `v`, `V` o `C-v`, premi `:` (compare `:'<,'>`) e completa:

```vim
:'<,'>s/vecchio/nuovo/g
```

### 4. Solo sulla riga corrente / su un intervallo

```vim
:s/vecchio/nuovo/g
:10,20s/vecchio/nuovo/g
```

### Trucchi

- `i` alla fine ignora maiuscole/minuscole: `:%s/vecchio/nuovo/gi`.
- `&` nel testo nuovo = tutto il testo trovato: `:%s/\d\+/[&]/g` mette ogni numero tra `[]`.
- Gruppi: `:%s/\v(\w+) (\w+)/\2 \1/` scambia due parole (`\v` = "very magic", meno backslash).
- Un altro separatore evita di fare escape degli `/`: `:%s#/usr/bin#/opt/bin#g`.
- `:%s//nuovo/g` (pattern vuoto) usa l'ultima ricerca fatta con `/` o `*`.
- **Alternativa veloce:** cerca la parola con `*`, poi `cgn` + nuovo testo + `Esc`, e premi `.` per sostituire le occorrenze successive una alla volta (`n` per saltarne una).

### Comando `:g` (global)

| Comando | Cosa fa |
|---|---|
| `:g/pattern/d` | cancella tutte le righe che contengono `pattern` |
| `:v/pattern/d` | cancella tutte le righe che **non** lo contengono |
| `:g/^$/d` | cancella le righe vuote |
| `:g/TODO/normal A !` | aggiunge ` !` alla fine di ogni riga con TODO |

---

## Ricerca

| Comando | Cosa fa |
|---|---|
| `/testo` / `?testo` | cerca in avanti / indietro |
| `n` / `N` | occorrenza successiva / precedente |
| `*` / `#` | cerca la parola sotto il cursore avanti / indietro |
| `Esc` | toglie l'evidenziazione della ricerca (anche `C-l` o `<leader>nh`) |
| `/testo\C` | forza la distinzione maiuscole/minuscole |

Ricerca case-insensitive di default, ma diventa case-sensitive se scrivi una maiuscola (`smartcase`).

---

## Folding

Comprime funzioni, blocchi indentati e, in LaTeX, `\section`, `\subsection` e ambienti.

| Comando | Cosa fa |
|---|---|
| `za` | apre/chiude il blocco sotto il cursore |
| `zc` / `zo` | chiude / apre il blocco |
| `zC` / `zO` | chiude / apre il blocco e tutti quelli annidati |
| `zM` / `zR` | chiude / apre tutto il file |
| `zj` / `zk` | blocco successivo / precedente |
| `zv` | apre i blocchi quanto basta per vedere il cursore |

---

## Selezione a blocchi

| Comando | Cosa fa |
|---|---|
| `v` / `V` / `C-v` | selezione per caratteri / righe / blocco rettangolare |
| `C-v` + `j…` + `I` + testo + `Esc` | inserisce il testo all'inizio di più righe (es. commentare) |
| `C-v` + `j…` + `$A` + testo + `Esc` | aggiunge il testo alla fine di più righe |
| `C-v` + selezione + `c` | sostituisce la colonna selezionata su tutte le righe |
| `C-v` + selezione + `d` | cancella la colonna |
| `:'<,'>normal A;` | aggiunge `;` a fine riga su tutte le righe selezionate |
| `gc` (visual) / `gcc` | commenta / decommenta la selezione / la riga (integrato in nvim) |

---

## Marks e salti

| Comando | Cosa fa |
|---|---|
| `ma` | mette il mark `a` in questo punto (`mA` maiuscolo = vale tra file diversi) |
| `'a` / `` `a `` | salta alla riga / al punto esatto del mark `a` |
| `:marks` | elenca i mark |
| `C-o` / `C-i` | posizione precedente / successiva nella lista dei salti |
| `''` | torna alla riga prima dell'ultimo salto |
| `` `. `` | torna al punto dell'ultima modifica |
| `g;` / `g,` | scorre indietro / avanti tra le ultime modifiche |
| `]t` / `[t` | TODO/FIXME successivo / precedente (todo-comments) |

---

## Finestre, tab e buffer

### Finestre (split)

| Comando | Cosa fa |
|---|---|
| `<leader>sv` / `<leader>sh` | split verticale / orizzontale |
| `<leader>se` | rende gli split della stessa dimensione |
| `<leader>sx` | chiude lo split corrente |
| `<leader>h/j/k/l` | si sposta nella finestra a sinistra / sotto / sopra / destra |
| `C-w o` | chiude tutte le altre finestre |
| `C-w r` / `C-w x` | ruota / scambia le finestre |
| `C-w >` `C-w <` `C-w +` `C-w -` | allarga / restringe la finestra |
| `C-w _` / `C-w \|` | massimizza in altezza / larghezza |

### Tab

| Comando | Cosa fa |
|---|---|
| `<leader>to` | nuova tab |
| `<leader>tx` | chiude la tab |
| `<leader>tn` / `<leader>tp` (o `gt` / `gT`) | tab successiva / precedente |
| `<leader>tf` | apre il buffer corrente in una nuova tab |

### Buffer

`<leader>fb` apre la lista dei buffer (Telescope, in modalità normale, ordinati per uso recente):

- `j`/`k` per scorrere, `<CR>` per aprire;
- `dd` chiude il buffer selezionato (se ha modifiche non salvate si rifiuta: prima `w`);
- `w` salva il buffer selezionato senza aprirlo (azione personalizzata);
- `<Tab>` seleziona più buffer, poi `dd` li chiude tutti insieme.

Da riga di comando: `:bn` / `:bp` successivo / precedente, `:bd` chiude, `:e #` (o `C-^`) torna al file precedente.

---

## Telescope

| Comando | Cosa fa |
|---|---|
| `<leader>ff` | cerca file nella cartella |
| `<leader>fr` | file recenti |
| `<leader>fs` | cerca una stringa in tutti i file (live grep) |
| `<leader>fc` | cerca la parola sotto il cursore in tutti i file |
| `<leader>fh` | cerca nel buffer corrente |
| `<leader>ft` | cerca TODO/FIXME |
| `<leader>fb` | buffer aperti |
| `:Telescope keymaps` | **tutte le scorciatoie definite** (utile se ne dimentichi una) |
| `:Telescope help_tags` | cerca nell'help di vim |

Dentro Telescope: `C-j` / `C-k` scorrono, `C-q` manda i risultati selezionati nella quickfix list (`:cn` / `:cp` per scorrerla), `Esc` passa in normal mode.

---

## File explorer

| Comando | Cosa fa |
|---|---|
| `<leader>ee` | apre/chiude nvim-tree |
| `<leader>ef` | apre nvim-tree sul file corrente |
| `<leader>ec` | comprime tutte le cartelle |
| `<leader>er` | aggiorna |

Dentro nvim-tree: `a` nuovo file (finisci con `/` per una cartella), `d` cancella, `r` rinomina, `x` / `c` / `p` taglia / copia / incolla, `v` apre in split verticale, `H` mostra/nasconde i file nascosti, `g?` aiuto.

---

## LSP e completamento

| Comando | Cosa fa |
|---|---|
| `gd` | vai alla definizione |
| `gD` | vai alla dichiarazione |
| `gR` | mostra tutti i riferimenti |
| `gi` | implementazioni |
| `gt` | definizione del tipo |
| `K` | documentazione di ciò che è sotto il cursore |
| `<leader>ca` | code action (correzioni rapide) |
| `<leader>rn` | rinomina il simbolo ovunque |
| `<leader>d` | diagnostica della riga |
| `<leader>D` | diagnostica del file |
| `]d` / `[d` | errore successivo / precedente |
| `<leader>rs` | riavvia l'LSP |
| `:Mason` | installa/aggiorna i language server |

**Completamento (insert mode):** `C-j` / `C-k` scorrono i suggerimenti, `<CR>` conferma, `C-Space` apre il menu, `C-e` lo chiude, `C-f` / `C-b` scorrono la documentazione.

---

## VimTeX

Il prefisso è `\` (local leader).

| Comando | Cosa fa |
|---|---|
| `\ll` | avvia/ferma la compilazione continua (ogni salvataggio ricompila il PDF) |
| `\lv` | apre il PDF nel punto corrispondente al cursore |
| `\le` | mostra gli errori di compilazione |
| `\lc` | pulisce i file ausiliari |
| `\lt` | indice (sezioni) del documento |
| `\lk` | ferma la compilazione |

**Modifiche rapide**

| Comando | Cosa fa |
|---|---|
| `dse` / `cse` | cancella / cambia l'ambiente (`\begin{…}…\end{…}`) |
| `dsc` / `csc` | cancella / cambia il comando (`\textbf{x}` → `x`) |
| `ds$` / `cs$` | cancella / cambia l'ambiente matematico |
| `tse` | alterna `equation` ↔ `equation*` |
| `tsf` | alterna `a/b` ↔ `\frac{a}{b}` |
| `ie` / `ae` | text object: ambiente (es. `vie`, `dae`) |
| `i$` / `a$` | text object: formula matematica |
| `]]` / `[[` | sezione successiva / precedente |
| `%` | salta tra `\begin` e `\end` corrispondenti |

---

## Typst

| Comando | Cosa fa |
|---|---|
| `:TypstPreview` | apre l'anteprima live in Firefox |
| `:TypstPreviewStop` | chiude l'anteprima |
| `<leader>p` / `:TypstPreviewToggle` | apre/chiude l'anteprima (solo nei file `.typ`) |
| `:TypstPreviewFollowCursorToggle` | attiva/disattiva lo scorrimento dell'anteprima insieme al cursore |

L'anteprima non crea file: il **PDF** viene generato da tinymist a ogni salvataggio (`:w`), accanto al file `.typ`.

---

## Notebook Jupyter

Plugin **ipynb.nvim**: apre i `.ipynb` come celle, con gli output sotto (immagini incluse, se usi kitty).
Funziona solo nei file `.ipynb`. Le scorciatoie che iniziano con `<leader>n` sono specifiche dei notebook.

| Comando | Cosa fa |
|---|---|
| `]]` / `[[` | cella successiva / precedente |
| `<leader>nj` | scegli una cella da una lista |
| `i` `a` `o` `<CR>` | entra nella cella per modificarla (`Esc` per uscire) |
| `<leader>na` / `<leader>nb` | nuova cella sopra / sotto |
| `dd` / `p` / `P` | taglia la cella / incollala sotto / sopra |
| `M-j` / `M-k` | sposta la cella giù / su |
| `<leader>nm` / `<leader>ny` / `<leader>nr` | trasforma la cella in markdown / codice / raw |
| `<leader>nf` | comprime/espande la cella |
| `<leader>no` | apre l'output in una finestra (per copiarlo) |
| `<leader>nc` / `<leader>nC` | cancella l'output della cella / di tutte le celle |

**Esecuzione** (serve un kernel Jupyter: `pip install jupyter_client ipykernel`)

| Comando | Cosa fa |
|---|---|
| `<leader>ns` | avvia il kernel |
| `C-CR` | esegue la cella e resta lì |
| `S-CR` | esegue la cella e passa alla successiva |
| `M-CR` | esegue la cella e ne crea una nuova sotto |
| `C-c` / `<leader>ni` | interrompe l'esecuzione |
| `<leader>n0` / `<leader>nS` | riavvia / spegne il kernel |
| `<leader>nv` / `<leader>nV` | valore della variabile sotto il cursore / variabili della cella |
| `:checkhealth ipynb` | controlla cosa manca |

---

## Opzioni utili

### Line wrap

```vim
:set wrap linebreak      " attiva (linebreak va a capo tra le parole, non a metà)
:set nowrap nolinebreak  " disattiva
:set wrap!               " alterna
```

Con wrap attivo, `gj` / `gk` si muovono per righe *visualizzate* invece che per righe reali.

### Controllo ortografico

```vim
:set spell spelllang=it,en
:set nospell
```

`]s` / `[s` errore successivo / precedente, `z=` suggerimenti, `zg` aggiunge la parola al dizionario, `zw` la segna come sbagliata.

### Altre

| Comando | Cosa fa |
|---|---|
| `:set number!` / `:set relativenumber!` | alterna i numeri di riga |
| `:set list!` | mostra/nasconde tab e spazi finali |
| `:noh` | toglie l'evidenziazione della ricerca |
| `:w !sudo tee %` | salva un file che richiede permessi di root |

---

## Varie

| Comando | Cosa fa |
|---|---|
| `<leader>?` / `:Comandi` | apre/chiude questo file |
| `<leader>ub` | alterna tema chiaro/scuro |
| `<leader>ut` | attenua tutte le righe tranne quella del cursore |
| `<leader>wr` / `<leader>ws` | ripristina / salva la sessione della cartella |
| `<leader>` e aspetta | which-key mostra tutte le scorciatoie disponibili |
| `:Lazy` | gestione plugin (`U` aggiorna, `X` pulisce) |
| `:checkhealth` | diagnostica della configurazione |
| `:messages` | rivede i messaggi passati |
| `:Noice` | storico dei messaggi (noice) |
| `:h argomento` | help (es. `:h text-objects`, `:h nvim-surround`, `:h vimtex`) |
| `q:` | storico dei comandi in una finestra modificabile |
| `@:` | ripete l'ultimo comando `:` |

---

## Problemi noti

**Il colore si interrompe a metà di una riga molto lunga** (es. nei CSV con post lunghi): nvim smette di colorare dopo il carattere 3000 di ogni riga (`synmaxcol`). Soluzione veloce, solo per il file aperto:

```vim
:setlocal synmaxcol=0
```

`0` = nessun limite. Su file molto grandi lo scorrimento può rallentare un po'.
