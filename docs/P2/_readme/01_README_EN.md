
# Part 2: Discovering a VXLAN

The aim for this part is discovering VXLAN network. We will do it in two mode: first; static mode second; dynamic mode. Before setting up this topology lets to go over some [terms](00_README_EN.md). ([türkçe versiyonu](00_README_TR.md))

## Static Mode

Use your images comes from part 1. Add two of each host and routue. And add one switch (Ethernet switch) from GNS3.

<p align="center">
    <img src="../_images/static/00_image.png" width="50%" style="; border-radius:12px;">
</p>

<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/static/01_image.png" 
width="100%" style="; border-radius:12px;">
<p>Connect cables</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/static/02_image.png" 
width="100%" style="; border-radius:12px;">
<p>Start all nodes</p>
</td>

</tr>

</table>

Create your VTEP machines, connect them with IP addresses. Connect your host machines to VTEP devices.


<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/static/03_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P2/_makbulut-1_s">Routeur-1</a></p>
</td>


<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/static/04_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P2/_makbulut-2_s">Routeur-2</a></p>
</td>

</tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/static/05_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P2/_makbulut-1_host">Host-1</a></p>
</td>


<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/static/06_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P2/_makbulut-2_host">Host-2</a></p>
</td>

</tr>


</table>

Testing with ping:

<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/static/07_image.png" 
width="100%" style="; border-radius:12px;">
<p>Routeur to routeur</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/static/08_image.png" 
width="100%" style="; border-radius:12px;">
<p>Host to host</p>
</td>

</tr>

</table>

Testing with Wireshark:

<p align="center">
    <img src="../_images/static/09_image.png" width="50%" style="; border-radius:12px;">
</p>

## Dynamic Mode

Use your images comes from part 1. Add two of each host and routue. And add one switch (Ethernet switch) from GNS3.

<p align="center">
    <img src="../_images/static/00_image.png" width="50%" style="; border-radius:12px;">
</p>

<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/static/01_image.png" 
width="100%" style="; border-radius:12px;">
<p>Connect cables</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/static/02_image.png" 
width="100%" style="; border-radius:12px;">
<p>Start all nodes</p>
</td>

</tr>

</table>


Create your VTEP machines, with multicast mode (group 239.1.1.1) and connect your host machines to VTEP devices.


<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/00_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P2/_makbulut-1_g">Routeur-1</a></p>
</td>


<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/01_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P2/_makbulut-2_g">Routeur-2</a></p>
</td>

</tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/02_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P2/_makbulut-1_host">Host-1</a></p>
</td>


<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/03_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P2/_makbulut-2_host">Host-2</a></p>
</td>

</tr>


</table>


Checking VXLAN interface:

<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/04_image.png" 
width="100%" style="; border-radius:12px;">
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/05_image.png" 
width="100%" style="; border-radius:12px;">
</td>

</tr>

</table>

Checking multicast:

<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/06_image.png" 
width="100%" style="; border-radius:12px;">
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/07_image.png" 
width="100%" style="; border-radius:12px;">
</td>

</tr>

</table>

Testing multicast:

<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/08_image.png" 
width="100%" style="; border-radius:12px;">
<p>start to listening multicast traffic</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/09_image.png" 
width="100%" style="; border-radius:12px;">
<p>send ping to host 2</p>
</td>

</tr>

</table>

<p align="center">
    <img src="../_images/multi/10_image.png" width="50%" style="; border-radius:12px;">
</p>

Testing on Wireshark:

<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/11_image.png" 
width="100%" style="; border-radius:12px;">
<p>send ping request from host</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/multi/12_image.png" 
width="100%" style="; border-radius:12px;">
<p>check your vxlan</p>
</td>

</tr>

</table>