
@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul 2>&1

title MYSTERIOUS XITERS - BITCOIN MINING
color 0C
mode con: cols=100 lines=36 >nul 2>&1

rem ============================================================
rem MYSTERIOUS BITCOIN MINER - CONFIGURATION
rem ============================================================

set "ROOT=%~dp0"
set "ENGINE=%ROOT%engine\mysterious miner.exe"
set "CREDENTIALS=%ROOT%credentials.json"
set "CONFIG_DIR=%ROOT%config"
set "POOL_DIR=%CONFIG_DIR%\pools"
set "LOG_DIR=%ROOT%logs"

set "THREADS=1"
set "RETRIES=3"
set "RETRY_PAUSE=10"
set "REFRESH=10"
set "POOL_COUNT=5"

set "WALLET="
set "MINER_NAME=mysterious miner.exe"

rem ============================================================
rem STARTUP
rem ============================================================

call :BANNER

echo   INITIALIZING MINING SESSION
echo.

rem Check miner executable
if not exist "%ENGINE%" (
    echo   [FAIL] Mining engine not found.
    echo.
    echo   Expected: engine\mysterious miner.exe
    goto FATAL
)

for %%F in ("%ENGINE%") do (
    if %%~zF LEQ 0 (
        echo   [FAIL] Mining engine is empty.
        goto FATAL
    )
)

echo   [ OK ] Mining engine detected.

rem Create directories
if not exist "%CONFIG_DIR%\" md "%CONFIG_DIR%" >nul 2>&1
if not exist "%POOL_DIR%\" md "%POOL_DIR%" >nul 2>&1
if not exist "%LOG_DIR%\" md "%LOG_DIR%" >nul 2>&1

if not exist "%POOL_DIR%\" (
    echo   [FAIL] Cannot create config\pools.
    goto FATAL
)

if not exist "%LOG_DIR%\" (
    echo   [FAIL] Cannot create logs directory.
    goto FATAL
)

echo   [ OK ] Project directories ready.

rem ============================================================
rem LOAD OR REQUEST BTC WALLET
rem ============================================================

call :LOAD_WALLET

if not defined WALLET (
    echo.
    echo   [FAIL] A valid BTC receiving address is required.
    goto FATAL
)

echo   [ OK ] BTC wallet loaded.

rem ============================================================
rem GENERATE FIVE POOL CONFIGURATIONS
rem ============================================================

call :CREATE_CONFIGS

if not "!CONFIG_RESULT!"=="OK" (
    echo.
    echo   [FAIL] Could not create all pool configurations.
    goto FATAL
)

echo   [ OK ] Five pool configurations generated.

rem ============================================================
rem CREATE FRESH LOG FILES
rem ============================================================

for %%F in (
    publicsolo.log
    ckpool.log
    braiins.log
    atlas.log
    sololuck.log
) do (
    type nul > "%LOG_DIR%\%%F"
)

echo   [ OK ] Pool logs initialized.

rem ============================================================
rem START FIVE MINERS
rem ============================================================

echo.
echo   STARTING FIVE POOL CONNECTIONS...
echo.

call :START_POOL "public-pool.json" "publicsolo.log"
call :START_POOL "ckpool.json" "ckpool.log"
call :START_POOL "braiins.json" "braiins.log"
call :START_POOL "atlaspool.json" "atlas.log"
call :START_POOL "sololuck.json" "sololuck.log"

timeout /t 5 /nobreak >nul

rem ============================================================
rem DASHBOARD
rem ============================================================

:DASHBOARD

cls
color 0C

echo.
echo  ==================================================================================================
echo.
echo                                  M Y S T E R I O U S   X I T E R S
echo                                    BITCOIN MINING CONTROL
echo.
echo  ==================================================================================================
echo.

call :MASK_WALLET

echo   WALLET       : !MASKED_WALLET!
echo   ALGORITHM    : SHA256d
echo   CPU THREADS  : !THREADS! PER POOL
echo   POOL COUNT   : !POOL_COUNT!
echo   AUTO REFRESH : !REFRESH! SECONDS
echo.
echo  --------------------------------------------------------------------------------------------------
set "HNAME=POOL                         "
set "HACC=   ACCEPTED   "
set "HREJ=   REJECTED   "
echo   !HNAME:~0,25!!HACC:~0,14!!HREJ:~0,14!   CONNECTION
echo  --------------------------------------------------------------------------------------------------

