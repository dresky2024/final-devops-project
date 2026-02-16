# Используем легкий образ с Python
FROM python:3.9-slim

# Устанавливаем рабочую директорию внутри контейнера
WORKDIR /app

# Копируем список зависимостей и устанавливаем их
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копируем само приложение
COPY app.py .

# Открываем порт 5000 для доступа к Flask
EXPOSE 5000

# Команда для запуска приложения
CMD ["python", "app.py"]
