Bu dosya, proje içerisindeki kavram ve bilgi yoğunluğundan oluşan karışıklığı önlemek konuları daha anlaşılır kılabilmek adına ön bilgiler içeren ve ingilizce olarak hazırlanan [readme dosyasının](00_README_EN.md) türkçe versiyonu olarak hazırlanmıştır.

Konular belirli kavramları temel düzeyde bilindiğini varsayarak hazırlanmıştır. Bu yüzden belli kısımlarda detaya inilmemiş, yüzeysel bahsedilmiştir. Eksik olunan kısımlar ekstradan araştırılabilir. Daha derin bilgiler için dökümanlara başvurulabilir..


## Kavramlar

Projenin bu kısmında, bir cihazdan başka bir cihaza veri gönderme işlemi switch ve router üzerinden farklı yöntemler ile nasıl gerçekleşiyor sorusuna cevap vereceğiz... Peki bir adım geriye gidersek; bir cihazdan başka bir cihaza "göndereceğimiz paket" kısmındaki paket nedir ya da nasıl iletilir? Öncelikle bu soruyu yanıtlayarak ilerleyelim.

Paket dediğimiz şey aslında 3 temel bileşenden oluşur:
1. Header
2. Payload
3. Trailer

Header, gönderen ve alıcı cihazların IP adresi, paket numarası, protokol türü, yaşam süresi gibi bilgileri içerir. Payload, göndereceğimiz verinin (resim, yazı vb.) kendisidir. Trailer ise hata kontrol kısmı içindir.

Aslında paketin birinci katmanı olan "header" kısmına baktığımızda, paket nedir sorusuyla birlikte nasıl iletilir sorusuna da bir nebze cevap vermiş bulunuyoruz. Veriler en temelde adresleri üzerinden ağ içerisinde yönlendirilirler ve gerekli hedefe ulaştırılırlar. Bu konu hakkındaki detaylı bilgiye yazının ilerleyen kısımlarında değineceğiz. Peki ağ içerisindeki bu yönlendirme sistemi nedir ya da nasıl oluşturulmuştur bir de onu inceleyelim..

İnternet yani network mimarisi ilk oluşmaya başlandığı yıllarda her üretici firma kendi cihazları için farklı bir network oluşturmuştur. Örneğin IBM, SNA (System Network Architecture), ya da Digital DECNet (Digital Equipment Corporation Network) gibi mimariler kullanmaktaydılar. Cihazların kendi aralarındaki iletişim hatasız kurulsa da farklı bir üretici firmanın cihazı ile haberleşme sağlanırken iletişim problemleri ortaya çıktığı gözlemlenmiş. Bunun sebebi de pek tabii farklı mimarilere sahip olmaları.

Bu problemi önlemek ve tüm cihazların tek bir mimari üzerinden sorunsuz iletişim kurmasını sağlamak adına 1984 yılında ISO (International Organization for Standardization) tarafından <b>OSI (Open Systems Interconnection) modeli</b> geliştirilmiştir.

OSI modeli 7 katmandan oluşmaktadır:

<p align="center">
    <img src="../_images/pre/00_image.png" width="70%" style="; border-radius:40px;">
</p>

Sender tarafından bir paket gönderilmek istendiğinden aslında görseldeki gibi 7 katmandan oluşan bir yolu takip ederek (encapsulation) oluşturulur. Daha sonra oluşturulan bu paket yine aynı 7 katmanı ters yönden takip ederek (decapsulation) alıcı yani recipient cihazında çözümlenir. Böylece veri aktarımı gerçekleşmiş olur.

Biz proje bazında bu 7 katmanın her bir katmanı ile tek tek ilgilenmeyeceğiz. Bizim için önemli olan 2. ve 3. katmanlar; Data link (layer 2) ve Network (layer 3). Diğer katmanlar için detaylı bilgi bu proje kapsamında gerekli değildir, tercihe bağlı araştırılabilinir.

<b>Data Link</b> yani Layer 2 katmanının görevi; <b>MAC (Media Access Control)</b> adresleri kullanarak node'dan node'a yani doğrudan bağlı fiziksel bağlantılar arasında güvenli bir şekilde data iletimi sağlamaktır.

