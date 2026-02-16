# 🚀 Kubernetes Cluster + Monitoring Complet

## 📋 Configuration de votre cluster

- **Master**: 192.168.1.15
- **Worker 1**: 192.168.1.37
- **Worker 2**: 192.168.1.65
- **Worker 3**: 192.168.1.8

## 📊 Composants de Monitoring Configurés

### ✅ Tous les composants demandés sont configurés :

1. **kube-state-metrics** - Métriques sur l'état du cluster
   - Nombre de pods, deployments, services
   - État des ressources Kubernetes
   - Replicas disponibles vs désirés

2. **kubernetes-apiservers** - Monitoring de l'API Server
   - Latence des requêtes API
   - Taux d'erreurs
   - Performance de l'API

3. **kubernetes-cadvisor** - Métriques des containers
   - Utilisation CPU par container
   - Utilisation mémoire par container
   - I/O réseau et disque

4. **kubelet** - Métriques des Kubelet
   - État des kubelet sur chaque nœud
   - Performances des kubelet
   - Gestion des pods

5. **kubernetes-nodes** - Métriques des nœuds
   - État des nœuds (Ready/NotReady)
   - Conditions des nœuds
   - Capacité et allocations

6. **Node Exporter** - Métriques système
   - CPU, RAM, disque, réseau
   - Sur tous les nœuds du cluster

### 📦 Stack complète installée :

- **Prometheus** (port 9090) - Collecte et stockage des métriques
- **Grafana** (port 3000) - Visualisation et dashboards
- **Loki** (port 3100) - Agrégation des logs
- **Promtail** (port 9080) - Collecte des logs sur chaque nœud
- **Metrics Server** - Pour `kubectl top`
- **Alertmanager** (optionnel, port 9093) - Gestion des alertes

## 🚀 Installation

### 1. Exécuter le script de setup

```bash
chmod +x k8s-monitoring-setup.sh
./k8s-monitoring-setup.sh
```

### 2. Tester la connectivité

```bash
cd ~/k8s/k8s-ansible
ansible -i inventory all -m ping
```

### 3. Déployer le cluster complet

```bash
# Déploiement complet
ansible-playbook -i inventory site.yml --ask-become-pass

# Ou par étapes :
# 1. Setup de base
ansible-playbook -i inventory site.yml --tags common --ask-become-pass

# 2. Master
ansible-playbook -i inventory site.yml --tags master --ask-become-pass

# 3. Workers
ansible-playbook -i inventory site.yml --tags worker --ask-become-pass

# 4. Node Exporter
ansible-playbook -i inventory site.yml --tags node_exporter --ask-become-pass

# 5. Monitoring complet
ansible-playbook -i inventory site.yml --tags monitoring --ask-become-pass
```

### 4. Vérifier l'installation

```bash
./verify-monitoring.sh
```

### 5. Installer les dashboards Grafana (sur le master)

```bash
sudo ./download-grafana-dashboards.sh
```

## 📊 Accès aux services

- **Prometheus**: http://192.168.1.15:9090
- **Grafana**: http://192.168.1.15:3000 (admin/admin)
- **Loki**: http://192.168.1.15:3100
- **Node Exporter**: http://192.168.1.15:9100/metrics

## 🔍 Vérifier les targets Prometheus

### Via l'interface web

Accédez à http://192.168.1.15:9090/targets

Vous devriez voir tous ces jobs avec le statut "UP" :

- **prometheus** - Prometheus lui-même
- **node_exporter** - Métriques système (4 targets: master + 3 workers)
- **kubernetes-apiservers** - API Server Kubernetes
- **kubernetes-nodes** - Nœuds Kubernetes (4 nodes)
- **kubernetes-pods** - Pods avec annotation prometheus.io/scrape
- **kube-state-metrics** - État du cluster
- **kubernetes-cadvisor** - Métriques containers via cAdvisor
- **kubernetes-kubelet** - Métriques Kubelet

### Via la ligne de commande

```bash
# Vérifier tous les targets
curl -s http://192.168.1.15:9090/api/v1/targets | jq -r '.data.activeTargets[] | "\(.labels.job): \(.health)"'

# Vérifier un job spécifique
curl -s http://192.168.1.15:9090/api/v1/targets | jq '.data.activeTargets[] | select(.labels.job=="kube-state-metrics")'
```

## 📈 Requêtes Prometheus pour vos composants

### Kube-State-Metrics

```promql
# Nombre total de pods
count(kube_pod_info)

# Pods par namespace
count by (namespace) (kube_pod_info)

# Pods en erreur
kube_pod_status_phase{phase="Failed"}

# Deployments avec replicas manquants
kube_deployment_status_replicas_unavailable > 0

# État des nœuds
kube_node_status_condition{condition="Ready"}
```

