#Downloading the base image for this go app
FROM golang:1.25-alpine AS builder

#create a work directory
WORKDIR /app

#copy reguirement files
COPY go.mod .

#copy source code
COPY . .

#run the Go application
RUN go build -o server main.go

#Stage 2
FROM alpine:latest 

WORKDIR /app

#we are copying the executable from stage1 to stage 2
COPY --from=builder /app/server .
COPY --from=builder /app/static ./static

EXPOSE 8080

CMD ["./server"]



