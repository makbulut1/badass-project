#!/bin/sh

ip addr add 10.1.1.1/30 dev eth0
ip addr add 10.1.1.5/30 dev eth1
ip addr add 10.1.1.9/30 dev eth2
ip addr add 1.1.1.1/32 dev lo

ip link set eth0 up
ip link set eth1 up
ip link set eth2 up


vtysh << VTY
configure terminal

# OSPF!

router ospf
 ospf router-id 1.1.1.1
exit

interface lo
 ip ospf area 0
exit

interface eth0
 ip ospf area 0
exit

interface eth1
 ip ospf area 0
exit

interface eth2
 ip ospf area 0
exit


#  BGP + EVPN !

router bgp 1
 bgp router-id 1.1.1.1
 no bgp default ipv4-unicast
 
 neighbor 2.2.2.2 remote-as 1
 neighbor 2.2.2.2 update-source lo
 
 neighbor 3.3.3.3 remote-as 1
 neighbor 3.3.3.3 update-source lo
 
 neighbor 4.4.4.4 remote-as 1
 neighbor 4.4.4.4 update-source lo
 
 address-family l2vpn evpn
  neighbor 2.2.2.2 activate
  neighbor 2.2.2.2 route-reflector-client
 
  neighbor 3.3.3.3 activate
  neighbor 3.3.3.3 route-reflector-client
 
  neighbor 4.4.4.4 activate
  neighbor 4.4.4.4 route-reflector-client
 
 exit-address-family

exit
write
VTY