# Docker Setup для Okurmen Test Platform

## Требования

- Docker (версия 20.10+)
- Docker Compose (версия 2.0+)

## Быстрый старт

### 1. Создайте файл `.env` в корне проекта

```bash
cp .env.example .env
```

Отредактируйте `.env` файл и укажите свои настройки:

```env
# Database Configuration
DB_USER=postgres
DB_PASSWORD=your_secure_password
DB_NAME=okurmen_test
DB_HOST=postgres
DB_PORT=5432

# JWT Secret (ОБЯЗАТЕЛЬНО ИЗМЕНИТЕ!)
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production

# Frontend URL (для CORS)
FRONTEND_URL=http://45.10.41.250:5000

# React App API URL
REACT_APP_API_URL=http://45.10.41.250:5000/api
```

### 2. Запустите проект

```bash
docker-compose up -d
```

### 3. Проверьте статус

```bash
docker-compose ps
```

### 4. Просмотрите логи

```bash
# Все сервисы
docker-compose logs -f

# Только backend
docker-compose logs -f backend

# Только frontend
docker-compose logs -f frontend

# Только база данных
docker-compose logs -f postgres
```

## Доступ к приложению

После запуска приложение будет доступно по адресу:
- **Frontend**: http://45.10.41.250:5000/
- **Backend API**: http://45.10.41.250:5000/api/

## Инициализация базы данных

После первого запуска необходимо создать таблицы в базе данных. Подключитесь к контейнеру PostgreSQL:

```bash
docker-compose exec postgres psql -U postgres -d okurmen_test
```

Или используйте SQL скрипт для создания таблиц (если у вас есть файл миграций).

## Остановка проекта

```bash
docker-compose down
```

Для остановки и удаления всех данных (включая базу данных):

```bash
docker-compose down -v
```

## Пересборка образов

Если вы изменили код, пересоберите образы:

```bash
docker-compose build
docker-compose up -d
```

Или одной командой:

```bash
docker-compose up -d --build
```

## Структура сервисов

- **postgres**: База данных PostgreSQL (порт 5432)
- **backend**: Node.js API сервер (внутренний порт 5001)
- **frontend**: Nginx с собранным React приложением (порт 80 внутри, 5000 снаружи)

## Переменные окружения

Все переменные окружения настраиваются через файл `.env` в корне проекта.

### Важные переменные:

- `JWT_SECRET` - секретный ключ для JWT токенов (ОБЯЗАТЕЛЬНО измените в production!)
- `DB_PASSWORD` - пароль для базы данных
- `REACT_APP_API_URL` - URL API для фронтенда (должен указывать на ваш домен)

## Troubleshooting

### Проблема: Порт 5000 уже занят

Измените порт в `docker-compose.yml`:

```yaml
frontend:
  ports:
    - "5001:80"  # Вместо 5000:80
```

### Проблема: База данных не подключается

Проверьте логи:

```bash
docker-compose logs postgres
docker-compose logs backend
```

Убедитесь, что переменные окружения в `.env` совпадают с настройками в `docker-compose.yml`.

### Проблема: Frontend не может подключиться к API

Проверьте, что `REACT_APP_API_URL` в `.env` указывает на правильный адрес. 
Переменная должна быть установлена ДО сборки образа, поэтому пересоберите frontend:

```bash
docker-compose build frontend
docker-compose up -d frontend
```

### Проблема: CORS ошибки

Убедитесь, что `FRONTEND_URL` в `.env` совпадает с реальным адресом, по которому доступен frontend.

## Production рекомендации

1. **Измените JWT_SECRET** на случайную строку
2. **Используйте сильный пароль** для базы данных
3. **Настройте SSL/TLS** через reverse proxy (nginx/traefik)
4. **Регулярно делайте бэкапы** базы данных
5. **Настройте мониторинг** и логирование
6. **Ограничьте доступ** к порту 5432 (PostgreSQL) только из внутренней сети

