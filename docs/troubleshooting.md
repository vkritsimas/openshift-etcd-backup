# Troubleshooting

## PVC Pending

Check:

```bash
oc -n ocp-etcd-backup get pvc
oc get pv
oc describe pv <pv-name>
oc -n ocp-etcd-backup describe pvc <pvc-name>
