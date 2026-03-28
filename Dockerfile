FROM scratch AS builder

ADD alpine-minirootfs-3.23.3-x86_64.tar /

ARG VERSION=1.0

WORKDIR /app

COPY index.html .

RUN /bin/sh -c "apk add --no-cache sed"

RUN /bin/sh -c 'IP=$(hostname -i) && \
HOST=$(hostname) && \
sed "s/{{IP}}/$IP/g; s/{{HOSTNAME}}/$HOST/g; s/{{VERSION}}/$VERSION/g" index.html > index_final.html'

FROM nginx:alpine

COPY --from=builder /app/index_final.html /usr/share/nginx/html/index.html

EXPOSE 80

HEALTHCHECK --interval=10s --timeout=3s CMD curl -f http://localhost || exit 1