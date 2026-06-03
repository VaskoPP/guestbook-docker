# 📖 Книга за гости — Docker Compose проект

Просто уеб приложение „Книга за гости", изградено с **HTML/CSS + PHP + MySQL**, контейнеризирано с Docker Compose.

---

## 🗂 Структура на проекта

```
taskmanager/
├── compose.yml          # Docker Compose конфигурация
├── frontend/
│   ├── index.html       # Потребителски интерфейс
│   ├── style.css        # Стилове
│   └── Dockerfile       # nginx образ
├── backend/
│   ├── entries.php      # REST API (GET / POST)
│   └── Dockerfile       # PHP + Apache образ
└── database/
    └── init.sql         # Създаване на таблицата и примерни данни
```

---

## ⚙️ Компоненти

| Услуга   | Технология     | Порт  | Описание                        |
|----------|----------------|-------|---------------------------------|
| frontend | nginx + HTML   | 80    | Статичен UI — форма и записи    |
| backend  | PHP 8.2 Apache | 8080  | REST API — чете и записва данни |
| db       | MySQL 8.0      | 3306  | Съхранява записите              |

---

## 🔗 Комуникация между услугите

```
Браузър  →  frontend (nginx :80)
                  ↓ fetch()
           backend (php :8080)
                  ↓ PDO
              db (mysql :3306)
```

- Фронтендът се зарежда в браузъра и прави `fetch()` заявки към `http://localhost:8080`.
- Бекендът се свързва с базата данни чрез вградения Docker DNS (hostname `db`).
- MySQL е достъпна само вътре в Docker мрежата — не е изложена навън.

---

## 🚀 Стартиране

### Изисквания
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (включва Docker Compose)

### Команди

```bash
# Клонирай хранилището
git clone https://github.com/VaskoPP/guestbook-docker.git
cd guestbook-docker

# Изгради и стартирай всички контейнери
docker compose up --build -d

# Отвори приложението
# http://localhost
```

```bash
# Спри контейнерите
docker compose down

# Спри и изтрий данните (volume)
docker compose down -v
```

---

## 🐳 Docker Hub образи

| Образ         | Docker Hub линк                                      |
|---------------|------------------------------------------------------|
| frontend      | `docker pull VaskoPP/guestbook-frontend`      |
| backend       | `docker pull VaskoPP/guestbook-backend`       |

### Публикуване на образите

```bash
docker build -t VaskoPP/guestbook-frontend ./frontend
docker build -t VaskoPP/guestbook-backend  ./backend

docker push VaskoPP/guestbook-frontend
docker push VaskoPP/guestbook-backend
```

---

## 🗄 База данни

Таблица `entries`:

| Колона     | Тип          | Описание              |
|------------|--------------|-----------------------|
| id         | INT (PK, AI) | Уникален идентификатор|
| name       | VARCHAR(100) | Име на посетителя     |
| message    | TEXT         | Съобщение             |
| created_at | DATETIME     | Дата и час            |
