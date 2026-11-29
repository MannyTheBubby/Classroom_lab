FROM nginx:alpine

LABEL maintainer="Debian Classroom"
LABEL description="Browser-based Debian Linux classroom powered by v86"

# Configure Nginx MIME types
COPY nginx-default.conf /etc/nginx/conf.d/default.conf

# Classroom webpage
COPY examples/ /usr/share/nginx/html/examples/

# v86 emulator
COPY build/ /usr/share/nginx/html/build/

# BIOS files
COPY bios/ /usr/share/nginx/html/bios/

# Saved Debian snapshot
COPY images/classroom-state.bin.zst /usr/share/nginx/html/images/

# Debian filesystem
COPY images/debian-9p-rootfs-flat/ /usr/share/nginx/html/images/debian-9p-rootfs-flat/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]