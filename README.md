# SolverOS

Sistema operacional focado em SysAdmin avançado e integração entre Windows e Linux.

> **Estado atual:** base mínima **live + instalável**, derivada do Void Linux
> 20250202 (XFCE). As fases de Rust, agente de gestão, câmeras e integração
> Windows/Linux ainda não foram implementadas.

## Visão

Partir de uma base leve e confiável (Void Linux, `runit`, `xbps`) e construir uma
distribuição enxuta para administração de sistemas, com identidade própria e,
posteriormente, ferramentas em Rust para instalador, CLI e agente de gestão.

A base inicial foi mantida deliberadamente simples: **funcional, mas básica**.

## Artefato final

O ISO gerado fica em `build/out/SolverOS-20250202-live-x86_64.iso` e **não é
versionado** (o diretório `build/` está no `.gitignore`).

- SHA256: `c58213d673aa09ddba2c8b87c22279afeecf1f343b463e90b6c49a7e56aac75f`
- Tamanho: ~1,38 GB — nenhum pacote foi removido nesta primeira base
- Volume: `SOLVEROS_LIVE`
- Boot: BIOS (isolinux) e UEFI (`boot/grub/efiboot.img`) preservados e validados

## Uso

1. Gravar a ISO em USB (Rufus, `dd`, etc.) ou montar em VM.
2. No boot, escolher a entrada `SolverOS ...`. Há entradas normais, em RAM e com gráficos desativados.
3. Área de trabalho: XFCE com wallpaper do SolverOS e animações desligadas.
4. Para instalar no disco, abrir um terminal e executar:

   ```sh
   solver-installer
   ```

   O comando original `void-installer` continua disponível.

Usuários do live (herdados do Void): `root:voidlinux` e `anon:voidlinux`, com `sudo` sem senha.

## O que mudou em relação ao Void

- Identidade: `/etc/os-release`, `/etc/hostname`, `/etc/issue`, menus GRUB/isolinux, volume ID e splash de boot.
- Visual: wallpaper próprio em `/usr/share/backgrounds/xfce/solver-wallpaper.png` (34,8 KB), fixado via `xfce4-desktop.xml`; composição e animações do `xfwm4` desativadas.
- Autostart: `orca-autostart.desktop` e `xfce4-screensaver.desktop` marcados como `Hidden=true`.
- Instalação: alias `solver-installer` apontando para `void-installer`.
- Preservados: kernel, runit, xbps, pacotes e o instalador original.

## Roadmap

1. **Base mínima live + instalável** — concluída.
2. Ferramentas em Rust: instalador TUI e CLI de administração local.
3. Agente de gestão multiplataforma (Linux e Windows) para usuários, grupos e segurança.
4. Módulo opcional de câmeras ONVIF/RTSP.
5. Integração entre Windows 10/11, Windows Server 2022 e Linux via agente/console.

> A menção a Zabbix no documento inicial era apenas uma analogia de arquitetura,
> não há integração real com Zabbix planejada nesta fase.

## Estrutura do repositório

| Caminho | Descrição |
| --- | --- |
| `README.md` | Este documento |
| `teste_inicial.md` | Ideia original do projeto |
| `solver_icon.png`, `backgrounds/` | Arte visual |
| `REMOVER_SOLVEROS.cmd` | Remoção completa do projeto gerado |
| `rea/` | Ferramenta externa de engenharia reversa (ignorada) |
| `build/` | ISOs, extrações e scripts de build locais (ignorado) |

## Build (ambiente local)

A ISO original `void-live-x86_64-20250202-xfce.iso` estava corrompida
(SHA256 `263165d9…` ≠ `40ff378e…` do oficial). Ela não foi alterada; o build
usa uma cópia íntegra baixada de `repo-default.voidlinux.org` em `build/`.

Ambiente usado: WSL `docker-desktop` com `apk`:

```sh
apk add --no-cache xorriso squashfs-tools imagemagick aria2 squashfs-tools-ng
sh build/scripts/build.sh
sh build/scripts/verificar.sh
```

Os scripts ficam em `build/scripts/` e são locais (não versionados). O script
é idempotente por etapa: pula extração/squashfs se já existirem.

## Validação feita

- SHA256 da ISO de origem confere com o publicado pelo Void.
- `xorriso -report_el_torito`: imagens BIOS e UEFI presentes, `isohybrid` ativo.
- Configurações de boot extraídas da ISO final contêm `SolverOS` e `root=live:CDLABEL=SOLVEROS_LIVE`.
- Rootfs verificado: `os-release`, `solver-installer`, wallpaper e config do `xfwm4`.
- Não houve teste de boot em VM: o ambiente não dispõe de QEMU/KVM.

## Remoção

`REMOVER_SOLVEROS.cmd` (na raiz) pede confirmação `EXCLUIR` e apaga os artefatos
gerados (`build\`, este README e o próprio script), desmonta os pontos de montagem
WSL e remove os pacotes instalados para o build. Opcionalmente também remove
`solver_icon.png`, `backgrounds/` e a ISO original do Void. `rea\` e
`teste_inicial.md` são preservados.
