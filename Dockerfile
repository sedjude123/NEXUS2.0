FROM nginx:alpine

ENV PORT=10000

COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY index.html app.js style.css neon-theme.css /usr/share/nginx/html/

EXPOSE 10000
