# Utilise une image Python légère
FROM python:3.10-slim

# Définit le dossier de travail dans le conteneur
WORKDIR /app

# Installe les bibliothèques nécessaires pour l'API
RUN pip install fastapi uvicorn

# Copie ton fichier main.py dans le conteneur
COPY main.py .

# Commande pour lancer l'API sur le port 8000 (Consigne 3.d)
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
