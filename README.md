# atlas-tv

Painel de **demonstração** do Atlas para a TV da CTC: o mesmo painel da TV do Atlas
(`painel-tv/`), alimentado por **dados simulados** (`simulador.js`). Nenhum dado real.

- Os números seguem o relógio: cada dia tem a sua semente (nunca repete os mesmos números nos
  mesmos horários), dentro do dia só crescem e continuam do mesmo ponto depois de recarregar, o
  volume segue o expediente e é menor no fim de semana; os assuntos do dia são sorteados.
- Publicar a versão de um checkout do Atlas: `bash publicar.sh <pasta-do-checkout> "mensagem"`
  (copia `painel-tv`, a marca e o logo; o `simulador.js` daqui não muda).
- `?diag` no endereço mostra fps, pior quadro, canvas, viewport e DPR.

O painel com dados reais é o `/tv` do próprio Atlas.
