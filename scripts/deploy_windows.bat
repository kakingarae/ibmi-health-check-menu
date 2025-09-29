@echo off
REM ================================================================
REM IBM i Health Menu - Windows Deployment Script
REM ================================================================
REM This script helps prepare the IBM i Health Menu for deployment
REM to an IBM i system from a Windows development environment.
REM ================================================================

echo =============================================
echo IBM i Health Menu - Windows Deployment
echo =============================================

set LIB=%1
if "%LIB%"=="" set LIB=HEALTHLIB

echo Target Library: %LIB%
echo.

REM Check if source directories exist
if not exist "source\QCLSRC" (
    echo ERROR: source\QCLSRC directory not found
    echo Please ensure you are in the project root directory
    pause
    exit /b 1
)

if not exist "source\QDDSSRC" (
    echo ERROR: source\QDDSSRC directory not found
    echo Please ensure you are in the project root directory
    pause
    exit /b 1
)

echo Source directories found successfully.
echo.

REM Create deployment package
echo Creating deployment package...
if not exist "deploy" mkdir deploy
if not exist "deploy\source" mkdir deploy\source
if not exist "deploy\source\QCLSRC" mkdir deploy\source\QCLSRC
if not exist "deploy\source\QDDSSRC" mkdir deploy\source\QDDSSRC
if not exist "deploy\scripts" mkdir deploy\scripts
if not exist "deploy\docs" mkdir deploy\docs

REM Copy source files
echo Copying CL source files...
copy "source\QCLSRC\*.CLP" "deploy\source\QCLSRC\" >nul 2>&1

echo Copying DDS source files...
copy "source\QDDSSRC\*.DSPF" "deploy\source\QDDSSRC\" >nul 2>&1

REM Copy documentation
echo Copying documentation...
copy "README.md" "deploy\docs\" >nul 2>&1
copy "docs\*.*" "deploy\docs\" >nul 2>&1

REM Copy scripts
echo Copying scripts...
copy "scripts\*.*" "deploy\scripts\" >nul 2>&1

REM Create IBM i deployment script
echo Creating IBM i deployment script...
echo # IBM i Health Menu Deployment > deploy\install.sh
echo # =============================== >> deploy\install.sh
echo. >> deploy\install.sh
echo LIB=%LIB% >> deploy\install.sh
echo. >> deploy\install.sh
echo echo "Creating library $LIB..." >> deploy\install.sh
echo system "CRTLIB LIB($LIB) TEXT('System Health Check Programs')" >> deploy\install.sh
echo. >> deploy\install.sh
echo echo "Creating source files..." >> deploy\install.sh
echo system "CRTSRCPF FILE($LIB/QCLSRC) RCDLEN(112)" >> deploy\install.sh
echo system "CRTSRCPF FILE($LIB/QDDSSRC) RCDLEN(112)" >> deploy\install.sh
echo. >> deploy\install.sh
echo echo "Installation completed. Copy source members and compile." >> deploy\install.sh

REM Create member list for easy copying
echo Creating member list...
echo REM Copy these members to IBM i > deploy\member_list.txt
echo REM ================================ >> deploy\member_list.txt
echo. >> deploy\member_list.txt
echo CL Programs (QCLSRC): >> deploy\member_list.txt
for %%f in (source\QCLSRC\*.CLP) do echo   %%~nf >> deploy\member_list.txt
echo. >> deploy\member_list.txt
echo Display Files (QDDSSRC): >> deploy\member_list.txt
for %%f in (source\QDDSSRC\*.DSPF) do echo   %%~nf >> deploy\member_list.txt

REM Create compilation commands
echo Creating compilation commands...
echo REM IBM i Compilation Commands > deploy\compile_commands.txt
echo REM ========================== >> deploy\compile_commands.txt
echo. >> deploy\compile_commands.txt
echo REM Create library and source files >> deploy\compile_commands.txt
echo CRTLIB LIB(%LIB%) TEXT('System Health Check Programs') >> deploy\compile_commands.txt
echo CRTSRCPF FILE(%LIB%/QCLSRC) RCDLEN(112) >> deploy\compile_commands.txt
echo CRTSRCPF FILE(%LIB%/QDDSSRC) RCDLEN(112) >> deploy\compile_commands.txt
echo. >> deploy\compile_commands.txt
echo REM Compile display files >> deploy\compile_commands.txt
for %%f in (source\QDDSSRC\*.DSPF) do echo CRTDSPF FILE(%LIB%/%%~nf) SRCFILE(%LIB%/QDDSSRC) >> deploy\compile_commands.txt
echo. >> deploy\compile_commands.txt
echo REM Compile CL programs >> deploy\compile_commands.txt
for %%f in (source\QCLSRC\*.CLP) do echo CRTCLPGM PGM(%LIB%/%%~nf) SRCFILE(%LIB%/QCLSRC) >> deploy\compile_commands.txt
echo. >> deploy\compile_commands.txt
echo REM Add to library list >> deploy\compile_commands.txt
echo ADDLIBLE LIB(%LIB%) POSITION(*FIRST) >> deploy\compile_commands.txt
echo. >> deploy\compile_commands.txt
echo REM Run the health menu >> deploy\compile_commands.txt
echo CALL %LIB%/HEALTHMNU >> deploy\compile_commands.txt

