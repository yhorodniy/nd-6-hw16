#!/bin/bash

echo "🚀 Налаштування мікросервісів..."

# Перевірка Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker не встановлений. Будь ласка, встановіть Docker Desktop спочатку."
    echo "Завантажте з: https://www.docker.com/products/docker-desktop/"
    exit 1
fi

echo "✅ Docker знайдений"

# Запуск Redis
echo "🔧 Запуск Redis..."
docker run -d --name redis-microservices -p 6379:6379 redis:7-alpine

# Перевірка чи Redis запустився
sleep 3
if docker ps | grep -q redis-microservices; then
    echo "✅ Redis успішно запущений на порті 6379"
else
    echo "❌ Помилка запуску Redis"
    exit 1
fi

echo "🎉 Інфраструктура готова!"
echo ""
echo "Тепер ви можете запустити мікросервіси:"
echo "npm run start:users     # User Service на порті 3001"
echo "npm run start:logger    # Logging Service на порті 3002"
echo ""
echo "Або одночасно:"
echo "npm run start:microservices"
