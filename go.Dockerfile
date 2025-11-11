FROM golang:1.24.2 AS builder

WORKDIR /app

COPY ./gateway/main.go .

COPY ./go.mod .

RUN go mod tidy

RUN go build -o /app/goservice /app/main.go



FROM alpine:3.22

WORKDIR /app 

EXPOSE 8080

COPY --from=builder /app/goservice .

RUN chmod +x /app/goservice

CMD ["/app/goservice"]