# OVH API Credentials Test

This folder contains a simple Terraform configuration to test your OVH API credentials.

## Purpose

Validates that your OVH API token is properly configured by:
- Querying your account information
- Listing available regions for a Public Cloud project

This performs **read-only operations** and makes no changes to your infrastructure.

## Prerequisites

1. OVH API credentials (Application Key, Application Secret, Consumer Key)
2. At least one OVH Public Cloud project
3. Terraform or OpenTofu installed

## Setup

### Step 1: Configure Credentials

Copy the example environment file:

```bash
cp .env.sample .env
```

Edit `.env` and add your actual OVH API credentials:

```bash
OVH_ENDPOINT="ovh-eu"
OVH_APPLICATION_KEY="your_actual_key"
OVH_APPLICATION_SECRET="your_actual_secret"
OVH_CONSUMER_KEY="your_actual_consumer_key"
```

Load the environment variables:

```bash
source .env
# or
export $(cat .env | xargs)
```

### Step 2: Configure Project ID

Copy the example tfvars file:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` and add your OVH Public Cloud project ID:

```hcl
service_name = "your_project_id_here"
```

**How to find your project ID:**
1. Go to https://www.ovh.com/manager/public-cloud/
2. Select your project
3. Go to "Project Settings" → the Project ID is displayed there
4. Or via API: `curl -X GET https://eu.api.ovh.com/1.0/cloud/project`

### Step 3: Run Terraform

Initialize Terraform:

```bash
terraform init
```

Plan (preview what will be queried):

```bash
terraform plan
```

Apply (execute the queries):

```bash
terraform apply
```

## Expected Output

If your credentials are correctly configured, you should see:

```
account_info = {
  country = "FR"
  email = "your@email.com"
  firstname = "Your"
  lastname = "Name"
  nichandle = "xx12345-ovh"
}

available_regions = [
  "GRA11",
  "SBG5",
  "BHS5",
  ...
]
```

## Troubleshooting

### "This call has not been granted"

Your API token doesn't have the required permissions. Ensure you granted:
- GET method with empty path

### "401 Unauthorized"

Check that:
- All four environment variables are set correctly
- Your credentials haven't been truncated when copying
- The token hasn't expired

### "Invalid consumer key"

Verify your `OVH_CONSUMER_KEY` is correct and the token is still valid.

## Cleanup

This test creates no resources, but you can clean up the Terraform state:

```bash
rm -rf .terraform .terraform.lock.hcl terraform.tfstate*
```

Or delete the entire test folder when done:

```bash
cd ..
rm -rf test-ovh-api
```

## Testing Resource Creation (Optional)

The basic test only performs read operations. To test full CRUD (Create, Read, Update, Delete) operations:

### Uncomment the VM Test

Edit `vm-test.tf` and uncomment the entire block. This will:
- Create a small Ubuntu VM (d2-2 flavor: 1 vCore, 2GB RAM)
- Test POST (create) and DELETE (destroy) operations
- Verify your token has full permissions

**Warning**: This creates a **billable resource**. The d2-2 flavor costs approximately €0.013/hour (~€9.36/month).

Run the test:

```bash
terraform plan   # Review what will be created
terraform apply  # Create the VM
terraform destroy # Delete the VM when done
```

Make sure to run `terraform destroy` when finished to avoid ongoing charges.

## Next Steps

Once this test succeeds, you can confidently use these credentials for:
- OpenTofu infrastructure provisioning
- Creating Kubernetes clusters
- Managing OVH Public Cloud resources
