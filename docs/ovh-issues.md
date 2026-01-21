# OVH Terraform/OpenTofu Issues & Solutions

A collection of issues encountered while setting up OVH infrastructure with Terraform/OpenTofu.

---

## API Token Issues

### "Internal Server Error" when creating API token

**Problem:** Adding PATCH method to the token creation form causes an Internal Server Error.

**Solution:** Only add GET, POST, PUT, and DELETE methods. PATCH is not needed for Terraform operations.

---

### "This call has not been granted" (403 Forbidden)

**Problem:** API calls fail with 403 error even after creating a token.

**Cause:** Leaving the path field empty doesn't always grant full access as documented.

**Solution:** Use `/*` as the path for each method:

| Method | Path |
|--------|------|
| GET    | `/*` |
| POST   | `/*` |
| PUT    | `/*` |
| DELETE | `/*` |

---

### Path validation errors in token form

**Problem:** Specifying paths like `/cloud/*` or `/cloud/project/*` triggers validation errors in the web interface.

**Solution:** Use `/*` for full access, or leave completely empty (though `/*` is more reliable).

---

## Environment Variable Issues

### "unknown endpoint ''"

**Problem:** OpenTofu/Terraform can't find the OVH endpoint.

**Cause:** Environment variables in `.env` file are not being exported.

**Wrong:**
```bash
OVH_ENDPOINT="ovh-eu"
```

**Correct:**
```bash
export OVH_ENDPOINT="ovh-eu"
```

**Solution:** Add `export` before each variable in your `.env` file, then run `source .env`.

---

### Variable prompts during plan

**Problem:** Terraform keeps asking for `service_name` even though it's in the environment.

**Cause:** Terraform variables need the `TF_VAR_` prefix.

**Solution:** Use `TF_VAR_service_name` instead of `service_name`:

```bash
export TF_VAR_service_name="your-project-id"
```

---

## Provider Issues

### Provider version too old for resources

**Problem:** Resources like `ovh_cloud_project_storage` don't exist.

**Cause:** Using an old provider version (e.g., `~> 0.36`).

**Solution:** Update to version `~> 2.1` or later:

```hcl
required_providers {
  ovh = {
    source  = "ovh/ovh"
    version = "~> 2.1"
  }
}
```

Run `tofu init -upgrade` after updating.

---

### Multiple providers needed (The Provider Mess)

**Problem:** Some resources aren't available in the OVH provider. You can't do everything with one provider.

**Cause:** OVHcloud's Public Cloud is built on OpenStack, but OVH wraps it with their own API for some services. This results in a fragmented experience where different resources require different providers.

**The Reality:**

| Provider | Use For | Credentials Needed |
|----------|---------|-------------------|
| `ovh/ovh` | Object Storage, Kubernetes, DNS, vRack, databases | OVH API token |
| `openstack` | Compute instances (VMs), block storage, keypairs, security groups, floating IPs | OpenStack credentials |
| `hashicorp/aws` | S3-compatible Object Storage (alternative) | S3 access keys |

**Why this is frustrating:**

1. **No native VM support in OVH provider** - Despite `ovh_cloud_project_instance` appearing in some docs, it doesn't work. You must use the OpenStack provider for VMs.

2. **Two sets of credentials** - You need OVH API tokens AND OpenStack credentials (downloaded separately from OVH Control Panel).

3. **Different authentication methods** - OVH uses application key/secret/consumer key. OpenStack uses username/password or application credentials.

4. **Documentation confusion** - OVH docs sometimes reference resources that don't exist or have changed names.

**Multi-provider setup example:**

```hcl
terraform {
  required_providers {
    ovh = {
      source  = "ovh/ovh"
      version = "~> 2.1"
    }
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 1.54"
    }
  }
}

# OVH provider - for Object Storage, Kubernetes, DNS
provider "ovh" {
  # Uses OVH_ENDPOINT, OVH_APPLICATION_KEY,
  # OVH_APPLICATION_SECRET, OVH_CONSUMER_KEY
}

# OpenStack provider - for compute instances
provider "openstack" {
  auth_url    = "https://auth.cloud.ovh.net/v3/"
  domain_name = "Default"
  # Uses OS_USERNAME, OS_PASSWORD, OS_TENANT_NAME, OS_REGION_NAME
  # Download openrc file from OVH Control Panel > Users & Roles
}
```

**Getting OpenStack credentials:**

1. Go to OVH Control Panel > Public Cloud > Project Management > Users & Roles
2. Create a user or use existing
3. Click "..." > "Download OpenStack's RC file"
4. Source it: `source openrc.sh`

---

## Resource Issues

### "bucket name is not available" (409 Conflict)

**Problem:** Can't create Object Storage bucket.

**Cause:** Bucket names are globally unique across all OVH customers.

**Solution:** Use a random suffix:

```hcl
resource "random_id" "bucket" {
  byte_length = 4
}

resource "ovh_cloud_project_storage" "bucket" {
  service_name = var.service_name
  region_name  = "GRA"
  name         = "my-bucket-${random_id.bucket.hex}"
}
```

---

### Unsupported attributes on data sources

**Problem:** Attributes like `lastname` or `firstname` don't exist on `ovh_me`.

**Cause:** Provider API changes between versions.

**Solution:** Check the [provider documentation](https://registry.terraform.io/providers/ovh/ovh/latest/docs) for current attribute names, or remove unused attributes.

---

### Non-existent resources/data sources

**Problem:** Resources like `ovh_cloud_project_instance` or `ovh_cloud_project_image` don't exist.

**Cause:** These resources were never implemented or have different names.

**Solution:** For compute instances, use the OpenStack provider instead:

```hcl
resource "openstack_compute_instance_v2" "vm" {
  name        = "my-vm"
  image_name  = "Ubuntu 22.04"
  flavor_name = "s1-2"
}
```

---

## OpenTofu/Terraform State Issues

### Provider cache in wrong location

**Problem:** `registry.opentofu.org/` folder appears in project root.

**Cause:** Provider cache downloaded to wrong location.

**Solution:** Add to `.gitignore` and delete:

```gitignore
registry.opentofu.org/
registry.terraform.io/
```

---

## Summary Checklist

Before deploying:

- [ ] API token has GET, POST, PUT, DELETE with `/*` paths
- [ ] `.env` uses `export` before each variable
- [ ] Variables use `TF_VAR_` prefix
- [ ] Provider version is `~> 2.1` or later
- [ ] Bucket names include random suffix
- [ ] `.env` is in `.gitignore`
- [ ] Run `source .env` before `tofu plan`
