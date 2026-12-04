FROM golang:1.27@sha256:6c84d962396dfb090cedb41e7ec9e9f979888641bb159a317a2bcb11c4f99bd5 AS builder

WORKDIR /src
COPY go.mod .
COPY *.go .

RUN CGO_ENABLED=0 go build -o app -ldflags "-w -s" -trimpath .

FROM gcr.io/distroless/static-debian12@sha256:d75cdd72874d4790092fcb1b058493ecf6bb5bf2b2b897045b00ff01d91843f2

COPY --from=builder /etc/passwd /etc/passwd
COPY --from=builder /src/app /usr/local/bin/app

USER 65534

EXPOSE 8080/tcp

ENTRYPOINT ["/usr/local/bin/app"]
