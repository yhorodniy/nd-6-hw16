@echo off
echo 🛑 Зупинка мікросервісів...

REM Зупинка Redis контейнера
docker stop redis-microservices >nul 2>&1
docker rm redis-microservices >nul 2>&1

echo ✅ Redis зупинений
echo 🎉 Інфраструктура зупинена
pause
