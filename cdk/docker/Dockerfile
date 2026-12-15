# Build context is the repository root (see cdk/lib/aspmed-stack.ts).
# The base image comes from the Amazon ECR Public mirror of the Docker official images, which
# does not rate-limit anonymous pulls the way Docker Hub does.
FROM --platform=linux/arm64 public.ecr.aws/docker/library/python:3.12-slim@sha256:d85015f061f0c189e6cc615135bf107d344b9eedcfaaf9d13c45aca0377c6a35

# The pinned image can lag Debian security repositories. Apply all available security/stable
# updates during the image build, then verify the resulting package set with ECR scanning.
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

COPY cdk/uv-bootstrap-requirements.txt /tmp/uv-bootstrap-requirements.txt
RUN pip install --no-cache-dir --only-binary=:all: --require-hashes \
      -r /tmp/uv-bootstrap-requirements.txt \
    && rm /tmp/uv-bootstrap-requirements.txt \
    && useradd --create-home --uid 10001 app

WORKDIR /app
COPY pyproject.toml uv.lock README.md ./
COPY src ./src
ENV UV_PROJECT_ENVIRONMENT=/app/.venv UV_LINK_MODE=copy PATH=/app/.venv/bin:$PATH
RUN uv sync --frozen --no-dev --extra web

# The theories (`asp/<id>.lp` and `asp/<id>.roles.json`) and the questions written from each
# page, which the page offers as examples. A tab appears for each `asp/<id>.lp`.
COPY asp/*.lp asp/*.roles.json asp/*.build.json asp/*.quality.json ./asp/
COPY data/qa/*.jsonl ./data/qa/
COPY data/sentences/*.decontext.jsonl ./data/sentences/
COPY data/medicine_pages.json ./data/
RUN find asp -name "*.v[0-9]*" -delete && chown -R app:app /app

USER app
ENV ASPMED_LLM=bedrock PYTHONUNBUFFERED=1
EXPOSE 8000
CMD ["uvicorn", "aspmed.web.app:app", "--host", "0.0.0.0", "--port", "8000"]
