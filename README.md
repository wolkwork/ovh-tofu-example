# EU Cloud Provider Comparison with OpenTofu/Terraform

Comparing European cloud providers for sovereign data platform development. Each provider is evaluated on ease of setup, completeness of offering, documentation quality, and Terraform/OpenTofu compatibility.

## Cloud Providers

| Provider | Status | Object Storage | Notes |
|----------|--------|----------------|-------|
| [OVH](https://www.ovhcloud.com/) | Done | Native provider | French, good Terraform support |
| [Scaleway](https://www.scaleway.com/) | In progress | Native provider | French, developer-friendly |
| [Hetzner](https://www.hetzner.com/cloud) | In progress | MinIO provider | German, no native hcloud support for object storage |
| [STACKIT](https://stackit.com/en) | Planned | TBD | German (Schwarz Group), data sovereignty focus |

## Project Structure

```
.
├── scaleway/       # Scaleway Cloud example
├── hetzner/        # Hetzner Cloud example (uses MinIO provider)
├── provider.tf     # OVH example (root)
├── storage.tf
└── variables.tf
```

## Quick Start

### Prerequisites

- OpenTofu or Terraform installed
- Account with the respective cloud provider

### Deploy a provider example

```bash
cd <provider>        # e.g., cd scaleway
cp .env.sample .env  # Configure credentials
source .env
tofu init
tofu plan
tofu apply
```

### Clean up

```bash
tofu destroy
```

## Provider Setup Guides

### OVH (Root directory)

1. Create API credentials at <https://eu.api.ovh.com/createToken/>
2. Configure `.env` with `OVH_ENDPOINT`, `OVH_APPLICATION_KEY`, `OVH_APPLICATION_SECRET`, `OVH_CONSUMER_KEY`

### Scaleway

1. Generate API key at <https://console.scaleway.com/iam/api-keys>
2. Configure `.env` with `SCW_ACCESS_KEY`, `SCW_SECRET_KEY`, `SCW_DEFAULT_PROJECT_ID`

### Hetzner

1. Create API token at Hetzner Console > Project > Security > API Tokens
2. Create S3 credentials at Hetzner Console > Project > Object Storage > Manage credentials
3. Configure `.env` with `HCLOUD_TOKEN`, `TF_VAR_access_key`, `TF_VAR_secret_key`

Note: Hetzner Object Storage requires the MinIO provider - the native hcloud provider doesn't support it.

## Findings

Key observations documented in beads issues:

- **Hetzner**: Object Storage requires separate MinIO provider, not integrated with hcloud
- More findings to be documented as evaluation progresses

## License

MIT
