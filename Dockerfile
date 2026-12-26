FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    LUCIDARR_CONFIG=/config/config.ini \
    LUCIDADL_HOME=/data

WORKDIR /app

COPY pyproject.toml README.md LICENSE ./
COPY lucidadl ./lucidadl

RUN pip install --no-cache-dir . \
    && useradd --system --home-dir /data --shell /usr/sbin/nologin lucidarr \
    && mkdir -p /config /data \
    && chown -R lucidarr:lucidarr /data /config

USER lucidarr

VOLUME ["/data", "/config"]

EXPOSE 8787

ENTRYPOINT ["lucida"]
CMD ["lucidarr"]
