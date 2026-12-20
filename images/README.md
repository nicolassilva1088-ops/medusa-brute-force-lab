# 📸 Capturas de tela / Evidências

Esta pasta contém **evidências reais de execução** das ferramentas (geradas em container Linux isolado como reprodução fiel dos ataques). Veja a explicação completa e honesta em [`../docs/evidencias.md`](../docs/evidencias.md).

| Arquivo | O que mostra |
|---|---|
| `00-recon-nmap.png` | Nmap identificando os serviços abertos |
| `01-ftp-bruteforce.png` | Medusa encontrando a senha do FTP (`ACCOUNT FOUND [SUCCESS]`) |
| `02-web-hydra.png` | Hydra quebrando o login web (`admin:password`) |
| `03-smb-enum-spray.png` | enum4linux + Medusa no password spraying SMB |

> 💡 **Para deixar a entrega 100% autoral:** quando você rodar o laboratório no seu VirtualBox (Kali + Metasploitable 2), **substitua estas imagens pelos seus próprios prints** do VirtualBox. Os comandos são idênticos — só muda o IP do alvo. No Kali, capture com `PrtSc` ou `flameshot gui`.
