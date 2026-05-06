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
├── README.md
├── LICENSE
├── .gitignore
├── docs/
│   ├── architecture.md
│   ├── restore-considerations.md
│   ├── troubleshooting.md
│   └── security-notes.md
├── manifests/
│   ├── 00-namespace.yaml
│   ├── 01-storage/
│   │   ├── pv.yaml
│   │   └── pvc.yaml
│   ├── 02-rbac/
│   │   ├── serviceaccount.yaml
│   │   ├── clusterrole.yaml
│   │   ├── clusterrolebinding.yaml
│   │   └── scc-clusterrolebinding.yaml
│   ├── 03-workloads/
│   │   ├── daemonset-backup.yaml
│   │   └── cronjob-backup.yaml
│   └── kustomization.yaml
├── examples/
│   ├── nfs-pv-example.yaml
│   ├── cronjob-schedule-examples.md
│   └── backup-output-example.txt
├── scripts/
│   ├── deploy.sh
│   ├── check-backups.sh
│   ├── list-etcd-snapshots.sh
│   └── cleanup-old-backups.sh
└── screenshots/
    └── .gitkeep



How the Backup Works

This solution is designed to run the ETCD backup from only one selected OpenShift control-plane node.

In an OpenShift cluster, ETCD runs on the control-plane nodes. Although there may be three control-plane nodes, the backup job does not need to run on all of them. A single healthy control-plane node is enough to generate an ETCD snapshot and collect the static Kubernetes resource files.

The backup workload is scheduled to a specific master/control-plane node by using a nodeSelector in the DaemonSet or backup workload manifest.

Example:

nodeSelector:
  kubernetes.io/hostname: master-0.example.local
