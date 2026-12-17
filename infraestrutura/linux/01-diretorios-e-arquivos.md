# Linux — Diretórios e arquivos

Exemplos para Bash e ferramentas GNU/Linux. Status: exemplos de referência, não testados nesta entrega.

## RUN-LNX-001 — Criar múltiplos diretórios

**Objetivo:** organizar arquivos rapidamente. **Risco:** baixo, em um diretório de trabalho autorizado. Requer permissão de escrita no diretório pai.

```bash
mkdir -p {1,2,3}
mkdir -p {1..100}
mkdir -p CTO-{01..39}
mkdir -p projeto/{frontend,backend}/{src,tests}
```

`-p` cria os pais necessários e aceita diretórios existentes. As chaves são expandidas pelo Bash antes de executar mkdir. Não coloque vírgula final. Os exemplos são independentes.

Validação: `ls -ld 1 2 3` ou `find projeto -type d` após o exemplo correspondente. Para desfazer, use `rmdir` apenas nos diretórios vazios criados por você.

## Consulta rápida

| Comando | Finalidade | Risco |
|---|---|---|
| `pwd` | Diretório atual | Baixo |
| `ls -lah` | Listagem detalhada | Baixo |
| `cd ..` | Subir um nível | Baixo |
| `cd -` | Voltar ao diretório anterior | Baixo |
| `touch arquivo.txt` | Criar arquivo ou atualizar timestamps | Baixo |
| `cp -ri origem destino` | Copiar com confirmação de sobrescrita | Moderado |
| `mv -i origem destino` | Mover ou renomear | Moderado |
| `find . -type f` | Listar arquivos | Baixo |
| `tree -L 2` | Exibir árvore (se instalado) | Baixo |
| `du -sh *` | Tamanho dos itens não ocultos | Baixo |
| `rm -i arquivo.txt` | Excluir com confirmação, sem lixeira | Alto |

Consulte `man mkdir` e `help` do Bash para detalhes.
