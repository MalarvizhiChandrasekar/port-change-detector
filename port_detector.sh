#!/bin/bash

echo "Enter Target IP:"
read ip

echo ""
echo "Scanning Old Ports..."
nmap $ip | grep open > old_scan.txt

echo ""
echo "Waiting 10 seconds..."
sleep 10

echo ""
echo "Scanning New Ports..."
nmap $ip | grep open > new_scan.txt

echo ""
echo "Comparing Results..."

echo ""
echo "New Open Ports:"
grep -Fxv -f old_scan.txt new_scan.txt

echo ""
echo "Closed Ports:"
grep -Fxv -f new_scan.txt old_scan.txt
