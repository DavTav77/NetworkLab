#!/bin/bash
#Network Scan Script Used for Networking Lab, David Taveras 12/2/25

echo " This file contains the basic system info. Including name, system version, and additional Network info "
echo " --- Hostname --- "
hostname
#Line above adds the hostname of PC
echo " --- LSB_Release --- "
lsb_release -a
#Tells us info on the version of Linux we are using
echo " --- IP Address --- " 
ip a  
#Able to see the IP address in use
echo " --- IP Link --- " 
ip link 
#Gives the names of avaiable Network INterfaces
echo " --- Speedtest --- " 
/usr/bin/speedtest-cli
#Runs a network speedtest so we can see download and upload rate
echo " --- ResolveCTL --- "
resolvectl status
#We can see whether or not DNS is enabled
echo " --- IP Route --- "
ip route
#Shows us whether or not DHCP is enabled









