#syntax=docker/dockerfile:1.4
FROM scratch AS builder

ADD alpine-minirootfs-3.23.3-x86_64.tar /

ARG VERSION=1.0

WORKDIR /app

RUN apk add --no-cache git openssh sed

RUN mkdir -p -m 0700 ~/.ssh && \
ssh-keyscan github.com >> ~/.ssh/known_hosts

RUN --mount=type=ssh \
git clone git@github.com:Leprex24/pawcho6.git .

RUN IP=$(hostname -i) && \
HOST=$(hostname) && \
sed "s/{{IP}}/$IP/g; s/{{HOSTNAME}}/$HOST/g; s/{{VERSION}}/$VERSION/g" index.html > index_final.html

FROM nginx:alpine

RUN apk add --no-cache curl

COPY --from=builder /app/index_final.html /usr/share/nginx/html/index.html

EXPOSE 80

HEALTHCHECK --interval=10s --timeout=3s CMD curl -f http://localhost || exit 1