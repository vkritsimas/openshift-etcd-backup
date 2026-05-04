# OpenShift ETCD Backup Automation

This repository provides Kubernetes/OpenShift manifests and helper scripts for automating ETCD backups in an OpenShift cluster.

The solution creates a dedicated namespace, persistent storage, RBAC permissions, a ServiceAccount, and backup workloads that can be used to generate OpenShift ETCD snapshots and static Kubernetes resource backups.

## Purpose

The goal of this project is to help OpenShift administrators create a simple, repeatable, and auditable ETCD backup process.

This repository is intended for:

- OpenShift administrators
- Platform engineers
- Kubernetes operations teams
- Disaster recovery planning
- Lab and production backup automation examples

## What This Project Deploys

The manifests create:

| Component | Description |
|---|---|
| Namespace | Dedicated namespace for backup resources |
| PersistentVolume | Storage target for backups, for example NFS |
| PersistentVolumeClaim | Claim used by backup pods |
| ServiceAccount | Account used by the backup workloads |
| ClusterRole | Required permissions for backup operations |
| ClusterRoleBinding | Binds permissions to the ServiceAccount |
| SCC Binding | Allows the backup pod to run with required privileges |
| DaemonSet | Runs the backup logic on the selected control-plane node |
| CronJob | Schedules recurring ETCD backups |

## Repository Structure

```text
openshift-etcd-backup/
├── manifests/
│   ├── 00-namespace.yaml
│   ├── 01-storage/
│   ├── 02-rbac/
│   └── 03-workloads/
├── scripts/
├── docs/
└── examples/
