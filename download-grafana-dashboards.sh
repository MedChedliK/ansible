#!/bin/bash
set -e

GRAFANA_URL="http://192.168.1.15:3000"
GRAFANA_USER="admin"
GRAFANA_PASS="admin"

echo "Téléchargement des dashboards Grafana recommandés..."

mkdir -p /var/lib/grafana/dashboards

# Dashboard IDs
DASHBOARDS=(
  "1860:Node Exporter Full"
  "6417:Kubernetes Cluster Monitoring"
  "315:Kubernetes Cluster (Prometheus)"
  "8588:Kubernetes Deployment"
  "13332:Kubernetes API Server"
  "12206:Kubernetes cAdvisor"
)

for dashboard_info in "${DASHBOARDS[@]}"; do
  ID="${dashboard_info%%:*}"
  NAME="${dashboard_info##*:}"
  
  echo "Téléchargement: ${NAME} (ID: ${ID})..."
  
  curl -s "https://grafana.com/api/dashboards/${ID}/revisions/latest/download" \
    -o "/var/lib/grafana/dashboards/dashboard-${ID}.json"
  
  echo "✅ ${NAME}"
done

chown -R grafana:grafana /var/lib/grafana/dashboards
systemctl restart grafana-server

echo ""
echo "✅ Dashboards installés!"
echo "Accédez à Grafana: ${GRAFANA_URL}"