Data Link katmanı, ağın aynı seviyesindeki düğümler arasında çerçevelerin (frame'lerin) yerel olarak iletilmesiyle ilgilenir. Yani özetle frame'ler <b>LAN</b> dediğimiz local-area-network sınırlarını aşamaz.

LAN, kavramının üzerinden geçmeyi faydalı buluyorum. LAN dediğimiz local area network aslında isminden de anlaşılacağı üzere belirli bir alandaki <b>yerel ağ erişimini</b> tanımlar. Bu alanı fiziksel bir lokasyonda ev ya da ofis ortamı gibi düşünebiliriz. Örneğin bir ofisteki cihazların arasındaki iletişim LAN olarak ayarlanabilir.

Bir LAN ağında node (cihaz), switch, router, kablolar ve kablosuz bağlantılar, NIC's (network interface cards) gibi aygıtlar bulunur.

Yani LAN için es cümle: `Farklı türdeki cihazların bir araya gelmesi ile oluşan yerel (lokal & fiziksel) ağ erişimidir.`

Data Link ise: `LAN seviyesinde sadece MAC adresleri ile çalışan OSI modelinin ikinci katmanıdır.`

Bir diğer layer olan <b>Network</b> katmanına bakalım. Network katmanı mantıksal adresleme ve yol bulma işlemlerini gerçekleştirerek, <b>farklı</b> ağlardaki bilgisayarlar arasındaki veri iletimini yönetir.

Tekrar edecek olursak Data Link katmanı aynı ağ içerisindeki cihazlarda iletim sağlarken Network katmanı farklı ağlar arasında veri iletimi sağlar!

Network katmanındaki mantıksal adresleme <b>IP adresi</b> üzerinden gerçekleşir. Network katmanının temel cihazı router'dır. (Layer 3 switch denilen özel cihazlar da bu işi yapabilir)

LAN tanımını yapmıştık şimdi sıra WAN tanımında. <b>WAN (Wide Area Network)</b> isminden de anlaşılacağı üzere geniş alandaki ağı kapsar. Bu geniş ağdan kasıt bir bina veya ofisten ziyade şehir veya ülke gibi de düşünülebilir. Hatta en büyük WAN aslında internetin kendisidir! WAN aslında LAN'ların birleşimidir diyebiliriz.

<p align="center">
    <img src="../_images/tr/00_image.png" width="60%" style="; border-radius:40px;">
</p>

- LAN küçük bir alanı (ev, okul, ofis vb) kapsar. WAN büyük bir alanı (ilçe, il, ülke vb) kapsar.
- LAN Ethernet/Wi-fi ile çalışır. Hızlıdır. WAN kiralık hat, fiber kablolar vb ile çalışır. Kullanıcı sayısı ve mesafeye bağlı olarak LAN'a kıyasla yavaş olabilir.

Peki Network katmanı hangi seviyede çalışır ? Bu sorunun cevabı aslında hem LAN hem WAN!

WAN için `LAN'ları bir araya getirerek geniş ağı oluşturur.`

Network Layer için: `Farklı ağlar arasındaki verinin kaynak cihazdan hedef cihaza iletilmesini sağlayan OSI modelin üçüncü katmanıdır.` diyebiliriz.

<br>

<i><b>LAN & WAN ile OSI model Layer'lar arasındaki ilişkiyi netleştirecek olursak:</b>

 LAN veya WAN bir altyapı bir mimaridir. Bunların üzerinde gönderilen bir verinin gerçekleşen veri akışı kuralları ve paketlenme standartları ilgili Layer'a göre gerçekleşir. Layer 2 ya da Layer 3. Burayı netleştirmek önemli. </i>

<br>
Yeni bir başlığa geçmeden önce kısaca üzerinden geçmek istediğim konu ise switch ve router.

#### Switch: 
- LAN içerisindeki cihazları birbirlerine bağlayan donanımdır.
- OSI modelinin 2. katmanında (Data Link) çalışır.
- Cihazların MAC adresine göre veri iletimi sağlar.

#### Router:

- Hem LAN hem de WAN içerisindeki cihazları birbirine bağlayan donanımdır.
- OSI modelinin 3. katmanında (Network) çalışır.
- Cihazların IP adresine göre veri iletimi sağlar.

Şu şekilde de düşünebiliriz:

<p align="center">
    <img src="../_images/pre/11_image.png" width="65%" style="; border-radius:12px;">
</p>


LAN, WAN, OSI model, Layer 2, Layer 3, switch ve router kavramları kafada oturduysa yeni ve asıl başlıklara geçebiliriz; VLAN ve VXLAN. (Yukarıda bahsi geçen kavramlar aslında bu yeni konuların anlaşılmasını kolaylaştırmak adına anlatılmıştır)

#### Vlan (virtual local area network)

Layer 2 katmanında çalışan ve uç cihazların switch'lere bağlı olduğu bir topoloji düşünelim. Switch'ler broadcast domain'lere sahiptir. Yani switch'lere bağlı tüm portlar varsayılan olarak aynı yayın alanının (broadcast domain'in) bir parçasıdır. Switch'ler broadcast domain'ini durduramaz ya da filtreleyemezler. İşte tam da bu noktada VLAN devreye girer.

Bir örnek üzerinden gidelim. 5 katlı bir ofiste LAN mimarisi ile kurulmuş ve birbirlerine switch portları üzerinden bağlanmış her katta 10 adet olacak şekilde totalde 50 adet cihaz olsun. Diyelim ki bir cihazdan gönderilen bir paketin 3. kattaki cihazlara broadcast ile ulaşmasını hedefliyoruz. Mevcut örneğimizde tüm cihazlar tek bir ağ yapısı içerisinde olduğu için bu istek gönderen cihazın kendisi hariç tüm cihazlara iletilir.

Peki ben sadece 3. kattaki cihazlara (10 adet) iletmek istiyorken, broadcast isteğinin ağdaki diğer cihazlara (40 adet) da istek göndermesi gerçekten istenen bir durum mu? Sadece 3. kattaki cihazlara veri gönderilse ve geri kalan katlara hiç ulaşmasa yani ağda gereksiz trafik oluşturulmasa daha iyi olmaz mı? Cevap tabii ki evet. Peki bu durum mümkün mü?

Mevcut LAN yapısında mümkün değil tam da bu yüzden ortaya VLAN çıkmıştır. VLAN isminden de anlaşılacağı üzere LAN üzerinde bir sanallaştırma işlemi yapar. Örneğimizden devam edecek olursak; fiziksel olarak benim 50 adet cihazımda tek bir switch'e bağlı değil mi? ama ben VLAN kullanarak her bir kattaki cihazı <i>sanki farklı bir ağa bağlıymışcasına</i> birbirlerinden ayıracağım. Her kattaki cihazı kat numarasına göre VLAN Tag ile ayıracak olursak: 1. kattaki cihazlar vlan_1, 2. kattaki cihazlar vlan_2.. diye devam etsin.

Bu durumda ilk baştaki problemimize dönecek olursak; (VLAN ile ben her kattaki cihazları diğer kattaki cihazlardan sanallaştırma işlemi ile birbirlerinden izole ettikten sonra!) 3. kattaki cihazlara veri göndermek istediğimde aslında sadece vlan_3 etiketine sahip cihazlara istek atabiliyor olacağım. Bu durumda ne yapmış olduk? Ağdaki cihazları gruplandırdık ve birbirlerinden izole ettik. Bu da bize ağdaki trafiği yönetmemizi sağladı.. (Tabi ki de bahsi geçen örnekleme konunun anlaşılırlığını arttırabilmek adına basit bir seviyede tutuldu)

<p align="center">
    <img src="../_images/pre/06_image.png" width="50%" style="; border-radius:12px;">
</p>

Yukarıdaki resme baktığımızda switch kendisine bağlı olan 4 cihazı ikişerli olacak şekilde iki gruba ayırmış. İlki marketing diğeri de sales ekibi için ayrılmıştır.

- Fiziksel olarak PC1 ve PC3 aynı ağ üzerinde midir?
    - Evet.
- PC1, PC3'ün varlığından haberdar mıdır?
    - Hayır, çünkü bunlar VLAN ile birbirlerinden izole edilmiştir.
- Bu ağı kim yönetiyor?
    - Switch (Switch hangi cihazın hangi grupta olduğu bilgisine sahip).
- VLAN'lar neye göre ayrılır?
    - VLAN ID.

<b><i>VLAN Tag</i></b>, Ethernet frame'in içine eklenen 4 byte'lık bir alandır ve VLAN ID içerir.<br>
<b><i>VLAN ID</i></b>, 1 ile 4094 arasında bir değer alır. (2^12 - 2 = 4094)

VLAN konsepti tamamsa bir diğer ve asıl konumuz olan VXLAN'a geçelim. VXLAN, VLAN'daki 4094 ID sınırını aşmak için geliştirilmiştir. VXLAN, <b>VNI</b> (VXLAN Network Identifier) ile 2^24 yani 16 milyon sanal ağı destekler. Lakin VXLAN ve VLAN arasındaki tek ve en önemli fark bu değildir. Şimdi VXLAN'ı yakından inceleyelim.

#### VXLAN (Virtual eXtensible Local Area Network)

VXLAN, veri merkezlerinde ve büyük ağlarda sanal ağların daha esnek ve geniş ölçekli kurulabilmesini sağlayan <b>Layer 2 over Layer 3</b> tünelleme protokolüdür. Yani VXLAN, Layer 2 trafiği Layer 3 ağlar üzerinden taşımamıza olanak tanır! Adım adım ne demek istediğimize ulaşalım..

Şöyle bir örnek düşünelim. Öyle bir ağ kurmuş olalım ki 42 İstanbul ve 42 Kocaeli'nin bilgisayarlarını aynı ağda bulundursun (tabi ki bu ağ için doğru ip bağlantıları ve vxlan uç noktaları gerekli) . Şimdi bu örnekte aslında iki farklı şehirdeki bilgisayarların aralarındaki haberleşmeye VXLAN üzerinden bakalım.

Ben İstanbul'da iken Kocaeli'ndeki bir bilgisyara Layer 2 üzerinden veri gönderebiliyorum. Neden? Çünkü VXLAN ile tüm bu bilgisayarları <b><i>sanki aynı ağdaymış gibi</b></i> konumlandırdım. Yani bu iki bilgisayar aynı ip alt ağında (subnet) bulunduğu sürece ben ARP (Address Resolution Protocol) ile ilgili cihazın MAC adresine ulaşır ve göndermek istediğim veriyi Layer 2 katmanında gönderirim!

Peki bu işlemler gerçekten sadece Layer 2'de mi gerçekleşir? Cevap, hayır. Yukarıdaki açıklamada da bahsedildiği gibi olay aslında "Layer 2 over Layer 3" mantığından gelir. Yani tüm bu <b>işlemler arka planda Layer 2 ve Layer 3</b> katmanında gerçekleşir ama cihazlar <b>Layer 2 katmanında çalıştığını zanneder</b>.

<p align="center">
    <img src="../_images/pre/09_image.png" width="50%" style="; border-radius:12px;">
</p>

Resimdeki örnekte de görüldüğü üzere VM'lere "aynı ağdasınız" hissini verdiğimiz sanal ağ yapısına <b>Overlay</b>, paketi bir fiziksel noktadan diğerine gerçek anlamda taşıma işlemine de <b>Underlay</b> diyoruz!

Peki arka planda yani underlay kısmında ne oluyor bakalım..

Kaynak cihazdan çıkan paket ilk önce kaynak cihazın bağlı olduğu VTEP tarafından yakalanır. <b>VTEP (VXLAN Tunnel Endpoint)</b> cihazı kendisine gelen frame'leri kapsülleme (encapsulation) ve  kapsülü açma (decapsulation) işlemlerinden sorumludur. (NOT: VTEP, switch, router ya da herhangi bir yazılım olabilir. Projede FRR ile oluşturduğumuz route cihazını kullanacağız.)

Örneğimizden gidecek olursak İstanbul'dan gönderilen paket gönderilen cihazın bağlı olduğu VTEP cihazına gider. Burada gelen frame'a UDP (User Datagram Protocol) eklenir. Bu kapsüllenmiş paket underlay ip ağı içerisinde hedef VTEP cihazına (Kocaeli bilgisayarının bağlı olduğu) ulaşır. Burada decapsulation işlemi ile kapsülleme işlemi kaldırılır ve içerisindeki ethernet frame'i ilgili bilgisyara iletilir.


<p align="center">
    <img src="../_images/pre/12_image.png" width="65%" style="; border-radius:12px;">
</p>

Resim üzerinden açıklayalım. Overlay katmanında iki farklı Local LAN bulunuyor. Soldaki bilgisayardan sağdaki bilgisayara veri gönderilmek isteniyor olsun. Veri, bilgisayardan çıkar ve bilgisyarın ağına bağlı olan VTEP cihazına gelir. Burada tünellemenin başlangıcı yapılır ve gönderilecek olan veri VXLAN ile kapsüllenir. Yani UDP ve dış IP eklenir. Sağdaki VTEP ise VXLAN kapsülünü açar (decapsulation) yani UDP ve IP katmanlarını atar ve orjinal veriyi yerel ağındaki bilgisayara iletir.

Underlay katmanında iki VTEP cihazı arasındaki gerçek IP ağ yapısı görünüyor. Paket underlay ağında, router'ların dış IP başlığındaki hedef adrese bakarak paketi bir sonraki noktaya yönlendirmesiyle hedef cihaza ulaşır.

Tekrar edecek olursak; <i>VXLAN, overlay katmanında sanal bir Layer 2 ağı oluşturur; bu ağın trafiği altta bulunan gerçek Layer 3 IP ağı üzerinden taşınır.</i>

<hr>

VXLAN tanımını da yaptıktan sonra geriye dönüp baktığımızda, VXLAN'ın VLAN'daki sınırlı ID sınırını aşmak için geliştirildiğinden bahsetmiştik. Ama burada şunu görüyoruz ki VLAN ile VXLAN aslında birbirlerinden çok farklı çalışan iki protokol olmuştur.

Çünkü VLAN için fiziksel olarak aynı ağda bulunan cihazları izole edip sanki farklı ağdalarmış hissi yaratırken, VXLAN ile farklı ağlardaki cihazlara sanki aynı ağdalarmış hissi oluşturduk. Bu aslında VXLAN'ın VLAN'daki ID sınırını aşarken aynı zamanda farklı bir yöntemde çalıştığının bir göstergesi. Bu ayrımı yapmak bizim için önemli.

Yukarıda bahsi geçen tüm konular part2'nin anlaşılırlığını arttırmak adına basit bir dille yazılmıştır. Daha derin bir anlayış kazanmak adına araştırma yapmanı tavsiye ederim.