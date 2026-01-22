# 🚀 Быстрый запуск на http://45.10.41.250:5000/

## Шаг 1: Настройка переменных окружения

Создайте файл `.env` в корне проекта:

```bash
cat > .env << EOF
# Database
DB_USER=postgres
DB_PASSWORD=your_secure_password_here
DB_NAME=okurmen_test
DB_HOST=postgres
DB_PORT=5432

# JWT Secret (ОБЯЗАТЕЛЬНО ИЗМЕНИТЕ!)
JWT_SECRET=$(openssl rand -base64 32)

# Frontend URL
FRONTEND_URL=http://45.10.41.250:5000
REACT_APP_API_URL=http://45.10.41.250:5000/api
EOF
```

## Шаг 2: Запуск Docker контейнеров

```bash
docker-compose up -d
```

## Шаг 3: Создание администратора

```bash
docker-compose exec backend node create-admin.js
```

**По умолчанию:**
- Email: `admin@okurmen.kg`
- Password: `admin123`

## Шаг 4: Проверка работы

Откройте в браузере: **http://45.10.41.250:5000/**

## Полезные команды

```bash
# Просмотр логов
docker-compose logs -f

# Остановка
docker-compose down

# Пересборка после изменений кода
docker-compose up -d --build

# Перезапуск конкретного сервиса
docker-compose restart backend
```

## Структура портов

- **5000** - Frontend (Nginx) - основной порт для доступа
- **5001** - Backend API (внутренний, проксируется через nginx)
- **5432** - PostgreSQL (внутренний)

Все запросы идут через порт **5000**, nginx автоматически проксирует `/api/*` на backend.

