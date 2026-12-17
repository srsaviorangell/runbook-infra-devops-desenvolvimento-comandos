# Stanford CS146S — The Modern Software Developer

Registro pessoal de estudos, iniciado em 17/12/2026. Não é uma certificação ou avaliação oficial de Stanford.

## Fontes
- [Site do curso](https://themodernsoftware.dev/)
- [Exercícios oficiais](https://github.com/mihail911/modern-software-dev-assignments)

## Como começamos
Utilizamos Windows com WSL2 e um SSD externo D: montado em /mnt/d. O disco C: tinha pouco espaço livre. Clonamos o repositório oficial separadamente do Runbook. Verificamos Python 3.12.3, pip 24.0 e Poetry 1.8.2; Conda não estava instalado. A necessidade de Conda e a instalação das dependências ainda precisam ser verificadas no README e pyproject.toml oficiais.

```bash
mkdir -p /mnt/d/Desenvolvimento/Cursos/Stanford
cd /mnt/d/Desenvolvimento/Cursos/Stanford
git clone https://github.com/mihail911/modern-software-dev-assignments.git
cd modern-software-dev-assignments
python3 --version
pip3 --version
poetry --version
cat README.md
cat pyproject.toml
```

## Preparar o Runbook no SSD
```bash
cd /mnt/d/Desenvolvimento
git clone https://github.com/srsaviorangell/runbook-infra-devops-desenvolvimento-comandos.git
cd runbook-infra-devops-desenvolvimento-comandos
```
Se já clonado, entre na pasta e atualize com git pull --ff-only após verificar git status.

## Registrar uma atividade
Execute a partir da raiz do Runbook (substitua semana e atividade conforme necessário):
```bash
bash cursos/stanford-cs146s/scripts/registrar-log.sh week1 atividade-01
```
O script inicia uma sessão de terminal gravada no SSD, em /mnt/d/Desenvolvimento/Logs. Use cd para entrar na pasta dos exercícios, estude normalmente e digite exit para encerrar. O script exibe o comando de importação. Revise o log bruto localmente antes de importar. Não grave segredos.

## Importar um log existente
Encerre a gravação antes de importar. Exemplo da sessão inicial:
```bash
bash cursos/stanford-cs146s/scripts/registrar-log.sh 00-setup configuracao-inicial /mnt/d/Desenvolvimento/Logs/stanford-2026-12-17.log
```
Sem --push, apenas copia o log após confirmação. Para publicar, use git add no arquivo revisado, git commit e git push; ou acrescente --push ao comando de importação (requer autenticação Git e ausência de outros arquivos no stage). Nunca publique logs brutos sem revisão. O script não anonimiza automaticamente. Use um arquivo por atividade, não o log diário inteiro para várias atividades.

## Evidências e avaliação
Em cada atividade, crie README.md com objetivo, comandos, resultados, erros, solução, lições aprendidas e vocabulário inglês. Salve prints anonimizados em evidencias/. Utilize o [modelo](./modelo-atividade.md) e [critérios](./avaliacao.md). Não publique respostas de exercícios caso as regras do curso proíbam.

## Índice
- [00 — Preparação](./00-setup/README.md)
- [Semana 1](./week1/README.md)
- [Semana 2](./week2/README.md)
- [Semana 3](./week3/README.md)
- [Semana 4](./week4/README.md)
- [Semana 5](./week5/README.md)
- [Semana 6](./week6/README.md)

As seis semanas correspondem às pastas de exercícios vistas no repositório clonado; não representam necessariamente toda a duração do curso. Os temas e tarefas serão preenchidos após leitura das fontes oficiais.
