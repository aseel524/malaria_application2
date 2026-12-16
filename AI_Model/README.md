

# Malaria Detection API

## Overview
A REST API built with FastAPI that uses a trained TensorFlow Lite model to classify cell images into:
- Parasitized
- Uninfected

## Requirements
- Python 3.12 or newer
- pip

## Installation

1. Extract the project folder.
2. Open a terminal inside the project folder.
3. Create a virtual environment:

```bash
python3 -m venv venv
```

4. Activate it:

Linux / macOS:
```bash
source venv/bin/activate
```

Windows:
```bash
venv\Scripts\activate
```

5. Install dependencies:

```bash
pip install -r requirements.txt
```

## Run the API

```bash
python -m uvicorn main:app --host 0.0.0.0 --port 8000
```

## API Documentation

Open:

http://127.0.0.1:8000/docs

## Prediction Endpoint

POST /predict

- Method: POST
- Input: Image file
- Output: Prediction and confidence

Example response:

```json
{
  "prediction": "Uninfected",
  "confidence": 96.66
}
```

## Model Information

- Input size: 224 × 224
- Image format: RGB
- Preprocessing: Resize to 224 × 224 and divide pixel values by 255.
- Output activation: Sigmoid
- Classification threshold: 0.5

## Important Note

This project is an educational image-classification system,
not a medical diagnostic tool.
