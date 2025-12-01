# Use Python 3.10 as base image
FROM python:3.10-slim-bullseye

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    wget \
    build-essential \
    libsndfile1 \
    ffmpeg \
    mecab \
    libmecab-dev \
    mecab-ipadic-utf8 \
    espeak-ng \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements file
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the Bangla_TTS repository
COPY Bangla_TTS/ /app/Bangla_TTS/

# Copy the application scripts
COPY bangla_tts.py .
COPY patch_tts.py .
COPY asr.py .

# Create necessary directories
RUN mkdir -p logs models

# Set environment variable for espeak library
ENV PHONEMIZER_ESPEAK_LIBRARY=/usr/lib/x86_64-linux-gnu/libespeak-ng.so

# Set Python path to include Bangla_TTS
ENV PYTHONPATH=/app:$PYTHONPATH

# Default command
CMD ["python", "bangla_tts.py"]
