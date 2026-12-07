$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    & pdflatex -interaction=nonstopmode -halt-on-error -disable-installer main.tex
    if ($LASTEXITCODE -ne 0) { throw 'First LaTeX pass failed.' }
    & biber main
    if ($LASTEXITCODE -ne 0) { throw 'Bibliography build failed.' }
    1..2 | ForEach-Object {
        & pdflatex -interaction=nonstopmode -halt-on-error -disable-installer main.tex
        if ($LASTEXITCODE -ne 0) { throw 'LaTeX pass failed.' }
    }
} finally {
    Pop-Location
}
