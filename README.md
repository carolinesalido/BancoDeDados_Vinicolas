# Atividade Somativa 02 — Banco de Dados

Projeto desenvolvido para a disciplina de Banco de Dados.

## Estrutura
- Schema: `atividadesomativa02`
- Tabelas: `Regiao`, `Vinicola`, `Vinho`, `consultas`
- Procedure: `consultar_vinicola` (com limite de 40 consultas/hora)
- Usuário restrito: `sommelier` (acesso limitado via GRANT)

## Como executar
1. Ter o MySQL instalado
2. Executar o arquivo `.sql` no MySQL Workbench ou via terminal:
```bash
   mysql -u root -p < atividadesomativa02_bancodedados_carolinesalido.sql
```