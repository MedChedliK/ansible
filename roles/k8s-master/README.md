# Ansible Role: k8s-master

Kubernetes master node configuration with cluster initialization

## Description

Ce rôle fait partie du projet [k8s-ansible](https://github.com/MedChedliK/k8s-ansible) qui déploie un cluster Kubernetes complet avec monitoring.

## Requirements

- Ansible >= 2.9
- Ubuntu 20.04/22.04 (testé)
- Python 3.8+
- Accès sudo sur les machines cibles

## Role Variables

Les variables disponibles sont documentées dans `defaults/main.yml`.

## Dependencies

Ce rôle dépend de :

- `common`

## Example Playbook

```yaml
---
- name: Exemple d'utilisation du rôle k8s-master
  hosts: all
  become: true
  roles:
    - role: MedChedliK.k8s-master
```

## Installation

### Via GitHub

```yaml
# requirements.yml
roles:
  - src: https://github.com/MedChedliK/k8s-ansible.git
    scm: git
    version: main
    name: k8s-master
```

Puis :

```bash
ansible-galaxy install -r requirements.yml
```

## Tags

- `kubernetes`
- `master`
- `control-plane`

## License

MIT

## Author Information

DevOps Team - [k8s-ansible](https://github.com/MedChedliK/k8s-ansible)
