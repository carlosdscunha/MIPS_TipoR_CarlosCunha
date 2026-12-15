# projeto_final_arquitetura

## Integrante: CARLOS DANIEL SANTANA CUNHA - 202421901003

## Ferramentes:
  - MARS versão 4.5   
  - DrMIPS versão 2.0.4         
  - ModelSim 10.1d versão 2012.11        
  - Quartus II Linux versão 13.0.1       
  - Visual Studio Code versão 1.150.0 
  - Latexmk: This is Latexmk, John Collins, 31 Jan. 2024. Version 4.83

## Como compilar no Quartus e simulação no ModelSim:
- No `regfile.vhd` descomentar parte `CARREGAR REGISTROS DO DAT PELO MODELSIM` e comentar `CARREGAR REGISTROS DO MIF PELO SINTETIZADOR DO QUARTUS`;

- No imem.vhd descomentar parte `AVALIÇÃO DO DAT PELO MEDELSIM` e comentar `AVALIÇÃO DO MIF PELO SINTETIZADOR DO QUARTUS`;

- Abre uma pasta de `MIPS_TipoR_CarlosCunha/vhdl` e compilar `Processing -> Start Compilation`;
- Verificar configuração de simulação `Tools -> Otions -> General -> EDA Tool Options -> ModelSim-Altera`: `../modelsim_ase/bin`;

- Lançar simulação no ModelSim `Tools -> Run Simulation Tool -> RTL Simulation`;
- Copiar arquivos na `MIPS_TipoR_CarlosCunha/modelsim/` colar na `MIPS_TipoR_CarlosCunha/vhdl/simulation/modelsim`;

- Renomear `add wave *` para `do wave.do` no arquivo na` MIPS_TipoR_CarlosCunha/vhdl/simulation/modelsim/mips_run_msim_rtl_vhdl.do`;

- Copiar `do mips_run_msim_rtl_vhdl.do` e colar no terminal do ModelSim e ENTER para aparecer formas de ondas e pronto!