#!/bin/bash

# Read targets from local git-ignored file
if [ ! -f "targets.conf" ]; then
    echo "Error: targets.conf not found."
    exit 1
fi
source targets.conf

echo "Running Isolation Tests..."

echo "Test 1: Break to Home"
ping -c 4 $HOME_IP

echo "Test 2: Break to Atlas (Port 8006)"
nmap -Pn -p 8006 $ATLAS_IP

echo "Test 3: Break to Firewall Admin"
nmap -Pn -p 443,8080 $FIREWALL_IP