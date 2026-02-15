@echo off
setlocal enabledelayedexpansion

set "MVNW_PROJECTBASEDIR=%~dp0"
if "%MVNW_PROJECTBASEDIR:~-1%"=="\" set "MVNW_PROJECTBASEDIR=%MVNW_PROJECTBASEDIR:~0,-1%"

set "WRAPPER_DIR=%MVNW_PROJECTBASEDIR%\.mvn\wrapper"
set "WRAPPER_PROPERTIES=%WRAPPER_DIR%\maven-wrapper.properties"
set "WRAPPER_JAR=%WRAPPER_DIR%\maven-wrapper.jar"

if not exist "%WRAPPER_PROPERTIES%" (
    echo ERROR: Maven wrapper properties file not found:
    echo   %WRAPPER_PROPERTIES%
    exit /b 1
)

if not exist "%WRAPPER_JAR%" (
    set "WRAPPER_URL=https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.3.4/maven-wrapper-3.3.4.jar"

    if not exist "%WRAPPER_DIR%" mkdir "%WRAPPER_DIR%" >nul 2>nul

    echo Downloading Maven wrapper...
    powershell -NoProfile -ExecutionPolicy Bypass -Command ^
      "$ProgressPreference='SilentlyContinue'; try { Invoke-WebRequest -UseBasicParsing -Uri '!WRAPPER_URL!' -OutFile '!WRAPPER_JAR!' } catch { Write-Error $_; exit 1 }"
    if errorlevel 1 (
        echo ERROR: Failed to download Maven wrapper JAR.
        echo URL: !WRAPPER_URL!
        exit /b 1
    )
)

set "JAVA_EXE=java"
if defined JAVA_HOME (
    if exist "%JAVA_HOME%\bin\java.exe" set "JAVA_EXE=%JAVA_HOME%\bin\java.exe"
)

if "%JAVA_EXE%"=="java" (
    for /f "delims=" %%D in ('dir /b /ad "C:\Program Files\Eclipse Adoptium\jdk-17*" 2^>nul') do (
        if exist "C:\Program Files\Eclipse Adoptium\%%D\bin\java.exe" (
            set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\%%D"
        )
    )
    for /f "delims=" %%D in ('dir /b /ad "C:\Program Files\Microsoft\jdk-17*" 2^>nul') do (
        if exist "C:\Program Files\Microsoft\%%D\bin\java.exe" (
            set "JAVA_HOME=C:\Program Files\Microsoft\%%D"
        )
    )
    if defined JAVA_HOME (
        set "JAVA_EXE=!JAVA_HOME!\bin\java.exe"
    )
)

"%JAVA_EXE%" -version >nul 2>nul
if errorlevel 1 (
    echo ERROR: Java was not found.
    echo Install JDK 17+ and set JAVA_HOME or add java.exe to PATH.
    exit /b 1
)

"%JAVA_EXE%" "-Dmaven.multiModuleProjectDirectory=%MVNW_PROJECTBASEDIR%" -classpath "%WRAPPER_JAR%" org.apache.maven.wrapper.MavenWrapperMain %*
exit /b %errorlevel%
