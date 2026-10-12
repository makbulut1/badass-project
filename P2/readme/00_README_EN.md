needs to update!


## Concept

If our goal is send a package from one device to another we need to understand some concepts. Let's understand how the things are working..

What's the answer for "What is internet?" The simplest answer is "Network communication" right? So two device can communicate if this devices using same protocol. Protocol? What is this protocol? This protocol designed by ISO and called [OSI model](#osi-reference-model)

The important layers in this model are Layer 2 (Data Link) and Layer 3 (Network). [Layer 2](#how-layer-2-works) works with MAC addresses and [Layer 3](#layer-3) works with IP addresses. Let's keep this informations in mind.

In other hand, there are devices able us to connect with other devices. When we want to send any package from source to destination device. How it  can find the correct path to go destination device? In here devices like switch, router, hub, bridge and so on.. helps us.

We need two of them: [switch and router](#what-is-the-difference-between-a-switch-and-a-router). As a basically switch works with MAC addresses and router works with IP addresses. As you learn from above; MAC addresses handled in Layer 2 and IP addresses handled in Layer 3.

The table i want from you to form in your mind is:


<p align="center">
    <img src="../_images/pre/11_image.png" width="65%" style="; border-radius:12px;">
</p>


Let's give a small example for how they are working:

``` bash
- 192.168.1.10
- 192.168.1.11
- 192.168.2.10
```

First and second can comminucate via switch and thirt one can comminucate to others via router. The devices connected to switch they are communicating when they are in the same network and we call it LAN (local area network). If they want to connect to devices in other networks we call it WAN (wide area network). A switch primarily connects devices within a Layer 2 network, while a router connects different IP networks.

Devices in the same Layer 2 network can belong to the same broadcast domain which is allow all of them to comminucate with each other. But what if we don't want this? Let's say if switch will send a request to network why all devices will get this request? Isn't will make extra process? Or why one device in the network can send a request to a any other device if they shouldn't comminucate? Wouldn't it be better for the network to operate within a specific set of regulations?

The answer is [YES](#lan-local-area-network-vlan-virtual-local-area-network) and we call it VLAN (virtual local area network). With VLAN we can seperate devices in different groups. For example if we have 10 devices in network. We can put 5 of them to group A and rest 5 of them group B. So after this change even all devices in same network in the reality but with VLANs, devices in different groups are isolated from each other at Layer 2 because each VLAN represents a separate broadcast domain. Why is this? Because as in the name VLAN (V=virtual) we add virtual layer in this network. In the physically exsistence, are they in same network ? Yes. Do they know about it? No. Can any device send a request to any device in other broadcast domain? No. Who manage all the traffic in this network ? Switch. Switch knows which device in which broadcast domain. Because all broadcasts in network have their tag. And we call it [VLAN tag](#vlan-tagging). Imagine like this:

<p align="center">
    <img src="../_images/pre/06_image.png" width="50%" style="; border-radius:12px;">
</p>

<i>(VLAN1 and VLAN2 in images are our VLAN tag names.)</i>

What we did so far in the above with switch and VLAN is for LAN and works on Layer 2. The 12-bit VLAN ID field provides up to 4096 VLAN identifiers, with 4094 commonly usable VLAN IDs. If we have small company then this concept will be enough but what about if you have huge company like data center or cloud? This number will not be enough right? And also you can use VLAN in LAN when you have switches. But in big networks you need router also. So [this requirements](#what-is-vxlan-virtual-extensible-local-area-networks-is-it-necessity) points to new term "VXLAN".

[VXLAN](#how-does-vxlan-work) (virtual extensible loval area network) can works on 2^24 (equals to 16 million) possible VXLAN identifiers. This number quite enough. VLAN provides Layer 2 segmentation, while VXLAN creates a Layer 2 overlay network over a Layer 3 IP underlay. It descibe it as: VXLAN operates at Layer 2 over Layer 3. It's important to understand this part! Let's over it.

What's the main goal of VXLAN? It can connect devices with router in layer 3 while they are in different networks (different locations) but it makes these machines operate as if they were on the same network! For example: PC1 in A city and PC2 in a B city. In the reality they are in different network but with VXLAN they assume that they are in same network. But how is this possible?

VXLAN using tunelling process. Tunneling means simply: you are creating virtual layer 2 on network. It's calls "overlay". This proccess handled by [VTEP](#vtep) devices. Basically VTEP (VXLAN Tunnel Endpoint) job is when a packages comes from Layer 2, its putting this package into UDP package and adding IP. We call this process encapsulation. Until this converted package arriving the destination (target VTEP) device it proceeds in this manner in the network. When its arrived target VTEP device this UDP discarted and sending to host machin with Layer 2. This discarding proccess called as decapsulation.

There is [two things](#overlay-vs-underlay) in here, when a package comes out from source device to a destination device we need to know whether these two devices can communicate with each other. If they can, the source device can send the packet to the destination.

From the device's point of view, it may look like the destination is directly reachable through the same Layer 2 network. However, we may not care about how the packet physically travels between the source and destination. This virtual view of the network is called the overlay.

In reality, the packet may have to travel through multiple routers and Layer 3 networks before reaching the destination. The physical network that provides this connectivity is called the underlay.

In the overlay, we are mainly concerned with the virtual network and whether the destination can be reached through it. The actual path taken by the packet is handled by the underlay network. Imagine like this:

<p align="center">
    <img src="../_images/pre/12_image.png" width="60%" style="; border-radius:12px;">
</p>

Here is some terms tried to explained. If you want to read about detailly and more technical language you can continue with below writes.


## Quick Links

- [OSI Reference Model](#osi-reference-model)
- [How Layer 2 works?](#how-layer-2-works)
- [When should you use an Industrial Layer 3 switch?](#when-should-you-use-an-industrial-layer-3-switch)
- [Layer 3](#layer-3)
- [LAN (Local Area Network) & VLAN (Virtual Local Area Network) ?](#lan-local-area-network-vlan-virtual-local-area-network)
- [What Is VXLAN (Virtual Extensible Local-Area Networks), Is It Necessity?](#what-is-vxlan-virtual-extensible-local-area-networks-is-it-necessity)
- [How Does VXLAN Work?](#how-does-vxlan-work)
- [VTEP](#vtep)
- [Overlay vs Underlay](#overlay-vs-underlay)
- [VLAN vs. VXLAN](#vlan-vs-vxlan)
- [What is the difference between a switch and a router?](#what-is-the-difference-between-a-switch-and-a-router)


## Definitions of Terms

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
src="../_images/pre/00_image.png" 
width="100%" style="; border-radius:12px;">
</td>

</tr>

</table>

In this readme file we will not go into deep for each seven layer. (If you want you can learn details from [here.](https://www.imperva.com/learn/application-security/osi-model/)) We will focus on Data Link Layer (Layer 2) and Network Layer (Layer 3).

### How Layer 2 works?

Layer 2, called the “Data Link Layer” transfers data based on physical MAC (media access control) addresses. Every device that has a network interface controller (NIC) has a unique MAC address, assigned by the manufacturer of the device. 

Well, MAC addresses use this format: `D4-BE-D9-8D-46-9A` Allowing for over 281 trillion possible addresses.

So a Layer 2 switch transfers data based on known MAC addresses. But how does it know the MAC addresses of the devices connected to it? Whenever the switch receives a data frame, it examines the frame contents for the source and destination MAC addresses. If the source address is new to the switch, it adds the address to a “MAC Address Table”. This table is usually very simple, only containing port numbers, MAC addresses, VLAN, and sometimes whether the address was learned dynamically or statically.

<i>(VLAN, Virtual Local Area Network will explained in the below.)</i>

<table align="center">
<tr>
<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/pre/01_image.png" 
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
src="../_images/pre/02_image.png" 
width="100%" style="; border-radius:10px;">
</td>

</tr>

</table>

Traditional Layer 2 logic subnetting faces practical and performance limitations when applied to topologies with a large number of devices. To ensure flexible industrial application planning, Layer 3 devices have been introduced into advanced management, with a host of features that are quickly becoming “must haves”.


### Layer 3

Routing, forwarding data based on Layer 3 information, is traditionally performed by routers that use IP addresses instead of MAC addresses.

Instead of a MAC address table, Layer 3 switches use an “ARP table,” which shows both MAC and IP addresses. Examining both addresses, the Layer 3 switch will either forward the packet like a Layer 2 switch, or route it according to a routing protocol such as RIP, OSPF, or static routes.

<p align="center">
    <img src="../_images/pre/03_image.png" width="65%" style="; border-radius:12px;">
</p>

<a id="lan-local-area-network-vlan-virtual-local-area-network"></a>
### LAN (Local Area Network) & VLAN (Virtual Local Area Network) ?

Before talking about VLAN, let's start by understanding what a LAN is. A LAN is a network that covers a limited geographical area such as a building, a house, a hospital or a school. The most popular type of LAN is Ethernet LAN.

<table align="center">
<tr>
<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/pre/04_image.png" 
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
src="../_images/pre/05_image.png" 
width="100%" style="; border-radius:10px;">
</td>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/pre/06_image.png" 
width="100%" style="; border-radius:10px;">
</td>


</tr>
</table>

A VLAN is a virtual local network, allowing you to divide a single physical network into  mutlitple logical networks, all on the same switch. As a reminder, a switch connects multiple machines within the same local network. 

This means you can create mutliple LAN's on a single physical infrastructure, each with it's own broadcast domain. Here, the 2 VLAN's allow seperating devices according to depertmens, even though both are physically connected to the same network.

VLAN allow dividing this enterprise network into distinct logical segments. To do this, you need to configure each port of the switch (called access point) to be part of a VLAN.

### VLAN Tagging

VLAN Tagging is a method used to identify and separate network traffic in Virtual Local Area Networks (VLANs). Defined by the IEEE 802.1Q standard, it adds a VLAN ID to Ethernet frames. This allows network switches to differentiate traffic from multiple VLANs on a single physical connection. VLAN tagging improves network organization, security, and performance by isolating devices into separate logical networks. It is commonly used in industrial automation to segment traffic between HMI, PLC, and other devices.

### What Is VXLAN (Virtual Extensible Local-Area Networks), Is It Necessity?

It is an extension of layer two VLAN, designed to provide similar functionality as VLAN but with greater scalability and flexibility. VXLAN allows multiple organizations or users to share a single physical network, with each user unable to see the network traffic of any other organization. Essentially, VXLAN is a tunneling technology that establishes a logical tunnel on an IP network between the original network device and the target network device, encapsulating and forwarding packets from the user side through the tunnel.

<p align="center">
    <img src="../_images/pre/07_image.png" width="50%" style="; border-radius:12px;">
</p>

VXLAN is a tunneling protocol that is established between the source and destination network devices. It works by segmenting the Layer 2 ethernet frames and encapsulating them in UDP Packets (user datagram protocol).

#### Traditional layer two networks have issues because of three main reasons:

- Spanning tree.
- Limited number of VLANs.
- Large MAC address tables.

#### Advantages of VXLAN

- Scalability

VXLANs are highly scalable, allowing up to 16 million isolated networks. This is very useful for organizations and data centers, allowing them to accommodate multiple tenants. 

- Dynamic VM migration

The movement of virtual machine hosts from one physical host to another without interruption of services or without letting the user know can be done through VXLAN. This is very important to maintain continuity of services and effective utilization of available resources. 

- Easily managed and configured

As VXLAN is a software network, it can be easily managed and configured with a centralized controller. 

- Privacy and security

Segmentation of networks allows for enhanced security and privacy so that one tenant is unable to see the traffic of the other tenant 

- Encryption

VXLAN inherently does not provide encryption, but encryption mechanisms can be employed with VXLAN.

### How Does VXLAN Work?

VXLAN operates within the Layer 2 data link layer by allowing segmentation of the layer and assigning a particular number known as VNI (VXLAN network identifier) to each virtual segmented network. The assignment of VNI helps isolate network traffic within Layer 2, by encapsulating ethernet frames into UDP packets (User Datagram Protocol). This enables traffic transportation over an IP network in the form of Layer 3 network infrastructure. 


<table align="center">
<tr>

<td width="50%" align="center" style="vertical-align:middle; padding-right:20px; text-align:center;">

Virtual eXtensible Local-Area Network also creates overlay networks that allow for the creation of VXLAN networks, which are independent of any underlying physical networks. 

</td>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/pre/08_image.png" 
width="100%" style="; border-radius:12px;">
</td>

</tr>

</table>

Network overlays play a very crucial role in modern networking and enable VXLAN to create virtual networks over existing physical infrastructure.

### VTEP

The VXLAN tunnel endpoint (VTEP) is the device that’s responsible for encapsulating and de-encapsulating layer 2 traffic. This device is the connection between the overlay and the underlay network. The VTEP comes in two forms:

- Software (host-based)
- Hardware (gateway)


### Overlay vs Underlay

VXLAN uses an overlay and underlay network:

<p align="center">
    <img src="../_images/pre/09_image.png" width="50%" style="; border-radius:12px;">
</p>

An overlay network is a virtual network that runs on top of a physical underlay network. With VXLAN, the overlay is a layer 2 Ethernet network. The underlay network is a layer 3 IP network. Another name for the underlay network is a transport network.

The underlay network is simple; its only job is to get packets from A to B. We don’t use any layer 2 here, only layer 3. When we use layer 3, we can use an IGP like OSPF or EIGRP and load balance traffic on redundant links.

Another advantage is that the overlay and underlay network are independent. The overlay network is virtual and requires an underlay network, but whatever changes you make in the overlay network won’t affect the underlay network. You can add and remove links in the underlay network, and as long as your routing protocol can reach the destination, your overlay network will remain unchanged.

### VLAN vs. VXLAN 

VLANs help you create virtual networks within a LAN and group devices together that frequently communicate with each other.

VXLAN is a network virtualization technology developed to overcome the limitations of VLAN by allowing a single network to be used by various organizations.

VLAN operates at Layer 2 and segments a physical network into multiple broadcast domains, while VXLAN operates at Layer 2 over Layer 3. Within Layer 2, it encapsulates ethernet frames into UDP Packets.  

VLAN uses a 12-bit identifier, allowing 4094 networks over ethernet, while VXLAN uses a 24-bit identifier and can create up to 16 million networks. 

VLAN uses a spanning tree protocol, which blocks half the ports, while VXLAN allows all ports to be used, increasing efficiency. VXLAN is designed to be compatible with existing infrastructure and can coexist with traditional VLANs.

### What is the difference between a switch and a router?

The main difference between a switch and a router lies in their purpose, function, and the layer of the OSI modelwhere they operate.

A switch connects multiple devices within the same local network (LAN), such as computers, printers, and servers, allowing them to communicate directly. It operates at the Data Link Layer (Layer 2) and uses MAC addresses to forward data only to the specific device that needs it. This makes data transfer within the network faster and more efficient by reducing unnecessary traffic. In some advanced configurations, managed switches can also support VLANs, QoS, and security controls to segment and manage network traffic more effectively.


<p align="center">
    <img src="../_images/pre/10_image.png" width="65%" style="; border-radius:12px;">
</p>

A router, on the other hand, connects different networks together, such as a home or office LAN to the internet (WAN). It operates at the Network Layer (Layer 3) and uses IP addresses to determine the best path for data to travel between networks. Routers manage traffic between networks, assign IP addresses through DHCP, perform Network Address Translation (NAT) to share one public IP among many devices, and often act as firewalls to protect against external threats.

In simple terms, a switch builds the local network, while a router connects that network to others. The switch directs traffic within the network; the router directs traffic between networks. Both are essential for modern communication – the switch for internal connectivity and efficiency, and the router for external communication and network security.

