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
