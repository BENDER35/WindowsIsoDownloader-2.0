# WindowsIsoDownloader-2.0

[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

> Documentación en castellán, inglés y bable/asturianu.

## Descripción

Conxuntu de scripts ya ferramientes rellacionaes con WindowsIsoDownloader-2.0.


## Requisitos

- Git y un terminal con Bash (Linux, macOS o WSL).
- Python 3 o PowerShell, según el script.
- Permisos d’execución: `chmod +x *.sh`.

## Instalación

```bash
git clone https://github.com/BENDER35/WindowsIsoDownloader-2.0.git
cd WindowsIsoDownloader-2.0
chmod +x *.sh scripts/*.sh 2>/dev/null || true
```

## Usu

```bash
# Consulta la ayuda del script principal
chmod +x script.sh
./script.sh --help
```

Usa siempres `--help` pa ver les opciones reales.

## Espeyu automáticu

Sincronización bidireccional GitHub ↔ GitLab con GitHub Actions y GitLab CI. Los tokens guárden(se) como secretos (`GITLAB_TOKEN` en GitHub, `GH_TOKEN` en GitLab).

- GitHub: `BENDER35/WindowsIsoDownloader-2.0`
- GitLab: `BENDER_5000/WindowsIsoDownloader-2.0`

Pa forzar una sincronización manual, executa `scripts/mirror-to-gitlab.sh` o `scripts/mirror-to-github.sh`.

## Llicencia

Mira el ficheru `LICENSE` del repositoriu.
