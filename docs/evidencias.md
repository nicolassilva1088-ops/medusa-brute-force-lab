# 🧾 Evidências de Execução

As imagens em [`../images/`](../images/) são **saídas reais** das ferramentas (Medusa, Nmap, Hydra, enum4linux) executadas de verdade — não são capturas montadas nem fabricadas.

> ℹ️ **Transparência sobre o ambiente:** estas evidências foram geradas em um **container Linux isolado**, como uma **reprodução fiel e controlada** dos ataques. Os alvos foram serviços reais, subidos localmente de propósito com credenciais fracas:
> - um **servidor FTP** (`pyftpdlib`) com o usuário `msfadmin:msfadmin`, na porta 2121;
> - um **servidor Samba/SMB** real com usuário de senha fraca;
> - um **formulário de login web** que reproduz o comportamento do DVWA nível *low* (responde `Login failed` em erro; `admin:password` é válido).
>
> Isso demonstra exatamente a **mesma técnica e os mesmos comandos** que você usará contra o **Metasploitable 2 / DVWA** no VirtualBox — apenas o alvo muda (troque `127.0.0.1` e as portas pelos IPs/portas das suas VMs). Quando você rodar no seu laboratório, **substitua estas imagens pelos seus próprios prints** do VirtualBox para uma entrega 100% autoral.

---

## Fase 0 — Reconhecimento com Nmap
![Nmap](../images/00-recon-nmap.png)

O Nmap identifica os serviços expostos no alvo antes de qualquer ataque.

---

## Cenário 1 — Força bruta em FTP (Medusa)
![FTP brute force](../images/01-ftp-bruteforce.png)

O Medusa percorre a wordlist e sinaliza `ACCOUNT FOUND ... [SUCCESS]` ao acertar a senha `msfadmin`. Acesso validado em seguida com login FTP real (`230 Login successful`).

---

## Cenário 2 — Força bruta em login web (Hydra)
![Web brute force](../images/02-web-hydra.png)

Ataque a formulário HTTP POST. O `http-post-form` identifica a senha válida pela ausência da string de erro `Login failed`. Resultado: `login: admin password: password`.

---

## Cenário 3 — Enumeração + Password Spraying SMB
![SMB enum e spray](../images/03-smb-enum-spray.png)

Primeiro o `enum4linux` revela os usuários do SMB; depois o Medusa (módulo `smbnt`) pulveriza uma única senha contra todos eles, encontrando as contas válidas.

> 🔎 **Observação técnica real:** neste laboratório o Samba está com `map to guest = bad user`, o que faz usuários inexistentes caírem na conta *guest* — por isso vários aparecem como `SUCCESS`. Isso é, por si só, uma **má configuração clássica** que um auditor apontaria. No Metasploitable 2 você verá o comportamento análogo com contas reais.

---

## Como reproduzir estas evidências

Todos os comandos exatos estão nos [`scripts/`](../scripts/). Para o ambiente de VMs (o cenário oficial do desafio), basta trocar o alvo:

```bash
# Em vez de 127.0.0.1, use o IP do seu Metasploitable:
./scripts/00-recon-nmap.sh 192.168.56.102
./scripts/01-brute-ftp.sh  192.168.56.102
./scripts/03-spray-smb.sh  192.168.56.102
```
