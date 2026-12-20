# 🔒 Medidas de Mitigação Detalhadas

Para cada ataque demonstrado no laboratório, aqui estão as defesas correspondentes. **Esta é a entrega mais valiosa de um pentest: transformar a falha em correção.**

---

## Princípio geral: defesa em profundidade

Nenhuma defesa isolada é suficiente. A força bruta é derrotada pela **soma** de várias camadas, de modo que, mesmo que uma falhe, as outras seguram o ataque.

| Camada | Defesa | Qual ataque ela quebra |
|---|---|---|
| Credencial | Senhas fortes + proibir senhas comuns | Dicionário / força bruta pura |
| Autenticação | MFA / 2FA | **Todos** (senha sozinha deixa de bastar) |
| Taxa | Lockout + rate-limiting + CAPTCHA | Força bruta / web |
| Rede | Firewall + restrição por IP | Exposição do serviço |
| Serviço | Desligar enumeração / banners / texto puro | Reconhecimento / spraying |
| Detecção | Logs + alertas + fail2ban | Dá visibilidade e resposta automática |

---

## 1. Mitigação para o ataque FTP

**Problema explorado:** senha fraca, FTP em texto puro, sem bloqueio.

- ❌ **Abandone o FTP** em texto puro. Migre para **SFTP** (sobre SSH) ou **FTPS** (TLS). Credenciais nunca devem trafegar em claro.
- 🔑 Imponha **senhas fortes** e **únicas** (nunca `usuario == senha`).
- 🚫 Instale **fail2ban** para banir IPs com muitas falhas:

```ini
# /etc/fail2ban/jail.local
[vsftpd]
enabled  = true
maxretry = 5
bantime  = 1h
findtime = 10m
logpath  = /var/log/vsftpd.log
```

- 🛡️ Restrinja o acesso ao serviço por **firewall** a apenas IPs confiáveis.

---

## 2. Mitigação para o ataque Web (DVWA)

**Problema explorado:** formulário sem limite de tentativas, sem CAPTCHA, sem token.

- 🔁 **Rate-limiting** no servidor web / WAF (ex.: `nginx limit_req`, ModSecurity).
- 🧩 **CAPTCHA** após N tentativas falhas (reCAPTCHA / hCaptcha).
- 🎫 **Tokens anti-CSRF** por sessão (quebram a automação ingênua — é o que o DVWA faz em *medium/high*).
- ⏱️ **Atraso progressivo** (exponential backoff) entre tentativas de login.
- 🔐 **MFA** na aplicação.
- 📵 Mensagens de erro **genéricas** ("usuário ou senha inválidos") para não revelar se o usuário existe.

```nginx
# Exemplo nginx: no máximo 5 req/min por IP na rota de login
limit_req_zone $binary_remote_addr zone=login:10m rate=5r/m;
location /dvwa/login.php {
    limit_req zone=login burst=3 nodelay;
}
```

---

## 3. Mitigação para o ataque SMB (password spraying)

**Problema explorado:** usuários enumeráveis + senhas triviais + sem lockout.

- 🙈 **Desabilitar enumeração anônima** no Samba:

```ini
# /etc/samba/smb.conf
[global]
   restrict anonymous = 2
   server signing = mandatory
```

- 🔒 **Lockout de conta:** bloquear após 5 falhas (no AD: *Account Lockout Policy*).
- 🧠 **Detecção de spraying:** alerta quando **a mesma senha** falha em **muitas contas diferentes** num curto intervalo — assinatura clássica do spraying (que o lockout por conta sozinho não pega).
- 🔑 **Política de senha robusta** + banir senhas sazonais óbvias (`Primavera2024!`).
- 🚪 **Segmentar a rede** e bloquear SMB (139/445) na borda — nunca exposto à internet.

---

## Checklist rápido de hardening

- [ ] Senhas com 12+ caracteres, complexas e verificadas contra listas de vazamentos
- [ ] MFA habilitado em todos os serviços de autenticação
- [ ] Lockout de conta após tentativas falhas
- [ ] Rate-limiting / CAPTCHA em formulários web
- [ ] fail2ban monitorando os logs de autenticação
- [ ] Serviços legados em texto puro (FTP/Telnet) desativados
- [ ] Enumeração anônima e banners de versão desligados
- [ ] Firewall restringindo acesso aos serviços
- [ ] Logs centralizados + alertas de picos de falha de login
