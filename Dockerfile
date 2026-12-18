FROM python:3.11-slim

WORKDIR /app

# Install dependencies first for layer caching
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Create and switch to a non-root user
RUN useradd --create-home appuser
USER appuser

# Copy application code
COPY main.py .

CMD ["python", "main.py"]
