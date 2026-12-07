"""Petite application qui compte les visites dans une base PostgreSQL séparée."""
import os

import psycopg
from flask import Flask

app = Flask(__name__)

# Adresse de la base, donnée par une variable d'environnement (voir README.txt)
DSN = os.environ.get("DATABASE_URL", "postgresql://labo:labo@db:5432/labo")


def connexion():
    return psycopg.connect(DSN, connect_timeout=3)


@app.get("/")
def accueil():
    with connexion() as con:   # la transaction est validée à la sortie du bloc
        con.execute("CREATE TABLE IF NOT EXISTS visites (id SERIAL PRIMARY KEY, instant TIMESTAMP DEFAULT now())")
        con.execute("INSERT INTO visites DEFAULT VALUES")
        nombre = con.execute("SELECT COUNT(*) FROM visites").fetchone()[0]
    return f"Visites : {nombre}"


@app.get("/sante")
def sante():
    """Pour le contrôle de santé (healthcheck) : 200 si la base répond, 503 sinon."""
    try:
        with connexion() as con:
            con.execute("SELECT 1")
        return "ok", 200
    except psycopg.Error:
        return "base indisponible", 503


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
