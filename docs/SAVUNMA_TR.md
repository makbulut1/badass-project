# BADASS: Savunma hazırlığı

Subject: *"During the evaluation you may have to explain the terms used in the subject."*
Bu dosya iki şey içeriyor: subject'teki terimlerin kısa açıklaması (her biri için **ne işe yarar / projede nerede**) ve her part için **demo akışı**. Detaylı anlatım için Esra'nın README'leri: [P2 kavramlar](../P2/_readme/00_README_TR.md), [P3 kavramlar](../P3/_readme/00_README_TR.md).

Savunma grubun kendi bilgisayarında yapılır: VM, GNS3 ve image'lar önceden hazır olmalı.

---

## 1. Terimler

### Ortam (P1)

| Terim | Ne işe yarar | Projede nerede |
|---|---|---|
| **GNS3** | Ağ emülatörü. Router, switch, host'ları sanal olarak çalıştırıp kablolarla bağlamamızı sağlar. | Üç part da GNS3 projesi (`P1.gns3`, `P2.gns3`, `P3`), teslimde `.gns3project` ZIP'i. |
| **Docker image / container** | Image: hazır dosya sistemi + ayarlar. Container: image'ın çalışan hali. | `host_eablak` ve `routeur_eablak`; GNS3'teki her cihaz bunlardan birinden açılan container. |
| **Alpine** | Çok küçük Linux dağıtımı (~5 MB), kendi içinde BusyBox ile gelir. | İki image'ın da tabanı (`alpine:3.19`). |
| **BusyBox** | `sh`, `ip`, `ping`, `ifconfig`, `ps` gibi yüzlerce Unix komutunu tek binary'de toplar. | Subject iki image'da da istiyor; host'taki bütün komutlar BusyBox. |
| **FRR (FRRouting)** | Linux'u router'a çeviren yönlendirme yazılımı. Quagga'nın (o da Zebra'nın) devamı. | `routeur_eablak` image'ı. |
| **zebra** | FRR'ın çekirdeği. Protokollerin (BGP, OSPF, IS-IS) bulduğu rotaları kernel'e yazar, interface bilgisini onlara verir. | Router açılınca ilk başlayan daemon. |
| **bgpd / ospfd / isisd** | BGP, OSPF ve IS-IS protokollerini çalıştıran daemon'lar. | Subject P1'de üçünü de istiyor. P3'te bgpd ve ospfd kullanılıyor, isisd sadece P1 şartı. |
| **vtysh** | FRR'ın Cisco benzeri komut satırı. Bütün daemon'ları tek yerden yönetir. | P3 config'i (`vtysh << VTY ...`), `show ...` komutları. |
| **tini** | Container'da PID 1 olarak çalışan minik init. Zombie process'leri toplar, sinyalleri iletir. | Router image'ında `ENTRYPOINT`; subject'in `ps` ekran görüntüsünde de PID 1. |
| **daemon** | Arka planda sürekli çalışan servis (`-d`). | `zebra -d`, `bgpd -d` ... |

### Layer 2 / VXLAN (P2)

