FROM python:3.13-alpine@sha256:b47659d21a60135f52f162f9a9234784dcef99bdbaf6cd57c8486bfd0eddb29d
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app
COPY sync.py /app/sync.py
RUN mkdir -p /data && chown 10001:10001 /data
USER 10001:10001
HEALTHCHECK --interval=60s --timeout=10s --start-period=90s --retries=3 CMD ["python", "/app/sync.py", "--healthcheck"]
ENTRYPOINT ["python", "-u", "/app/sync.py"]
