FROM python:3.10-slim

# Environment Variables
ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1

ENV PIP_NO_CACHE_DIR=1
ENV GRADIO_PORT=7860

# System dependencies
RUN apt-get update && apt-get install -y \
    git \
    gcc \
    g++ \
    make \
    cmake \
    wget \
    curl \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libgomp1 \
    libgl1 \
    && rm -rf /var/lib/apt/lists/*

# Workdir
WORKDIR /app

# Copy requirements
COPY requirements.txt .

# Install remaining packages
RUN pip install -r requirements.txt

# Copy project files
COPY . .

# Expose Gradio port
EXPOSE 7860

# Default command
CMD ["python", "main.py"]