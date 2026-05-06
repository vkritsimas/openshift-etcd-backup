#!/usr/bin/env bash
set -euo pipefail

echo "Deploying OpenShift ETCD backup resources..."

oc apply -f manifests/00-namespace.yaml

oc apply -f manifests/01-storage/pv.yaml
oc apply -f manifests/01-storage/pvc.yaml

oc apply -f manifests/02-rbac/serviceaccount.yaml
oc apply -f manifests/02-rbac/clusterrole.yaml
oc apply -f manifests/02-rbac/clusterrolebinding.yaml
oc apply -f manifests/02-rbac/scc-clusterrolebinding.yaml

oc apply -f manifests/03-workloads/daemonset-backup.yaml
oc apply -f manifests/03-workloads/cronjob-backup.yaml

echo "Deployment completed."
echo
echo "Check resources with:"
echo "oc -n ocp-etcd-backup get all"
