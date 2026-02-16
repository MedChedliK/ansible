#!/bin/bash
set -euo pipefail

# ==================================================================
# Script de test des rôles Ansible
# ==================================================================

PROJECT_DIR="/home/compute2/k8s/k8s-ansible"
ROLES=("common" "k8s-master" "k8s-worker" "monitoring" )

echo "════════════════════════════════════════════════════════════"
echo "  Tests des rôles Ansible"
echo "════════════════════════════════════════════════════════════"
echo ""

cd "${PROJECT_DIR}"

# Test de syntaxe
echo "1️⃣  Vérification de la syntaxe..."
for role in "${ROLES[@]}"; do
    echo -n "  - ${role}: "
    if ansible-playbook "roles/${role}/tests/test.yml" --syntax-check &>/dev/null; then
        echo "✅"
    else
        echo "❌"
        ansible-playbook "roles/${role}/tests/test.yml" --syntax-check
    fi
done
echo ""

# Test des métadonnées Galaxy
echo "2️⃣  Vérification des métadonnées Galaxy..."
for role in "${ROLES[@]}"; do
    echo -n "  - ${role}: "
    if [[ -f "roles/${role}/meta/main.yml" ]]; then
        echo "✅ meta/main.yml présent"
    else
        echo "❌ meta/main.yml manquant"
    fi
done
echo ""

# Test du playbook principal
echo "3️⃣  Vérification du playbook principal..."
if [[ -f site.yml ]]; then
    if ansible-playbook site.yml --syntax-check &>/dev/null; then
        echo "  ✅ site.yml : syntaxe OK"
    else
        echo "  ❌ site.yml : erreur de syntaxe"
        ansible-playbook site.yml --syntax-check
    fi
else
    echo "  ⚠️  site.yml non trouvé"
fi
echo ""

echo "════════════════════════════════════════════════════════════"
echo "  Tests terminés !"
echo "════════════════════════════════════════════════════════════"
