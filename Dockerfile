FROM pgvector/pgvector:pg17

USER root

RUN apt-get update && apt-get install -y openssl sudo && rm -rf /var/lib/apt/lists/*

RUN echo "postgres ALL=(root) NOPASSWD: /usr/bin/mkdir, /bin/chown, /usr/bin/openssl, /bin/chmod" > /etc/sudoers.d/postgres

COPY --chmod=755 init-ssl.sh /docker-entrypoint-initdb.d/init-ssl.sh
COPY --chmod=755 wrapper.sh /usr/local/bin/wrapper.sh

USER postgres

ENTRYPOINT ["wrapper.sh"]
CMD ["postgres", "-p", "5432", "-c", "listen_addresses=*"]
