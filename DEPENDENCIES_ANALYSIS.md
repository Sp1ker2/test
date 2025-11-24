# Анализ зависимостей проекта LiveKit

Полный список всех зависимостей проекта, организованный по компонентам.

## 📋 Содержание
1. [Node.js/JavaScript зависимости](#nodejsjavascript-зависимости)
2. [Python зависимости](#python-зависимости)
3. [.NET зависимости](#net-зависимости)
4. [Ansible зависимости](#ansible-зависимости)
5. [Системные требования](#системные-требования)

---

## Node.js/JavaScript зависимости

### 1. Корневой проект (`package.json`)
**Файл:** `package.json`

```json
{
  "name": "livekit-stream-app",
  "version": "1.0.0",
  "description": "LiveKit Stream Application"
}
```

**Зависимости:** Нет прямых зависимостей, только скрипты для управления подпроектами.

---

### 2. StreamApp (`streamApp/package.json`)
**Файл:** `streamApp/package.json`

#### Production зависимости:
- **@livekit/components-react**: `^2.9.15` - React компоненты для LiveKit
- **@radix-ui/react-dialog**: `^1.1.15` - UI компонент диалога
- **@radix-ui/react-label**: `^2.1.7` - UI компонент метки
- **@radix-ui/react-navigation-menu**: `^1.2.14` - UI компонент навигационного меню
- **@radix-ui/react-separator**: `^1.1.7` - UI компонент разделителя
- **@radix-ui/react-slot**: `^1.2.3` - UI компонент слота
- **@radix-ui/react-tabs**: `^1.1.13` - UI компонент вкладок
- **@radix-ui/react-tooltip**: `^1.2.8` - UI компонент подсказки
- **@tailwindcss/vite**: `^4.1.16` - Tailwind CSS плагин для Vite
- **better-sqlite3**: `^11.10.0` - SQLite драйвер для Node.js
- **class-variance-authority**: `^0.7.1` - Утилита для управления вариантами классов
- **clsx**: `^2.1.1` - Утилита для условного объединения классов
- **cors**: `^2.8.5` - Middleware для CORS
- **dotenv**: `^16.4.5` - Загрузка переменных окружения
- **express**: `^4.21.2` - Веб-фреймворк для Node.js
- **googleapis**: `^144.0.0` - Google APIs клиент
- **jose**: `^6.1.0` - JSON Web Token библиотека
- **livekit-client**: `^2.15.14` - LiveKit клиент SDK
- **livekit-server-sdk**: `^2.10.2` - LiveKit сервер SDK
- **lucide-react**: `^0.548.0` - Иконки для React
- **multer**: `^1.4.5-lts.1` - Middleware для загрузки файлов
- **pg**: `^8.16.3` - PostgreSQL клиент
- **react**: `^19.1.1` - React библиотека
- **react-dom**: `^19.1.1` - React DOM рендерер
- **tailwind-merge**: `^3.3.1` - Утилита для слияния Tailwind классов
- **tailwindcss**: `^4.1.16` - CSS фреймворк

#### Development зависимости:
- **@eslint/js**: `^9.36.0` - ESLint конфигурация
- **@types/node**: `^24.9.2` - TypeScript типы для Node.js
- **@types/react**: `^19.1.16` - TypeScript типы для React
- **@types/react-dom**: `^19.1.9` - TypeScript типы для React DOM
- **@vitejs/plugin-react**: `^5.0.4` - Vite плагин для React
- **eslint**: `^9.36.0` - Линтер для JavaScript/TypeScript
- **eslint-plugin-react-hooks**: `^5.2.0` - ESLint плагин для React hooks
- **eslint-plugin-react-refresh**: `^0.4.22` - ESLint плагин для React refresh
- **globals**: `^16.4.0` - Глобальные переменные для ESLint
- **tw-animate-css**: `^1.4.0` - Tailwind анимации
- **typescript**: `~5.9.3` - TypeScript компилятор
- **typescript-eslint**: `^8.45.0` - TypeScript ESLint плагин
- **vite**: `^7.1.7` - Сборщик и dev-сервер

---

### 3. DesktopApp (`desktopApp/package.json`)
**Файл:** `desktopApp/package.json`

#### Production зависимости:
- **livekit-client**: `^2.15.14` - LiveKit клиент SDK

#### Development зависимости:
- **electron**: `^39.1.0` - Electron фреймворк для десктопных приложений
- **electron-builder**: `^26.0.12` - Инструмент для сборки Electron приложений

---

### 4. Simple Stream Server (`python-streaming/simple-stream-server/package.json`)
**Файл:** `python-streaming/simple-stream-server/package.json`

#### Production зависимости:
- **express**: `^4.18.2` - Веб-фреймворк для Node.js
- **ws**: `^8.14.2` - WebSocket библиотека

---

## Python зависимости

### 1. PythonRecorderApp (`PythonRecorderApp/requirements.txt`)
**Файл:** `PythonRecorderApp/requirements.txt`

#### Обязательные зависимости:
- **mss**: `==9.0.1` - Библиотека для захвата экрана (MSS - Multiple Screen Shot)
- **opencv-python**: `==4.8.1.78` - OpenCV для обработки изображений и видео
- **numpy**: `==1.26.2` - Библиотека для численных вычислений
- **requests**: `==2.31.0` - HTTP библиотека для Python
- **Pillow**: `==10.1.0` - Библиотека для работы с изображениями (PIL)
- **pystray**: `==0.19.5` - Библиотека для создания иконки в системном трее
- **pyinstaller**: `==6.3.0` - Инструмент для создания исполняемых файлов из Python скриптов
- **websocket-client**: `==1.6.4` - WebSocket клиент для Python
- **certifi**: `==2023.11.17` - Коллекция сертификатов CA для SSL

#### Google Drive API зависимости (опциональные):
- **google-api-python-client** - Клиент для Google APIs
- **google-auth-httplib2** - HTTP транспорт для Google Auth
- **google-auth-oauthlib** - OAuth2 библиотека для Google Auth

#### Стандартные библиотеки Python (не требуют установки):
- `os`, `sys`, `math`, `json`, `time`, `base64`, `shutil`, `threading`, `tempfile`
- `tkinter` - GUI библиотека (входит в стандартную поставку Python)
- `datetime`, `urllib.parse`

**Минимальная версия Python:** 3.8+

---

### 2. Telegram Bot (`telegram-bot/requirements.txt`)
**Файл:** `telegram-bot/requirements.txt`

#### Зависимости:
- **python-telegram-bot**: `==20.8` - Библиотека для создания Telegram ботов
- **paramiko**: `>=3.4.0` - SSH клиент для Python

#### Стандартные библиотеки Python:
- `asyncio`, `io`, `logging`, `os`, `posixpath`, `stat`
- `contextlib`, `dataclasses`, `typing`, `urllib.parse`

---

### 3. Python Streaming Simple (`python-streaming/PythonRecorderApp/simple_requirements.txt`)
**Файл:** `python-streaming/PythonRecorderApp/simple_requirements.txt`

#### Зависимости:
- **mss**: `>=9.0.0` - Библиотека для захвата экрана
- **opencv-python**: `>=4.8.0` - OpenCV для обработки изображений
- **numpy**: `>=1.24.0` - Библиотека для численных вычислений
- **websocket-client**: `>=1.6.0` - WebSocket клиент

---

## .NET зависимости

### DesktopRecorderApp (`DesktopRecorderApp/DesktopRecorderApp.csproj`)
**Файл:** `DesktopRecorderApp/DesktopRecorderApp.csproj`

#### Параметры проекта:
- **Target Framework**: `net8.0-windows`
- **Output Type**: `WinExe`
- **Use Windows Forms**: `true`

#### NuGet пакеты:
- **SharpAvi**: `3.2.0` - Библиотека для работы с AVI файлами
- **System.Drawing.Common**: `8.0.0` - Библиотека для работы с графикой
- **Newtonsoft.Json**: `13.0.3` - JSON сериализация/десериализация
- **SharpDX.Direct3D11**: `4.2.0` - DirectX 11 обертка для .NET
- **SharpDX.DXGI**: `4.2.0` - DirectX Graphics Infrastructure обертка

---

## Ansible зависимости

### Ansible Requirements (`ansible/requirements.yml`)
**Файл:** `ansible/requirements.yml`

**Зависимости:** В настоящее время файл содержит только закомментированные примеры. Дополнительные модули не требуются для базовой функциональности.

```yaml
# Ansible зависимости (если нужны дополнительные модули)
# - name: community.general
#   version: ">=1.0.0"
```

---

## Системные требования

### Node.js окружение
- **Node.js**: Версия 18+ (рекомендуется LTS)
- **npm**: Версия 9+ или **yarn** / **pnpm**

### Python окружение
- **Python**: Версия 3.8 или выше (рекомендуется 3.10+)
- **pip**: Последняя версия

### .NET окружение
- **.NET SDK**: Версия 8.0 или выше
- **Windows Forms**: Доступно только на Windows

### Системные библиотеки (для Python)
- **OpenCV**: Требует системные библиотеки (обычно устанавливаются автоматически через pip)
- **tkinter**: Входит в стандартную поставку Python (на Linux может потребоваться установка `python3-tk`)

### Дополнительные инструменты
- **LiveKit Server**: Для работы с LiveKit функциональностью
- **PostgreSQL**: Для работы с базой данных (если используется)
- **SQLite**: Для локального хранения данных (встроен в Node.js через better-sqlite3)

---

## Установка зависимостей

### Node.js проекты

```bash
# Корневой проект (если нужно)
npm install

# StreamApp
cd streamApp
npm install

# DesktopApp
cd desktopApp
npm install

# Simple Stream Server
cd python-streaming/simple-stream-server
npm install
```

### Python проекты

```bash
# PythonRecorderApp
cd PythonRecorderApp
pip install -r requirements.txt

# Telegram Bot
cd telegram-bot
pip install -r requirements.txt

# Python Streaming Simple
cd python-streaming/PythonRecorderApp
pip install -r simple_requirements.txt
```

### .NET проект

```bash
cd DesktopRecorderApp
dotnet restore
```

### Ansible (если нужны дополнительные модули)

```bash
cd ansible
ansible-galaxy install -r requirements.yml
```

---

## Примечания

1. **Версии зависимостей**: Большинство зависимостей используют семантическое версионирование с символами `^` (Node.js) или `>=` (Python), что позволяет обновления в пределах мажорной версии.

2. **Опциональные зависимости**: Google Drive API зависимости в PythonRecorderApp являются опциональными и приложение будет работать без них (с ограниченной функциональностью).

3. **Системные зависимости**: Некоторые библиотеки (особенно OpenCV и SharpDX) могут требовать установки системных библиотек или драйверов.

4. **Безопасность**: Рекомендуется регулярно обновлять зависимости для получения исправлений безопасности.

5. **Совместимость**: Убедитесь, что версии зависимостей совместимы между собой, особенно при обновлении основных библиотек (React, LiveKit SDK, OpenCV).

---

## Дата анализа
Анализ выполнен: 2024

## Версия проекта
Версия проекта: 1.0.0

