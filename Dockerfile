# Use a lightweight Nginx image
FROM nginx:alpine

# Remove the default Nginx index.html and copy your custom one
# This prevents issues if Nginx serves its default page instead
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80 (Nginx's default web port)
EXPOSE 80

# Command to run Nginx when the container starts
CMD ["nginx", "-g", "daemon off;"]