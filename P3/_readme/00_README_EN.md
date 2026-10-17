This file is prepared as the English version of the [readme file](00_README_EN.md), which was written in Turkish. It gives basic information to avoid confusion caused by the many concepts and details in the project, and to make the topics easier to understand.

The topics are written with the idea that you already know some concepts at a basic level. So in some parts, I did not go into detail and only talked about them briefly. You can research the missing parts by yourself. For deeper information, you can read the documents.

## Concepts

In this part of the project, we are expected to explore the BGP EVPN principles. Like we did in the previous part (part 2), we need to understand the other concepts we will use in the network to build the expected topology. Now let's start with the first of these concepts, OSPF..

<b>OSPF (Open Shortest Path First)</b> does dynamic IP routing with the logic of "use the shortest path", using the SPF (shortest path first / dijkstra) algorithm. It looks at the neighbors of the configured interfaces in the network, builds the network topology, and creates its route by choosing the shortest path to the destination.


<table align="center">
<tr>

<td width="43.4%" align="center" style="text-align:center;">
<img 
src="../_images/00_image.png" 
width="100%" style="; border-radius:12px;">
<p>Single Area OSPF</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/01_image.png" 
width="100%" style="; border-radius:12px;">
<p>Multi Area OSPF</p>
</td>

</tr>

</table>


It supports the area structure (in part 3 of the project, we will build it as a single area). When the whole topology is learned, the shortest path is calculated correctly. But this also makes this protocol a routing protocol that uses a lot of resources (CPU-RAM).

Let's look at how OSPF works:

- When a router starts, it learns its active interfaces and the networks connected to it.

- It sends a Hello message to all the routers it is connected to. In other words, it makes neighbors! (Hello messages are sent every 10 seconds.)

- The router creates an LSA (link-state advertisement) packet. This packet has the routers' connections, interfaces, and cost information. This packet is flooded (sent) to all neighbor routers.

- The router that sends the LSA packet also receives LSA packets from other routers in the same way. In this way, all routers get a copy of the LSA packets. This information is kept in the LSDB (link-state database).

- A router that sees a change in the network informs the DR (Designated Router) and the BDR (Backup Designated Router). (The details are not very important for us.)

- With the SPF algorithm, the shortest path is found using the information collected in the database.

- Every LSA is refreshed by itself when its age reaches 30 minutes (LSA refresh).

<hr>

Without getting lost in the details, it is enough for us to understand why we run OSPF:

<p align="center">
    <img src="../_images/02_image.png" width="65%" style="; border-radius:40px;">
</p>

1) The router makes neighbors with other routers (Hello messages and neighbor state)
2) LSA information is shared (topology information is learned)
3) The LSDB is created and SPF runs (calculation of the lowest-cost path)
4) The routing table is created (VTEPs can reach the IP addresses they need)

With this information, we can build the OSPF structure in part 3. Now it is time for the BGP basics..

<b>BGP (Border Gateway Protocol)</b> is used to connect autonomous systems (AS) to each other in any topology. So it is the protocol that everyone uses between domains. It has two types:

- <b>eBGP</b> (external): It gets reachability information from neighbor autonomous systems.
- <b>iBGP</b> (internal): It sends this reachability information to everyone inside the autonomous system.

<p align="center">
    <img src="../_images/03_image.png" width="55%" style="; border-radius:40px;">
</p>

In the picture, there is an <i>external BGP</i> session between 3a in AS3 and 1c in AS1. 1c then shares the information it received inside its own AS1 area with <i>internal BGP</i>.

<table align="center">
<tr>

<td width="55%" align="center" style="text-align:center;">
<img 
src="../_images/04_image.png" 
width="100%" style="; border-radius:12px;">
</td>

<td width="50%" align="center" style="text-align:center;">
<p>The BGP routers 3a and 1c, which make a BGP session, are called "peers".</p>
</td>

</tr>

</table>

BGP does not find the shortest path, it finds the best path! So, what is the difference between the shortest and the best? We can think of it like this: BGP works based on certain rules (policies). Let's say there is a rule between two autonomous systems: "You cannot send packets of type 'x' through me." In this case, BGP finds alternative best paths based on these rules.

Another important feature of BGP is that it allows any subnet to say "I am here" to the internet. It makes this information spread.

It is useful to make this clear here:

- <b>OSPF</b> is an IGP (Interior Gateway Protocol). It works inside a single administrative area, which means a single autonomous system. It learns the topology of the network and calculates the lowest-cost path on this topology.

