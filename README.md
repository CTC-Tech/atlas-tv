# atlas-tv

Painel de **demonstração** do Atlas para a TV da CTC: o mesmo painel da TV do Atlas
(`painel-tv/`), alimentado por **dados simulados** (`simulador.js`). Nenhum dado real.

- Os números seguem o relógio: cada dia tem a sua semente (nunca repete os mesmos números nos
  mesmos horários), dentro do dia só crescem e continuam do mesmo ponto depois de recarregar, o
  volume segue o expediente e é menor no fim de semana; os assuntos do dia são sorteados.
- Toda mudança do painel passa antes pela bancada
  [atlas-tv-maquete2](https://ctc-tech.github.io/atlas-tv-maquete2/); depois do OK na TV:
  `bash promover.sh`.
- `?diag` no endereço mostra fps, pior quadro, canvas, viewport e DPR.

O painel com dados reais é o `/tv` do próprio Atlas.
