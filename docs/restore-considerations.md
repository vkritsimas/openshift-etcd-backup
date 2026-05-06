# Restore Considerations

This repository provides backup automation examples.

ETCD restore is a high-risk disaster recovery procedure.

Before attempting a restore:

- Confirm the OpenShift version.
- Confirm the backup was completed successfully.
- Confirm the backup file is available and readable.
- Confirm the restore procedure in a non-production environment.
- Schedule a maintenance window.
- Notify application owners.
- Follow the official OpenShift restore procedure for your OpenShift version.

## Important

Do not restore an ETCD backup from one cluster into another unrelated cluster unless you fully understand the implications.

ETCD restore affects the entire cluster state.
