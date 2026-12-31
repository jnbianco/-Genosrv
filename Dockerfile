FROM oven/bun:1-alpine

WORKDIR /srv

# Installe le paquet officiel et copie le serveur intégré
RUN bun add genosdb && \
    cp node_modules/genosdb/dist/genossrv.min.js . && \
    mkdir -p /srv/data

ENV GDB_DB_PATH=/srv/data/data.sqlite
ENV GDB_RELAY=1

# Remplacez "ma-super-base" par le nom exact utilisé dans gdb("...")
CMD ["sh", "-c", "bun genossrv.min.js ecot"]
