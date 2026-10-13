This file is the simple English version of the Turkish README. It gives basic background information so the many concepts in this project are easier to understand.

This file assumes you already know some basic concepts. Because of this, some parts are short and not very deep. You can research the missing parts yourself. For deeper knowledge, please read the official documents.


## Concepts

In this part of the project, we will answer this question: how does data go from one device to another through a switch and a router, using different methods? Let's take one step back first. What is a "packet", and how is it sent? Let's answer this first.

A packet has 3 main parts:
1. Header
2. Payload
3. Trailer

The header has information like the IP addresses of the sender and the receiver, the packet number, the protocol type, and the time to live. The payload is the data itself (a picture, a text, etc.). The trailer is used to check for errors.

The "header" is the first layer of the packet. When we look at it, we already get a small answer to "how is a packet sent?". Data is moved through the network using addresses, and it reaches the right place. We will talk about this in more detail later. Now, let's look at how this routing system started.

In the early years of networks, every company made its own network for its own devices. For example, IBM used SNA (System Network Architecture), and Digital used DECnet (Digital Equipment Corporation Network). Devices from the same company could talk to each other without problems. But when a device from another company tried to talk to them, there were problems. The reason is simple: they had different architectures.

To fix this problem, and to let all devices talk to each other with one common model, ISO (International Organization for Standardization) made the <b>OSI (Open Systems Interconnection) model</b> in 1984.

The OSI model has 7 layers:

<p align="center">
    <img src="../_images/pre/00_image.png" width="70%" style="; border-radius:40px;">
</p>

When a sender wants to send a packet, the packet is built by going through these 7 layers, as in the picture (this is called encapsulation). Then the packet goes through the same 7 layers in the opposite direction on the receiver device (this is called decapsulation). In this way, the data is sent.

In this project, we will not look at each of the 7 layers one by one. The important ones for us are layer 2 and layer 3: Data Link (layer 2) and Network (layer 3). You do not need to know the other layers for this project. You can research them if you like.

The job of the <b>Data Link</b> layer (layer 2) is to send data safely between devices that are directly connected, using <b>MAC (Media Access Control)</b> addresses.

The Data Link layer sends frames locally between devices in the same network. So, in short, frames cannot go outside of a <b>LAN</b> (local area network).

I think it is useful to explain LAN. A LAN is a network in a small, limited area. Think of a home or an office. For example, the devices in one office can talk to each other in a LAN.

A LAN has devices like nodes (computers), switches, routers, cables, wireless connections, and NICs (network interface cards).

So, one simple sentence for LAN: `A local network made of different devices that are connected together.`

And for Data Link: `The second layer of the OSI model. It works inside a LAN and uses only MAC addresses.`

Now let's look at another layer: the <b>Network</b> layer. The Network layer does logical addressing and finds the path. It sends data between computers in <b>different</b> networks.

Let's say it again: the Data Link layer sends data between devices in the same network, and the Network layer sends data between different networks!

The Network layer uses <b>IP addresses</b> for logical addressing. The main device of the Network layer is the router. (Special devices called Layer 3 switches can do this job too.)

We explained LAN. Now let's explain WAN. <b>WAN (Wide Area Network)</b> is a network in a very big area. Think of a city or a country, not just one building or office. The biggest WAN is the internet itself! We can say a WAN is many LANs joined together.

<p align="center">
    <img src="../_images/tr/00_image.png" width="60%" style="; border-radius:40px;">
</p>

- A LAN covers a small area (home, school, office, etc.). A WAN covers a big area (district, city, country, etc.).
- A LAN works with Ethernet or Wi-Fi. It is fast. A WAN works with leased lines, fiber cables, etc. It can be slower than a LAN, depending on the number of users and the distance.

At which level does the Network layer work? The answer is: both LAN and WAN!

For WAN: `It joins LANs together to make a big network.`

For the Network layer: `The third layer of the OSI model. It sends data from the source device to the target device across different networks.`

<br>

<i><b>Let's make the link between LAN/WAN and the OSI model layers clear:</b>

LAN and WAN are infrastructures (the shape of the network). The rules for how data moves and how it is packed follow the layer: Layer 2 or Layer 3. This is an important point.</i>

<br>

Before we go to a new topic, let's quickly talk about the switch and the router.

#### Switch:
- It is a device that connects the devices inside a LAN.
- It works at layer 2 (Data Link) of the OSI model.
- It sends data using the MAC address of the devices.

#### Router:

- It is a device that connects devices inside both a LAN and a WAN.
- It works at layer 3 (Network) of the OSI model.
- It sends data using the IP address of the devices.

We can also think about it like this:

<p align="center">
    <img src="../_images/pre/11_image.png" width="65%" style="; border-radius:12px;">
</p>


If you understand LAN, WAN, the OSI model, layer 2, layer 3, switch, and router, we can go to the main topics: VLAN and VXLAN. (The things above were explained to make these new topics easier to understand.)

#### VLAN (Virtual Local Area Network)

Think of a layer 2 network where end devices are connected to switches. Switches have broadcast domains. This means all the ports on the switches are, by default, in the same broadcast domain. A switch cannot stop or filter a broadcast domain. This is where VLAN helps.

Let's use an example. There is an office with 5 floors. Each floor has 10 devices, so there are 50 devices in total. They are in a LAN and connected through switch ports. Let's say we want a message from one device to reach the devices on the 3rd floor using broadcast. In our example, all devices are in one network, so the message goes to all devices except the sender.

