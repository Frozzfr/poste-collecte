# Poste-collecte / Procédure d'installation

**Mise en service complète du Raspberry Pi, de la carte SD vierge jusqu'au script opérationnel**

---
## Matériel et prérequis

| Élément | Détail |
|---|---|
| Raspberry Pi | Avec son alimentation officielle |
| Carte microSD | lecteur de carte pour le PC |
| Câble Ethernet | Relié au réseau du local technique |
| PC du technicien | Avec Raspberry Pi Imager, un terminal et un client SSH (`ssh`) |
| Compte GitHub | Avec accès au dépôt `Frozzfr/poste-collecte` |


| Valeur | Signification | Exemple |
|---|---|---|
| `<HOTE>` | Nom d'hôte du Raspberry Pi | `poste-collecte` |
| `<UTILISATEUR>` | Compte créé sur le Raspberry Pi | `technicien` |
| `<IP_DU_PI>` | Adresse IP du Raspberry Pi (voir `docs/reseau.md`) | `projet-1@projet-1.local` |

---
## Étape 1 — Préparer la carte SD (sur le PC)

1. Télécharger et installer **Raspberry Pi Imager** : https://www.raspberrypi.com/software/
2. Insérer la carte microSD dans le PC
3. Dans Raspberry Pi Imager :
   - **Appareil** : choisir le modèle de Raspberry Pi
   - **Stockage** : sélectionner la carte microSD
4. Cliquer sur **Suivant** puis **Modifier réglages** et renseigner :

| Onglet | Réglage | Valeur |
|---|---|---|
| Général | Nom d'hôte | `<HOTE>` |
| Général | Nom d'utilisateur / mot de passe | `<UTILISATEUR>` + un mot de passe |
| Général | Fuseau horaire / clavier | `Europe/Paris` / `fr` |
| Services | Activer SSH | ✅ **Utiliser un mot de passe pour l'authentification**|

> Puis valider, confirmer l'effacement de la carte et attendre la fin de l'écriture et de la vérification

---
## Étape 2 — Premier démarrage

1. Insérer la carte microSD dans le Raspberry Pi
2. Brancher le câble Ethernet, **puis** l'alimentation

---
## Étape 3 — Trouver le Raspberry Pi et s'y connecter (sur le PC)

Tester d'abord avec le nom d'hôte :

```bash
ping -c 3 <HOTE>.local
```

Se connecter :

```bash
ssh <UTILISATEUR>@<IP_DU_PI>
```

> Saisir le mot de passe défini dans Raspberry Pi Imager à l'étape 1. Il n'est volontairement
> pas écrit dans cette documentation : le communiquer au technicien par un autre canal.

---
## Étape 4 — Mettre à jour le système (sur le Raspberry Pi)

```bash
sudo apt update
sudo apt full-upgrade -y
sudo apt install -y git
```

---
## Étape 5 — Cloner le dépôt (sur le Raspberry Pi)

1. Générer une clé SSH **propre au Raspberry Pi** :

```bash
ssh-keygen -t ed25519 -C "<HOTE>"
cat ~/.ssh/id_ed25519.pub
```

1. Sur GitHub : dépôt `poste-collecte` → Settings → Deploy keys → Add deploy key, coller la clé publique affichée

2.

```bash
ssh -T git@github.com
git clone git@github.com:Frozzfr/poste-collecte.git ~/poste-collecte
```

---
## Étape 6 — Rendre le script éxécutable sur le Raspberry Pi

```bash
cd ~/poste-collecte
chmod +x scripts/etat_systeme.sh
mkdir -p ~/rapports
./scripts/etat_systeme.sh ~/rapports
```

Résultat attendu :

```
Rapport créé : /home/<UTILISATEUR>/rapports/etat_AAAAMMJJ_HHMMSS.txt
```

Afficher le rapport :

```bash
cat ~/rapports/etat_*.txt
```

---
## Étape 7 — Rapatrier un rapport sur le PC

```bash
scp <UTILISATEUR>@<IP_DU_PI>:~/rapports/etat_*.txt .
cat etat_*.txt
```

### Saouter Loic
