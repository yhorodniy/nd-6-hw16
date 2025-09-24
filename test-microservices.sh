#!/bin/bash

echo "🧪 Тестування мікросервісів API..."

# Кольори для виводу
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Функція для тестування endpoint'а
test_endpoint() {
    local method=$1
    local url=$2
    local data=$3
    local expected_status=$4
    local description=$5
    
    echo -e "${YELLOW}Тестування: $description${NC}"
    
    if [ -n "$data" ]; then
        response=$(curl -s -w "HTTP_STATUS:%{http_code}" -X $method -H "Content-Type: application/json" -d "$data" $url)
    else
        response=$(curl -s -w "HTTP_STATUS:%{http_code}" -X $method $url)
    fi
    
    http_status=$(echo $response | tr -d '\n' | sed -e 's/.*HTTP_STATUS://')
    response_body=$(echo $response | sed -e 's/HTTP_STATUS\:.*//g')
    
    if [ $http_status -eq $expected_status ]; then
        echo -e "${GREEN}✅ PASS${NC} - Status: $http_status"
        echo "Response: $response_body"
    else
        echo -e "${RED}❌ FAIL${NC} - Expected: $expected_status, Got: $http_status"
        echo "Response: $response_body"
    fi
    echo ""
}

# Перевірка чи сервіси запущені
echo "🔍 Перевірка доступності сервісів..."

# User Service Health Check
test_endpoint "GET" "http://localhost:3001/health" "" 200 "User Service Health Check"

# Logging Service Health Check  
test_endpoint "GET" "http://localhost:3002/health" "" 200 "Logging Service Health Check"

# Створення користувача
USER_DATA='{"email":"test@example.com","password":"password123","confirmPassword":"password123"}'
test_endpoint "POST" "http://localhost:3001/users/create" "$USER_DATA" 201 "Створення користувача"

# Тестування логування
LOG_DATA='{"message":"Test log message","level":"info","metadata":{"source":"test"}}'
test_endpoint "POST" "http://localhost:3002/logs" "$LOG_DATA" 201 "Створення лог запису"

echo "🏁 Тестування завершено!"
