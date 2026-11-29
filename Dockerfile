# Stage 1: Build the React application
FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm install

# Fix OpenSSL issue with Webpack
ENV NODE_OPTIONS="--openssl-legacy-provider"

COPY . .
RUN npm run build

# Stage 2: Serve the React application using Nginx
FROM nginx:stable-alpine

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
