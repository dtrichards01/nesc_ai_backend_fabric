ip link add link eth1 name eth1.1 type vlan id 169
ip -6 addr add fd00:1:1:1:0:5:0:2/96 dev eth1.1
ip link set eth1.1 up
#
ip link add link eth2 name eth2.1 type vlan id 169
ip -6 addr add fd00:1:2:1:0:5:0:2/96 dev eth2.1
ip link set eth2.1 up
#
ip link add link eth3 name eth3.1 type vlan id 169
ip -6 addr add fd00:1:3:1:0:5:0:2/96 dev eth3.1
ip link set eth3.1 up
#
ip link add link eth4 name eth4.1 type vlan id 169
ip -6 addr add fd00:1:4:1:0:5:0:2/96 dev eth4.1
ip link set eth4.1 up
#
ip link add link eth5 name eth5.1 type vlan id 169
ip -6 addr add fd00:1:5:1:0:5:0:2/96 dev eth5.1
ip link set eth5.1 up
#
ip link add link eth6 name eth6.1 type vlan id 169
ip -6 addr add fd00:1:6:1:0:5:0:2/96 dev eth6.1
ip link set eth6.1 up
#
ip link add link eth7 name eth7.1 type vlan id 169
ip -6 addr add fd00:1:7:1:0:5:0:2/96 dev eth7.1
ip link set eth7.1 up
#
ip link add link eth8 name eth8.1 type vlan id 169
ip -6 addr add fd00:1:8:1:0:5:0:2/96 dev eth8.1
ip link set eth8.1 up
#

ip -6 route add fd00:1:1:1::/64 via fd00:1:1:1:0:5:0:1 dev eth1.1
ip -6 route add fd00:1:2:1::/64 via fd00:1:2:1:0:5:0:1 dev eth2.1
ip -6 route add fd00:1:3:1::/64 via fd00:1:3:1:0:5:0:1 dev eth3.1
ip -6 route add fd00:1:4:1::/64 via fd00:1:4:1:0:5:0:1 dev eth4.1
ip -6 route add fd00:1:5:1::/64 via fd00:1:5:1:0:5:0:1 dev eth5.1
ip -6 route add fd00:1:6:1::/64 via fd00:1:6:1:0:5:0:1 dev eth6.1
ip -6 route add fd00:1:7:1::/64 via fd00:1:7:1:0:5:0:1 dev eth7.1
ip -6 route add fd00:1:8:1::/64 via fd00:1:8:1:0:5:0:1 dev eth8.1
