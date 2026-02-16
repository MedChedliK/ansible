# Changelog

Toutes les modifications notables de ce projet seront documentées dans ce fichier.

Le format est basé sur [Keep a Changelog](https://keepachangelog.com/fr/1.0.0/),
et ce projet adhère au [Semantic Versioning](https://semver.org/lang/fr/).

## [1.0.0] - 2026-02-16

### Ajouté
- Configuration initiale du cluster Kubernetes
- Rôle `common` pour la configuration de base
- Rôle `k8s-master` pour le nœud master
- Rôle `k8s-worker` pour les nœuds workers
- Rôle `monitoring` avec stack complète :
  - Prometheus pour les métriques
  - Grafana pour la visualisation
  - Loki pour les logs
  - Promtail pour la collecte de logs
  - Node Exporter pour les métriques système
  - Kube-State-Metrics pour les métriques Kubernetes
- Support de Metrics Server
- Alertes Prometheus préconfigurées
- Dashboards Grafana
- Documentation complète

### Sécurité
- Configuration RBAC pour Prometheus
- ServiceAccount tokens sécurisés
- Certificats TLS pour l'API Kubernetes

## [Non publié]

### À venir
- Support Helm charts
- Intégration CI/CD
- Tests Molecule
- Support multi-distribution (CentOS, RHEL)
- HA Master configuration
- Backup automatique
- Certificate rotation automatique
