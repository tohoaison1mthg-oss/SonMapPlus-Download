@echo off
rem Sua loi SonMap+ V10.45 khong khoi dong: "bad screen distance 1.6111..." (ttkbootstrap doi dinh dang so).
rem Chay tren may bi loi: bam dup tep nay. Khong can quyen Administrator. Chay lai nhieu lan khong sao.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=[IO.File]::ReadAllText('%~f0');$m='#PS'+'-BEGIN';iex $s.Substring($s.IndexOf($m)+$m.Length)"
echo.
pause
exit /b
#PS-BEGIN
$ErrorActionPreference='Stop'
$marker='SONMAP-HOTFIX-LOCALE'
$app=Join-Path $env:LOCALAPPDATA 'SonMapPlus\App'
$launch=Join-Path $app 'launch.py'
$saved=Join-Path $app 'launch.py.truoc-sua-loi'
try {
 if(-not (Test-Path -LiteralPath $launch)){throw "Khong tim thay $launch. May nay chua cai SonMap+?"}
 $version=if(Test-Path -LiteralPath (Join-Path $app 'VERSION')){(Get-Content -LiteralPath (Join-Path $app 'VERSION') -Raw).Trim()}else{'?'}
 Write-Host "SonMap+ V$version tai $app"
 $old=[IO.File]::ReadAllText($launch)
 if($old.Contains($marker)){Write-Host 'Da sua tu truoc, khong can lam gi them. Mo lai SonMap+.';return}
 if(-not $old.Contains('import app')){throw 'launch.py khong dung mau mong doi; khong sua. Gui tep launch.py cho nguoi ho tro.'}
 $new=@'
"""Launch with a persistent error log instead of failing invisibly."""
import sys
import traceback
from pathlib import Path

root = Path(__file__).resolve().parent
try:
    # Import (not run_path): in a release, app is a compiled .pyd with no app.py beside it.
    sys.path.insert(0, str(root))
    # SONMAP-HOTFIX-LOCALE: importing ttkbootstrap 1.10.1 sets the Windows regional number
    # format (decimal comma in Vietnamese) and Tk then rejects fractional sizes
    # ('bad screen distance "1.6111"'). Import it once here and restore the locale.
    import locale
    _saved_locale = locale.setlocale(locale.LC_ALL)
    try:
        import ttkbootstrap  # noqa: F401
    except Exception:
        pass  # not installed or broken: SonMap+ keeps the classic look
    finally:
        locale.setlocale(locale.LC_ALL, _saved_locale)
    import app
    app.main()
except Exception:
    error = traceback.format_exc()
    (root / 'data').mkdir(exist_ok=True)
    (root / 'data/startup-error.log').write_text(error, encoding='utf-8')
    print(error)
    raise SystemExit(1)
'@
 # Keep the original once (program file, not user data) so the change can be undone by hand.
 if(-not (Test-Path -LiteralPath $saved)){Copy-Item -LiteralPath $launch -Destination $saved}
 $temp=$launch+'.tmp'
 [IO.File]::WriteAllText($temp,($new -replace "`r`n","`n"),(New-Object Text.UTF8Encoding $false))
 # Syntax check with the SonMap+ Python before replacing the file.
 $python=@((Join-Path $app 'runtime\python.exe'),(Join-Path $app '.venv-topology\Scripts\python.exe'),(Join-Path $env:LOCALAPPDATA 'SonMapPlus\Python312\python.exe'))|Where-Object{Test-Path -LiteralPath $_}|Select-Object -First 1
 if($python){
  & $python -c "import sys,ast;ast.parse(open(sys.argv[1],encoding='utf-8').read())" $temp
  if($LASTEXITCODE -ne 0){Remove-Item -LiteralPath $temp -Force;throw 'Kiem tra cu phap that bai; launch.py giu nguyen.'}
 } else {Write-Host 'Khong tim thay Python cua SonMap+ de kiem tra cu phap (van sua).'}
 Move-Item -LiteralPath $temp -Destination $launch -Force
 $stale=Join-Path $app 'data\startup-error.log'
 if(Test-Path -LiteralPath $stale){Remove-Item -LiteralPath $stale -Force}
 Write-Host 'DA SUA XONG. Mo lai SonMap+ bang loi tat tren Desktop.'
 Write-Host "Ban goc: $saved (doi ten lai thanh launch.py neu muon tra ve nhu cu)."
} catch {
 Write-Host ('LOI: '+$_.Exception.Message) -ForegroundColor Red
}