call :POOL "PUBLIC POOL" "publicsolo.log"
call :POOL "CKPOOL" "ckpool.log"
call :POOL "BRAIINS" "braiins.log"
call :POOL "ATLASPOOL" "atlas.log"
call :POOL "SOLOLUCK" "sololuck.log"

echo  --------------------------------------------------------------------------------------------------
echo.
echo   [R] REFRESH NOW                                  [Q] STOP ALL MINERS
echo.

choice /C RQ /N /T %REFRESH% /D R >nul

if errorlevel 2 goto STOP
goto DASHBOARD


rem ============================================================
rem LOAD WALLET
rem ============================================================

:LOAD_WALLET

set "WALLET="

if exist "%CREDENTIALS%" (
    for /f "tokens=2 delims=:," %%A in ('findstr /i "wallet" "%CREDENTIALS%"') do (
        set "WALLET=%%~A"
    )
)

if defined WALLET (
    for /f "tokens=* delims= " %%A in ("!WALLET!") do set "WALLET=%%~A"
)

if defined WALLET goto VALIDATE_WALLET

:ASK_WALLET

echo.
echo  ==================================================================================================
echo                                  BTC WALLET SETUP
echo  ==================================================================================================
echo.
echo   Enter your public Bitcoin receiving address.
echo   This is not your private key or recovery phrase.
echo.

set /p "WALLET=   BTC ADDRESS: "

if not defined WALLET (
    echo.
    echo   Address cannot be empty.
    goto ASK_WALLET
)

:VALIDATE_WALLET

set "WALLET_OK="

if /i "!WALLET:~0,3!"=="bc1" set "WALLET_OK=1"
if "!WALLET:~0,1!"=="1" set "WALLET_OK=1"
if "!WALLET:~0,1!"=="3" set "WALLET_OK=1"

if not defined WALLET_OK (
    echo.
    echo   Invalid Bitcoin address format.
    set "WALLET="
    goto ASK_WALLET
)

rem Save the public receiving address locally.
(
    echo {
    echo   "wallet": "!WALLET!"
    echo }
) > "%CREDENTIALS%"

if not exist "%CREDENTIALS%" exit /b 1

exit /b 0


rem ============================================================
rem MASK WALLET FOR DASHBOARD
rem ============================================================

:MASK_WALLET

set "MASKED_WALLET=!WALLET:~0,8!********"

exit /b 0


rem ============================================================
rem CREATE ALL FIVE JSON FILES
rem ============================================================

:CREATE_CONFIGS

set "CONFIG_RESULT=OK"

if not exist "%POOL_DIR%\" md "%POOL_DIR%" >nul 2>&1

call :WRITE_CONFIG "public-pool.json" "stratum+tcp://public-pool.io:3333" "PUBLIC"
call :WRITE_CONFIG "ckpool.json" "stratum+tcp://stratum.ckpool.org:3333" "CKPOOL"
call :WRITE_CONFIG "braiins.json" "stratum+tcp://solo.stratum.braiins.com:3333" "BRAIINS"
call :WRITE_CONFIG "atlaspool.json" "stratum+tcp://solo.atlaspool.io:3333" "ATLAS"
call :WRITE_CONFIG "sololuck.json" "stratum+tcp://stratum.sololuck.io:3335" "SOLOLUCK"

exit /b 0


:WRITE_CONFIG

(
    echo {
    echo   "algo": "sha256d",
    echo   "url": "%~2",
    echo   "userpass": "%WALLET%.%~3:x",
    echo   "threads": %THREADS%,
    echo   "retries": %RETRIES%,
    echo   "retry-pause": %RETRY_PAUSE%,
    echo   "hash-meter": true
    echo }
) > "%POOL_DIR%\%~1"

if not exist "%POOL_DIR%\%~1" set "CONFIG_RESULT=FAIL"

