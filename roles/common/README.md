# Ansible Role: common

Common configuration for Kubernetes nodes (containerd, kubeadm, kubectl)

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

Aucune dépendance.

## Example Playbook

```yaml
---
- name: Exemple d'utilisation du rôle common
  hosts: all
  become: true
  roles:
    - role: MedChedliK.common
```

## Installation

### Via GitHub

```yaml
# requirements.yml
roles:
  - src: https://github.com/MedChedliK/k8s-ansible.git
    scm: git
    version: main
    name: common
```

Puis :

```bash
ansible-galaxy install -r requirements.yml
```

## Tags

- `kubernetes`
- `containerd`
- `kubeadm`

## License

MIT

## Author Information

DevOps Team - [k8s-ansible](https://github.com/MedChedliK/k8s-ansible)
