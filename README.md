# OVH Object Storage with OpenTofu/Terraform

Deploy OVH Object Storage using OpenTofu or Terraform.

## Prerequisites

- OVHcloud account with Public Cloud activated
- OpenTofu or Terraform installed
- OVH API credentials

## Quick Start

### 1. Clone the repo

```bash
git clone git@github.com:wolkwork/ovh-tofu-example.git
cd ovh-tofu-example/test-ovh-api
```

### 2. Create API credentials

Go to <https://eu.api.ovh.com/createToken/> and create a token with:

| Method | Path |
|--------|------|
| GET    | `/*` |
| POST   | `/*` |
| PUT    | `/*` |
| DELETE | `/*` |

### 3. Configure environment

```bash
cp .env.sample .env
```

Edit `.env` with your credentials:

```bash
export OVH_ENDPOINT="ovh-eu"
export OVH_APPLICATION_KEY="your_application_key"
export OVH_APPLICATION_SECRET="your_application_secret"
export OVH_CONSUMER_KEY="your_consumer_key"
export TF_VAR_service_name="your_project_id"
```

Find your project ID in the [OVH Control Panel](https://www.ovh.com/manager/public-cloud/) under **Project Settings**.

### 4. Deploy

```bash
source .env
tofu init
tofu apply
```

### 5. Clean up

```bash
tofu destroy
```

## Files

| File | Description |
|------|-------------|
| `provider.tf` | OVH and random provider configuration |
| `variables.tf` | Input variables |
| `storage.tf` | Object Storage bucket resource |
| `.env.sample` | Environment variables template |

## Troubleshooting

### "unknown endpoint ''"

Make sure `.env` uses `export` before each variable:

```bash
# Wrong
OVH_ENDPOINT="ovh-eu"

# Correct
export OVH_ENDPOINT="ovh-eu"
```

### "This call has not been granted"

Your token needs all four methods (GET, POST, PUT, DELETE) with `/*` paths.

### "bucket name is not available"

Bucket names are globally unique. The template uses `random_id` to generate unique names.

## Blog Post

See [blog.md](blog.md) for a detailed walkthrough with screenshots.

## License

MIT
