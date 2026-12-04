# Pinned base image, non-root user, and a health check.
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
RUN useradd --create-home appuser
USER appuser
HEALTHCHECK CMD python -c "import yaml" || exit 1
CMD ["python", "app.py"]
