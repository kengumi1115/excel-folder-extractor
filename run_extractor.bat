@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM =========================================
REM Excel連動フォルダ抽出ツール（実行用）
REM - このbatと同じフォルダにある .xlsx を1つ自動検出
REM - このbatと同じフォルダ配下を再帰探索して 10桁ID_ フォルダを抽出
REM - 取り出し フォルダへ MOVE（カット＆ペースト）
REM =========================================

pushd "%~dp0" || exit /b 1
set "BASE=%CD%"
set "DST=%BASE%\取り出し"

REM --- Excel自動検出（直下の .xlsx が1つだけ） ---
set "EXCEL="
set /a CNT=0
for %%F in ("%BASE%\*.xlsx") do (
  set /a CNT+=1
  set "EXCEL=%%F"
)

if %CNT%==0 (
  echo [ERROR] このフォルダに .xlsx が見つかりません: "%BASE%"
  popd
  pause
  exit /b 1
)

if not %CNT%==1 (
  echo [ERROR] .xlsx が複数あります（事故防止のため停止）: %CNT% 個
  echo         1個だけ残して実行してください。
  popd
  pause
  exit /b 1
)

echo 実行フォルダ: "%BASE%"
echo 使用Excel    : "%EXCEL%"
echo 出力先(DST)  : "%DST%"
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%BASE%\extractor.ps1" ^
  -ExcelPath "%EXCEL%" -AutoBase "%BASE%" -DestRoot "%DST%" -Mode Move

echo.
echo 完了。出力先: "%DST%"
popd
pause
endlocal
