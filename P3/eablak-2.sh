#!/bin/sh

ip addr add 10.1.1.2/30 dev eth0
ip addr add 2.2.2.2/32 dev lo
ip link set eth0 up
ip link set eth1 up


vtysh << VTY
configure terminal

# OSPF!

router ospf
 ospf router-id 2.2.2.2
exit

interface lo
 ip ospf area 0
exit

interface eth0
 ip ospf area 0
exit


# BGP EVPN!

router bgp 1
 bgp router-id 2.2.2.2
 no bgp default ipv4-unicast

 neighbor 1.1.1.1 remote-as 1
 neighbor 1.1.1.1 update-source lo

 address-family l2vpn evpn
  neighbor 1.1.1.1 activate
  advertise-all-vni

 exit-address-family
exit
write
VTY

# VXLAN bridge

ip link add br0 type bridge
ip link set br0 up
ip link add vxlan10 type vxlan id 10 dstport 4789 local 2.2.2.2 nolearning
ip link set vxlan10 up
ip link set vxlan10 master br0
ip link set eth1 master br0