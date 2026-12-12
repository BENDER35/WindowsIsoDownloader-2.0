# WindowsIsoDownloader-2.0

[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

> Documentación disponible en español, inglés y bable/asturianu.

## Descripción

Conxuntu de scripts ya ferramientes rellacionaes con WindowsIsoDownloader-2.0.


## Requisitos

- Git y un terminal con Bash (Linux, macOS o WSL).
- Python 3 o PowerShell según el script.
- Permisos de ejecución: `chmod +x *.sh`.

## Instalación

```bash
git clone https://github.com/BENDER35/WindowsIsoDownloader-2.0.git
cd WindowsIsoDownloader-2.0
chmod +x *.sh scripts/*.sh 2>/dev/null || true
```

## Uso

```bash
# Consulta la ayuda del script principal
chmod +x script.sh
./script.sh --help
```

Consulta siempre `--help` para ver las opciones reales.

## Espejo automático

Sincronización bidireccional GitHub ↔ GitLab mediante GitHub Actions y GitLab CI. Los tokens se guardan como secretos (`GITLAB_TOKEN` en GitHub, `GH_TOKEN` en GitLab).

- GitHub: `BENDER35/WindowsIsoDownloader-2.0`
- GitLab: `BENDER_5000/WindowsIsoDownloader-2.0`

Para forzar una sincronización manual, ejecuta `scripts/mirror-to-gitlab.sh` o `scripts/mirror-to-github.sh`.

## Licencia

Consulta el archivo `LICENSE` del repositorio.

## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`WindowsIsoDownloader.csproj`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/windowsisodownloader-2-0.cmd` / `windows/windowsisodownloader-2-0.ps1`, o el proyecto .NET: `WindowsIsoDownloader.csproj`, `tests/WindowsIsoDownloader.Tests/WindowsIsoDownloader.Tests.csproj` | `powershell -ExecutionPolicy Bypass -File windows\windowsisodownloader-2-0.ps1 --list` · `windows\windowsisodownloader-2-0.cmd` |
| Android (APK) | `android/windowsisodownloader-2-0.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/windowsisodownloader-2-0.sh` | `bash termux/windowsisodownloader-2-0.sh --install` · `bash termux/windowsisodownloader-2-0.sh --list` · `bash termux/windowsisodownloader-2-0.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/WindowsIsoDownloader-2.0 · GitLab: https://gitlab.com/BENDER_5000/WindowsIsoDownloader-2.0
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
