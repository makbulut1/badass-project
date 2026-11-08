# Part 1: GNS3 configuration with Docker

The aim for this part is to understand how virtual machines (switches, routes etc.) works on GNS3. After we learn why we are using GNS3 from previous readme file let's start to how to configure it.

Start with the create two docker images. One of them will represent our host machine and other one is for router. This two image prepared accordingly subject needs. Let's check deeply.

### Host

We have free to choose our operating system (os) but as a subject recommendation we will continue to use Alpine. There is only one restriction for system which is it must contain at least busybox or an equvalent solution. As we can see from [Alpine](https://alpinelinux.org/) distribution website it's already containing busybox in it. So our Dockerfile will be like [this](../../P1/_eablak-1_host).

<i>Note: [BusyBox](https://en.wikipedia.org/wiki/BusyBox) is an implementation of many Unix commands in a single executable file.</i>

### Router

In this image it's also free to choose os. We will continue with alpine again. But in this image our goal to create a router machine in GNS3 right? To be able to do it we will use softwares to create our virtual router. Here is that softwares accordingly subject:

- A software that manages packet routing (zebra or quagga).
- The service BGPD active and configured.
- The service OSPFD active and configured.
- An IS-IS routing engine service.
- busybox or an equivalent.

Let's check all of them one by one.

#### Zebra or Quagga?

[Zebra](https://www.gnu.org/software/zebra/) is a multi-server routing software which provides TCP/IP based routing protocols. Zebra turns your machine into a full powered router.

[Quagga](https://www.nongnu.org/quagga/docs/quagga.html) is an advanced routing software package that provides a suite of TCP/IP based routing protocols. Quagga is a fork of GNU Zebra.

#### BGPD (Border Gateway Protocol)

[bgpd](https://linux.die.net/man/8/bgpd) is a routing component that works with the Quagga routing engine.

#### OSPDF (Open Shortest Path First)

[ospfd](https://man.openbsd.org/ospfd) is daemon which manages routing tables.

#### IS-IS (Intermediate System-to-Intermediate System)

[IS-IS](https://networklessons.com/is-is/introduction-to-is-is) is an IGP, link-state routing protocol, similar to OSPF.


-> After add all of them [here](../../P1/_eablak-2) is the final file.

### Import GNS3

We must use these two docker images in GNS3 as a working machine. To be able to run this machines we need to build images first and then we will apply inside the GNS3.


#### Build Docker Images

```bash
# build your host image
docker build -t host_eablak -f P1/_eablak-1_host P1/

# and route image
docker build -t routeur_eablak -f P1/_eablak-2 P1/

# you can use
docker build -t host_<your_login> -f <dockerfile> <context_dir>
```


<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/00_image.png" 
width="100%" style="; border-radius:12px;">
</td>

<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/01_image.png" 
width="100%" style="; border-radius:12px;">
</td>

</tr>

<tr>

<td width="50%" align="center" style="vertical-align:middle; text-align:center;">
Confirm your images builded successfully
</td>


<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/02_image.png" 
width="100%" style="; border-radius:12px;">
</td>

</tr>
</table>

#### Import Images to GNS3

It's time to import them to GNS3. To do it follow this steps:

- Open GNS3
- Create a new project `File -> New blank project`. You can give a name "P1" to project.
- Click `Edit -> Preferences -> Docker -> Docker containers -> New`
- Choose your host image.

<p align="center">
    <img src="_images/03_image.png" width="50%" style="; border-radius:12px;">
</p>

- Give a name for your container but it must to contain your login name.
- Adapters can be 1. No need start command. Console type: telnet. No environment variables.

(NOTE: Give a 2 or 3 for adapters option we will use them in next parts on project! After creation with 1 adapter its recreated with 2 but this readme file not updated for this.)

<table align="center">
<tr>

<td width="50%" align="center" style="vertical-align:middle; padding-right:20px; text-align:center;">
Click finish button. Your container should created:

</td>

<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/04_image.png" 
width="100%" style="; border-radius:12px;">
</td>

</tr>

<tr>

<td width="50%" align="center" style="vertical-align:middle; padding-right:20px; text-align:center;">
Do same steps for your routes image too.

</td>

<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/05_image.png" 
width="100%" style="; border-radius:12px;">
</td>

</tr>
</table>

Click OK button. Now we import containers to GNS3. Let's use this nodes. Click the "Browse and Devices" tab in the left side. 
<table align="center">
<tr>

<td width="50%" align="center" style="vertical-align:middle; padding-right:20px; text-align:center;">
Drag your nodes into the workspace.
</td>

<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/06_image.png" 
width="100%" style="; border-radius:12px;">
</td>

</tr>

<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="_images/07_image.png" 
width="100%" style="; border-radius:12px;">
</td>


<td width="50%" align="center" style="vertical-align:middle; padding-right:20px; text-align:center;">
Right-click to this machines and start them. Now your machines running fine (green light).
</td>
</tr>
</table>

#### Verify machines

Let's verify our host and route machines to builded and working successfully. Right-click to your router machine and choose console. To check is your router working fine, write all commands in this console.

1. Check is all your daemons working fine.
  
``` bash
ps | grep -E "zebra|bgpd|ospfd|isisd"
```

<p align="center">
    <img src="_images/08_image.png" width="50%" style="; border-radius:12px;">
</p>


Let's check also with this command with comments to explain the set up of each equipment:

``` bash
cat /etc/frr/daemons
```

Add output to the [config file](../../P1/configurations/router-daemons.conf) as subject wants.


2. Check your frr (Free Range Routing) is working fine with this command:
``` bash
vtysh -c "show version"
```
<p align="center">
    <img src="_images/09_image.png" width="50%" style="; border-radius:12px;">
</p>

3. There should be no IP address assigned. Confirm it:

``` bash
ip a
```

<p align="center">
    <img src="_images/10_image.png" width="50%" style="; border-radius:12px;">
</p>


### What we did so far?

For this part our main goal is to understand what is GNS3 and how we can use it. Firstly we create our docker images that we will use inside of the GNS3. To run this containers, we build that images and then imported them into GNS3. We started these nodes in GNS3 and confirmed they are working successfully.

We didn't connect these nodes to eachothers yet. We will do it in part 2. Let's continue with next part.
