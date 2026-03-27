FROM listmonk/listmonk:latest

# Copy config file
COPY config.toml /listmonk/config.toml

# Expose port
EXPOSE 10000

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s \
  CMD wget --no-verbose --tries=1 --spider http://localhost:10000/api/health || exit 1

# Start listmonk
CMD ["./listmonk", "--config", "/listmonk/config.toml"]
