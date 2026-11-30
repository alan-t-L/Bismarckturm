# Remove-Personal-Paths-3D-Guide.ps1
# Replaces the local project path with a generic placeholder in the 3D user guide.

$ErrorActionPreference = 'Stop'

$p = Join-Path $PSScriptRoot 'Bismarckturm_3D_Model_Generator_Scripts_User_Guide.md'
$s = Get-Content -LiteralPath $p -Raw

$old = 'C:\Users\atlau\Desktop\SolidCraft Projects\'
$new = 'C:\path\to\'

$count = ([regex]::Matches($s, [regex]::Escape($old))).Count
if ($count -eq 0) {
    Write-Host 'No personal paths found - nothing to change.' -ForegroundColor Yellow
    return
}

$s = $s.Replace($old, $new)
Set-Content -LiteralPath $p -Value $s -Encoding UTF8
Write-Host ("Replaced {0} occurrence(s) of the personal path with '{1}'." -f $count, $new) -ForegroundColor Green
