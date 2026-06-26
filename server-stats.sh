#!/bin/bash

echo "===================="
echo "=      UPTIME      ="
echo "===================="

uptime

echo

echo "===================="
echo "= Total CPU usage  ="
echo "===================="

top -bn1 | grep "%Cpu(s):" | cut -d ',' -f 4 | awk '{print "Usage: " 100-$1 "%"}'

echo

echo "===================="
echo "=Total memory usage="
echo "===================="

MFP=$(free |  awk '/Mem/{print (($2 - $7) / $2 * 100"%")}')
MT=$(free -h | awk '/Mem/{print "Total:" $2}')
MF=$(free -h | awk '/Mem/{print "Free:"$4}')
MU=$(free -h | awk '/Mem/{print "Used:"$3}')

echo "$MT"
echo "$MF($MFP)"
echo "$MU"

echo "===================="
echo "= Total disk usage ="
echo "===================="

DFP=$(df | grep '/' -w | awk '{print ($2-$4)/$2 * 100"%"}')
DT=$(df -h | grep '/' -w | awk '{print "total:" $2}')
DF=$(df -h | grep '/' -w | awk '{print "Free:" $4}')
DU=$(df -h | grep '/' -w | awk '{print "Used:"$3}')

echo "$DT"
echo "$DF($DFP)"
echo "$DU"

echo "=============================="
echo "=Top 5 processe by CPU usage ="
echo "=============================="

ps -aux | sort -k3,3nr | awk '{print "Top_5_CPU:" $3}' | head  -n5

echo

echo "================================="
echo "=Top 5 processes by memory usage="
echo "================================="

ps -aux | sort -k4,4nr | awk '{print "Top_5_Mem"$4}' | head  -n5

