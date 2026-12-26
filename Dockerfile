FROM nginx:alpine

# Remove default Nginx config and copy our custom config
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy portfolio static files
COPY . /usr/share/nginx/html

# Clean up non-web files inside the container
RUN rm -rf /usr/share/nginx/html/.git \
           /usr/share/nginx/html/.github \
           /usr/share/nginx/html/Dockerfile \
           /usr/share/nginx/html/nginx.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
