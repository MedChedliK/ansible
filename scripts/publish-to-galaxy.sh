#!/bin/bash
set -euo pipefail

# ==================================================================
# Script de publication sur Ansible Galaxy
# ==================================================================

GITHUB_USER="MedChedliK"
GITHUB_REPO="k8s-ansible"
VERSION="1.0.0"

echo "════════════════════════════════════════════════════════════"
echo "  Publication sur Ansible Galaxy"
echo "════════════════════════════════════════════════════════════"
echo ""

# Vérifications préalables
echo "1️⃣  Vérifications..."

if ! command -v ansible-galaxy &> /dev/null; then
    echo "❌ ansible-galaxy n'est pas installé"
    exit 1
fi

if ! git remote -v | grep -q "github.com"; then
    echo "❌ Pas de remote GitHub configuré"
    exit 1
fi

echo "✅ Prérequis OK"
echo ""

# Vérifier que tout est commité
echo "2️⃣  Vérification Git..."

if [[ -n $(git status -s) ]]; then
    echo "⚠️  Modifications non commitées détectées"
    echo "Voulez-vous continuer ? (y/N)"
    read -r response
    if [[ ! "$response" =~ ^[Yy]$ ]]; then
        exit 0
    fi
fi

echo "✅ Repository propre"
echo ""

# Tag Git
echo "3️⃣  Création du tag v${VERSION}..."

if git tag | grep -q "v${VERSION}"; then
    echo "⚠️  Le tag v${VERSION} existe déjà"
else
    git tag -a "v${VERSION}" -m "Release version ${VERSION}"
    git push origin "v${VERSION}"
    echo "✅ Tag créé et pushé"
fi
echo ""

# Publication sur Galaxy
echo "4️⃣  Publication sur Galaxy..."
echo ""
echo "IMPORTANT : Vous devez d'abord :"
echo "  1. Vous connecter sur https://galaxy.ansible.com"
echo "  2. Connecter votre compte GitHub"
echo "  3. Importer le repository"
echo ""
echo "Commandes :"
echo "  ansible-galaxy login"
echo "  ansible-galaxy import ${GITHUB_USER} ${GITHUB_REPO}"
echo ""
echo "Ou via l'interface web :"
echo "  https://galaxy.ansible.com/ui/repo/add/"
echo ""

echo "════════════════════════════════════════════════════════════"
echo "  Publication terminée !"
echo "════════════════════════════════════════════════════════════"
