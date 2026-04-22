FROM python:3.10-slim

WORKDIR /app

# Upgrade pip first
RUN pip install --upgrade pip --no-cache-dir

# Copy requirements
COPY requirements.txt .

# Install dependencies with longer timeout and retries
RUN pip install --default-timeout=100 --retries=5 --no-cache-dir -r requirements.txt

# Copy app code
COPY . .

EXPOSE 8000

CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]