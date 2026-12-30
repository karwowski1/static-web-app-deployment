#!/usr/bin/env bash
set -euo pipefail   # stop on errors, unset variables and failures inside pipes

# Change these for each new sandbox session
RG_NAME="1-cb833f5a-playground-sandbox"
LOCATION="eastus"      # e.g. eastus

CONTAINER_NAME="tfstate"

# Suffix = 12 hex chars from a hash of subscription ID + RG name (same input, same name)
SUBSCRIPTION_ID=$(az account show --query id -o tsv)
SUFFIX=$(echo -n "${SUBSCRIPTION_ID}${RG_NAME}" | sha256sum | cut -c1-12)
SA_NAME="sttfstate${SUFFIX}"   # 21 chars, lowercase letters and digits

# Create the Storage Account (cheapest redundancy, TLS 1.2+, no anonymous blob access)
az storage account create \
  --name "$SA_NAME" \
  --resource-group "$RG_NAME" \
  --location "$LOCATION" \
  --sku Standard_LRS \
  --kind StorageV2 \
  --min-tls-version TLS1_2 \
  --allow-blob-public-access false \
  --output none

# Create the blob container; key auth means no extra role assignment is needed
az storage container create \
  --name "$CONTAINER_NAME" \
  --account-name "$SA_NAME" \
  --auth-mode key \
  --output none

# Values needed later for `terraform init`
echo "resource_group_name  = $RG_NAME"
echo "storage_account_name = $SA_NAME"
echo "container_name       = $CONTAINER_NAME"