# Linux — Diagnóstico inicial

Consultas para sistemas GNU/Linux. Exemplos de referência, não testados nesta entrega.

| Comando | O que verificar |
|---|---|
| `uptime` | Tempo ligado e carga média |
| `free -h` | Memória disponível e swap |
| `df -hT` | Espaço e tipo de sistema de arquivos |
| `df -i` | Consumo de inodes |
| `lsblk` | Dispositivos de bloco |
| `ip -br addr` | Interfaces e endereços |
| `ip route` | Rotas |
| `ss -lntup` | Sockets TCP/UDP em escuta; privilégios podem limitar detalhes |
| `systemctl --failed` | Serviços/unidades com falha (systemd) |
| `journalctl -p err -b --no-pager` | Erros do boot atual (systemd) |

Comece com consultas, registre evidências e compare com a linha de base. Não reinicie serviços nem remova arquivos sem identificar o impacto. Anonimize as saídas antes de compartilhá-las.
