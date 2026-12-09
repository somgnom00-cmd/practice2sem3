#!/usr/bin/env bash
set -eu

ip -br -4 addr show
ip -4 route
read -r -p 'Родительский Ethernet-интерфейс: ' parent
ip link show dev "$parent" > /dev/null
read -r -p 'Подсеть этого интерфейса в формате CIDR: ' subnet
read -r -p 'IPv4 шлюза этой подсети: ' gateway
host_ip=$(ip -o -4 addr show dev "$parent" scope global | awk 'NR==1 {sub(/\/.*/, "", $4); print $4}')
if [[ -z "$host_ip" || -z "$gateway" || -z "$subnet" ]]; then
    echo 'Укажите интерфейс с IPv4, его подсеть и шлюз.' >&2
    exit 1
fi
docker network create --driver macvlan --subnet "$subnet" \
  --gateway "$gateway" --aux-address "host=$host_ip" \
  -o "parent=$parent" dlab-mac
