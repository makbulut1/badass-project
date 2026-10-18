#!/bin/sh
vtysh -c "show ip ospf neighbor"
vtysh -c "show ip route ospf"
vtysh -c "show bgp l2vpn evpn summary"
vtysh -c "show bgp l2vpn evpn route type multicast"   # Type 3
vtysh -c "show bgp l2vpn evpn route type macip"       # Type 2
bridge fdb show dev vxlan10                            # leaf