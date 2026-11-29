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

# Add metadata
LABEL maintainer="dev-DevOps Team"
LABEL app="React Application with Nginx"
LABEL environment="development"
LABEL app.version="1.0.0"

# Environment details
LABEL environment="development"
LABEL app.type="frontend"
LABEL app.framework="React"
LABEL app.server="Nginx"

# Ownership information
LABEL team="PS_DevOps"
LABEL owner="Frontend Team"
LABEL department="Engineering"

COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 8000
CMD ["nginx", "-g", "daemon off;"]

