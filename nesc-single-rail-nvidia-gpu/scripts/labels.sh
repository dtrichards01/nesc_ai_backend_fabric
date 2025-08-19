#!/bin/bash

# Add labels to objects
for i in {1..8}; do

    kubectl label --overwrite=true toponodes rail-0$i -n clab-ai-fabric-single-rail eda.nokia.com/stripe-id=nvidia-stripe1
done

# Rail-01 First 8 ports assigned to tenant-1
for i in rail-01-ethernet-1-1 rail-01-ethernet-1-2 rail-01-ethernet-1-3 rail-01-ethernet-1-4 rail-01-ethernet-1-5 rail-01-ethernet-1-6 rail-01-ethernet-1-7 rail-01-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=nvidia
done

# Rail-01 Second 8 ports assigned to tenant-2..... I have removed tenant 2, but if there are another set of GPU servers, you can add second tenant concept.
#for i in rail-01-ethernet-1-9 rail-01-ethernet-1-10 rail-01-ethernet-1-11 rail-01-ethernet-1-12 rail-01-ethernet-1-13 rail-01-ethernet-1-14 rail-01-ethernet-1-15 rail-01-ethernet-1-16; do
#   kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-2
#done

# Rail-02 First 8 ports assigned to tenant-1
for i in rail-02-ethernet-1-1 rail-02-ethernet-1-2 rail-02-ethernet-1-3 rail-02-ethernet-1-4 rail-02-ethernet-1-5 rail-02-ethernet-1-6 rail-02-ethernet-1-7 rail-02-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=nvidia
done

# Rail-02 Second 8 ports assigned to tenant-2
#for i in rail-02-ethernet-1-9 rail-02-ethernet-1-10 rail-02-ethernet-1-11 rail-02-ethernet-1-12 rail-02-ethernet-1-13 rail-02-ethernet-1-14 rail-02-ethernet-1-15 rail-02-ethernet-1-16; do
#   kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-2
#done
#
#
# Rail-03 First 8 ports assigned to tenant-1
for i in rail-03-ethernet-1-1 rail-03-ethernet-1-2 rail-03-ethernet-1-3 rail-03-ethernet-1-4 rail-03-ethernet-1-5 rail-03-ethernet-1-6 rail-03-ethernet-1-7 rail-03-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=nvidia
done

# Rail-03 Second 8 ports assigned to tenant-2
#for i in rail-03-ethernet-1-9 rail-03-ethernet-1-10 rail-03-ethernet-1-11 rail-03-ethernet-1-12 rail-03-ethernet-1-13 rail-03-ethernet-1-14 rail-03-ethernet-1-15 rail-03-ethernet-1-16; do
#   kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-2
#done

# Rail-04 First 8 ports assigned to tenant-1
for i in rail-04-ethernet-1-1 rail-04-ethernet-1-2 rail-04-ethernet-1-3 rail-04-ethernet-1-4 rail-04-ethernet-1-5 rail-04-ethernet-1-6 rail-04-ethernet-1-7 rail-04-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=nvidia
done

# Rail-04 Second 8 ports assigned to tenant-2
#for i in rail-04-ethernet-1-9 rail-04-ethernet-1-10 rail-04-ethernet-1-11 rail-04-ethernet-1-12 rail-04-ethernet-1-13 rail-04-ethernet-1-14 rail-04-ethernet-1-15 rail-04-ethernet-1-16; do
#   kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-2
#done
#
#
#
# Rail-05 First 8 ports assigned to tenant-1
for i in rail-05-ethernet-1-1 rail-05-ethernet-1-2 rail-05-ethernet-1-3 rail-05-ethernet-1-4 rail-05-ethernet-1-5 rail-05-ethernet-1-6 rail-05-ethernet-1-7 rail-05-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=nvidia
done

# Rail-05 Second 8 ports assigned to tenant-2
#for i in rail-05-ethernet-1-9 rail-05-ethernet-1-10 rail-05-ethernet-1-11 rail-05-ethernet-1-12 rail-05-ethernet-1-13 rail-05-ethernet-1-14 rail-05-ethernet-1-15 rail-05-ethernet-1-16; do
#   kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-2
#done

# Rail-06 First 8 ports assigned to tenant-1
for i in rail-06-ethernet-1-1 rail-06-ethernet-1-2 rail-06-ethernet-1-3 rail-06-ethernet-1-4 rail-06-ethernet-1-5 rail-06-ethernet-1-6 rail-06-ethernet-1-7 rail-06-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=nvidia
done

# Rail-06 Second 8 ports assigned to tenant-2
#for i in rail-06-ethernet-1-9 rail-06-ethernet-1-10 rail-06-ethernet-1-11 rail-06-ethernet-1-12 rail-06-ethernet-1-13 rail-06-ethernet-1-14 rail-06-ethernet-1-15 rail-06-ethernet-1-16; do
#   kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-2
#done
#
#
# Rail-07 First 8 ports assigned to tenant-1
for i in rail-07-ethernet-1-1 rail-07-ethernet-1-2 rail-07-ethernet-1-3 rail-07-ethernet-1-4 rail-07-ethernet-1-5 rail-07-ethernet-1-6 rail-07-ethernet-1-7 rail-07-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=nvidia
done

# Rail-07 Second 8 ports assigned to tenant-2
#for i in rail-07-ethernet-1-9 rail-07-ethernet-1-10 rail-07-ethernet-1-11 rail-07-ethernet-1-12 rail-07-ethernet-1-13 rail-07-ethernet-1-14 rail-07-ethernet-1-15 rail-07-ethernet-1-16; do
#   kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-2
#done

# Rail-08 First 8 ports assigned to tenant-1
for i in rail-08-ethernet-1-1 rail-08-ethernet-1-2 rail-08-ethernet-1-3 rail-08-ethernet-1-4 rail-08-ethernet-1-5 rail-08-ethernet-1-6 rail-08-ethernet-1-7 rail-08-ethernet-1-8; do
    kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=nvidia
done

# Rail-08 Second 8 ports assigned to tenant-2
#for i in rail-08-ethernet-1-9 rail-08-ethernet-1-10 rail-08-ethernet-1-11 rail-08-ethernet-1-12 rail-08-ethernet-1-13 rail-08-ethernet-1-14 rail-08-ethernet-1-15 rail-08-ethernet-1-16; do
#   kubectl label --overwrite=true interfaces $i -n clab-ai-fabric-single-rail eda.nokia.com/tenant-id=tenant-2
#done

