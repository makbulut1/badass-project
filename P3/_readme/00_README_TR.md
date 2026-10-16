Bu dosya, proje içerisindeki kavram ve bilgi yoğunluğundan oluşan karışıklığı önlemek konuları daha anlaşılır kılabilmek adına ön bilgiler içeren ve ingilizce olarak hazırlanan [readme dosyasının](00_README_EN.md) türkçe versiyonu olarak hazırlanmıştır.

Konular belirli kavramları temel düzeyde bilindiğini varsayarak hazırlanmıştır. Bu yüzden belli kısımlarda detaya inilmemiş, yüzeysel bahsedilmiştir. Eksik olunan kısımlar ekstradan araştırılabilir. Daha derin bilgiler için dökümanlara başvurulabilir..

## Kavramlar

Projenin bu kısmında bizden BGP EVPN prensiplerini keşfetmemiz bekleniyor. Yine bir önceki bölümde (part 2) yaptığımız gibi bizden beklenen topolojiyi kurabilmek adına network'te kullanacağımız diğer kavramları anlamamız gerekiyor. Şimdi bu kavramların ilki olan OSPF ile başlayalım..

<b>OSPF (Open Shortest Path First)</b>, SPF (shortest path first / dijkstra) algoritmasıyla "en kısa yolu kullan" mantığında dinamik ip yönlendirme yapar. Ağda yapılandırılmış olan interface'lerin komşuluklarına bakarak ağ topolojisi çıkartır ve hedefe giden en kısa yolu seçerek rotasını oluşturur.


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


