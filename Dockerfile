# Используем легкий образ Ubuntu
FROM ubuntu:latest

# Устанавливаем рабочую папку внутри контейнера
WORKDIR /app

# Копируем твой скрипт внутрь контейнера
COPY check_system.sh .

# Даем права на выполнение (на всякий случай)
RUN chmod +x check_system.sh

# Команда, которая выполнится при запуске контейнера
CMD ["./check_system.sh"]
