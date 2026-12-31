FROM oven/bun:1-alpine

WORKDIR /srv

# Télécharge la dernière version officielle de GenosSRV
RUN apk add --no-cache curl && \
    curl -L https://githubusercontent.com -o genossrv.min.js && \
    mkdir -p /srv/data

# Active le relais WebSocket/signalisation intégré (stockage temporaire en conteneur)
ENV GDB_DB_PATH=/srv/data/data.sqlite
ENV GDB_RELAY=1

# Render injecte automatiquement la variable $PORT au démarrage
CMD ["sh", "-c", "bun genossrv.min.js ecot"]
