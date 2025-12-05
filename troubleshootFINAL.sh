#!/bin/bash

echo " ---- Troubleshooting Script ---- "
echo
echo " Which Linux Distro are you running? "
echo "1.) Ubuntu Server"
echo "2.) CentOS Server"
echo "3.) Exit"

read -p "Enter your option : " option

if [ $option = 1 ]; then
	echo " -- Troubleshooting Ubuntu -- "
	echo
	echo "1.) Restart Network Connection "
	echo "\$sudo systemctl restart NetworkManager"
	echo "This command will refresh your network configuration"
	echo
	echo "1.) Confirm Internet Connection "
	echo "\$ping -c 4 8.8.8.8 "
	echo "This will ping the Google's DNS server to see if you have internet connection"
	echo "If you are unable to connect, confirm that wifi/ethernet is enabled and then reboot your PC"
	echo
	echo "2.) Trace a route to a website "
	echo "\$traceroute google.com "
	echo "This will run a trace route command to google.com. If you are unable to connect you can see the point of failure"
	echo
	echo "3.) Set Static IP "
	echo "\$sudo ip addr add <Enter IP Here>/24 dev <Enter Network Interface here>"
	echo "This will set the static IPv4 for your Network Interface of choice"
	echo "\$sudo route add default gw <Internet Gateway IP address> "
	echo "From here your static IP will be setup. You can review IP configuration via \$ip a"
	echo
	echo "4.) Set DNS Status "
	echo "Access DNS settings via \$sudo vi /etc/network/interfaces"
	echo "Next to \"dns-nameservers\" you can view DNS servers in use"
	echo "To add an additional server enter a space and the new server next to the original"
	echo "example: dns-nameservers X.X.X.X Y.Y.Y.Y "
	echo
	echo "Thank you! Come Again! "

elif [ $option = 2 ]; then
	echo " -- Troubleshooting CentOS -- "
	echo
	echo "1.) Restart Network Connection"
	echo "\$sudo systemctl restart NetworkManager"
	echo "This command will refresh your network configuration"
	echo
	echo "2.) Confirm Internet Connection"
	echo "\$ping -c 4 8.8.8.8"
	echo "This command will ping Google's DNS server to see if you have internet connection"
	echo "If you are unable to connect, confirm that wifi/ethernet is enabled"
	echo "If that doesn't resart Network Manager"
	echo "If none of these work reboot your PC"
	echo
	echo "2.) Trace a route to a website "
	echo "\$tracepath google.com "
	echo "This will run a trace route command to google.com. If you are unable to connect you can see the point of failure"
	echo
	echo "3.) Set Static IP "
	echo "\$sudo ip addr add <Enter IP Here>/24 dev <Enter Network Interface here>"
	echo "This will set the static IPv4 for your Network Interface of choice"
	echo
	echo "4.) Set DNS Status "
	echo "Access DNS settings via \$sudo vi /etc/resolv.conf"
	echo "Next to \"nameserver\" you can view DNS servers in use"
	echo "To add an additional server add a new line with the server you wish to use"
	echo "example: nameserver X.X.X.X "
	echo
	echo "Thank you! Come Again! "
		
elif [$option = 3 ]; then
	echo " -- Exiting --"



fii
