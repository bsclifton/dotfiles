@echo off
rem Sets system-wide (machine) environment variables. Run once on a new machine
rem from an *admin* command prompt. Safe to run again.
rem
rem setx only affects NEW processes: close and reopen Windows Terminal after.
rem
rem When you add something to this file, bump DOTFILES_ENV_VERSION below AND
rem DOTFILES_ENV_EXPECTED in ~/.bashrc, so shells warn until it's re-run.

net session >nul 2>&1 || (echo ERROR: run this from an admin command prompt & exit /b 1)

rem Add cargo to the system PATH, only if it isn't already there. Uses
rem PowerShell because `setx PATH "%PATH%;..."` truncates PATH at 1024
rem characters and copies the user PATH into the system PATH.
powershell -NoProfile -Command "$p = [Environment]::GetEnvironmentVariable('Path', 'Machine'); $a = $env:USERPROFILE + '\.cargo\bin'; if (($p -split ';') -notcontains $a) { [Environment]::SetEnvironmentVariable('Path', $p.TrimEnd(';') + ';' + $a, 'Machine'); echo ('Added to PATH: ' + $a) } else { echo ('Already in PATH: ' + $a) }" || exit /b 1

rem cmd.exe prompt: report the current directory to Windows Terminal (OSC 9;9)
rem so it's restored when Terminal relaunches. Displays as the normal prompt.
setx /M PROMPT "$e]9;9;$P$e\$P$G" || exit /b 1

rem Marker checked by ~/.bashrc (Git Bash, Cygwin) to tell whether this file
rem has been run on this machine. Keep this LAST: the steps above exit on
rem failure, so the marker is only set if everything succeeded.
setx /M DOTFILES_ENV_VERSION 1

echo.
echo Done. Close and reopen Windows Terminal for the changes to take effect.