### Kubernetes API Server

```promql
# Latence des requêtes API (p95)
histogram_quantile(0.95, apiserver_request_duration_seconds_bucket)

# Taux d'erreurs API
rate(apiserver_request_total{code=~"5.."}[5m])

# Nombre de requêtes par verbe
sum by (verb) (rate(apiserver_request_total[5m]))
```

### cAdvisor (Containers)

```promql
# Top 10 containers par CPU
topk(10, sum by (pod, container) (rate(container_cpu_usage_seconds_total[5m])))

# Top 10 containers par mémoire
topk(10, sum by (pod, container) (container_memory_usage_bytes))

# Utilisation réseau par container
rate(container_network_receive_bytes_total[5m])
rate(container_network_transmit_bytes_total[5m])

# Containers avec limite mémoire dépassée
container_memory_usage_bytes / container_spec_memory_limit_bytes > 0.9
```

### Kubelet

```promql
# État des kubelet
up{job="kubernetes-kubelet"}

# Nombre de pods par kubelet
kubelet_running_pods

# Opérations docker par kubelet
rate(kubelet_docker_operations_total[5m])
```

### Kubernetes Nodes

```promql
# Nœuds ready
kube_node_status_condition{condition="Ready",status="true"}

# Nœuds avec pression disque
kube_node_status_condition{condition="DiskPressure",status="true"}

# Capacité CPU des nœuds
kube_node_status_capacity{resource="cpu"}

# Pods allocables par nœud
kube_node_status_allocatable{resource="pods"}

# Utilisation CPU des nœuds (via Node Exporter)
100 - (avg by (instance) (irate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)
```

## 🎨 Dashboards Grafana recommandés

Les dashboards suivants couvrent tous vos composants :

1. **Node Exporter Full** (ID: 1860)
   - Vue complète système de tous les nœuds

2. **Kubernetes Cluster Monitoring** (ID: 6417)
   - Vue d'ensemble du cluster
   - kube-state-metrics + nodes

3. **Kubernetes Cluster** (ID: 315)
   - Métriques détaillées Prometheus
   - API Server, Kubelet, cAdvisor

4. **Kubernetes Deployment** (ID: 8588)
   - Déploiements et ressources

5. **Kubernetes API Server** (ID: 13332)
   - Spécifique API Server

6. **Kubernetes cAdvisor** (ID: 12206)
   - Focus sur les containers

## 🔧 Troubleshooting

### Prometheus ne scrape pas Kubernetes

```bash
# Vérifier le token
sudo cat /etc/prometheus/k8s-token

# Vérifier le CA
sudo cat /etc/prometheus/k8s-ca.crt

# Vérifier les logs Prometheus
sudo journalctl -u prometheus -f

# Tester manuellement l'API
curl -k -H "Authorization: Bearer $(sudo cat /etc/prometheus/k8s-token)" \
  https://192.168.1.15:6443/api/v1/nodes
```

### Kube-State-Metrics pas accessible

```bash
# Vérifier le déploiement
kubectl get deployment kube-state-metrics -n kube-system
kubectl get pods -n kube-system | grep kube-state-metrics

# Vérifier le service
kubectl get svc kube-state-metrics -n kube-system

# Logs
kubectl logs -n kube-system deployment/kube-state-metrics
```

### Metrics Server ne fonctionne pas

```bash
# Vérifier le déploiement
kubectl get deployment metrics-server -n kube-system

# Vérifier les logs
kubectl logs -n kube-system deployment/metrics-server

# Vérifier le patch TLS
kubectl get deployment metrics-server -n kube-system -o yaml | grep kubelet-insecure-tls
```

## 📚 Documentation

- Configuration Prometheus : `/etc/prometheus/prometheus.yml`
- Règles d'alerte : `/etc/prometheus/rules/alerts.yml`
- Config Grafana datasources : `/etc/grafana/provisioning/datasources/`
- Dashboards Grafana : `/var/lib/grafana/dashboards/`

## 🎯 Points importants

1. **Tous les composants demandés sont configurés** :
   - ✅ kube-state-metrics
   - ✅ kubernetes-apiservers
   - ✅ kubernetes-cadvisor
   - ✅ kubelet
   - ✅ kubernetes-nodes
   - ✅ Node Exporter (bonus)

2. **Prometheus collecte les métriques** de tous ces composants

3. **Grafana visualise** toutes ces métriques

4. **Loki + Promtail** centralisent les logs

5. **Alertmanager** peut être activé pour les alertes

Bon monitoring ! 🚀
