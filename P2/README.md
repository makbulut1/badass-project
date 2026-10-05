
# Part 2: Discovering a VXLAN

The aim for this part is discovering VXLAN network. We will do it in two mode: first; static mode second; dynamic mode. Before setting up this topology lets to go over some terms.


### OSI Reference Model

The early days of the network terms comes up. There was many different protocol produced by hardware companies. For example IBM was using SNA (System Network Architecture),  Digital was using DECNet (Digital Equipment Corporation Network) and so on.. 

But this protocolos specifically produced for that company products. When they try to connect them with other company products there were unable to communicate because they were using different network protocols. To prevent this unable comminication there should be one network protocol for all devices which is OSI.


<table align="center">
<tr>

<td width="50%" align="center" style="vertical-align:middle; padding-right:20px; text-align:center;">

In 1984 OSI (Open Systems Interconnection) Model is a conceptual framework created by the International Organization for Standardization (ISO) to describe how data is transmitted across a network using a structured seven-layer architecture.

</td>

<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/00_image.png" 
width="100%" style="; border-radius:12px;">
</td>

</tr>

</table>

In this readme file we will not go into deep for each seven layer. (If you want you can learn details from [here.](https://www.imperva.com/learn/application-security/osi-model/)) We will focus on Data Link Layer (Layer 2) and Network Layer (Layer 3).

### How Layer 2 works?

[Layer 2](https://www.etherwan.com/support/featured-articles/understanding-the-difference-between-layer-2-and-layer-3-switches-explained), called the “Data Link Layer” transfers data based on physical MAC (media access control) addresses. Every device that has a network interface controller (NIC) has a unique MAC address, assigned by the manufacturer of the device. 

Well, MAC addresses use this format: `D4-BE-D9-8D-46-9A` Allowing for over 281 trillion possible addresses.

So a Layer 2 switch transfers data based on known MAC addresses. But how does it know the MAC addresses of the devices connected to it? Whenever the switch receives a data frame, it examines the frame contents for the source and destination MAC addresses. If the source address is new to the switch, it adds the address to a “MAC Address Table”. This table is usually very simple, only containing port numbers, MAC addresses, VLAN, and sometimes whether the address was learned dynamically or statically.

<i>(VLAN, Virtual Local Area Network will explained in the below.)</i>

<table align="center">
<tr>
<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/01_image.png" 
width="100%" style="; border-radius:10px;">
</td>

<td width="50%" align="center" style="vertical-align:middle; padding-right:20px; text-align:center;">
If the destination MAC address of the data frame is in the switch’s MAC address table, it forwards the packet to the corresponding port in the table. 
</td>


</tr>

</table>

If the destination address is unknown to the switch, it sends the frame out all ports except the one on which it was received. Requiring no routing algorithm, and not needing IP addresses to forward data, Layer 2 switches are very fast, and cost less than routers. 

- However, broadcast traffic, that is traffic that is sent to every device on the network, is not controlled by Layer 2 switches. This can lead to network congestion on large networks.
- Lastly, Layer 2 switches cannot pass data between different VLANs.


### When should you use an Industrial Layer 3 switch?


<table align="center">
<tr>

<td width="50%" align="center" style="vertical-align:middle; padding-right:20px; text-align:center;">
However, as connectivity demands continue to grow in the IoT era, the number of connected edge devices is continuing to grow, resulting in an increased need of network bandwidth and organization.  

This reveals new network management challenges, and also raises new issues in data security.

</td>

<td width="35%" align="center" style="text-align:center;">
<img 
src="_images/02_image.png" 
width="100%" style="; border-radius:10px;">
</td>

</tr>

</table>

Traditional Layer 2 logic subnetting faces practical and performance limitations when applied to topologies with a large number of devices. To ensure flexible industrial application planning, Layer 3 devices have been introduced into advanced management, with a host of features that are quickly becoming “must haves”.


### Layer 3

Routing, forwarding data based on Layer 3 information, is traditionally performed by routers that use IP addresses instead of MAC addresses.

Instead of a MAC address table, Layer 3 switches use an “ARP table,” which shows both MAC and IP addresses. Examining both addresses, the Layer 3 switch will either forward the packet like a Layer 2 switch, or route it according to a routing protocol such as RIP, OSPF, or static routes.

<p align="center">
    <img src="_images/03_image.png" width="65%" style="; border-radius:12px;">
</p>

### LAN (Local Area Network) & VLAN (Virtual Local Area Network) ?

Before talking about VLAN, let's start by understanding what a LAN is. A LAN is a network that covers a limited geographical area such as a building, a house, a hospital or a school. The most popular type of LAN is Ethernet LAN.

<table align="center">
<tr>
<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/04_image.png" 
width="100%" style="; border-radius:10px;">
</td>

<td width="50%" align="center" style="vertical-align:middle; padding-right:20px; text-align:center;">


In a LAN all machines can communicate with each other. They are set to be in the same broadcast domain. 

</td>


</tr>
</table>

However, we want to have a dedicated local network with machines reserved for the marketing team and another one with machines for salespeople. Thats why we need VLAN's.


<table align="center">
<tr>
<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/05_image.png" 
width="100%" style="; border-radius:10px;">
</td>

<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/06_image.png" 
width="100%" style="; border-radius:10px;">
</td>


</tr>
</table>

A VLAN is a virtual local network, allowing you to divide a single physical network into  mutlitple logical networks, all on the same switch. As a reminder, a switch connects multiple machines within the same local network. 

This means you can create mutliple LAN's on a single physical infrastructure, each with it's own broadcast domain. Here, the 2 VLAN's allow seperating devices according to depertmens, even though both are physically connected to the same network.

VLAN allow dividing this enterprise network into distinct logical segments. To do this, you need to configure each port of the switch (called access point) to be part of a VLAN.

<!-- ### What is VXLAN?
### Static Mode VXLAN -->