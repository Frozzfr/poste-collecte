# Poste-collecte / Mini-projet évalué

**Script qui permet de collecter les information syteme d'un poste**

---
## Contenu du dépot 

| Élément | Rôle |
|---|---|
|README.md| Présentation du projet|
|.gitignore| Exclu les fichier sensible (log, .env, fichier temporaire) |
| script/etat_systeme.sh | Script qui collecte les données |
| docs/installation.md | Produre de mise en service du raspberry |
| docs/reseau.md | Configuration réseau ( adresse, masque, etc.. )

---
## Procédure d'installation ( résumé )

> La procédure détaillé se trouve dans `docs/installation.md`

- Mettre l'OS du raspberry sur la carte SD à la l'ai de raspberry Pi imager
- Configurer le raspberry
- Cloner le dépot sur le raspberry
- Exécurté le sript

## Exemple d'utilisation

```bash
./scripts/etat_systeme.sh ~/rapports
```

### Saouter Loic

