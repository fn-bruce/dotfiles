# Link this folder into %LOCALAPPDATA%\nvim, where Neovim looks for its config on Windows.
#
# Uses a symlink when allowed (Developer Mode or elevated), otherwise a
# junction, which needs no special permission and is just as live.
#
# Usage: pwsh -File nvim\link-windows.ps1

$ErrorActionPreference = "Stop"
$src = $PSScriptRoot
$dst = Join-Path $env:LOCALAPPDATA "nvim"

if (Test-Path $dst) {
  $item = Get-Item $dst -Force
  if ($item.LinkType -in @("SymbolicLink", "Junction")) {
    # Remove the link itself, never the files it points at.
    $item.Delete()
  }
  else {
    $backup = "$dst.bak-$(Get-Date -Format yyyyMMddHHmmss)"
    Move-Item $dst $backup
    Write-Host "backed up $dst -> $backup"
  }
}

try {
  New-Item -ItemType SymbolicLink -Path $dst -Target $src -ErrorAction Stop | Out-Null
  Write-Host "linked $dst -> $src"
}
catch {
  New-Item -ItemType Junction -Path $dst -Target $src | Out-Null
  Write-Host "junction $dst -> $src"
}
