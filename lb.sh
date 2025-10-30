#!/bin/bash

while getopts "v:q:p:a:" opt; do
  case $opt in
	v) vip="$OPTARG" ;;
    q) lb_port="$OPTARG" ;;
	p) port="$OPTARG" ;;
    a) app_servers="$OPTARG" ;;
	\?) echo "Invalid option: -$OPTARG" ;;
  esac
done

echo $vip
echo $lb_port
echo $port
echo $app_servers

# split servers by comma
IFS=',' read -r -a app_servers <<< "$app_servers"

num_servers=${#app_servers[@]}

for ip in "${app_servers[@]}"; do
    if [ "$num_servers" == "1" ]; then
        echo "iptables -t nat -A OUTPUT -d $vip -p tcp --dport $lb_port -j DNAT --to-destination $ip:$port"
    else
        echo "iptables -t nat -A OUTPUT -d $vip -p tcp --dport $lb_port -m statistic --mode nth --every $num_servers --packet 0 -j DNAT --to-destination $ip:$port"
    fi
    num_servers=$((num_servers - 1))
done

#iptables -t nat -L
