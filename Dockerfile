# Use a lightweight Nginx image
FROM nginx:alpine

# Copy your index.html file to the Nginx default directory
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80 (Nginx's default web port)
EXPOSE 80

# Command to run Nginx when the container starts
CMD ["nginx", "-g", "daemon off;"]