- <b>BGP</b> is an EGP (Exterior Gateway Protocol). It does routing between the same and different (iBGP / eBGP) autonomous systems (it is the main protocol of the internet). Routers share reachable networks and information about these routes. BGP decides the preferred route by considering route attributes and network policies.


<p align="center">
    <img src="../_images/05_image.png" width="50%" style="; border-radius:40px;">
</p>

- OSPF is <b>link-state</b>. Each router shares the state of all the connections between them with LSAs. So everyone has the same topology map, and each router calculates the shortest path by itself with the Dijkstra (SPF) algorithm.

- BGP is <b>path-vector</b>. Routers do not keep a topology map. Instead, they tell each other which network can be reached through which AS path (AS-PATH). The decision is made not only by distance, but by policies.

So actually, they are not competitors, they complete each other. If everything is clear up to here, the new topic we need to learn is Route Reflector (RR). Let's see how RR works with BGP.. 

We learned above what iBGP is. As a reminder, we can say that iBGP does the distribution inside the AS. There is a rule in iBGP: `a route learned from one iBGP neighbor is not passed to another iBGP neighbor`. Because.. 

The route information learned from an iBGP neighbor needs to be passed to all BGP routers inside the AS. So, for all routers in iBGP to learn the routes from each other, the classic way is that every router makes a direct iBGP session with all the other routers. This is called <i>full mesh</i>!

As the number of routers grows, the number of these sessions grows too. `Formula: n × (n-1) / 2 sessions`. With 10 routers, 45 sessions are needed. When the number of routers is 100, 4950 sessions are needed. This makes this setup hard in big networks.

<b>RR (route reflector)</b> can reflect some of the iBGP routes it learned to other suitable iBGP neighbors. So the other routers do not need to make neighbors with each other; all of them only make a neighbor with the RR.


<table align="center">
<tr>

<td width="52%" align="center" style="text-align:center;">
<img 
src="../_images/06_image.png" 
width="100%" style="; border-radius:12px;">
<p>Full mesh</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/07_image.png" 
width="100%" style="; border-radius:12px;">
<p>iBGP peering with the RR at the top</p>
</td>

</tr>

</table>

Here, the router that reflects the routes is called the Route Reflector, and the routers that are connected to the Route Reflector and get routes from it are called clients. (We did not go into detail about the other rules of RR, because they are not needed in this project.)

If we connect the concepts we learned so far with the topology that the subject asks for:

<p align="center">
    <img src="../_images/08_image.png" width="50%" style="; border-radius:40px;">
</p>

We understood that the _wil-1 device at the top is the Route Reflector and why we use it. _wil-2, _wil-3, and _wil-4 are the leaf/VTEP devices of the topology, as we learned in part 2. At the same time, they now become the clients of the RR!

We also learned the OSPF and BGP protocols, but here it says "OSPF Lo + BGP". What is Lo here? <b>Lo (loopback interface)</b> is a virtual (logical) interface created on a router. So why do we need it?

If the IP address of a physical interface is used as an identity, when that link goes down (for example, when the cable is unplugged or the port is closed), the router cannot be reached through that address. A loopback address does not depend on links. As long as the router can be reached by any path, it stays reachable.

For example, let's say a router has 3 interfaces: e0, e1, and lo. Here, even if one of the e0 or e1 connections is cut, if routing is possible over the other link, the lo address of the router can still be reached.

If we look at it according to the subject: there are 4 routers in the picture. The RR _wil-1 connects to three leaves (_wil-2, _wil-3, _wil-4) with its ports e0, e1, and e2. We will give each router a loopback IP address. In this topology, each leaf has only one link to the RR, but if a second link is added later, thanks to the loopback, the BGP session stays up without any change.

In general; OSPF makes the loopback addresses of the routers reachable from each other. iBGP (and later EVPN) sessions are created over these loopbacks.

When we look at it in general, this picture starts to make more sense to us now. Of course, there are other concepts we need to learn to build the topology correctly. Let's continue with them..

The goal of the project in Part 3 is not only to announce IP networks. It is also to share with the other devices the information about which MAC address is behind which VTEP device in the VXLAN network. This is where MP-BGP comes in.

While normal BGP can only carry IPv4 unicast information, <b>MP-BGP (Multiprotocol BGP)</b> can also carry different address types like IPv4 multicast, IPv6 unicast, IPv6 multicast, and L2VPN EVPN. So MP-BGP is the extended version of BGP. It does this thanks to these new features:

