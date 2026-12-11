# Stage 1: Builder (Сборка зависимостей)
FROM python:3.11-slim AS builder
WORKDIR /app
COPY requirements.txt .
# Компилируем зависимости в wheels без кэша
RUN pip wheel --no-cache-dir --no-deps --wheel-dir /app/wheels -r requirements.txt

# Stage 2: Runtime (Финальный легковесный образ)
FROM python:3.11-slim
WORKDIR /app
# Копируем только скомпилированные wheels и устанавливаем их
COPY --from=builder /app/wheels /wheels
COPY --from=builder /app/requirements.txt .
RUN pip install --no-cache-dir /wheels/*

# Копируем исходный код приложения
COPY ./app /app/app

# Запуск через Uvicorn
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
