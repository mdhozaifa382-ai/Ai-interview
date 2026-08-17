# Production Dockerfile for AI Interview Practice SaaS Platform
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=8000

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    sqlite3 \
    && rm -rf /var/lib/apt/lists/*

# Copy project requirements
COPY pyproject.toml .

# Install Python dependencies
RUN pip install --no-cache-dir fastapi uvicorn requests pydantic python-dotenv jinja2 PyPDF2 pdfplumber gunicorn

# Copy application source code
COPY . .

# Create data directory for SQLite persistence
RUN mkdir -p /app/data

# Initialize database schema
RUN python -m app.database

# Expose port
EXPOSE 8000

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:8000/api/payments/plans || exit 1

# Start production application server with 4 workers
CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000} --workers 4"]
