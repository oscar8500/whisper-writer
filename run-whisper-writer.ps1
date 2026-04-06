# --- Configuración ---
$ProjectRoot = "C:\developer_work\Personal\whisper-writer"
$VenvPath = "$ProjectRoot\.venv"
$ActivateScript = "$VenvPath\Scripts\Activate.ps1"

# --- Ir al proyecto ---
Set-Location $ProjectRoot

# --- Activar virtualenv ---
if (-Not (Test-Path $ActivateScript)) {
    Write-Error "No se encontró el virtualenv en $VenvPath"
    exit 1
}

. $ActivateScript

# --- Ejecutar whisper-writer ---
python -m run.py