REM Create README for deployment
echo Creating deployment README...
echo IBM i Health Menu - Deployment Package > deploy\README_DEPLOY.txt
echo ======================================== >> deploy\README_DEPLOY.txt
echo. >> deploy\README_DEPLOY.txt
echo This package contains all files needed to deploy >> deploy\README_DEPLOY.txt
echo the IBM i Health Menu to your IBM i system. >> deploy\README_DEPLOY.txt
echo. >> deploy\README_DEPLOY.txt
echo Contents: >> deploy\README_DEPLOY.txt
echo   source/QCLSRC/    - CL program source >> deploy\README_DEPLOY.txt
echo   source/QDDSSRC/   - Display file source >> deploy\README_DEPLOY.txt
echo   scripts/          - Deployment scripts >> deploy\README_DEPLOY.txt
echo   docs/            - Documentation >> deploy\README_DEPLOY.txt
echo   compile_commands.txt - IBM i commands to run >> deploy\README_DEPLOY.txt
echo   member_list.txt   - List of source members >> deploy\README_DEPLOY.txt
echo. >> deploy\README_DEPLOY.txt
echo Deployment Steps: >> deploy\README_DEPLOY.txt
echo 1. Transfer source files to IBM i >> deploy\README_DEPLOY.txt
echo 2. Run commands from compile_commands.txt >> deploy\README_DEPLOY.txt
echo 3. Test with: CALL %LIB%/HEALTHMNU >> deploy\README_DEPLOY.txt

REM =============================================
REM Sample IBM i upload commands
REM =============================================
echo.
echo Sample commands for uploading to IBM i:
echo.
echo 1. Create source files first:
echo CRTSRCPF FILE(%TARGET_LIB%/QCLSRC) RCDLEN(112)
echo CRTSRCPF FILE(%TARGET_LIB%/QDDSSRC) RCDLEN(112)
echo.
echo 2. Upload display file:
echo CPYFRMIMPF FROMSTMF('/tmp/healthmnu.dspf') TOFILE(%TARGET_LIB%/QDDSSRC(HEALTHMNU)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo.
echo 3. Upload CL programs:
echo CPYFRMIMPF FROMSTMF('/tmp/healthmnu.clp') TOFILE(%TARGET_LIB%/QCLSRC(HEALTHMNU)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo CPYFRMIMPF FROMSTMF('/tmp/chkperf.clp') TOFILE(%TARGET_LIB%/QCLSRC(CHKPERF)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo CPYFRMIMPF FROMSTMF('/tmp/chkjobs.clp') TOFILE(%TARGET_LIB%/QCLSRC(CHKJOBS)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo CPYFRMIMPF FROMSTMF('/tmp/chkdisk.clp') TOFILE(%TARGET_LIB%/QCLSRC(CHKDISK)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo CPYFRMIMPF FROMSTMF('/tmp/chksbsd.clp') TOFILE(%TARGET_LIB%/QCLSRC(CHKSBSD)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo CPYFRMIMPF FROMSTMF('/tmp/chkmsgq.clp') TOFILE(%TARGET_LIB%/QCLSRC(CHKMSGQ)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo CPYFRMIMPF FROMSTMF('/tmp/chkdb.clp') TOFILE(%TARGET_LIB%/QCLSRC(CHKDB)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo CPYFRMIMPF FROMSTMF('/tmp/chksec.clp') TOFILE(%TARGET_LIB%/QCLSRC(CHKSEC)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo CPYFRMIMPF FROMSTMF('/tmp/chknet.clp') TOFILE(%TARGET_LIB%/QCLSRC(CHKNET)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo CPYFRMIMPF FROMSTMF('/tmp/chkbkup.clp') TOFILE(%TARGET_LIB%/QCLSRC(CHKBKUP)) MBROPT(*REPLACE) RCDDLM(*EOR)
echo.
echo Note: Use RCDDLM(*EOR) for source members, RCDDLM(*LF) for IFS stream files
echo.

echo.
echo =============================================
echo Deployment package created successfully!
echo =============================================
echo.
echo Package location: .\deploy\
echo.
echo Next steps:
echo 1. Transfer the deploy\ folder contents to IBM i
echo 2. Follow instructions in deploy\README_DEPLOY.txt
echo 3. Run compilation commands from deploy\compile_commands.txt
echo.
echo Target library: %LIB%
echo =============================================
pause
