Bu dosya, proje içerisindeki kavram ve bilgi yoğunluğundan oluşan karışıklığı önlemek konuları daha anlaşılır kılabilmek adına ön bilgiler içeren ve ingilizce olarak hazırlanan [readme dosyasının](00_README_EN.md) türkçe versiyonu olarak hazırlanmıştır.

Konular belirli kavramları temel düzeyde bilindiğini varsayarak hazırlanmıştır. Bu yüzden belli kısımlarda detaya inilmemiş, yüzeysel bahsedilmiştir. Eksik olunan kısımlar ekstradan araştırılabilir. Daha derin bilgiler için dökümanlara başvurulabilir..

## Kavramlar

Projenin bu kısmında bizden BGP EVPN prensiplerini keşfetmemiz bekleniyor. Yine bir önceki bölümde (part 2) yaptığımız gibi bizden beklenen topolojiyi kurabilmek adına network'te kullanacağımız diğer kavramları anlamamız gerekiyor. Şimdi bu kavramların ilki olan OSPF ile başlayalım..

<b>OSPF (Open Shortest Path First)</b>, SPF (shortest path first / dijikstra) algoritmasıyla "en kısa yolu kullan" mantığında dinamik ip yönlendirme yapar. Ağda yapılandırılmış olan interface'lerin komşuluklarına bakarak ağ topolojisi çıkartır ve hedefe giden en kısa yolu seçerek rotasını oluşturur.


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


Area (alan) yapısını destekler ve her area'ya 50 router dahil edilebilir. (Projede part3'te single area şeklinde oluşturacağız.) Tüm topoloji çıkarıldığında en kısa yol doğru bir şekilde hesaplanır ama bu aynı zamanda bu protokolün kaynak tüketimi (CPU-RAM) en yüksek routing protokolü olmasına sebep olur.

OSPF çalışma mantığına bakacak olursak:

- Router ilk açıldığında çalışan arayüzlerini ve bağlı bulunan network'leri öğrenir.

- Bağlı bulunduğu tüm router'lara Hello mesajı gönderir. Yani komşuluk kurar! (Hello mesajları her 10 saniyede bir gönderilir.)

- Router, içerisinde yönlendiricilerin bağlantıları, arayüzleri ve HUB durumu bilgileri bulunan LSA (link-state advertisement) paketi oluşturur. Oluşturulan bu paket tüm komşu router'lara flood edilir (iletilir).

- LSA paketini yayınlayan router, başka router'dan aynı şekilde LSA paketlerini alır. Bu şekilde bütün router'lar LSA paketlerinin bir kopyasını kendisine alır. Bu bilgiler LSDB (link-state database) veritabanında tutulur.

- Network üzerinde değişiklik algılayan router, DR (Designated Router) ve BDR (Backup Designated Router) cihazlarına bilgi verir. (Detaylar bizim için çok önemli değil)

- SPF algoirtması sayesinde database üzerinde toplanan bilgiler ile en kısa yol tespit edilir.

- 30 dk'de bir tam güncelleme (Periodic Update) yapılır.

<hr>

Detaylarda boğulmadan OSPF'yi neden çalıştırdığımızı anlamak bizim için yeterli:

<p align="center">
    <img src="../_images/02_image.png" width="65%" style="; border-radius:40px;">
</p>

1) Router diğer router'lar ile komşuluk kurar (Hello mesajları ve komşuluk durumu)
2) LSA bilgileri paylaşılır (topoloji bilgisi öğrenilir)
3) LSBD oluşturulur ve SPF çalışır (en düşük maliyetli yol hesaplaması)
4) Routing table oluşur (VTEP'ler gerekli IP adreslerine ulaşabilir)

Bu bilgiler ile part 3'te OSPF yapısını kurabiliriz. Şimdi sıra BGP temellerinde..

