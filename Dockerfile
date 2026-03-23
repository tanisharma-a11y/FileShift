# ─── Serve FileShift with Nginx on Render ────────────────────────────────────
# Render injects a $PORT env var at runtime — envsubst applies it to nginx.conf
FROM nginx:1.27-alpine

# Install gettext for envsubst
RUN apk add --no-cache gettext

# Remove default Nginx welcome page
RUN rm -rf /usr/share/nginx/html/*

# Copy entire project into the html root in one layer (avoids missing-dir errors)
COPY . /usr/share/nginx/html/

# Move nginx template out of the web root so it isn't publicly served
RUN mv /usr/share/nginx/html/nginx.conf /etc/nginx/nginx.conf.template

# Render sets $PORT at container start — substitute it, then launch nginx
CMD ["/bin/sh", "-c", "envsubst '${PORT}' < /etc/nginx/nginx.conf.template > /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"]
