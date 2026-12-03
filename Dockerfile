# syntax=docker/dockerfile:1
FROM python:3.8-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    build-essential \
    libxml2-dev \
    libxslt1-dev \
    && rm -rf /var/lib/apt/lists/*

# See .dockerignore: only source and requirements, never .env
WORKDIR /app
COPY requirements.txt .
RUN pip install --upgrade pip setuptools wheel
ENV STATIC_DEPS=true
RUN pip install -r requirements.txt

COPY main.py utils.py galaxy_metadata.py repos_metadata_importer.py ./

RUN useradd --uid 1000 --create-home importer
USER importer

# Database parameters are NOT in the image: pass them at run time with
#   docker run --env-file .env ...
ENTRYPOINT ["python", "/app/main.py"]
CMD ["-l", "DEBUG"]
