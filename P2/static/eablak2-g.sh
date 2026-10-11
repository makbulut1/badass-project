# underlay
ip addr add 10.1.1.2/24 dev eth0
ip link set eth0 up

# bridge
ip link add br0 type bridge
ip link set br0 up

# VXLAN (VTEP)
ip link add vxlan10 type vxlan id 10 dstport 4789 local 10.1.1.2 remote 10.1.1.1 dev eth0
ip link set vxlan10 up

# bridge ports
ip link set eth1 up
ip link set eth1 master br0
ip link set vxlan10 master br0
