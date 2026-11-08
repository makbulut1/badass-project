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

iBGP' nin ne olduğunu yukarıda öğrenmiştik. Hatırlatma olarak kısaca AS içindeki dağıtımı iBGP yapar diyebiliriz. iBGP'de bir kural konulmuş: `bir iBGP komşusundan öğrenilen route, başka bir iBGP komşusuna aktarılmaz`. Çünkü.. 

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

OSPF ve BGP protokollerini de öğrendik ama burada "OSPF Lo + BGP" yazıyor. Buradaki Lo nedir? <b>Lo (loopback interface)</b>, bir router üzerinde oluşturulan sanal (mantıksal) bir arayüzdür. Peki bununa neden ihtiyaç var?

Fiziksel bir interface'in IP adresi kimlik olarak kullanılırsa, o link koptuğunda (örneğin kablo çekildiğinde veya port kapandığında) router o adres üzerinden ulaşılmaz hale gelir. Loopback adresi ise linklerden bağımsızdır. Router'a hangi yoldan olursa olsun ulaşılabildiği sürece erişilebilir kalır.

Örneğin, bir router'a bağlı 3 adet arayüz olsun: e0, e1 ve lo. Burada e0 ya da e1 bağlantılarından biri kesilse bile, diğer link üzerinden yönlendirme mümkünse router'ın lo adresine ulaşılmaya devam edilir.

Subject'e göre bakacak olursak; resimde 4 router var: RR olan _wil-1, e0, e1 ve e2 portlarıyla üç leaf'e (_wil-2, _wil-3, _wil-4) bağlanıyor. Biz her bir router'a bir loopback IP adresi atayacağız. Bu topolojide her leaf'in RR'ye tek linki var, ancak ileride ikinci bir link eklenirse loopback sayesinde BGP oturumu hiçbir değişiklik gerektirmeden ayakta kalır.

Genel çerçevede; OSPF, router'ların looback adreslerinin birbirine ulaşabilir olmasını sağlar. iBGP (ve sonra EVPN) oturumları bu loopback'ler üzerinden kurulur.

Genel olarak baktığımızda bu görsel bize artık daha anlamlı gelmeye başladı. Tabi topolojiyi doğru şekilde kurabilmek için öğrenmemiz gereken diğer kavramlar da var. Onlardan devam edelim..

Part 3'deki projenin amacı sadece IP ağlarını duyurmak değil. Aynı zamanda VXLAN ağı içinde hangi MAC adresinin hangi VTEP cihazı arkasında bulunduğu bilgisini de diğer cihazlara dağıtmak. Burada MP-BGP devreye girer.

Normal BGP sadece IPv4 unicast bilgisi taşıyabiliyorken, <b>MP-BGP (Multiprotocol BGP)</b> IPv4 unicast, IPv4 multicast, IPv6 unicast, IPv6 multicast ve L2VPN EVPN gibi farklı adres türlerini de taşıyabilir. Yani MP-BGP, BGP'nin genişletilmiş halidir. Bunu şu yeni özellikler sayesinde yapar:

- Address Family Identifier (AFI)
- Subsequent Address Family Identifier (SAFI)   
- Multiprotocol Reachable Network Layer Reachability Information (MP_REACH_NLRI)
- Multiprotocol Unreachable Network Layer Reachability Information (MP_UNREACH_NLRI)
- BGP Capabilities Advertisement

AFI ve SAFI'ye bakacak olursak: AFI, bilginin hangi adres ailesiyle (IPv4, IPv6, L2VPN) ilişkili olduğunu belirtir; SAFI ise o adres ailesi içindeki bilginin hangi türde (unicast, multicast, EVPN ..) olduğunu belirtir. EVPN rotaları, AFI = L2VPN ve SAFI = EVPN değerleriyle MP-BGP içinde tanımlanır. (Bu proje kapsamında diğer özelliklerin detaylarına inmeye gerek yok.)

Buraya kadar sanki biraz kavramlarda boğulmuşsun hissi oluşabilir ama aslında değil. EVPN'yi de anladıktan sonra tüm bunları tek bir örnekte birleştireceğiz.

Yukarıda da bahsi geçen EVPN nedir? Projenin başlığında "Discovering BGP with EVPN" derken neyi kastediyor? Şimdi sıra EVPN'yi anlamakta..

Şimdi tee en başa dönelim, hatta part2'ye. VXLAN'ın ne olduğunu öğrendik değil mi? VTEP cihazları ile nasıl çalıştığını vs. Burada şu soruyu soralım: Hedef MAC adresini nasıl bileceğiz?

Hatırlatmak gerekirse biz Part2'deki egzersizde VTEP'ler arasında tünel oluşturduktan sonra verileri iki şekilde yolladık:

