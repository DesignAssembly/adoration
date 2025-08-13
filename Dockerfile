# 1️⃣ Build stage — where we install Node and build Angular
FROM node:22.13.1-alpine AS build
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./
RUN npm ci   # Install exact dependencies from package-lock.json

# Copy the rest of the source code
COPY . .

# Run Angular build for production
RUN npx ng build --configuration=production


# 2️⃣ Runtime stage — where we run NGINX to serve the built files
FROM nginx:1.27-alpine

# Copy our custom NGINX config
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy the built Angular files from the build stage
COPY --from=build /app/dist/*/browser /usr/share/nginx/html
