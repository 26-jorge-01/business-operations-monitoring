FROM python:3.11-slim

# Install system dependencies for psycopg2 and other tools
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/dagster/app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .
RUN pip install -e .

# Set Dagster environment variables
ENV DAGSTER_HOME=/opt/dagster/dagster_home

EXPOSE 3000

# The entrypoint is handled by docker-compose (dagster-webserver or dagster-daemon)
