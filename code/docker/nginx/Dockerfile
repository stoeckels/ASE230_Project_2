# NGINX image
# Ref: 4-1. Containerizing Laravel with Docker.pdf pp. 18-20, 34; module3/code/1_Docker/4. Containerizing Laravel with Docker/docker/nginx/Dockerfile
FROM nginx:alpine

# Copy NGINX configuration
COPY nginx.conf /etc/nginx/nginx.conf

# Create web root directory
RUN mkdir -p /var/www/html/public

# Set proper permissions
RUN chown -R nginx:nginx /var/www/html
RUN chmod -R 755 /var/www/html

# Health check: nginx:alpine has BusyBox wget but no curl.
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD wget -q --spider http://127.0.0.1/ || exit 1

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
