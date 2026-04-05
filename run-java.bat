@echo off
cd /d "%~dp0"
echo Compiling Java sources...
"C:\Program Files\Java\jdk-25\bin\javac.exe" -cp "lib\mysql-connector-java-8.0.30.jar" -d bin src\project1\admin\*.java src\project1\doctor\*.java src\project1\login\*.java src\project1\nurse\*.java src\project1\patient\*.java src\project1\service\*.java src\project1\ui\*.java src\project1\util\*.java
if errorlevel 1 (
    echo Compilation failed.
    pause
    exit /b 1
)
echo Running the application...
"C:\Program Files\Java\jdk-25\bin\java.exe" -cp "bin;lib\mysql-connector-java-8.0.30.jar" project1.login.Login
pause