# syntax=docker/dockerfile:1

FROM ubuntu:24.04

WORKDIR /app

COPY app.js /app/

RUN apt update && apt  install nodejs -y

EXPOSE 8080

ENTRYPOINT ["node", "app.js"]
