<div align="center">
  <img src="solver_icon.png" alt="SolverOS" width="200" />
</div>

<p align="center">
  <img alt="cybersec" src="https://img.shields.io/badge/cybersec-00D4FF?style=flat-square" />
  <img alt="anonimato" src="https://img.shields.io/badge/anonimato-8A2BE2?style=flat-square" />
  <img alt="ofensive" src="https://img.shields.io/badge/ofensive-FF4B4B?style=flat-square" />
</p>

# SolverOS

Sistema operacional focado em SysAdmin avançado e integração entre Windows e Linux.

> **Estado atual:** base **live + instalável** personalizada, com identidade SolverOS,
> fundos próprios, detalhes verdes, camadas de isolamento de rede e ferramentas de
> análise instaladas.

## Artefato final

O ISO gerado fica em `build/out/SolverOS-20250202-live-x86_64.iso` e **não é versionado**.

- SHA256: `e1aa9482ae41e4eeefb641b505ca4e5f7ad7e85ec4a5c514c49b6777ff692761`
- Tamanho: ~1,7 GB (cresceu com as ferramentas adicionadas)
- Volume: `SOLVEROS_LIVE`
- Boot: BIOS (isolinux) e UEFI (GRUB) preservados e validados

## Uso

1. Gravar a ISO em USB ou montar em VM.
2. No boot, escolher `SolverOS ...`. A imagem `boot_imagem.png` é o fundo do menu e
   também está disponível como papel de parede.
3. Usuários do live: `root:solveros` e `anon:solveros` (`sudo` sem senha).
4. Instalar no disco:

   ```sh
   solver-installer
   ```

   O comando original `void-installer` continua funcionando.

## Identidade e aparência

- Nenhuma ocorrência de "void" em menus de boot, `os-release`, `issue`, hostname ou prompt.
- `grub_void.cfg` renomeado para `solver_os.cfg`; variável interna `voidlive` → `solverlv`.
  O config embarcado nos binários EFI (`BOOTX64.EFI` e `BOOTIA32.EFI`) também foi
  ajustado para o novo nome — sem isso o GRUB caía no prompt `grub>`.
- Fundos: `/usr/share/backgrounds/solver/` é a pasta principal, com `background1.png`,
  `background2.png` e `boot_imagem.png`. Os antigos papéis do XFCE foram substituídos.
- Detalhes verdes: prompt do terminal, GTK CSS, cores do isolinux e valores do `xfwm4`.
- Animações e composição continuam desativadas.

## Isolamento de rede

- Serviço `macrandomize` no runit: randomiza o MAC de todas as interfaces não-loopback no boot.
- IPv6 desativado por sysctl (evita DUID derivado de hardware).
- `dhcpcd` sem hooks de hostname e de rota derivada.
- Serviço `tor` habilitado no boot, com SOCKS5 em `127.0.0.1:9050`.
- `proxychains4` configurado em `/etc/proxychains.conf` com `proxy_dns`.

Comandos no terminal:

```sh
stealth       # troca MAC, renova DHCP, bloqueia DNS direto e configura proxy/SOCKS5
normalizar    # restaura iptables e variáveis de proxy
proxychains4 <comando>   # roteia o tráfego do comando pelo SOCKS5
```

**Limites importantes:** isso não é anonimato completo. O provedor ainda vê o tráfego
até o proxy, o MAC randomization não altera outros identificadores, e as regras de DNS
são *fail-closed*: sem o Tor/proxy rodando, a resolução de nomes falha de propósito.
O comando foi adaptado do exemplo com `systemd-resolve` para o modelo `runit` do Void.

## Ferramentas incluídas

Instaladas dos repositórios do Void:

`macchanger`, `proxychains-ng`, `tor`, `torsocks`, `iptables`, `python3`, `nodejs`,
`go`, `sqlmap`, `nikto`, `ffuf`, `bettercap`, `impacket`.

Não embutidas (licença proprietária, binário Windows ou indisponíveis no repositório):

Burp Suite, Cobalt Strike, Empire, Sliver, BeEF, Mimikatz, Nuclei, Sherlock,
theHarvester, SpiderFoot, Recon-ng, Photon, Responder, BloodHound.

Para parte delas existe o comando `solver-extra-tools`, que mostra como instalá-las
sob demanda (pip/go/git). Elas não foram incluídas na ISO para evitar crescimento e
problemas de licença.

## Estrutura do repositório

| Caminho | Descrição |
| --- | --- |
| `README.md` | Este documento |
| `teste_inicial.md` | Ideia original do projeto |
| `solver_icon.png`, `backgrounds/` | Arte visual |
| `REMOVER_SOLVEROS.cmd` | Remoção completa do projeto gerado |
| `rea/` | Ferramenta externa (ignorada) |
| `build/` | ISOs, extrações e scripts locais (ignorado) |

## Build

A ISO original `void-live-x86_64-20250202-xfce.iso` estava corrompida
(SHA256 `263165d9…` ≠ `40ff378e…` do oficial). Ela não foi alterada; o build usa
uma cópia íntegra em `build/`.

```sh
apk add --no-cache xorriso squashfs-tools imagemagick aria2 squashfs-tools-ng zstd xbps
sh build/scripts/mount_root.sh
sh build/scripts/personalizar.sh
sh build/scripts/rebuild_final.sh
sh build/scripts/verificar2.sh
```

## Validação feita

- SHA256 da ISO de origem confere com o publicado pelo Void.
- El Torito BIOS e UEFI presentes; `isohybrid` ativo.
- Boot sem ocorrências de "void"; `solver_os.cfg` e variável `solverlv` presentes no
  menu e nos binários EFI extraídos da ISO final.
- Splash convertido para 640x480 a partir de `boot_imagem.png`.
- Rootfs verificado: identidade, fundos, alias `stealth`, scripts e proxychains.

Não houve teste de boot em VM: o ambiente não dispõe de QEMU/KVM.

## Remoção

`REMOVER_SOLVEROS.cmd` pede confirmação `EXCLUIR` e apaga os artefatos gerados
(`build\`, este README e o próprio script), desmonta os mounts WSL e remove os
pacotes instalados para o build. Opcionalmente remove `solver_icon.png`,
`backgrounds/` e a ISO original do Void. `rea\` e `teste_inicial.md` são preservados.
