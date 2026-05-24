# Берём официальный образ Node.js
FROM node:20-alpine

# Рабочая папка внутри контейнера
WORKDIR /app

# Копируем package.json и package-lock.json
COPY package*.json ./

# Устанавливаем зависимости
RUN npm install

# Копируем весь проект
COPY . .

# Открываем порт
EXPOSE 3000

# Запуск приложения
CMD ["node", "server.js"]