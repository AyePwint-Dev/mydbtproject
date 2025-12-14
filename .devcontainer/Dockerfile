FROM mcr.microsoft.com/devcontainers/python:3.11

# Set working directory
WORKDIR /workspace

# Install system dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        git \
        curl \
        unzip \
        nano \
        build-essential \
        ca-certificates \
        && rm -rf /var/lib/apt/lists/*

# Install DuckDB CLI
RUN curl -L https://github.com/duckdb/duckdb/releases/download/v1.0.0/duckdb_cli-linux-amd64.zip -o duckdb.zip \
    && unzip duckdb.zip -d /usr/local/bin \
    && chmod +x /usr/local/bin/duckdb \
    && rm duckdb.zip

# Install dbt & DuckDB adapter
RUN pip install --no-cache-dir \
    dbt-core \
    dbt-duckdb \
    duckdb \
    pandas \
    pyarrow \
    jinja2 \
    plotly \
    geopandas \
    shapely

# Optional: Install jupyter
RUN pip install jupyterlab

# Default shell
SHELL ["/bin/bash", "-c"]
