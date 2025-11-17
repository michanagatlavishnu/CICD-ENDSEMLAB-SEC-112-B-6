# Dockerfile for Travel Management System (Frontend)
# React/Vite/Next.js frontends all work with this pattern.

# -----------------------------------------
# 1. Build Stage
# -----------------------------------------
FROM node:18-alpine AS build

# Set working directory
WORKDIR /app

# Copy package files
COPY package.json package-lock.json ./

# Install dependencies
RUN npm install --legacy-peer-deps

# Copy all frontend source
COPY . .

# Build the production bundle
RUN npm run build

# -----------------------------------------
# 2. Production Stage (Nginx)
# -----------------------------------------
FROM nginx:alpine AS prod

# Remove default Nginx static files
RUN rm -rf /usr/share/nginx/html/*

# Copy built frontend files from build stage
COPY --from=build /app/dist /usr/share/nginx/html

# Copy custom Nginx configuration (optional)
# Place your nginx.conf in the project root before building
# COPY nginx.conf /etc/nginx/nginx.conf

# Expose port 80 for the container
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]