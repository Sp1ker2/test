#!/bin/bash
# Скрипт для перезапуска всех сервисов перед созданием daemon
# Используйте этот скрипт если получаете ошибку "The list of daemon processes is abnormal"

echo "============================================================"
echo "🔄 Перезапуск всех сервисов проекта"
echo "============================================================"
echo ""

# Останавливаем все процессы
echo "🛑 Останавливаю все процессы..."
pkill -f "node.*api.js" 2>/dev/null || true
pkill -f "vite" 2>/dev/null || true
pkill -f "npm.*dev" 2>/dev/null || true
pkill -f "node.*simple-stream-server.*server.js" 2>/dev/null || true
pkill -f "node.*server.js" 2>/dev/null || true

echo "⏳ Жду завершения процессов..."
sleep 3

# Проверяем что все остановлено
REMAINING=$(ps aux | grep -E "node.*api.js|vite|npm.*dev|node.*server.js" | grep -v grep | wc -l)
if [ "$REMAINING" -gt 0 ]; then
    echo "⚠️  Некоторые процессы все еще работают, принудительно завершаю..."
    pkill -9 -f "node.*api.js" 2>/dev/null || true
    pkill -9 -f "vite" 2>/dev/null || true
    pkill -9 -f "npm.*dev" 2>/dev/null || true
    pkill -9 -f "node.*server.js" 2>/dev/null || true
    sleep 2
fi

echo "✅ Все процессы остановлены"
echo ""

# Запускаем через основной скрипт
if [ -f "/www/wwwroot/LiveKit/start-all-services.sh" ]; then
    echo "▶️  Запускаю все сервисы..."
    bash /www/wwwroot/LiveKit/start-all-services.sh
else
    echo "❌ Скрипт start-all-services.sh не найден!"
    exit 1
fi

echo ""
echo "============================================================"
echo "✅ Перезапуск завершен"
echo "============================================================"
echo ""
echo "📋 Теперь можно создавать daemon в панели управления"
echo "   Убедитесь что все процессы работают корректно"


