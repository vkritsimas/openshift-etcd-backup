#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${NAMESPACE:-ocp-etcd-backup}"

echo "Checking backup namespace: ${NAMESPACE}"
echo

echo "Pods:"
oc -n "${NAMESPACE}" get pods -o wide || true

echo
echo "CronJobs:"
oc -n "${NAMESPACE}" get cronjob || true

echo
echo "Jobs:"
oc -n "${NAMESPACE}" get jobs || true

echo
echo "PVCs:"
oc -n "${NAMESPACE}" get pvc || true

echo
echo "Recent events:"
oc -n "${NAMESPACE}" get events --sort-by=.lastTimestamp | tail -30 || true
