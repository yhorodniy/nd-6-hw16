@echo off
echo 🚀 Налаштування мікросервісів...

REM Перевірка Docker
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker не встановлений. Будь ласка, встановіть Docker Desktop спочатку.
    echo Завантажте з: https://www.docker.com/products/docker-desktop/
    pause
    exit /b 1
)

echo ✅ Docker знайдений

REM Зупинка попереднього контейнера (якщо існує)
docker stop redis-microservices >nul 2>&1
docker rm redis-microservices >nul 2>&1

REM Запуск Redis
echo 🔧 Запуск Redis...
docker run -d --name redis-microservices -p 6379:6379 redis:7-alpine

REM Перевірка чи Redis запустився
timeout /t 3 >nul
docker ps | findstr redis-microservices >nul
if %errorlevel% neq 0 (
    echo ❌ Помилка запуску Redis
    pause
    exit /b 1
)

echo ✅ Redis успішно запущений на порті 6379
echo.
echo 🎉 Інфраструктура готова!
echo.
echo Тепер ви можете запустити мікросервіси:
echo npm run start:users     # User Service на порті 3001
echo npm run start:logger    # Logging Service на порті 3002
echo.
echo Або одночасно:
echo npm run start:microservices
echo.
pause
