#!/bin/bash

# 200 - OK (успешный запрос)
# 201 - Created (ресурс создан)
# 400 - Bad Request (неверный синтаксис запроса)
# 401 - Unauthorized (требуется аутентификация)
# 403 - Forbidden (доступ запрещен)
# 404 - Not Found (ресурс не найден)
# 500 - Internal Server Error (ошибка сервера)
# 501 - Not Implemented (метод не поддерживается)
# 502 - Bad Gateway (ошибка шлюза)
# 503 - Service Unavailable (сервис недоступен)

generate_ip() {
    echo "$((RANDOM%255 + 1 )).$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%254 + 1 ))"
}

generate_status() {
    local codes=(200 201 400 401 403 404 500 501 502 503)
    echo "${codes[$((RANDOM%10))]}"
}

generate_method() {
    local methods=("GET" "POST" "PUT" "PATCH" "DELETE")
    echo "${methods[$((RANDOM%5))]}"
}

generate_url() {
    local paths=("/" "/index.html" "/api/user" "/api/data" "/images/logo.png"
                 "/styles/main.css" "/scripts/app.js" "/admin" "/login" "/feed")
    echo "${paths[$((RANDOM%10))]}"
}

generate_agent() {
    local agents=(
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"
        "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)"
        "Google Chrome/91.0.4472.124"
        "Opera/9.80 (Windows NT 6.1; U; en) Presto/2.7.62 Version/11.01"
        "Safari/537.36"
        "Internet Explorer/11.0"
        "Microsoft Edge/91.0.864.59"
        "Crawler/1.0 (bot; +http://example.com/bot)"
        "curl/7.68.0"
    )
    echo "${agents[$((RANDOM%9))]}"
}

generate_log_for_day() {
    local day=$1
    local entries=$((100 + RANDOM % 901))
    local day_start=$(date -d "$day days ago 00:00:00" +"%s")
    local current_time=$day_start
    local logfile="nginx_access_$day.log"    
    for ((i=0; i<entries; i++)); do
        current_time=$((current_time + 1 + RANDOM % 120))
        local timestamp=$(date -d "@$current_time" +"%d/%b/%Y:%H:%M:%S %z")
        local ip=$(generate_ip)
        local status=$(generate_status)
        local method=$(generate_method)
        local url=$(generate_url)
        local agent=$(generate_agent)
        local bytes=$((RANDOM % 5000 + 500))
        
        echo "$ip - - [$timestamp] \"$method $url HTTP/1.1\" $status $bytes \"$agent\"" >> $logfile
    done
}

for day in {1..5}; do
    generate_log_for_day $day

done

echo "Генерация логов завершена. Создано 5 файлов:"
ls -l nginx_access_*.log