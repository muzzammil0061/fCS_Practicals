#!/bin/bash
# Practical 11 (Lab 24-25): Cloud-based virtual machine + basic Linux ops
# Student : Muzzammil | Roll No : 2610990061
#
# PART 1 - run on your own computer (needs Google Cloud SDK, gcloud):
#   gcloud compute instances create vm-muzzammil \
#        --machine-type=e2-micro \
#        --image-family=ubuntu-2204-lts --image-project=ubuntu-os-cloud
#   gcloud compute ssh vm-muzzammil          # connect to the instance
#   (Or use the Cloud Console: Compute Engine > Create Instance > SSH)
#
# PART 2 - run the commands below INSIDE the VM (after SSH login):

pwd
mkdir -p cloud_lab
cd cloud_lab
echo "Muzzammil - Chitkara University" > cloud.txt
cat cloud.txt
ls -l

# PART 3 - back on your own computer: stop the instance to avoid charges
#   gcloud compute instances stop vm-muzzammil