But I only want to reach the devices on the 3rd floor (10 devices). Is it good that the broadcast also goes to the other devices (40 devices)? Would it not be better if the data only went to the 3rd floor, and did not reach the other floors? Then there would be no extra traffic in the network. Of course, yes. But is this possible?

In a normal LAN, it is not possible. This is exactly why VLAN was made. As the name says, VLAN makes a virtual version of a LAN. Let's continue our example. Physically, all my 50 devices are connected to the same switch, right? But with VLAN, I can separate the devices on each floor, as if they were in different networks. Let's separate them by floor number using a VLAN Tag: the devices on floor 1 are vlan_1, the devices on floor 2 are vlan_2, and so on.

Now let's go back to our first problem. After I separate the devices on each floor from the other floors, when I want to send data to the 3rd floor, the data goes only to the devices with the vlan_3 tag. What did we do? We put the devices into groups and separated the groups from each other. This helps us control the traffic in the network. (Of course, this example is kept very simple so it is easy to understand.)

<p align="center">
    <img src="../_images/pre/06_image.png" width="50%" style="; border-radius:12px;">
</p>

In the picture, the switch puts the 4 connected devices into two groups of two. One group is for the marketing team and the other is for the sales team.

- Are PC1 and PC3 physically in the same network?
    - Yes.
- Does PC1 know that PC3 exists?
    - No, because they are separated from each other by VLAN.
- Who manages this network?
    - The switch (the switch knows which device is in which group).
- How are VLANs separated?
    - By VLAN ID.

<b><i>VLAN Tag</i></b> is a 4-byte field added inside the Ethernet frame. It has the VLAN ID.<br>
<b><i>VLAN ID</i></b> is a number from 1 to 4094. (2^12 - 2 = 4094)

If the VLAN idea is clear, let's go to our main topic: VXLAN. VXLAN was made to go beyond the 4094 ID limit of VLAN. With the <b>VNI</b> (VXLAN Network Identifier), VXLAN supports 2^24, which is 16 million virtual networks. But this is not the only big difference between VXLAN and VLAN. Let's look at VXLAN closely.

#### VXLAN (Virtual eXtensible Local Area Network)

VXLAN is a <b>Layer 2 over Layer 3</b> tunneling protocol. It helps build flexible and big virtual networks in data centers and large networks. In other words, VXLAN lets us carry Layer 2 traffic over Layer 3 networks! Let's understand this step by step.

Let's think of an example. Imagine we build a network where the computers of 42 Istanbul and 42 Kocaeli are in the same network (of course, this needs correct IP connections and VXLAN endpoints). Let's look at how computers in two different cities talk to each other with VXLAN.

I am in Istanbul, and I can send data to a computer in Kocaeli at Layer 2. Why? Because with VXLAN, I put all these computers in the network <b><i>as if they were in the same network</i></b>. If the two computers are in the same IP subnet, I find the MAC address of the other device with ARP (Address Resolution Protocol), and I send my data at Layer 2!

But does all of this really happen only at Layer 2? No. As we said above, the idea comes from "Layer 2 over Layer 3". All these <b>steps happen in the background at Layer 2 and Layer 3</b>, but the devices <b>think they work at Layer 2</b>.

<p align="center">
    <img src="../_images/pre/09_image.png" width="50%" style="; border-radius:12px;">
</p>

As you can see in the picture, the virtual network that gives the VMs the feeling of "you are in the same network" is called the <b>Overlay</b>. The real movement of the packet from one physical place to another is called the <b>Underlay</b>!

Now let's see what happens in the background, in the underlay.

The packet from the source device is first caught by the VTEP that the source device is connected to. <b>VTEP (VXLAN Tunnel Endpoint)</b> is the device that encapsulates the frames it receives and decapsulates them again. (NOTE: A VTEP can be a switch, a router, or any software. In this project, we will use a router made with FRR.)

In our example, the packet sent from Istanbul goes to the VTEP that the sending device is connected to. Here, UDP (User Datagram Protocol) is added to the frame. This encapsulated packet goes through the underlay IP network to the target VTEP (the one that the Kocaeli computer is connected to). Here, the decapsulation step removes the extra layers, and the Ethernet frame inside goes to the right computer.


<p align="center">
    <img src="../_images/pre/12_image.png" width="65%" style="; border-radius:12px;">
</p>

Let's explain with the picture. In the overlay, there are two different local LANs. Let's say we want to send data from the left computer to the right computer. The data leaves the computer and arrives at the VTEP connected to the computer's network. Here, the tunnel starts, and the data is encapsulated with VXLAN. This means UDP and an outer IP are added. The VTEP on the right opens the VXLAN capsule (decapsulation). This means it removes the UDP and IP layers, and it sends the original data to the computer in its local network.

In the underlay, we see the real IP network between the two VTEP devices. In the underlay network, the routers look at the destination address in the outer IP header and send the packet to the next point, until it reaches the target device.

Let's say it again: <i>VXLAN makes a virtual Layer 2 network in the overlay. The traffic of this network is carried over the real Layer 3 IP network below it.</i>

<hr>

Now that we explained VXLAN, let's look back. We said that VXLAN was made to go beyond the ID limit of VLAN. But here we see that VLAN and VXLAN are two protocols that work in very different ways.

VLAN separates devices that are physically in the same network, so they feel like they are in different networks. VXLAN does the opposite: it makes devices in different networks feel like they are in the same network. This shows that VXLAN goes beyond the ID limit of VLAN, and also works in a different way. It is important for us to see this difference.

All the topics above were written in simple words to make part 2 easier to understand. I suggest you do more research to understand them deeply.