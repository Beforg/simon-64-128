# SIMON 64/128

## Estrutura atual do Projeto:

- docs/ -> RTL do projeto
- data -> métricas coletadas após a síntese no quartus.
- src -> código C e vhdl do algoritmo
- tests -> pasta de testes.

## Organização dos arquivos:

`simon_round.vhd`e`simon_key_step.vhd` responsáveis pela parte operativa, com controle `simon_ctrl.vhd`, com os registradores localizados no top level `simon_top_v1.vhd`.
