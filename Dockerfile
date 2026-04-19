# Step 1: Use the official Nginx base image
FROM nginx:latest

# Step 2: Set an argument for cache busting (used by GitHub Actions)
ARG CACHE_BUST

# Step 3: Copy your local HTML file into the Nginx server directory
# This replaces the default "Welcome to Nginx" page with your custom app
COPY index.html /usr/share/nginx/html/index.html

# Step 4: Expose port 80 (the default Nginx port)
EXPOSE 80
