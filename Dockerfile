# Agentic OS - server image
#   docker build -t agentic-os .
#   docker run -p 8000:8000 --env-file .env -v agentic_os_data:/data agentic-os
FROM python:3.11-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    AGENTIC_OS_WORKSPACE=/data

# Install the package first (small layer, cached well)
COPY pyproject.toml README.md ./
COPY agentic_os ./agentic_os
RUN pip install --no-cache-dir .

# Company org chart (override by mounting your own company.yaml)
COPY company.yaml ./

# Persistent workspace: mount a volume here
RUN mkdir -p /data
VOLUME /data

EXPOSE 8000

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s \
  CMD python -c "import httpx; httpx.get('http://localhost:8000/api/status', timeout=4)" || exit 1

CMD ["agentic-os", "serve", "--host", "0.0.0.0", "--port", "8000"]
