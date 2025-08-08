@echo off

set WSL_INSTANCE_NAME=debian_claude
set WSL_ROOT=%USERPROFILE%\Downloads\WSL

reg query "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Lxss" /s /f "%WSL_INSTANCE_NAME%" >nul 2>&1
if %ERRORLEVEL% neq 0 (
    if not exist %WSL_ROOT%\OS mkdir %WSL_ROOT%\OS

    if not exist %WSL_ROOT%\OS\debian.AppxBundle (
        curl -L -o %WSL_ROOT%\OS\debian.AppxBundle https://aka.ms/wsl-debian-gnulinux
    )

    if not exist %WSL_ROOT%\_temp mkdir %WSL_ROOT%\_temp

    copy %WSL_ROOT%\OS\debian.AppxBundle %WSL_ROOT%\_temp\debian.zip
    
    tar -xf %WSL_ROOT%\_temp\debian.zip -C %WSL_ROOT%\_temp

    copy %WSL_ROOT%\_temp\DistroLauncher-Appx_1.12.2.0_x64.appx %WSL_ROOT%\_temp\DistroLauncher.zip

    tar -xf %WSL_ROOT%\_temp\DistroLauncher.zip -C %WSL_ROOT%\_temp

    if not exist %USERPROFILE%\WSL\%WSL_INSTANCE_NAME% mkdir %USERPROFILE%\WSL\%WSL_INSTANCE_NAME%

    wsl --import %WSL_INSTANCE_NAME% %USERPROFILE%\WSL\%WSL_INSTANCE_NAME% %WSL_ROOT%\_temp\install.tar.gz

    rmdir /s /q %WSL_ROOT%\_temp

    wsl -d %WSL_INSTANCE_NAME% -e bash -c "sed -i '/bullseye-backports/d' /etc/apt/sources.list"

    wsl -d %WSL_INSTANCE_NAME% -e bash -c "apt update && apt upgrade -y && apt install -y curl"
   
    wsl -d %WSL_INSTANCE_NAME% -e bash -c "curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && apt install -y nodejs"

    wsl -d %WSL_INSTANCE_NAME% -e bash -c "npm install -g @anthropic-ai/claude-code"
)

wsl -d %WSL_INSTANCE_NAME% -- claude
