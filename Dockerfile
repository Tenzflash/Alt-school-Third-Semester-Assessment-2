# Stage 1: Build
FROM golang:1.23-alpine AS builder
WORKDIR /app

# Copy dependency files first for better layer caching
COPY go.mod go.sum ./
RUN go mod download

# Copy the rest of the source code
COPY . .

# Compile the Go binary (statically linked, Linux target)
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o /muchtodo .

# Stage 2: Runtime (minimal & secure)
FROM alpine:3.19
RUN apk --no-cache add ca-certificates curl

# Create non-root user for security
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
WORKDIR /home/appuser

# Copy compiled binary from builder stage
COPY --from=builder /muchtodo /home/appuser/muchtodo
RUN chown -R appuser:appgroup /home/appuser
USER appuser

EXPOSE 8080

# Health check using curl (requires curl in alpine image)
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:8080/health || exit 1

ENTRYPOINT ["/home/appuser/muchtodo"]