# Подгружаем гошку 1.22.0 - на этой версии весь проект
FROM golang:1.22.0
# Назначаем рабочую директорию
WORKDIR /app
# Копируем файлы в образ
COPY go.mod go.sum tracker.db ./
# Устанавливаем модули в каталог app
RUN go mod download
# Копируем исходный код в docker образ
COPY *.go ./
# компиляция приложения
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /my_app
# Запуск приложения
CMD ["/my_app"]
