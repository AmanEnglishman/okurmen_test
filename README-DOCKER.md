# 🐳 Docker Setup - Быстрый старт

## Установка и запуск

### 1. Создайте файл `.env`

```bash
cp .env.example .env
```

Отредактируйте `.env` и укажите настройки:

```env
DB_USER=postgres
DB_PASSWORD=your_secure_password
DB_NAME=okurmen_test
JWT_SECRET=your-super-secret-jwt-key
FRONTEND_URL=http://45.10.41.250:5000
REACT_APP_API_URL=http://45.10.41.250:5000/api
```

### 2. Запустите проект

```bash
docker-compose up -d
```

### 3. Создайте администратора

После первого запуска создайте администратора:

```bash
docker-compose exec backend node create-admin.js
```

Или с кастомными данными:

```bash
docker-compose exec backend node -e "process.env.ADMIN_EMAIL='your@email.com'; process.env.ADMIN_PASSWORD='yourpassword'; require('./create-admin.js')"
```

**По умолчанию:**
- Email: `admin@okurmen.kg`
- Password: `admin123`

⚠️ **ВАЖНО:** Измените пароль после первого входа!

### 4. Доступ к приложению

- **Frontend**: http://45.10.41.250:5000/
- **Backend API**: http://45.10.41.250:5000/api
- **Admin Panel**: http://45.10.41.250:5000/admin/login

## Полезные команды

```bash
# Просмотр логов
docker-compose logs -f

# Остановка
docker-compose down

# Пересборка после изменений
docker-compose up -d --build

# Подключение к базе данных
docker-compose exec postgres psql -U postgres -d okurmen_test
```

## Структура

- **PostgreSQL** - база данных (порт 5432)
- **Backend** - Node.js API (внутренний порт 5001)
- **Frontend** - Nginx с React приложением (порт 5000)

Подробная документация: см. `DOCKER.md`

