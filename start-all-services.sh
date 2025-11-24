#!/bin/bash
# Скрипт для запуска всех сервисов проекта
# Используется в daemon для автоматического перезапуска

cd /www/wwwroot/LiveKit/streamApp

# Функция для остановки процесса
stop_process() {
    local pattern=$1
    local name=$2
    echo "🛑 Останавливаю $name..."
    pkill -f "$pattern" 2>/dev/null || true
    sleep 1
}

# Функция для запуска процесса
start_process() {
    local command=$1
    local name=$2
    local log_file=$3
    echo "▶️  Запускаю $name..."
    nohup $command > "$log_file" 2>&1 &
    sleep 2
    if pgrep -f "$name" > /dev/null; then
        echo "✅ $name запущен (PID: $(pgrep -f "$name" | head -n 1))"
    else
        echo "❌ $name не запустился! Проверьте логи: $log_file"
        tail -n 20 "$log_file"
    fi
}

echo "============================================================"
echo "🚀 Запуск всех сервисов проекта"
echo "============================================================"
echo ""

# 1. API сервер (порт 3001)
stop_process "node.*api.js" "API Server"
start_process "node server/api.js" "api.js" "/tmp/streamapp-api.log"

# 2. Frontend (порт 5173)
stop_process "vite\|npm.*dev" "Frontend"
# Проверяем что node_modules установлены
if [ ! -d "node_modules" ]; then
    echo "📦 Устанавливаю зависимости для frontend..."
    npm install
fi
start_process "npm run dev -- --host 0.0.0.0 --port 5173" "vite.*5173" "/tmp/streamapp-frontend.log"

# 3. simple-stream-server (порт 8080)
stop_process "node.*simple-stream-server.*server.js" "Simple Stream Server"
cd /www/wwwroot/LiveKit/simple-stream-server
start_process "node server.js" "server.js" "/tmp/simple-stream-server.log"

echo ""
echo "============================================================"
echo "✅ Все сервисы запущены"
echo "============================================================"
echo ""
echo "📊 Проверка портов:"
ss -tlnp | grep -E "3001|5173|8080" || netstat -tlnp 2>/dev/null | grep -E "3001|5173|8080"
echo ""
echo "📋 Логи:"
echo "   API: tail -f /tmp/streamapp-api.log"
echo "   Frontend: tail -f /tmp/streamapp-frontend.log"
echo "   Stream Server: tail -f /tmp/simple-stream-server.log"

# Для systemd: держим процесс живым, проверяя статус каждые 30 секунд
if [ "$1" != "--daemon" ]; then
    exit 0
fi

# Режим daemon: бесконечный цикл проверки
echo ""
echo "🔄 Режим daemon: мониторинг процессов..."
while true; do
    sleep 30
    # Проверяем что все процессы живы
    if ! pgrep -f "node.*api.js" > /dev/null; then
        echo "⚠️  API сервер упал, перезапускаю..."
        cd /www/wwwroot/LiveKit/streamApp
        nohup node server/api.js > /tmp/streamapp-api.log 2>&1 &
    fi
    if ! pgrep -f "vite.*5173" > /dev/null; then
        echo "⚠️  Frontend упал, перезапускаю..."
        cd /www/wwwroot/LiveKit/streamApp
        nohup npm run dev -- --host 0.0.0.0 --port 5173 > /tmp/streamapp-frontend.log 2>&1 &
    fi
    if ! pgrep -f "node.*server.js" > /dev/null; then
        echo "⚠️  Stream Server упал, перезапускаю..."
        cd /www/wwwroot/LiveKit/simple-stream-server
        nohup node server.js > /tmp/simple-stream-server.log 2>&1 &
    fi
done