Area (alan) yapısını destekler (Projede part3'te single area şeklinde oluşturacağız). Tüm topoloji çıkarıldığında en kısa yol doğru bir şekilde hesaplanır ama bu aynı zamanda bu protokolün kaynak tüketimi (CPU-RAM) yüksek bir routing protokolü olmasına sebep olur.

OSPF çalışma mantığına bakacak olursak:

- Router ilk açıldığında çalışan arayüzlerini ve bağlı bulunan network'leri öğrenir.

- Bağlı bulunduğu tüm router'lara Hello mesajı gönderir. Yani komşuluk kurar! (Hello mesajları her 10 saniyede bir gönderilir.)

- Router, içerisinde yönlendiricilerin bağlantıları, arayüzleri ve cost bilgileri bulunan LSA (link-state advertisement) paketi oluşturur. Oluşturulan bu paket tüm komşu router'lara flood edilir (iletilir).

- LSA paketini yayınlayan router, başka router'dan aynı şekilde LSA paketlerini alır. Bu şekilde bütün router'lar LSA paketlerinin bir kopyasını kendisine alır. Bu bilgiler LSDB (link-state database) veritabanında tutulur.

- Network üzerinde değişiklik algılayan router, DR (Designated Router) ve BDR (Backup Designated Router) cihazlarına bilgi verir. (Detaylar bizim için çok önemli değil)

- SPF algoirtması sayesinde database üzerinde toplanan bilgiler ile en kısa yol tespit edilir.

- Her LSA, yaşı 30 dakikaya ulaşınca kendi başına yenilenir (LSA refresh).

<hr>

Detaylarda boğulmadan OSPF'yi neden çalıştırdığımızı anlamak bizim için yeterli:

<p align="center">
    <img src="../_images/02_image.png" width="65%" style="; border-radius:40px;">
</p>

1) Router diğer router'lar ile komşuluk kurar (Hello mesajları ve komşuluk durumu)
2) LSA bilgileri paylaşılır (topoloji bilgisi öğrenilir)
3) LSDB oluşturulur ve SPF çalışır (en düşük maliyetli yol hesaplaması)
4) Routing table oluşur (VTEP'ler gerekli IP adreslerine ulaşabilir)

Bu bilgiler ile part 3'te OSPF yapısını kurabiliriz. Şimdi sıra BGP temellerinde..

<b>BGP (Border Gateway Protocol)</b>, otonom sistemlerini (AS) herhangi bir topolojide birbirlerine bağlamak için kullanılır. Yani alanlar (domainler) arasındaki herkesin kullandığı protokoldür. İki türü vardır:

- <b>eBGP</b> (external): Komşu otonom sistemlerden ulaşılabilirlik bilgisi elde ediyor.
- <b>iBGP</b> (internal): Bu ulaşılabilir bilgisini bütün otonom sistem içindekilere gönderriyor.

<p align="center">
    <img src="../_images/03_image.png" width="55%" style="; border-radius:40px;">
</p>

Resimdeki AS3 içerisindeki 3a ile AS1 içerisindeki 1c arasında <i>externalBGP</i> oturumu varken, 1c aldığı bu bilgiyi kendi içerisindeki AS1 alanına <i>internalBGP</i> ile dağıtır.

<table align="center">
<tr>

<td width="55%" align="center" style="text-align:center;">
<img 
src="../_images/04_image.png" 
width="100%" style="; border-radius:12px;">
</td>

<td width="50%" align="center" style="text-align:center;">
<p>BGP session oluşturan 3a ile 1c BGP router'larına "peer" denir.</p>
</td>

</tr>

</table>

BGP'de en kısa yol bulunmuyor, en iyi yol bulunuyor! Peki, en kısa ile en iyi arasındaki fark ne? Şöyle düşünebiliriz; BGP'ler belirli kurallar (policy) tabanlı ilerler. Diyelim ki iki otonom sistem arasında konulmuş bir kural olsun: "x" türünde paketleri benim üzerimden gönderemezsin. Bu durumda BGP bu kurallara bağlı olarak alternatif en iyi yolları bulur.

BGP'nin bir diğer önemli özelliği ise herhangi bir subnet'in internete ben buradayım demesine izin verir. Bu bilginin yayılmasını sağlar.

Burada şunu netleştirmekte fayda var:

- <b>OSPF</b>, bir IGP (Interior Gateway Protocol) protokolüdür. Tek bir yönetim alanı yani tek bir otonom sistem içerisinde çalışır. Ağın topolojisini öğrenir ve bu topoloji üzerinden en düşük maliyetli yolu hesaplar.

- <b>BGP</b>, bir EGP (Exterior Gateway Protocol) protokolüdür. Aynı & farklı (iBGP / eBGP) otonom sistemler arasında yönlendirme yapar (internetin temel protokolü). Router'lar ulaşılabilir ağları ve bu rotalara ait bilgileri paylaşır. BGP, rota özniteliklerini ve ağ politikalarını dikkate alarak tercih edilen rotayı belirler.


<p align="center">
    <img src="../_images/05_image.png" width="50%" style="; border-radius:40px;">
</p>

- OSPF, <b>link-state</b>. Her router, aralarındaki tüm bağlantıların durumunu LSA'lar ile paylaşır. Böylece herkesin elinde aynı topoloji haritası olur ve her router Dijkstra (SPF) algoritmasıyla en kısa yolu kendisi hesaplar.

- BGP, <b>path-vector</b>. Router'lar topoloji haritası tutmaz. Bunun yerine hangi ağa hangi AS yolundan (AS-PATH) ulaşılabileceğini birbirine duyurur. Karar sadece mesafeye göre değil, politikalara göre verilir.

Yani aslında ikisi rakip değil, tamamlayıcıdır. Buraya kadar her şey tamamsa öğrenmemiz gereken yeni başlık Route Reflector (RR). RR, BGP ile nasıl çalışır buna bakalım.. 

iBGP' nin ne olduğunu yukarıda öğrenmiştik. Hatırlatma olarak kısaca AS içindeki dağıtımı iBGP yapar diyebiliriz. iBGP'de bir kural konulmuş: `bir iBGP komşusundan öğrenilen route, başka bir iBGP komşusuna aktarılmaz`. Bu kuralın nedeninden çok sonucu bizi etkiliyor. Çünkü.. 

iBGP komşusundan öğrenilen route bilgisinin, AS içerisindeki tüm BGP yönlendiricilerine aktarılıyor olması gerekir. Bu yüzden iBGP'de bütün router'ların rotaları birbirinden öğrenebilmesi için klasik yaklaşım, her router'ın diğer tüm router'larla doğrudan iBGP oturumu kurmasıdır. Buna <i>full mesh</i> denir!

Router sayısı arttıkça bu oturumların sayısı da artar.  `Formül: n × (n-1) / 2 oturum`. 10 router'da 45 oturum kurulması gerekirken router sayısı 100 olduğunda 4950 oturum kurulması gerekir. Bu da büyük ağlarda bu yapılandırmayı zorlaştırır.

<b>RR (route reflector)</b>, öğrendiği belirli iBGP rotalarını diğer uygun iBGP komşularına yansıtabilir (reflect). Böylece diğer router'ların birbiriyle komşuluk kurması gerekmez; hepsi sadece RR ile komşuluk kurar.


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
<p>Tepedeki RR ile iBGP peering</p>
</td>

</tr>

</table>

Burada rotaları yansıtan router'a Route Reflector, Route Reflector'a bağlı ve ondan rota alan router'lara ise client denir. (RR'nin diğer kuralları hakkında, proje kapsamında ihtiyaç duyulmadığı için detaya inilmedi.)

Buraya kadar öğrendiğimiz kavramları, subject'in bizden istediği topoloji ile ilişkilendirecek olursak:

<p align="center">
    <img src="../_images/08_image.png" width="50%" style="; border-radius:40px;">
</p>

En tepedeki _wil-1 cihazının Route Reflector olduğunu ve neden bunu kullandığımızı anlamış olduk. _wil-2, _wil-3, _wil-4 ise part2'den de öğrenmiş olduğumuz gibi topolojinin leaf/VTEP cihazlarıdır. Aynı zamanda bunlar artık RR'nin client'ları olurlar!

Kırmızı halka içerisine alınan alanda "OSPF: Lo + BGP" yazıyor. OSPF, router'ların looback adreslerinin birbirine ulaşabilir olmasını sağlar. iBGP (ve sonra EVPN) oturumları bu loopback'ler üzerinden kurulur. (Bu konunun detaylarına ineceğiz.)

Genel olarak baktığımızda bu görsel bize artık daha anlamlı gelmeye başladı. Tabi topolojiyi doğru şekilde kurabilmek için öğrenmemiz gereken diğer kavramlar da var. Onlardan devam edelim..