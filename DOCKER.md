# Bangla TTS Docker Setup

This project contains Bangla Text-to-Speech (TTS) and Automatic Speech Recognition (ASR) capabilities.

## Prerequisites

- Docker
- Docker Compose (optional, but recommended)

## Building the Docker Image

```bash
docker build -t bangla-tts .
```

## Running with Docker Compose (Recommended)

1. **First-time setup**: Download the model files
   ```bash
   # Make sure models are in the models/female/ directory
   # The container will use the mounted volume
   ```

2. **Run the TTS script**:
   ```bash
   docker-compose run --rm bangla-tts
   ```

3. **Run a custom script**:
   ```bash
   docker-compose run --rm bangla-tts python asr.py
   ```

## Running with Docker

```bash
# Run TTS script
docker run --rm \
  -v $(pwd)/models:/app/models \
  -v $(pwd)/logs:/app/logs \
  bangla-tts

# Run ASR script
docker run --rm \
  -v $(pwd)/models:/app/models \
  -v $(pwd)/logs:/app/logs \
  bangla-tts python asr.py

# Interactive shell
docker run --rm -it \
  -v $(pwd)/models:/app/models \
  -v $(pwd)/logs:/app/logs \
  bangla-tts /bin/bash
```

## Volume Mounts

- `./models:/app/models` - Model files directory
- `./logs:/app/logs` - Output audio files directory

## Model Files

The models are downloaded to the `models/` directory. Make sure you have:
- `models/female/pytorch_model.pth` (952MB)
- `models/female/config.json`

## Output

Generated audio files will be saved in the `logs/` directory, which is mounted to your host machine.

## Notes

- The container runs in CPU mode by default (no CUDA required)
- Model files are persisted via Docker volumes
- Generated audio files are accessible on the host machine
