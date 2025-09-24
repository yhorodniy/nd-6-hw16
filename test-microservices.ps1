# Тестування мікросервісів API
Write-Host "🧪 Тестування мікросервісів API..." -ForegroundColor Yellow

function Test-Endpoint {
    param(
        [string]$Method,
        [string]$Url,
        [string]$Data = "",
        [int]$ExpectedStatus,
        [string]$Description
    )
    
    Write-Host "Тестування: $Description" -ForegroundColor Yellow
    
    try {
        $headers = @{ "Content-Type" = "application/json" }
        
        if ($Data) {
            $response = Invoke-RestMethod -Uri $Url -Method $Method -Body $Data -Headers $headers -StatusCodeVariable statusCode
        } else {
            $response = Invoke-RestMethod -Uri $Url -Method $Method -StatusCodeVariable statusCode
        }
        
        if ($statusCode -eq $ExpectedStatus) {
            Write-Host "✅ PASS - Status: $statusCode" -ForegroundColor Green
            Write-Host "Response: $($response | ConvertTo-Json -Depth 3)" -ForegroundColor Gray
        } else {
            Write-Host "❌ FAIL - Expected: $ExpectedStatus, Got: $statusCode" -ForegroundColor Red
        }
    }
    catch {
        Write-Host "❌ FAIL - Error: $($_.Exception.Message)" -ForegroundColor Red
        if ($_.Exception.Response) {
            Write-Host "Status: $($_.Exception.Response.StatusCode.value__)" -ForegroundColor Red
        }
    }
    Write-Host ""
}

# Перевірка чи сервіси запущені
Write-Host "🔍 Перевірка доступності сервісів..." -ForegroundColor Cyan

# User Service Health Check
Test-Endpoint -Method "GET" -Url "http://localhost:3001/health" -ExpectedStatus 200 -Description "User Service Health Check"

# Logging Service Health Check  
Test-Endpoint -Method "GET" -Url "http://localhost:3002/health" -ExpectedStatus 200 -Description "Logging Service Health Check"

# Створення користувача
$userData = @{
    email = "test@example.com"
    password = "password123"
    confirmPassword = "password123"
} | ConvertTo-Json

Test-Endpoint -Method "POST" -Url "http://localhost:3001/users/create" -Data $userData -ExpectedStatus 201 -Description "Створення користувача"

# Тестування логування
$logData = @{
    message = "Test log message"
    level = "info"
    metadata = @{
        source = "test"
    }
} | ConvertTo-Json

Test-Endpoint -Method "POST" -Url "http://localhost:3002/logs" -Data $logData -ExpectedStatus 201 -Description "Створення лог запису"

Write-Host "🏁 Тестування завершено!" -ForegroundColor Green
