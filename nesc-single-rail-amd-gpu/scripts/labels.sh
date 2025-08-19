#!/bin/bash

# Add labels to objects
#for i in {1..2}; do

#    kubectl label --overwrite=true toponodes rail-$i -n clab-ai-fabric-1-tier eda.nokia.com/stripe-id=amd-stripe1
#done

# Rail-01 First 8 ports assigned to tenant-1
for i in rail-1-ethernet-1-1 rail-1-ethernet-1-2 rail-1-ethernet-1-3 rail-1-ethernet-1-4 rail-1-ethernet-1-5 rail-1-ethernet-1-6 rail-1-ethernet-1-7 rail-1-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-1-tier eda.nokia.com/tenant-id=amd
done

# Rail-01 Second 8 ports assigned to tenant-2..... I have removed tenant 2, but if there are another set of GPU servers, you can add second tenant concept.
#for i in rail-01-ethernet-1-9 rail-01-ethernet-1-10 rail-01-ethernet-1-11 rail-01-ethernet-1-12 rail-01-ethernet-1-13 rail-01-ethernet-1-14 rail-01-ethernet-1-15 rail-01-ethernet-1-16; do
#   kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-1-tier eda.nokia.com/tenant-id=tenant-2
#done

# Rail-02 First 8 ports assigned to tenant-1
for i in rail-2-ethernet-1-1 rail-2-ethernet-1-2 rail-2-ethernet-1-3 rail-2-ethernet-1-4 rail-2-ethernet-1-5 rail-2-ethernet-1-6 rail-2-ethernet-1-7 rail-2-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-1-tier eda.nokia.com/tenant-id=amd
done




