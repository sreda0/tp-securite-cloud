from fastapi import FastAPI
import os

app = FastAPI()

# Consigne 2 : La faille de sécurité est ici. 
# Le secret est lu depuis une variable d'environnement non protégée.
SECRET_KEY = os.getenv("MY_SECRET", "CeciEstUnSecretEnDurDansLeCode")

@app.get("/secret-check")
def check_secret():
    """Endpoint demandé par la consigne 1 du TP"""
    return {
        "status": "success", 
        "message": "API opérationnelle",
        "secret_found": SECRET_KEY
    }