for %%F in ("%POOL_DIR%\%~1") do (
    if %%~zF LEQ 0 set "CONFIG_RESULT=FAIL"
)

exit /b 0


rem ============================================================
rem START A POOL MINER
rem ============================================================

:START_POOL

if not exist "%POOL_DIR%\%~1" (
    echo   [FAIL] %~1 missing.
    exit /b 1
)

if not exist "%LOG_DIR%\%~2" type nul > "%LOG_DIR%\%~2"

echo   Starting %~1...

start "" /B "%ENGINE%" -c "%POOL_DIR%\%~1" -a sha256d >> "%LOG_DIR%\%~2" 2>&1

exit /b 0


rem ============================================================
rem POOL STATUS AND FIXED-WIDTH TABLE ROW
rem ============================================================

:POOL

set "NAME=%~1"
set "LOG=%LOG_DIR%\%~2"
set "ACCEPT=-"
set "REJECT=-"
set "STATUS=STARTING"

if not exist "!LOG!" goto PRINT_POOL

for /f %%A in ('findstr /i /c:"accepted" "!LOG!" 2^>nul ^| find /c /v ""') do (
    set "ACCEPT=%%A"
)

for /f %%A in ('findstr /i /c:"rejected" "!LOG!" 2^>nul ^| find /c /v ""') do (
    set "REJECT=%%A"
)

if "!ACCEPT!"=="0" set "ACCEPT=-"
if "!REJECT!"=="0" set "REJECT=-"

findstr /i /c:"stratum connection established" /c:"connection established" "!LOG!" >nul 2>&1

if not errorlevel 1 set "STATUS=CONNECTED"

findstr /i /c:"connection refused" /c:"connection failed" /c:"authorization failed" /c:"connection reset" "!LOG!" >nul 2>&1

if not errorlevel 1 set "STATUS=CHECK LOG"

:PRINT_POOL

set "PADNAME=!NAME!                         "
set "PADNAME=!PADNAME:~0,25!"

set "PADACCEPT=              !ACCEPT!"
set "PADACCEPT=!PADACCEPT:~-14!"

set "PADREJECT=              !REJECT!"
set "PADREJECT=!PADREJECT:~-14!"

echo   !PADNAME!!PADACCEPT!!PADREJECT!   !STATUS!

exit /b 0


rem ============================================================
rem STOP ALL MINERS AND CLEAN GENERATED POOL CONFIGS
rem ============================================================

:STOP

cls
color 0C

echo.
echo  ==================================================================================================
echo.
echo                                  M Y S T E R I O U S   X I T E R S
echo.
echo                                      STOPPING MINING
echo.
echo  ==================================================================================================
echo.

echo   Stopping miner processes...

taskkill /F /IM "%MINER_NAME%" >nul 2>&1

rem Also stop the engine by its actual image name.
for %%F in ("%ENGINE%") do (
    taskkill /F /IM "%%~nxF" >nul 2>&1
)

echo   [ OK ] Miner stop command sent.

echo.
echo   Removing generated pool configuration files...

if exist "%POOL_DIR%\" rd /s /q "%POOL_DIR%" >nul 2>&1

if not exist "%POOL_DIR%\" (
    echo   [ OK ] Generated pool configurations removed.
) else (
    echo   [WARN] Some pool configuration files could not be removed.
)

echo.
echo   Logs and credentials.json have been preserved.
echo.
echo   MINING SESSION STOPPED.
echo.

pause
exit /b 0


rem ============================================================
rem ERROR HANDLER
rem ============================================================

:FATAL

echo.
echo  ==================================================================================================
echo                                  MINING STARTUP FAILED
echo  ==================================================================================================
echo.
echo   Check the error above and correct the problem.
echo.
pause
exit /b 1


rem ============================================================
rem BANNER
rem ============================================================

:BANNER

cls
color 0C

echo.
echo  ==================================================================================================
echo.
echo                                  M Y S T E R I O U S   X I T E R S
echo.
echo                                    BITCOIN MINING SYSTEM
echo.
echo  ==================================================================================================
echo.

exit /b 0
