from fastapi import FastAPI, UploadFile, File, Form
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles
from fastapi.responses import JSONResponse
import uvicorn
import shutil
import os
from detection import detect_fatigue
import datetime
import pygame

# Initialiser FastAPI
app = FastAPI()

# Configurer CORS (accès pour application mobile)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # A changer par l'IP de ton app mobile si nécessaire
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Initialiser pygame pour le son
pygame.mixer.init()
pygame.mixer.music.load("music.wav")

# S'assurer que le dossier images existe
os.makedirs("images", exist_ok=True)
app.mount("/images", StaticFiles(directory="images"), name="images")

@app.post("/predict")
async def predict(image: UploadFile = File(...), userId: str = Form(...)):
    try:
        # Enregistrer l'image reçue
        filename = f"images/{image.filename}"
        with open(filename, "wb") as buffer:
            shutil.copyfileobj(image.file, buffer)

        # Faire la détection
        result = detect_fatigue(filename)

        # Jouer le son si détection anormale
        if result != "NORMAL":
            if not pygame.mixer.music.get_busy():
                pygame.mixer.music.play()

        # Retourner la réponse
        return JSONResponse(content={
            "status": "success",
            "prediction": result,
            "filename": filename,
            "userId": userId,
            "timestamp": datetime.datetime.now().isoformat()
        })

    except Exception as e:
        # Gestion des erreurs (toujours retourner quelque chose pour éviter blocage Flutter)
        return JSONResponse(content={
            "status": "error",
            "message": str(e),
            "prediction": "ERROR",
            "timestamp": datetime.datetime.now().isoformat()
        })

# Démarrer le serveur uniquement si ce fichier est exécuté directement
if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=5000)
