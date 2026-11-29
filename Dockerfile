#rebase-check update
# ==========================================
# Stage 1: Build React Application
# ==========================================
FROM node:20-alpine AS build

# Build-time metadata
LABEL stage="build"

# Set working directory
WORKDIR /app

# Copy dependency files first (better layer caching)
COPY package.json package-lock.json ./

# Install exact dependencies from package-lock.json
RUN npm ci

# Optional: only keep if your project requires it
ENV NODE_OPTIONS="--openssl-legacy-provider"

# Copy application source code
COPY . .

# Build-time argument
ARG APP_ENV=production
ENV REACT_APP_ENV=${APP_ENV}

# Build React application
RUN npm run build


# ==========================================
# Stage 2: Production Nginx Runtime
# ==========================================
FROM nginx:stable-alpine AS runtime

# Application metadata
LABEL maintainer="DevOps Team" \
      application="React Application" \
      version="1.0.0" \
      environment="production" \
      description="React application served using Nginx"

# Build-time argument for image metadata
ARG APP_VERSION=1.0.0
LABEL app.version=${APP_VERSION}

# Remove default Nginx website
RUN rm -rf /usr/share/nginx/html/*

# Copy React build output
COPY --from=build /app/build /usr/share/nginx/html

# Nginx configuration
# Add your custom nginx.conf if required:
# COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose application port
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1

# Start Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]

