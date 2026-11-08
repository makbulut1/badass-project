vtysh -c "show ip ospf neighbor"
vtysh -c "show ip route ospf"
vtysh -c "show bgp l2vpn evpn summary"
vtysh -c "show bgp l2vpn evpn route type multicast"
vtysh -c "show bgp l2vpn evpn route type macip"
bridge fdb show dev vxlan10