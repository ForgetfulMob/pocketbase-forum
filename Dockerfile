FROM alpine:latest

RUN apk --no-cache add ca-certificates unzip

ADD https://github.com/pocketbase/pocketbase/releases/download/v0.38.0/pocketbase_0.38.0_linux_amd64.zip /tmp/pb.zip

RUN unzip /tmp/pb.zip -d /pb && \
    chmod +x /pb/pocketbase && \
    rm /tmp/pb.zip

WORKDIR /pb

EXPOSE 8080

CMD ["./pocketbase", "serve", "--http=0.0.0.0:8080"]

