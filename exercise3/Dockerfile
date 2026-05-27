FROM alpine:3.23.4

WORKDIR /app

ARG TARGETARCH

COPY ./rest_1.0/rest_1.0_linux_${TARGETARCH} ./rest-api

EXPOSE 8080

CMD [ "/app/rest-api" ]
