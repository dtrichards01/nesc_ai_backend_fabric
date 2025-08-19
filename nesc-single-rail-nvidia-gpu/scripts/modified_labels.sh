#!/bin/bash

# Add labels to objects
for i in {1..2}; do
    kubectl label --overwrite=true toponodes rail-01 -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=stripe1
done
# i in {1..2} sets stripe1 for both node-01 and 02.... I want to set a different value for node-02. refer to orig_labels.sh for original script
for i in {1..2}; do
    kubectl label --overwrite=true toponodes rail-02 -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=stripe2
done
#


# Rail-01 First 4 ports assigned to tenant-1
for i in rail-01-ethernet-1-1 rail-01-ethernet-1-2 rail-01-ethernet-1-3 rail-01-ethernet-1-4; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-1
done

# Rail-01 Second 4 ports assigned to tenant-2
for i in rail-01-ethernet-1-5 rail-01-ethernet-1-6 rail-01-ethernet-1-7 rail-01-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-2
done

# Rail-02 First 4 ports assigned to tenant-1
for i in rail-02-ethernet-1-1 rail-02-ethernet-1-2 rail-02-ethernet-1-3 rail-02-ethernet-1-4 ; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-1
done

# Rail-02 Second 4 ports assigned to tenant-2
for i in rail-02-ethernet-1-5 rail-02-ethernet-1-6 rail-02-ethernet-1-7 rail-02-ethernet-1-8 ; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-2
done



