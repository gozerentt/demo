#!/bin/bash
hostnamectl set-hostname isp; exec bash
ip -c -br a
apt-get update
apt-get install iptables tzdata -y

cp -r /etc/net/ifaces/enp7s1 /etc/net/ifaces/enp7s2
cp -r /etc/net/ifaces/enp7s1 /etc/net/ifaces/enp7s3

echo "BOOTPROTO=static" > /etc/net/ifaces/enp7s2/options
echo "TYPE=eth" >> /etc/net/ifaces/enp7s2/options
echo "172.16.1.1/28" > /etc/net/ifaces/enp7s2/ipv4address

echo "BOOTPROTO=static" > /etc/net/ifaces/enp7s3/options
echo "TYPE=eth" >> /etc/net/ifaces/enp7s3/options
echo "172.16.2.1/28" > /etc/net/ifaces/enp7s3/ipv4address

sed -i 's/net.ipv4.ip_forward = 0/net.ipv4.ip_forward = 1/' /etc/net/sysctl.conf
systemctl restart network
iptables -t nat -A POSTROUTING -o enp7s1 -j MASQUERADE
iptables-save > /etc/sysconfig/iptables
systemctl enable --now iptables
timedatectl set-timezone Europe/Moscow

ip -c -br a
date