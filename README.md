# Книга за гости

Просто уеб приложение направено с HTML, PHP и MySQL, пуснато с Docker Compose.

## Какво прави приложението

Потребителят въвежда своето име и съобщение през уеб страница. Записите се запазват в база данни и се показват на страницата.

## Структура на проекта

```
taskmanager/
├── compose.yml
├── frontend/
│   ├── index.html
│   ├── style.css
│   └── Dockerfile
├── backend/
│   ├── entries.php
│   └── Dockerfile
└── database/
    ├── init.sql
    └── Dockerfile
```

## Услуги

- **frontend** - nginx сървира HTML страницата на порт 80
- **backend** - PHP обработва заявките и работи с базата на порт 8080
- **db** - MySQL пази записите

## Как се стартира

Трябва да имаш инсталиран Docker Desktop.

```bash
git clone https://github.com/VaskoPP/guestbook-docker.git
cd guestbook-docker
docker compose up --build -d
```

След това отвори http://localhost в браузъра.

За да спреш:
```bash
docker compose down
```

## Docker Hub

- https://hub.docker.com/r/vasko321/guestbook-frontend
- https://hub.docker.com/r/vasko321/guestbook-backend
- https://hub.docker.com/r/vasko321/guestbook-db
