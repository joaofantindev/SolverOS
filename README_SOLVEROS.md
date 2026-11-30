# SolverOS — base mínima (live + instalável)

Derivação da ISO oficial `void-live-x86_64-20250202-xfce.iso`, remasterizada para
entregar uma base **funcional e básica**: live com menu de instalação preservado.

## Artefato final

- ISO: `build/out/SolverOS-20250202-live-x86_64.iso`
- SHA256: `c58213d673aa09ddba2c8b87c22279afeecf1f343b463e90b6c49a7e56aac75f`
- Tamanho: ~1,38 GB (o mesmo da origem; nesta primeira base **nenhum pacote foi removido**)
- Volume: `SOLVEROS_LIVE`
- Boot: BIOS (isolinux) e UEFI (`boot/grub/efiboot.img`) preservados e validados

## Uso

1. Gravar a ISO em USB (Rufus, `dd`, etc.) ou montar em VM.
2. No boot, escolher a entrada `SolverOS ...`. Há entradas normais, RAM e gráficos desativados.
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
- Preservado: kernel, runit, xbps, pacotes e o instalador original.

Fora do escopo desta base: ferramentas em Rust, agente de gestão, câmeras ONVIF/RTSP e integração com Zabbix.

## Build

A ISO original em `void-live-x86_64-20250202-xfce.iso` estava **corrompida** (SHA256
`263165d9…` ≠ `40ff378e…` do oficial). Ela não foi modificada; o build usa uma cópia
íntegra baixada de `repo-default.voidlinux.org` em `build/`.

Ambiente usado: WSL `docker-desktop` com `apk`:

```sh
apk add --no-cache xorriso squashfs-tools imagemagick aria2 squashfs-tools-ng
sh /mnt/host/c/Users/joaof/Desktop/SO/build/scripts/build.sh
sh /mnt/host/c/Users/joaof/Desktop/SO/build/scripts/verificar.sh
```

O script é idempotente por etapa: pula extração/squashfs se já existirem.

## Validação feita

- SHA256 da ISO de origem confere com o publicado pelo Void.
- `xorriso -report_el_torito`: imagens BIOS e UEFI presentes, `isohybrid` ativo.
- Configurações de boot extraídas da ISO final contêm `SolverOS` e `root=live:CDLABEL=SOLVEROS_LIVE`.
- Rootfs verificado: `os-release`, `solver-installer`, wallpaper e config do `xfwm4`.

Não houve teste de boot em VM: o ambiente não dispõe de QEMU/KVM.

## Remoção

`REMOVER_SOLVEROS.cmd` (na raiz) pede confirmação `EXCLUIR` e apaga os artefatos
gerados (`build\`, este README e o próprio script), desmonta os pontos de montagem
WSL e remove os pacotes instalados para o build. Opcionalmente também remove
`solver_icon.png` e a ISO original do Void. `rea\` e `teste_inicial.md` são preservados.
