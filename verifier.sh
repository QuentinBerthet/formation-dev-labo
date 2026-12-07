#!/usr/bin/env bash
# =====================================================================
# Vérifie que ton codespace est prêt pour les exercices.
# Lancer dans le terminal de VS Code :   bash verifier.sh
# Chaque ligne affiche OK ou ÉCHEC. À la fin : un résumé.
# =====================================================================

export LC_ALL=C.UTF-8

ok=0
echecs=0

verif() {
  # verif "Nom du test" commande arguments...
  local nom="$1"; shift
  local sortie premiere
  if sortie=$("$@" 2>&1); then
    premiere=$(printf '%s' "$sortie" | head -n 1 | cut -c1-60)
    # Alignement en caractères (printf compte les octets, faux avec les accents)
    local espaces=$((38 - ${#nom})); [ "$espaces" -lt 1 ] && espaces=1
    printf '  OK     %s%*s%s\n' "$nom" "$espaces" '' "${premiere:-accès OK}"
    ok=$((ok + 1))
  else
    printf '  ÉCHEC  %s\n' "$nom"
    printf '%s\n' "$sortie" | tail -n 3 | sed 's/^/           /'
    echecs=$((echecs + 1))
  fi
}

page_repond() {
  # Ouvre http://127.0.0.1:<port> et réussit si la page répond (code 200)
  python3 - "$1" <<'PY'
import sys, time, urllib.request
for _ in range(20):
    try:
        with urllib.request.urlopen(f"http://127.0.0.1:{sys.argv[1]}", timeout=3) as r:
            print(f"la page répond (code {r.status})")
            sys.exit(0)
    except Exception:
        time.sleep(1)
print("la page ne répond pas")
sys.exit(1)
PY
}

echo
echo "=== 1. Les outils"
verif "Python"                     python3 --version
verif "Git"                        git --version
verif "Docker (commande)"          docker --version
verif "Docker (moteur démarré)"    docker info --format 'moteur Docker {{.ServerVersion}}'
verif "Docker Compose"             docker compose version

echo
echo "=== 2. Internet depuis le codespace"
verif "Bibliothèques Python (PyPI)" python3 -m pip download flask --no-deps --quiet -d /tmp/verif-pip
bonjour_docker() {
  # Affiche la ligne « Hello from Docker! » (et pas « Unable to find image… », qui est normal)
  docker run --rm hello-world 2>&1 | grep -m1 "Hello from Docker"
}
verif "Images Docker (Docker Hub)"  bonjour_docker

echo
echo "=== 3. Construire et lancer une image (comme dans les exercices M5)"
construire() {
  docker build --quiet -t verif-formation - >/dev/null <<'DOCKERFILE' && echo "image verif-formation construite"
FROM python:3.12-slim
CMD ["python", "-m", "http.server", "80"]
DOCKERFILE
}

lancer() {
  docker rm -f verif-web >/dev/null 2>&1
  docker run -d --name verif-web -p 8080:80 verif-formation >/dev/null && echo "conteneur verif-web démarré"
}

verif "Construire une image"                 construire
verif "Lancer un conteneur sur le port 8080" lancer
verif "Ouvrir la page du conteneur"          page_repond 8080

echo
echo "=== 4. À vérifier avec tes yeux"
echo "  Une notification de VS Code propose d'ouvrir le port 8080 dans le navigateur"
echo "  (sinon : onglet « Ports » en bas, puis l'icône globe sur la ligne 8080)."
echo "  Ouvre-la : tu dois voir une liste de fichiers (« Directory listing »)."
read -r -p "  Appuie sur Entrée quand c'est vérifié pour nettoyer... " _

docker rm -f verif-web >/dev/null 2>&1
docker rmi verif-formation >/dev/null 2>&1
rm -rf /tmp/verif-pip

echo
if [ "$echecs" -eq 0 ]; then
  echo "=== RÉSULTAT : tout est prêt ($ok vérifications réussies). Tu peux commencer les exercices."
else
  echo "=== RÉSULTAT : $echecs vérification(s) en échec sur $((ok + echecs))."
  echo "    Fais une capture de cet écran et envoie-la à ton responsable."
fi
echo
