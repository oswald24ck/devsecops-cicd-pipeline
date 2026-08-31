# Use a lightweight Python image
FROM python:3.12-slim

# Prevent Python from writing .pyc files
ENV PYTHONDONTWRITEBYTECODE=1

# Ensure Python output is sent directly to the terminal
ENV PYTHONUNBUFFERED=1

# Create a non-root user
RUN groupadd --system appgroup && \
    useradd --system --gid appgroup appuser

# Set working directory
WORKDIR /app

# Copy requirements first for better Docker layer caching
COPY app/requirements.txt .

# Upgrade pip and install dependencies
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY app/ .

# Change ownership of application files
RUN chown -R appuser:appgroup /app

# Run container as non-root user
USER appuser

# Expose application port
EXPOSE 8080

# Start the application
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app:app"]