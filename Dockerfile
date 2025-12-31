FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1

# Install essential tools
RUN apt-get update && apt-get install -y curl ca-certificates && rm -rf /var/lib/apt/lists/*

# Copy application code
COPY . /app/

# Install Python packages
RUN pip install -r /app/requirements.txt

# Set working directory
WORKDIR /app


# Create mount point for data
VOLUME ["/data"]

# Default command
CMD ["python", "rss-filter-notify.py", "run", "--suppress-skip-msgs", "--data-dir", "/data", "--interval-hours", "2"]
