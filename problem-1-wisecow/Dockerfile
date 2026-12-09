
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash fortune-mod fortunes-min cowsay netcat-openbsd ca-certificates \
    && rm -rf /var/lib/apt/lists/*

ENV PATH="/usr/games:${PATH}"

RUN groupadd -g 10001 wisecow && \
    useradd -r -u 10001 -g wisecow -s /usr/sbin/nologin wisecow && \
    mkdir -p /app /tmp/wisecow && \
    chown -R wisecow:wisecow /app /tmp/wisecow

COPY wisecow.sh /app/wisecow.sh

RUN chmod 755 /app/wisecow.sh

WORKDIR /tmp/wisecow

USER 10001:10001

EXPOSE 4499

CMD ["/bin/bash", "/app/wisecow.sh"]