| Terim | Ne işe yarar | Projede nerede |
|---|---|---|
| **OSI modeli, Layer 2 / Layer 3** | L2 (data link): aynı ağ içinde MAC ile iletim. L3 (network): ağlar arası IP ile yönlendirme. | VXLAN = L2 frame'i L3 (IP/UDP) içinde taşımak. |
| **MAC adresi** | Ağ kartının fiziksel (L2) adresi. | `brctl showmacs br0`, EVPN type 2 rotaları. |
| **ARP** | IP adresinden MAC adresini bulur (broadcast ile sorar). | Host'lar ping'den önce ARP atar; ilk BUM trafiği bu. |
| **LAN / broadcast domain** | Bir broadcast'in ulaştığı cihazların kümesi. | VXLAN ile iki uzak host aynı broadcast domain'de. |
| **Switch** | L2 cihaz, MAC tablosuna bakarak frame iletir. | P2'de `Switch_makbulut` (GNS3 built-in) underlay'i bağlar. |
| **Router** | L3 cihaz, IP'ye bakarak ağlar arası yönlendirir. | `routeur_*` cihazları (P2'de aslında VTEP rolünde). |
| **VLAN** | Tek fiziksel switch'i birden çok mantıksal ağa böler. 12 bit ID → en fazla 4094 ağ. | Projede kullanılmıyor; VXLAN'ın neden çıktığını anlatmak için. |
| **VXLAN** (RFC 7348) | L2 frame'leri UDP/IP içinde taşıyan tünel. 24 bit VNI → ~16 milyon ağ. Uzak cihazlara "aynı LAN'dasınız" hissi verir. | P2 ve P3: `vxlan10`. |
| **VNI** | VXLAN Network Identifier, VLAN ID'nin VXLAN karşılığı. | Subject `10` istiyor: `id 10`. Wireshark'ta `VNI: 10`. |
| **VTEP** | VXLAN Tunnel End Point. Frame'i kapsüller (encapsulation) ve karşıda açar (decapsulation). | P2'de iki router, P3'te üç leaf. |
| **Underlay** | Paketleri gerçekten taşıyan IP ağı. | P2: `10.1.1.0/24` (eth0). P3: `/30` linkler + OSPF. |
| **Overlay** | Underlay üstündeki sanal L2 ağ. | Host'ların ağı (P2: `30.1.1.0/24`). |
| **Bridge (`br0`)** | Linux içindeki sanal switch. | Router'da `eth1` (host) + `vxlan10` (tünel) aynı bridge'de → host'un frame'i tünele girer. |
| **UDP 4789** | VXLAN'ın IANA portu (Linux varsayılanı 8472). | `dstport 4789`. |
| **VXLAN overhead / MTU** | Her pakete 50 byte başlık eklenir (dış Ethernet 14 + IP 20 + UDP 8 + VXLAN 8). 1500 MTU'lu underlay'de iç MTU 1450 olur. | `ip -d link show vxlan10` → `mtu 1450` (subject ekran görüntüsünde de var). |
| **BUM trafiği** | Broadcast, Unknown unicast, Multicast: hedefi belli olmayan, herkese gitmesi gereken trafik (ör. ARP). | Static'te `remote`'a, multicast'te `239.1.1.1` grubuna gönderilir. |
| **Static mod** | Karşı VTEP elle yazılır (`remote 10.1.1.2`). | `P2/_makbulut-N_s`. |
| **Multicast (dinamik) mod** | VTEP'ler bir multicast grubuna katılır, BUM'ı gruba yollar; yeni VTEP sadece gruba katılınca devreye girer. | `P2/_makbulut-N_g`: `group 239.1.1.1 dev eth0`. |
| **Multicast / IGMP** | Multicast: bir paket, gruba üye olan herkese. IGMP: host'un "bu gruba üyeyim" demesi. | VTEP `239.1.1.1`'e IGMP ile katılır. |
| **Flood & learn** | Bilinmeyen hedefe flood et, gelen paketlerden "bu MAC şu VTEP'in arkasında" bilgisini öğren. | P2 iki modda da böyle öğreniyor (`bridge fdb show dev vxlan10`). P3'te bunun yerine EVPN. |

### BGP / EVPN (P3)

