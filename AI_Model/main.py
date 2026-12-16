
from fastapi import FastAPI, UploadFile, File, HTTPException
from ai_edge_litert.interpreter import Interpreter
from PIL import Image
import numpy as np
import io

app = FastAPI(title="Malaria Detection API")

# Load the trained model
interpreter = Interpreter(
    model_path="malaria_best_model.tflite"
)

interpreter.allocate_tensors()

input_details = interpreter.get_input_details()
output_details = interpreter.get_output_details()

print("Model loaded successfully!")
 
@app.post("/predict")
async def predict(file: UploadFile = File(...)):
    try:
        # Read uploaded image
        contents = await file.read()
        image = Image.open(io.BytesIO(contents)).convert("RGB")

        # Resize image
        image = image.resize((224, 224))

        # Convert image to array
        image_array = np.array(image, dtype=np.float32)

        # Normalize pixel values
        image_array = image_array / 255.0

        # Add batch dimension
        image_array = np.expand_dims(image_array, axis=0)

        # Run model prediction
        interpreter.set_tensor(
            input_details[0]['index'],
            image_array
        )

        interpreter.invoke()

        prediction = interpreter.get_tensor(
            output_details[0]['index']
        )[0][0]

        # Determine predicted class
        if prediction >= 0.5:
            label = "Uninfected"
            confidence = prediction
        else:
            label = "Parasitized"
            confidence = 1 - prediction

        return {
            "prediction": label,
            "confidence": round(float(confidence) * 100, 2)
        }

    except Exception:
        raise HTTPException(
            status_code=400,
            detail="Invalid image"
        )
