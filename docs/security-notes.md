# Security Notes

ETCD backups are highly sensitive.

An ETCD snapshot may contain:

- Kubernetes Secrets
- Application credentials
- TLS certificates
- ServiceAccount tokens
- OAuth configuration
- Internal cluster metadata

## Recommendations

- Do not store ETCD backups in public repositories.
- Encrypt backup files at rest.
- Restrict filesystem permissions.
- Use a dedicated backup location.
- Copy backups to an external disaster recovery location.
- Rotate old backups according to your retention policy.
- Test restore procedures in a non-production environment.
- Monitor backup success and failure.
- Protect NFS exports or S3 buckets used for backups.

## GitHub Safety

Before pushing this repository, verify that you are not committing:

- Real backup files
- Kubeconfig files
- TLS private keys
- Certificates
- Tokens
- Passwords
- Internal hostnames, if sensitive
- Public IPs, if sensitive
