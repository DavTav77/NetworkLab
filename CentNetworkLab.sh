#!/bin/bash

#Network Scan cript used for CentOS Network Lab, David Taveras 12/3/25

sudo systemctl restart NetworkManager
#This command will refresh network settings making sure the info is accurate
echo " This file contains basic system info, including Hostname, System Version, and additional Networking Info "
echo
echo " --- Hostname --- "
hostname
echo
#Line above shows hostname of PC
echo " --- System Version --- "
cat /etc/centos-release
echo
#Lines above prints system version
echo " --- Network Info --- "
nmcli dev show
echo
#This will give a large chunk of Basic networking info we needs. THis includes Network interface, IPv4 Address, Connection Gateway, and DNS Server
echo " --- Network Interface --- "
ip link
echo
#This command will show the avaiable network interfaces
echo " --- DHCP Settings --- "
ip route
echo
#The comand above will show the DHCP information
echo " --- Speedtest --- "
speedtest-cli --secure
#The command above will run a speed test
