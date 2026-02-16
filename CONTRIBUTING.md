# Guide de Contribution

Merci de votre intérêt pour contribuer à ce projet ! 🎉

## Comment contribuer

### 1. Fork et Clone

```bash
# Fork sur GitHub, puis :
git clone https://github.com/VOTRE-USERNAME/k8s-ansible.git
cd k8s-ansible
git remote add upstream https://github.com/MedChedliK/k8s-ansible.git
```

### 2. Créer une branche

```bash
git checkout -b feature/ma-nouvelle-fonctionnalite
# ou
git checkout -b fix/correction-bug
```

### 3. Faire vos modifications

- Respecter la structure des rôles Ansible
- Suivre les conventions de nommage
- Ajouter des tests si nécessaire
- Mettre à jour la documentation

### 4. Tester vos modifications

```bash
# Vérification de la syntaxe
ansible-playbook site.yml --syntax-check

# Test des rôles
./scripts/test-roles.sh

# Test en environnement de dev
ansible-playbook -i inventory site.yml --check
```

### 5. Commit et Push

```bash
git add .
git commit -m "feat: description de la fonctionnalité"
# ou
git commit -m "fix: description de la correction"

git push origin feature/ma-nouvelle-fonctionnalite
```

### 6. Créer une Pull Request

Allez sur GitHub et créez une Pull Request vers la branche `main`.

## Conventions

### Messages de commit

Utiliser le format [Conventional Commits](https://www.conventionalcommits.org/) :

- `feat:` - Nouvelle fonctionnalité
- `fix:` - Correction de bug
- `docs:` - Documentation uniquement
- `style:` - Formatage, sans changement de code
- `refactor:` - Refactoring de code
- `test:` - Ajout de tests
- `chore:` - Maintenance, configuration

## License

MIT
