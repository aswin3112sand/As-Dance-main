@echo off
setlocal
cd backend
call mvnw.cmd clean package -DskipTests
endlocal
