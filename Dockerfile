FROM nginx
RUN echo "Hello from custom layer" > /usr/share/nginx/html/hello.html

