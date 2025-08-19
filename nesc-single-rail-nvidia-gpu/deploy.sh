#!/bin/bash

# Stop the script on any command failure
set -e

# Logging functions
log_info() {
  echo "[INFO] $1"
}

log_success() {
  echo -e "\033[1;32m[SUCCESS]\033[0m $1"
}

log_warning() {
  echo -e "\033[1;33m[WARNING]\033[0m $1"
}

# Prompt user for EDA URL
read -p "Enter EDA URL (e.g., https://100.96.4.70): " EDA_URL

if [[ -z "$EDA_URL" ]]; then
  echo "[ERROR] EDA URL is required. Exiting."
  exit 1
fi

# Step 1: Deploy topology
#log_info "Step 1: Deploying container lab topology..."
#clab deploy -t ai-fabric-single-rail.yaml

# Step 2: Wait for nodes
#log_info "Waiting for 45 seconds to ensure the nodes are reachable..."
#sleep 45

# Step 3: Create namespace
#log_info "Step 2: Creating Namespace manually for clab-connector consistency..."
kubectl apply -f eda_manifests/namespace.yaml

# Step 4: Integrate with clab-connector
log_info "Step 3: Integrating with clab-connector..."
clab-connector integrate -t clab-ai-fabric-single-rail/topology-data.json -e "$EDA_URL"

# Step 5–7: Apply resource manifests
log_info "Step 4: Applying IP allocation pools..."
kubectl apply -f eda_manifests/ip-allocation-pools.yaml

log_info "Step 5: Applying index allocation pools..."
kubectl apply -f eda_manifests/index-allocation-pools.yaml

log_info "Step 6: Applying forwarding classes..."
kubectl apply -f eda_manifests/forwarding-classes.yaml

log_info "Step 7: Applying queues configuration..."
kubectl apply -f eda_manifests/queues.yaml

# Step 8: Apply AI Fabric manifest
log_info "Step 8: Applying AI Fabric Rail-only manifest..."
kubectl apply -f eda_manifests/ai-fabric-rail-only.yaml

# Wait for interfaces to appear and patch them
log_info "Waiting for interfaces to become available for patching..."

MAX_WAIT=180
SLEEP_INTERVAL=15
elapsed=0
found=false

while [[ $elapsed -lt $MAX_WAIT ]]; do
    edge_interfaces=$(kubectl -n clab-ai-fabric-single-rail get interface -o name 2>/dev/null || true)

    if [[ -n "$edge_interfaces" ]]; then
        found=true
        break
    fi

    log_info "  - Interfaces not ready yet (waited ${elapsed}s)... retrying in ${SLEEP_INTERVAL}s"
    sleep $SLEEP_INTERVAL
    ((elapsed+=SLEEP_INTERVAL))
done

if [[ "$found" = true ]]; then
    log_info "Interfaces found after ${elapsed}s. Patching now..."

    echo "$edge_interfaces" | while read -r intf; do
        log_info "  - Patching $intf"
        kubectl -n clab-ai-fabric-single-rail patch "$intf" --type=merge --patch-file scripts/interface-encaptype-dot1q-patch.json
    done

    total=$(echo "$edge_interfaces" | wc -l)
    log_success "Successfully patched $total interface(s)."
else
    log_warning "Timed out after ${MAX_WAIT}s waiting for interfaces. Skipping patch."
fi

# Add rail labels
log_info "Adding labels to corresponding rail nodes..."
kubectl label --overwrite=true toponode rail-01 -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=nvidia-stripe1
kubectl label --overwrite=true toponode rail-02 -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=nvidia-stripe1
kubectl label --overwrite=true toponode rail-03 -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=nvidia-stripe1
kubectl label --overwrite=true toponode rail-04 -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=nvidia-stripe1
kubectl label --overwrite=true toponode rail-05 -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=nvidia-stripe1
kubectl label --overwrite=true toponode rail-06 -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=nvidia-stripe1
kubectl label --overwrite=true toponode rail-07 -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=nvidia-stripe1
kubectl label --overwrite=true toponode rail-08 -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=nvidia-stripe1

# Run external label script
log_info "Adding labels to EDA objects..."
chmod +x ./scripts/labels.sh
bash ./scripts/labels.sh

log_info "All steps completed successfully."

