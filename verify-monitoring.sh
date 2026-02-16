#!/bin/bash
set -e

MASTER_IP="192.168.1.15"

echo "════════════════════════════════════════════════════════════════"
echo "  VÉRIFICATION DU MONITORING KUBERNETES"
echo "════════════════════════════════════════════════════════════════"
echo ""

echo "1️⃣  Cluster Kubernetes"
echo "────────────────────────────────────────────────────────────────"
kubectl get nodes
echo ""

echo "2️⃣  Metrics Server (kubectl top)"
echo "────────────────────────────────────────────────────────────────"
kubectl top nodes 2>/dev/null || echo "⚠️  Metrics Server pas encore prêt"
echo ""

echo "3️⃣  Kube-State-Metrics"
echo "────────────────────────────────────────────────────────────────"
kubectl get pods -n kube-system | grep kube-state-metrics
echo ""

echo "4️⃣  Node Exporter"
echo "────────────────────────────────────────────────────────────────"
for ip in 192.168.1.15 192.168.1.37 192.168.1.65 192.168.1.8; do
  echo -n "  ${ip}: "
  curl -s http://${ip}:9100/metrics | head -1 && echo "✅" || echo "❌"
done
echo ""

echo "5️⃣  Prometheus Targets"
echo "────────────────────────────────────────────────────────────────"
curl -s http://${MASTER_IP}:9090/api/v1/targets 2>/dev/null | \
  jq -r '.data.activeTargets[] | "\(.labels.job): \(.health)"' 2>/dev/null || \
  echo "⚠️  Prometheus API inaccessible"
echo ""

echo "6️⃣  Grafana"
echo "────────────────────────────────────────────────────────────────"
curl -s http://${MASTER_IP}:3000/api/health && echo "✅ Grafana OK" || echo "❌ Grafana KO"
echo ""

echo "7️⃣  Loki"
echo "────────────────────────────────────────────────────────────────"
curl -s http://${MASTER_IP}:3100/ready && echo "✅ Loki OK" || echo "❌ Loki KO"
echo ""

echo "8️⃣  Promtail (Log Collectors)"
echo "────────────────────────────────────────────────────────────────"
for ip in 192.168.1.15 192.168.1.37 192.168.1.65 192.168.1.8; do
  echo -n "  ${ip}: "
  curl -s http://${ip}:9080/ready && echo "✅" || echo "❌"
done
echo ""

echo "════════════════════════════════════════════════════════════════"
echo "  URLS D'ACCÈS"
echo "════════════════════════════════════════════════════════════════"
echo "Prometheus:  http://${MASTER_IP}:9090"
echo "Grafana:     http://${MASTER_IP}:3000  (admin/admin)"
echo "Node Exp.:   http://${MASTER_IP}:9100/metrics"
echo "Loki:        http://${MASTER_IP}:3100"
echo "Promtail:    http://${MASTER_IP}:9080/ready"
echo ""

echo "════════════════════════════════════════════════════════════════"
echo "  COMPOSANTS DE MONITORING CONFIGURÉS"
echo "════════════════════════════════════════════════════════════════"
echo "✅ kube-state-metrics    - État du cluster (pods, deployments)"
echo "✅ kubernetes-apiservers - API Server Kubernetes"
echo "✅ kubernetes-cadvisor   - Métriques containers"
echo "✅ kubernetes-kubelet    - Métriques Kubelet"
echo "✅ kubernetes-nodes      - Métriques des nœuds"
echo "✅ node_exporter         - Métriques système"
echo ""