- Address Family Identifier (AFI)
- Subsequent Address Family Identifier (SAFI)
- Multiprotocol Reachable Network Layer Reachability Information (MP_REACH_NLRI)
- Multiprotocol Unreachable Network Layer Reachability Information (MP_UNREACH_NLRI)
- BGP Capabilities Advertisement

If we look at AFI and SAFI: AFI shows which address family the information is related to (IPv4, IPv6, L2VPN), and SAFI shows what type of information it is inside that address family (unicast, multicast, EVPN ..). EVPN routes are defined in MP-BGP with the values AFI = L2VPN and SAFI = EVPN. (We do not need to go into the details of the other features in this project.)

Up to here, you may feel like you are drowning in concepts, but actually you are not. After we understand EVPN, we will put all of this together in one example.

What is EVPN, which was mentioned above? What does the project title "Discovering BGP with EVPN" mean? Now it is time to understand EVPN..

Now let's go back to the very beginning, even to part 2. We learned what VXLAN is, right? How it works with VTEP devices, etc. Here, let's ask this question: How will we know the destination MAC address?

As a reminder, in the exercise in Part 2, after we created the tunnel between the VTEPs, we sent the data in two ways:

- In the first, we wrote the address of the other VTEP by hand (static). Example: `ip link add vxlan10 type vxlan id 10 dstport 4789 local 10.1.1.1 remote 10.1.1.2 dev eth0`
- In the second, we used a multicast group. Example: `ip link add vxlan10 type vxlan id 10 dstport 4789 group 239.1.1.1 dev eth0`

In both ways, MAC addresses are learned with flood and learn. The reason we did this was that in VXLAN, VTEPs do not know which MAC address is behind which VTEP. So we do flood and learn. Depending on the size of the network, we can easily see that writing the addresses of all devices by hand, or increasing the network traffic with multicast, is not very efficient. EVPN was developed as the solution to this.

<b><i>In EVPN (Ethernet VPN), VTEPs announce the MAC addresses behind them with BGP.</i></b> In other words, EVPN is used together with BGP (MP-BGP). BGP EVPN makes it possible to announce information like the MAC addresses that VTEPs learned and which end devices are behind which VTEP to the other VTEPs with EVPN routes!

VXLAN is known as the <b>data plane</b>. So it carries the data: it encapsulates the user's frame, sends it to the other VTEP, and opens it there. But at the same time, it asks this question: "How do I go to the destination?". The part that decides how to go to the destination, in other words, that creates the routing information and fills the tables, is the <b>control plane</b>. OSPF, IS-IS, MPLS, EVPN.. These protocols create the answer to the question "How should we go to the destination?". EVPN is a signaling (a protocol that announces information) protocol that gives VXLAN the information "which MAC is behind which VTEP?". This is why EVPN and VXLAN work very closely together. But they are not the same thing!

Now let's put all the concepts together with the topology we will build:

| Layer / Protocol | Description |
|---|---|
| SPF | Makes loopback addresses reachable from each other (underlay) |
| iBGP + RR | Creates BGP sessions between the leaves through _wil-1 in a scalable way |
| MP-BGP (L2VPN EVPN) | Carries EVPN routes over these sessions |
| VXLAN | Carries host traffic between the leaves by tunneling (overlay) |

If we explain it with a flow:

1. host_wil-1 is connected to _wil-2. _wil-2 learns the MAC address of this host.
2. _wil-2 sends this to the RR (_wil-1) as an EVPN route: "This MAC is behind me, my VTEP address is 2.2.2.2".
3. The RR reflects this route to the other clients (_wil-3, _wil-4).
4. Now _wil-3 and _wil-4 know that they will create a VXLAN tunnel to 2.2.2.2 to go to that MAC.

We have learned all the concepts we need. Now all the concepts should be settled in your mind.

(NOTE: I recommend you watch this [video](https://www.youtube.com/watch?v=3zjf1dPB_Es).)

Lastly, the subject talks about the different route types of BGP EVPN: type 2 and type 3.

- <b>Type 2 (MAC/IP Advertisement)</b> is used to announce which MAC address in an Ethernet network is behind which VTEP device. So you can think of it like this: "This MAC address (and its IP address, if there is one) is behind me, in this VNI, and my VTEP address is this."

- <b>Type 3 (Inclusive Multicast Ethernet Tag Route)</b> is used to announce to the other VTEPs that a VTEP has joined a certain VXLAN network. So you can think of it like this: "I am a member of this VNI, and my VTEP address is this."

We will do the BGP EVPN configuration using these two route types.