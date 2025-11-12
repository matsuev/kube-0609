FROM alpine:3.22.2

WORKDIR /go_app

COPY ./go/web-serv.go .

CMD ["/go_app/web-serv.go"]