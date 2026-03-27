FROM listmonk/listmonk:latest

# Install postgresql-client for db parsing
USER root
RUN apk add --no-cache postgresql-client

# Copy config and startup script
COPY config.toml /listmonk/config.toml
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Expose port
EXPOSE 10000

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s \
  CMD wget --no-verbose --tries=1 --spider http://localhost:10000/api/health || exit 1

# Use entrypoint to handle DATABASE_URL
ENTRYPOINT ["/entrypoint.sh"]