# Windows — WindowsIsoDownloader-2.0

Versión Windows de este repo.

- Proyecto .NET (Windows): `WindowsIsoDownloader.csproj`, `tests/WindowsIsoDownloader.Tests/WindowsIsoDownloader.Tests.csproj`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\windowsisodownloader-2-0.ps1 --list
 windows\windowsisodownloader-2-0.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
