# Labo Dev – Formation stagiaires

Ce dépôt te donne une **machine de travail dans ton navigateur**, avec Python, Git et Docker
déjà installés. Tu n'as rien à installer sur ton ordinateur.

Il sert aux exercices pratiques qui demandent Docker, un pipeline, un laboratoire isolé ou un accès Internet libre :

| Dossier | Exercice |
|---|---|
| `exercices/M5-01-conteneuriser` | DEV-P-M5-01 · Conteneuriser une application web |
| `exercices/M5-02-compose` | DEV-P-M5-02 · Orchestrer une application et sa base |
| `exercices/M5-03-image-allegee` | DEV-P-M5-03 · Réduire les risques d'une image |
| `exercices/X5-01-pipeline` | DEV-P-X5-01 · Créer un pipeline de validation |
| `exercices/X3-01-audit-application` | DEV-P-X3-01 · Auditer une application de lab |
| `exercices/X5-03-dependances` | DEV-P-X5-03 · Contrôler la qualité des dépendances |

Les consignes complètes, les critères de réussite et le rendu restent dans l'application
**Formation stagiaires**. Ici, tu as seulement les fichiers de départ et ta machine de travail.

---

## 1. Préparer ta machine (une seule fois)

1. **Crée un compte GitHub** sur [github.com](https://github.com) (gratuit), si tu n'en as pas.
2. En haut de cette page, clique sur **Use this template → Create a new repository**.
    - *Owner* : ton compte.
    - *Repository name* : `labo-dev` par exemple.
    - *Private* : c'est bien, ton travail n'est visible que par toi.
3. Dans **ta** copie du dépôt (pas dans celle-ci), clique sur **Code → onglet Codespaces →
   Create codespace on main**.
4. Attends 1 à 3 minutes : VS Code s'ouvre dans ton navigateur.
5. Dans le terminal en bas de VS Code, tape :

    ```
    bash verifier.sh
    ```

    Tout doit être **OK**. Sinon, fais une capture et envoie-la à ton responsable.

## 2. Travailler sur un exercice

- Ouvre le dossier de l'exercice dans l'explorateur à gauche et lis son `LISEZ-MOI.txt`.
- Le terminal est en bas. S'il est fermé : menu **☰ → Terminal → New Terminal**.
- Pour aller dans un dossier : `cd exercices/M5-01-conteneuriser/mini_app`.

**Voir ton application dans le navigateur**

Quand ton application ou ton conteneur écoute sur un port (5000, 8080…), VS Code affiche
une notification **Open in Browser**. Sinon : onglet **Ports** en bas, puis l'icône globe.

> Les consignes parlent parfois de `http://127.0.0.1:5000`. Dans un codespace, c'est cette
> adresse transmise par VS Code qui la remplace. Dans le terminal, `curl http://127.0.0.1:5000`
> fonctionne normalement.

**Enregistrer ton travail**

Ton codespace peut être supprimé après un moment sans utilisation. Ton travail n'est en
sécurité que dans ton dépôt GitHub. Enregistre-le souvent :

```
git add .
git commit -m "M5-01 : Dockerfile de l'application"
git push
```

Tu peux aussi le faire avec l'icône **Source Control** à gauche (troisième icône).

## 3. Les règles de ta machine

- **Elle s'arrête toute seule** après 30 minutes sans activité. Rien n'est perdu : rouvre-la
  depuis **Code → Codespaces** sur ta copie du dépôt.
- **Arrête-la toi-même en fin de journée** : sur [github.com/codespaces](https://github.com/codespaces),
  menu **…** de ton codespace → **Stop codespace**. Ça économise ton temps gratuit.
- **Temps gratuit** : environ 60 heures par mois sur une machine à 2 cœurs. C'est largement assez
  pour ces exercices. Ne choisis pas une machine plus grosse.
- **Une seule machine à la fois** : rouvre toujours la même, n'en crée pas une nouvelle à chaque fois.

## 4. Interdit dans ce dépôt

- **Aucune vraie donnée** : pas de nom de vrai client, de vrai e-mail, de document de l'entreprise.
- **Aucun vrai mot de passe ni clé** : les mots de passe des exercices (`labo`, `FAUX_SECRET_DE_LABO`)
  sont des valeurs de laboratoire.

## 5. Pour l'exercice X5-01 (pipeline)

Les pipelines GitHub Actions se trouvent dans le dossier `.github/workflows/` **à la racine
du dépôt** (pas dans le dossier de l'exercice). Tu le crées toi-même. Après un `git push`,
le résultat apparaît dans l'onglet **Actions** de ta copie du dépôt sur GitHub.

## 6. Pour l'exercice X3-01 (application vulnérable)

L'application de `exercices/X3-01-audit-application` est **volontairement non sécurisée**. Elle tourne
seulement dans ton codespace, sur `127.0.0.1` : la page que VS Code t'ouvre n'est visible que par toi.
Ne la lance jamais sur ton ordinateur ni sur le réseau de l'entreprise, et ne change pas `127.0.0.1`.

## 7. Fin du stage

Ton compte et ton dépôt t'appartiennent : tu peux les garder pour montrer ton travail.
Pense juste à supprimer ton codespace sur [github.com/codespaces](https://github.com/codespaces).
