# Базовый образ веб-сервера
FROM nginx:alpine

# Копируем КАТАЛОГ с файлами настроек внутрь контейнера
COPY ./nginx-configs/ /etc/nginx/conf.d/

# Копируем index.html в корневую директорию nginx
COPY ./index.html /usr/share/nginx/html/

# Открываем порт для веб-сервера
EXPOSE 80

# Запускаем nginx в foreground режиме
CMD ["nginx", "-g", "daemon off;"]