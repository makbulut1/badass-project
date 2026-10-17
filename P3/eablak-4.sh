#!/bin/sh

ip addr add 10.1.1.10/30 dev eth2
ip addr add 4.4.4.4/32 dev lo
ip link set eth2 up
ip link set eth0 up


vtysh << VTY
configure terminal

# OSPF!

router ospf
 ospf router-id 4.4.4.4
exit

interface lo
 ip ospf area 0
exit

interface eth2
 ip ospf area 0
exit


# BGP EVPN!

router bgp 1
 bgp router-id 4.4.4.4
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
ip link add vxlan10 type vxlan id 10 dstport 4789 local 4.4.4.4 nolearning
ip link set vxlan10 up
ip link set vxlan10 master br0
ip link set eth0 master br0