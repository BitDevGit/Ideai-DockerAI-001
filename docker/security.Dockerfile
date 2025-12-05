FROM alpine:latest as security-scanner

RUN apk add --no-cache trivy grype

COPY --from=frontend /app /scan-frontend
COPY --from=backend /app /scan-backend

RUN trivy filesystem --severity HIGH,CRITICAL /scan-frontend || true
RUN grype dir:/scan-backend || true

# Multi-stage build with security scanning
FROM node:18-alpine AS builder

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm ci

# Copy source
COPY . .

# Build application
RUN npm run build

# Production image with distroless
FROM gcr.io/distroless/nodejs18-debian11

COPY --from=builder /app /app

USER 1000:1000

CMD ["/app/server.js"]

