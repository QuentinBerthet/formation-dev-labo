Application Flask (port 5000) + base PostgreSQL dans deux conteneurs séparés.

Réglages attendus :
- service "app" : construit avec ton Dockerfile, variable DATABASE_URL=postgresql://labo:labo@db:5432/labo
- service "db" : image officielle postgres:16, variables POSTGRES_USER=labo, POSTGRES_PASSWORD=labo, POSTGRES_DB=labo
- un volume pour /var/lib/postgresql/data (les visites doivent survivre à un redémarrage)
- un réseau interne : la base n'expose aucun port vers l'ordinateur
- des contrôles de santé : pg_isready pour la base, la route /sante pour l'application

Vérification : http://127.0.0.1:5000 affiche un compteur qui continue après
docker compose down puis docker compose up -d.
Ces mots de passe sont des valeurs de laboratoire : jamais en production.