| Terim | Ne işe yarar | Projede nerede |
|---|---|---|
| **AS (Autonomous System)** | Tek yönetim altındaki ağ bütünü, bir numarayla tanımlanır. | P3'te herkes `AS 1`. |
| **IGP / EGP** | IGP: AS içinde yönlendirme (OSPF, IS-IS). EGP: AS'ler arası (BGP). | OSPF underlay'i, BGP overlay bilgisini taşıyor. |
| **OSPF** | Link-state IGP. Her router topolojiyi LSA'larla paylaşır, Dijkstra (SPF) ile en kısa yolu hesaplar. | P3 underlay: bütün loopback'leri herkese ulaşılabilir yapar. |
| **Link-state / path-vector** | Link-state (OSPF): herkes tüm haritayı bilir. Path-vector (BGP): sadece "şu ağa şu AS yolundan ulaşılır" bilgisi, karar politikaya göre. | |
| **IS-IS** | OSPF'e benzeyen link-state IGP (doğrudan L2 üzerinde çalışır). | P1'de `isisd` olarak istenen servis. |
| **BGP** | Path-vector protokol, TCP 179 üzerinden komşuluk kurar. İnternetin yönlendirme protokolü. | P3: RR ve leaf'ler arası. |
| **iBGP / eBGP** | iBGP: aynı AS içindeki komşular. eBGP: farklı AS'ler. | P3'teki bütün komşuluklar iBGP (hepsi AS 1). |
| **router-id** | Router'ın protokollerdeki kimliği (IP biçiminde). | Loopback adresi ile aynı (`1.1.1.x`). |
| **Loopback (lo)** | Hiç düşmeyen sanal interface. Fiziksel link koparsa bile adres yaşar. | BGP komşulukları ve VTEP adresi loopback üzerinden (`update-source lo`, `local 1.1.1.x`); OSPF loopback'leri duyurur. |
| **Full mesh sorunu** | iBGP'de bir komşudan öğrenilen rota başka iBGP komşusuna verilmez → herkes herkesle komşu olmalı (n(n-1)/2). | RR bunun çözümü. |
| **Route Reflector (RR)** | iBGP rotalarını client'larına "yansıtır"; leaf'ler sadece RR ile konuşur. | `_eablak-1` (spine). |
| **Dinamik komşuluk** | RR komşularını tek tek yazmaz; bir adres aralığından gelen bağlantıları kabul eder. | RR'da `bgp listen range 1.1.1.0/29 peer-group ...` (#3 kararı). |
| **MP-BGP** | BGP'nin IPv4 dışındaki adres ailelerini (IPv6, L2VPN EVPN ...) taşıyabilen hali (AFI/SAFI). | `address-family l2vpn evpn`. |
| **NLRI** | BGP UPDATE içinde duyurulan "ulaşılabilir hedef" bilgisi. EVPN'de NLRI = EVPN route'u (type 2/3...). | |
| **EVPN** (RFC 7432) | BGP ile MAC (ve IP) bilgisini duyuran control plane. Flood & learn yerine "kim nerede" bilgisi BGP ile dağıtılır. | P3: leaf'ler `advertise-all-vni`. |
| **Control plane / data plane** | Control: yolu belirler, tabloları doldurur (OSPF, BGP EVPN). Data: paketi taşır (VXLAN). | EVPN = control plane, VXLAN = data plane. |
| **RD (Route Distinguisher)** | Aynı prefix'i farklı VTEP/VNI'lardan ayırt etmek için eklenen önek. | Çıktıda `Route Distinguisher: 1.1.1.2:2`. |
| **RT (Route Target)** | Rotayı hangi VNI'ın alacağını belirleyen etiket (import/export). | Çıktıda `RT:1:10` (AS 1, VNI 10). |
| **Type 2 (MAC/IP)** | "Bu MAC (ve varsa IP) benim arkamda, VTEP adresim şu." | Host açılınca otomatik oluşur, IP vermeye gerek yok. |
| **Type 3 (Inclusive Multicast)** | "Ben bu VNI'ya üyeyim, BUM'ı bana da gönder." | Host'lar kapalıyken bile görünür (VNI hazır olduğu an). |
| **`advertise-all-vni`** | Leaf'teki bütün yerel VNI'ları EVPN ile duyur. | Sadece leaf'lerde (RR'da VNI yok). |
| **`nolearning`** | VXLAN arayüzünde data plane'den MAC öğrenmeyi kapatır; MAC bilgisi EVPN'den gelir. | P3 `vxlan10`. |
| **Spine-leaf** | Spine (RR) her leaf'e bağlı, leaf'ler birbirine değil. Veri merkezi topolojisi. | P3 diyagramı ("small data center"). |

---

## 2. Muhtemel sorular

- **Neden VXLAN, VLAN yetmez mi?** VLAN 4094 ağla sınırlı ve aynı L2 altyapısını ister. VXLAN 16 milyon ağ destekler ve L2'yi herhangi bir IP ağı üzerinden taşır.
- **Static ile multicast farkı?** Static'te peer listesi elle tutulur, her yeni VTEP her router'a eklenmeli. Multicast'te herkes aynı gruba katılır; BUM gruba gider. İkisinde de MAC'ler flood & learn ile öğrenilir.
- **P3'te P2'den farklı olan ne?** MAC öğrenme artık veri trafiğinden değil, BGP EVPN ile (control plane). Bu yüzden `nolearning` ve host'a IP vermeden type 2 rotası oluşuyor.
- **OSPF olmadan BGP çalışır mı?** Hayır. BGP komşulukları loopback'ler arasında; loopback'lere ulaşmayı OSPF sağlıyor. OSPF kapanırsa BGP oturumları düşer.
- **Neden loopback?** Interface'ten bağımsız, hep ayakta. Router-id, BGP kaynak adresi ve VTEP adresi olarak sabit kalır.
- **RR olmasaydı?** 3 leaf için leaf'ler arasında full mesh iBGP gerekirdi (3 oturum; n leaf için n(n-1)/2).
- **Type 3 neden host olmadan var?** VNI leaf'te tanımlandığı an leaf "bu VNI'ya üyeyim" diye duyurur; MAC gerekmez.
- **Image'larda neden IP yok?** Subject şartı. Aynı image üç partta da kullanılıyor, IP'ler her part için ayrı script'lerle veriliyor.
- **MTU neden 1450?** VXLAN her pakete 50 byte ekler, underlay 1500.

