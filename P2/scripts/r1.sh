# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    r1.sh                                              :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: makbulut <makbulut@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/04/25 22:31:27 by makbulut          #+#    #+#              #
#    Updated: 2026/04/25 22:31:44 by makbulut         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

# eth0 arayüzüne dış IP ver
ip addr add 10.1.1.1/24 dev eth0

# VXLAN arayüzünü oluştur (Router-2'nin IP'sini hedefle)
ip link add vxlan10 type vxlan id 10 dev eth0 remote 10.1.1.2 local 10.1.1.1 dstport 4789
ip link set vxlan10 up

# Bridge oluştur ve bağla
ip link add br0 type bridge
ip link set br0 up
ip link set eth1 master br0
ip link set vxlan10 master br0

