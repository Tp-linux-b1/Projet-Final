# Projet Final – Atelier Kinetix

Site vitrine et boutique en ligne (HTML, CSS, JavaScript), servi par Apache dans un conteneur Docker et déployé avec GitHub Actions.

## Installation sur un serveur neuf (Ubuntu)

### 1. Installer les outils

```bash
sudo apt update
sudo apt install -y docker.io git curl
sudo usermod -aG docker $USER
```

Déconnectez-vous puis reconnectez-vous pour que le droit Docker soit pris en compte.

### 2. Cloner le projet

```bash
git clone https://github.com/Tp-linux-b1/Projet-Final.git
cd Projet-Final
```

### 3. Créer le domaine local

```bash
echo "127.0.0.1 kinetix.local" | sudo tee -a /etc/hosts
```

Pour y accéder depuis un autre poste, ajoutez dans son fichier hosts la ligne `IP_DU_SERVEUR kinetix.local`.
Avec WSL, le navigateur Windows lit `C:\Windows\System32\drivers\etc\hosts` : ajoutez-y `127.0.0.1 kinetix.local` (éditeur lancé en administrateur).

### 4. Premier déploiement

```bash
bash scripts/deploy.sh
```

Le site est disponible sur [http://kinetix.local:8080](http://localhost:8080/)

## Les scripts

| Script | Rôle |
|--------|------|
| `scripts/deploy.sh` | Construit l'image Docker, remplace le conteneur `site` et le publie sur le port 8080. |
| `scripts/stats.sh` | Lit les logs du conteneur et affiche le nombre de requêtes, les erreurs 404, l'IP la plus active et la page la plus demandée. |

```bash
bash scripts/stats.sh          # conteneur "site" par défaut
bash scripts/stats.sh autre    # un autre conteneur
```

Les statistiques repartent à zéro à chaque déploiement. Sans aucune visite, le script s'arrête avec une erreur.

## GitHub Actions

Les workflows tournent sur un runner auto-hébergé : sur GitHub, **Settings → Actions → Runners → New self-hosted runner**, suivez les commandes jusqu'à `./config.sh`, puis dans le dossier `actions-runner` :

```bash
sudo ./svc.sh install $USER
sudo ./svc.sh start
```

- **Deploy** : à chaque push sur `main`, ou à la main.
- **Stats** : à la main (**Actions → Stats → Run workflow**).

## Qui a fait quoi

D'après l'historique Git :

| Membre | Contributions |
|--------|---------------|
| sofiane rabhi | Contenu du site, scripts `deploy.sh` et `stats.sh`, rangement dans `site/`, `.dockerignore` |
| sandro petret--racca | Création du dépôt et des premiers fichiers du site, `Dockerfile`, passage du déploiement à Docker, workflows GitHub Actions |


## Les screenshots attendus dans le rendu
### Déploiement réussi (`./scripts/deploy.sh`)
![Déploiement réussi](./screenshot/deploy.png)

### Statistiques (`./scripts/stats.sh`)
![Statistiques du conteneur](./screenshot/stats.png)

### Accès via le domaine local (`curl`)
![Réponse de curl sur le domaine local](./screenshot/curl.png)