- İlkinde karşı VTEP'in adresini elle yazdık (statik). Örn: `ip link add vxlan10 type vxlan id 10 dstport 4789 local 10.1.1.1 remote 10.1.1.2 dev eth0`
- İkincisinde ise bir multicast grubu kullandık. Örn: `ip link add vxlan10 type vxlan id 10 dstport 4789 group 239.1.1.1 dev eth0`

Her iki yöntemde de MAC adresleri flood and learn ile öğrenilir. Bunu yapmamızın sebebi şuydu VXLAN'da, VTEP'ler hangi MAC adresinin hangi VTEP'in arkasında olduğunu bilmiyor. Bu yüzden flood and learn yaparız. Kurulan ağın büyüklüğüne göre tüm cihazların adreslerini tek tek elle yazmak ya da multicast ile ağ trafiğini arttırmanın çokta verimli olmadığını kolayca görebiliyoruz. Bunun çözümü EVPN ile geliştirilmiştir.

<b><i>EVPN (Ethernet VPN)'de ise VTEP'ler, kendi arkalarındaki MAC adreslerini BGP ile duyurur.</i></b> Bir başka deyişle EVPN, BGP (MP-BGP) ile birlikte kullanılır. BGP EVPN, VTEP'lerin öğrendiği MAC adresleri ve uç cihazların hangi VTEP arkasında bulunduğu gibi bilgileri EVPN rotaları aracılığıyla diğer VTEP'lere duyrulmasını sağlar!

VXLAN, <b>data plane</b> olarak geçer. Yani veriyi taşır: kullanıcının frame'ini kapsüller, karşı VTEP'e gönderir ve karşıda açar. Ama aynı zamanda şu soruyu sorar: "Ben hedefe nasıl giderim?". Hedefe nasıl gidileceğini belirleyen, yani yönlendirme bilgisini üreten ve tabloları dolduran kısım ise <b>control plane</b>'dir. OSPF, IS-IS, MPLS, EVPN.. Bu protokoller "Hedefe nasıl gidilmeli?" sorusunun cevabını oluştururlar. EVPN, VXLAN'a "hangi MAC hangi VTEP'in arkasında?" bilgisini sağlayan signaling (sinyalleşme, bilgi duyurma) protokolüdür. Bu yüzden EVPN ve VXLAN çok yakın çalışırlar ama ikisi aynı şey değildir!

Şimdi tüm kavramları kuracağımız topoloji ile birleştirelim:

| Katman / Protokol | Açıklama |
|---|---|
| SPF | Loopback adreslerinin birbirine ulaşmasını sağlar (underlay) |
| iBGP + RR | _wil-1 üzerinden leaf'ler arası BGP oturumlarını ölçeklenebilir kurar |
| MP-BGP (L2VPN EVPN) | Bu oturumların üzerinden EVPN rotalarını taşır |
| VXLAN | Host trafiğini leaf'ler arasında tünelleyerek taşır (overlay) |

Bir akış ile anlatacak olursak:

1. host_wil-1, _wil-2'ye bağlıdır. _wil-2 bu host'un MAC adresini öğrenir.
2. _wil-2, bunu EVPN rotası olarak RR'ye (_wil-1) gönderir: "Bu MAC benim arkamda, VTEP adresim 1.1.1.2".
3. RR bu rotayı diğer client'lara (_wil-3, _wil-4) yansıtır.
4. Artık _wil-3 ve _wil-4, o MAC'e gitmek için VXLAN tünelini 1.1.1.2'ye kuracaklarını bilir.

İhtiyacımız olan tüm kavramları öğrenmiş olduk. Şimdi tüm kavramların oturumuş olması gerekiyor.

(NOT: Bu [videoyu](https://www.youtube.com/watch?v=3zjf1dPB_Es) izlemeni tavsiye ederim.)

Son olarak subject'te BGP EVPN'nin farklı rota türlerinden bahsetmiş; type 2 ve type 3.

- <b>Type 2 (MAC/IP Advertisement)</b>, bir ethernet ağı içindeki hangi MAC adresinin hangi VTEP cihazı arkasında bulunduğunu duyurmak için kullanılır. Yani "Bu MAC adresi (ve varsa IP adresi) benim arkamda, şu VNI'da, VTEP adresim şu." gibi düşünebilirsin.

- <b>Type 3 (Inclusive Multicast Ethernet Tag Route)</b>, ise bir VTEP'in belirli bir VXLAN ağına katıldığını diğer VTEP'lere duyurmak için kullanılır. Yani "Ben bu VNI'ya üyeyim, VTEP adresim şu" gibi düşünebilirsin.

Bizde bu iki rota türünü kullanarak BGP EVPN yapılandırması yapacağız.