---

## 3. Demo akışı

### Hazırlık (savunmadan önce)
```sh
docker build -t host_eablak    -f P1/_eablak-1_host P1/
docker build -t routeur_eablak -f P1/_eablak-2      P1/
```
GNS3'te `.gns3project` dosyalarını import et (File → Import portable project), node'ları başlat.

### P1
1. Topoloji: `host_eablak-1` ve `routeur_eablak`, ikisine de console ile bağlan.
2. Router'da:
   ```sh
   ps          # PID 1 tini, zebra / bgpd / ospfd / isisd
   hostname    # routeur_eablak
   ip addr     # hiçbir interface'te IP yok
   ```
3. Host'ta: `ps`, `hostname` (`host_eablak-1`), `ip addr`.
4. Dosyaları göster: `P1/_eablak-1_host`, `P1/_eablak-2` (yorumlar), `P1/configurations/router-daemons.conf`.

### P2: static
1. Router'larda `P2/_makbulut-N_s`, host'larda `P2/_makbulut-N_host` script'lerini console'a yapıştır.
2. Router–switch linkinde Wireshark başlat (GNS3'te linke sağ tık → Start capture).
3. `host_makbulut-1`: `ping 30.1.1.2`.
4. Wireshark: dış IP `10.1.1.1 → 10.1.1.2`, UDP `4789`, `VNI: 10`, içte ICMP `30.1.1.1 → 30.1.1.2`.
5. Router'da:
   ```sh
   ip -d link show vxlan10       # vxlan id 10 remote 10.1.1.2 local 10.1.1.1 ... dstport 4789
   brctl showmacs br0            # yerel + uzak MAC'ler
   bridge fdb show dev vxlan10   # uzak MAC → dst 10.1.1.2
   ```

### P2: multicast
1. Router'larda `P2/_makbulut-N_g` script'ini çalıştır (static'i kendisi siler, restart gerekmez).
2. Ping tekrar; Wireshark'ta ilk ARP'nin dış hedefi `239.1.1.1` (multicast), cevaplar unicast.
3. `ip -d link show vxlan10` → `group 239.1.1.1`, `brctl showmacs br0`.

### P3
Değerler #3 kararına göre (loopback'ler `1.1.1.1–4`, AS 1). Komutlar `P3/res/verify_*.sh` ile aynı.

1. Önce sadece router'ları başlat, host'lar kapalı.
2. Leaf'te (`_eablak-4`):
   ```
   vtysh -c "show ip route"            # O>* 1.1.1.1/32, 1.1.1.2/32, 1.1.1.3/32 + /30 linkler (OSPF)
   vtysh -c "show bgp summary"         # tek komşu 1.1.1.1 (RR), L2VPN EVPN Established
   vtysh -c "show bgp l2vpn evpn"      # sadece type 3: [3]:[0]:[32]:[1.1.1.x]
   ```
3. RR'da: `vtysh -c "show bgp summary"` → üç leaf de `Established` (dinamik komşular `*` ile işaretli).
4. `host_eablak-1`'i başlat (**IP vermeden**). `_eablak-2` ve `_eablak-4`'te `show bgp l2vpn evpn` → yeni `[2]:[0]:[48]:[<mac>]` (type 2), `_eablak-4`'te RR üzerinden gelmiş (`*>i`).
5. `host_eablak-3` için tekrarla → ikinci type 2.
6. Host'lara IP ver (`20.1.1.x`), `ping`. Wireshark'ta VXLAN (VNI 10), ICMP ve OSPF Hello (`224.0.0.5`) paketleri.
