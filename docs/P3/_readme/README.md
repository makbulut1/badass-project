# Part 3: Discovering BGP with EVPN

The aim for this part is discovering BGP EVPN. To be able to do that we need to know some terms about this. Before setting up this topology lets go over some [terms](00_README_EN.md).

You can use docker container from previous (part 2) excersize but change your adapter count. Make it 3 adapter for 3 and 2 adapter for host. (Edit → Preferences → Docker containers)


<p align="center">
    <img src="../_images/lab/00_image.png" width="50%" style="; border-radius:12px;">
</p>

<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/01_image.png" 
width="100%" style="; border-radius:12px;">
<p>Connect cables</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/02_image.png" 
width="100%" style="; border-radius:12px;">
<p>Start all nodes</p>
</td>

</tr>

</table

Let's configure all devices.


<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/03_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P3/_eablak-1">Router Reflector</a></p>
</td>


<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/04_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P3/_eablak-2">Leaf-1</a></p>
</td>

</tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/05_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P3/_eablak-3">Leaf-2</a></p>
</td>


<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/06_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P3/_eablak-4">Leaf-3</a></p>
</td>

</tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/07_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P3/_eablak-1_host">Host-1</a></p>
</td>


<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/08_image.png" 
width="100%" style="; border-radius:12px;">
<p><a href="../../../P3/_eablak-2_host">Host-2</a></p>
</td>

</tr>

</tr>


</table>

<div align="center">
    <img 
src="../_images/lab/09_image.png" 
width="50%" style="; border-radius:12px;">
    <p><a href="../../../P3/_eablak-3_host">Host-3</a></p>
</div>

Let's verify created devices:

<table align="center">
<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/10_image.png" 
width="100%" style="; border-radius:12px;">
<p>ospf neighbor RR</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/11_image.png" 
width="100%" style="; border-radius:12px;">
<p>ospf neighbor leaf-1</p>
</td>

</tr>

<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/13_image.png" 
width="100%" style="; border-radius:12px;">
<p>route ospf RR</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/12_image.png" 
width="100%" style="; border-radius:12px;">
<p>route ospf leaf-1</p>
</td>

</tr>


<tr>

<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/13_image.png" 
width="100%" style="; border-radius:12px;">
<p>bgp evpn RR</p>
</td>



<td width="50%" align="center" style="text-align:center;">
<img 
src="../_images/lab/12_image.png" 
width="100%" style="; border-radius:12px;">
<p>bgp evpn leaf-1</p>
</td>

</table>

And check rr with this [commands](../../../P3/res/verify_rr.sh) and here is the [result](../../../P3/res/rr.txt). Also check with one leaf from this [commands](../../../P3/res/verify_leaf.sh) and here is the [result](../../../P3/res/leaf.txt).
