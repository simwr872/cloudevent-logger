FROM golang:1.25 AS build
WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 go build -o /cloudevent-logger main.go

FROM gcr.io/distroless/static
COPY --from=build /cloudevent-logger /cloudevent-logger
ENTRYPOINT ["/cloudevent-logger"]
