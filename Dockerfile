
# Stage 1: Build Flutter Web Application

FROM ghcr.io/cirruslabs/flutter:stable AS build

WORKDIR /app

# Copy dependency files first
COPY pubspec.* ./

# Install Flutter dependencies
RUN flutter pub get

# Copy complete project
COPY . .

# Build Flutter web application
RUN flutter build web --release


# Stage 2: Serve application using Nginx

FROM nginx:alpine

# Copy Flutter web build files into Nginx
COPY --from=build /app/build/web /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start Nginx server
CMD ["nginx", "-g", "daemon off;"]
