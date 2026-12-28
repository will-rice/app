FROM ghcr.io/astral-sh/uv:0.14.0-python3.13-trixie-slim

WORKDIR /app

COPY pyproject.toml uv.lock README.md ./
COPY src ./src

RUN uv sync --locked

CMD ["uv", "run", "--no-sync", "app"]
