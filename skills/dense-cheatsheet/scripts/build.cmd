@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "BIN=%DENSE_TYPST%"
if not defined BIN for %%I in (typst.exe) do set "BIN=%%~$PATH:I"
if not defined BIN (
  echo Typst missing. Follow references/setup.md or set DENSE_TYPST to the full executable path.
  exit /b 1
)
if "%~1"=="" (
  echo Pass the folder containing main.typ and sheet.typ.
  exit /b 1
)
pushd "%~1" || exit /b 1
if not exist "output\" mkdir output
"%BIN%" eval "query(metadata).map(x=>x.value)" --in main.typ --input "cjk=%DENSE_CJK%" > "output\metrics.json" || goto failed
type "output\metrics.json"
"%BIN%" compile main.typ "output\page-{p}.png" --ppi 180 --input "cjk=%DENSE_CJK%" || goto failed
"%BIN%" compile main.typ "output\sheet.pdf" --input "cjk=%DENSE_CJK%" || goto failed
echo Built "%CD%\output\sheet.pdf"
popd
exit /b 0
:failed
popd
exit /b 1
