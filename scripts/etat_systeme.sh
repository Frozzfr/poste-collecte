#!/bin/bash
# Usage : ./etat_systeme.sh <dossier_destination>

# Le dossier de destination est le premier argument
dossier="$1"

# Vérifie que le dossier existe et qu'on peut écrire dedans
if [ ! -d "$dossier" ] || [ ! -w "$dossier" ]; then
    echo "Erreur : '$dossier' n'existe pas ou n'est pas accessible en écriture." >&2
    exit 1
fi

# Fichier de rapport horodaté etat_AAAAMMJJ_HHMMSS.txt
horodatage="$(date +%Y%m%d_%H%M%S)"
rapport="${dossier%/}/etat_${horodatage}.txt"

# Passerelle du pc
passerelle="$(ip route show default | awk '{print $3; exit}')"


section() {
    echo
    echo "===== $1 ====="
}

# Teste un ping (1 paquet, 2 s max) et affiche OK ou ÉCHEC
test_ping() {
    if ping -c 1 -W 2 "$2" > /dev/null 2>&1; then
        echo "$1 ($2) : OK"
    else
        echo "$1 ($2) : ÉCHEC"
    fi
}

# Rédaction du rapport 
{
    echo "Rapport d'état du poste de collecte"

    section "Identification"
    echo "Nom d'hôte    : $(hostname)"
    echo "Utilisateur   : $(whoami)"
    echo "Date          : $(date '+%d/%m/%Y %H:%M:%S')"
    echo "Architecture  : $(uname -m)"

    section "Système"
    echo "Noyau         : $(uname -r)"
    echo "Fonctionnement: $(uptime -p)"

    section "Ressources"
    echo "--- Espace disque ---"
    df -h /
    echo
    echo "--- Mémoire ---"
    free -h

    section "Réseau"
    echo "--- Adresses IP ---"
    ip -brief address show
    echo
    echo "Passerelle    : ${passerelle:-aucune}"
    echo "Serveurs DNS  :"
    grep '^nameserver' /etc/resolv.conf | awk '{print "  " $2}'

    section "Connectivité"
    if [ -n "$passerelle" ]; then
        test_ping "Passerelle" "$passerelle"
    else
        echo "Passerelle : ÉCHEC (aucune passerelle configurée)"
    fi
    
    test_ping "Internet" "1.1.1.1"
    if getent hosts debian.org > /dev/null 2>&1; then
        echo "DNS (résolution de debian.org) : OK"
    else
        echo "DNS (résolution de debian.org) : ÉCHEC"
    fi

    section "Processus (top 5 mémoire)"
    ps -eo pid,user,%mem,%cpu,comm --sort=-%mem | head -n 6
} > "$rapport"

# Vérifie que le rapport a bien été écrit
if [ ! -s "$rapport" ]; then
    echo "Erreur : impossible d'écrire le rapport '$rapport'." >&2
    exit 1
fi

# Affiche le chemin du rapport créé et termine avec succès
echo "Rapport créé : $rapport"
exit 0
