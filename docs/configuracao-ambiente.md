# ⚙️ Configuração do Ambiente — Passo a Passo

Guia detalhado para montar o laboratório isolado com **VirtualBox + Kali Linux + Metasploitable 2**.

---

## 1. Pré-requisitos

- Computador host com **virtualização habilitada** na BIOS/UEFI (VT-x / AMD-V).
- Mínimo recomendado: **8 GB de RAM** e **40 GB de disco** livres.
- [VirtualBox](https://www.virtualbox.org/wiki/Downloads) instalado.

---

## 2. Importar as máquinas virtuais

### 🐉 Kali Linux (atacante)

1. Baixe a imagem **"Virtual Machines"** oficial em: https://www.kali.org/get-kali/#kali-virtual-machines
2. Escolha a versão para VirtualBox (arquivo `.7z` com `.vbox` + `.vdi`).
3. Descompacte e dê duplo clique no arquivo `.vbox`, ou use `Máquina → Adicionar`.
4. Credenciais padrão atuais: `kali` / `kali`.

### 🎯 Metasploitable 2 (alvo vulnerável)

1. Baixe em: https://sourceforge.net/projects/metasploitable/
2. Descompacte o `.zip` — ele contém um arquivo `.vmdk` (disco).
3. No VirtualBox: `Novo` → tipo **Linux / Ubuntu (64-bit)** → em disco rígido, escolha **"Usar um arquivo de disco rígido virtual existente"** e aponte para o `.vmdk`.
4. Credenciais padrão: `msfadmin` / `msfadmin`.

> ⚠️ **NUNCA** exponha o Metasploitable 2 à internet. Ele é propositalmente cheio de falhas graves.

---

## 3. Criar a rede isolada (host-only)

Essa é a etapa mais importante para a **segurança do laboratório**: as VMs devem conversar **apenas entre si**.

1. Vá em `Arquivo → Ferramentas → Gerenciador de Rede Host-Only`.
2. Clique em **Criar** — será gerada uma rede, normalmente `vboxnet0` com faixa `192.168.56.0/24`.
3. (Opcional) Habilite o servidor DHCP dessa rede.

### Associar as VMs à rede

Para **cada** VM: `Configurações → Rede → Adaptador 1`:

- **Conectado a:** `Rede somente de host (Host-Only)` *ou* `Rede Interna`.
- **Nome:** a rede criada (`vboxnet0`).

> 💡 Use **"Rede Interna"** se quiser isolamento total (as VMs não enxergam nem o host). Use **"Host-Only"** se quiser que o host também as acesse (útil para copiar prints). Ambas bloqueiam a internet.

---

## 4. Descobrir os IPs

### No Kali (atacante)
```bash
ip a
# procure a interface eth0/eth1 -> algo como 192.168.56.101
```

### No Metasploitable (alvo)
```bash
ifconfig
# procure eth0 -> algo como 192.168.56.102
```

---

## 5. Validar a conectividade

No Kali:

```bash
# Deve responder (as VMs se enxergam)
ping -c 3 192.168.56.102

# Deve FALHAR (confirma que esta isolado da internet) ✅
ping -c 3 8.8.8.8
```

Se o ping entre as VMs responde e o ping para a internet falha, o ambiente está **corretamente isolado e pronto**.

---

## 6. (Opcional) Acessar o DVWA

O Metasploitable 2 já traz o DVWA hospedado:

```
http://<IP_DO_METASPLOITABLE>/dvwa/
```

Login inicial: `admin` / `password`. Em caso de erro de banco, acesse `setup.php` e clique em *Create / Reset Database*.
