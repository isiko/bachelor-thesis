#let git-revision = sys.inputs.at("git-revision", default: "Unknown")

= Anbindung von Firewalls mittels EVPN
// - Firewalls definieren
Durch die voranschreitende Verbreitung des globalen Internets im Alltag der modernen Gesellschaft steigt auch das Interesse von Unbefugten, Zugang zu privaten Netzen zu bekommen.
Um dies zu verhindern, werden sogenannte Firewalls als Middlebox eingesetzt, welche dann basierend auf vorher definierten Regeln die ankommenden Pakete filtern, um so die Angriffsfläche der dahinter liegenden Geräte zu verringern.

// - Anbindungsfrage
Die Anbindung dieser Firewalls an mehrere Subnetze bietet dabei allerdings einige Tücken. So muss auf der einen Seite sichergestellt werden, dass für jedes Paket sicher und eindeutig die Herkunft festgestellt werden kann, auf der anderen Seite sollte die Anbindung aber auch skalierbar sein, um in größeren Netzen wie dem KIT mit mehreren hundert Subnetzen umgehen zu können, da gerade in diesen Netzen herkömmliche Ansätze wie tagged Layer 2 VLANs durch die schiere Anzahl an Subnetzen an ihre Grenzen stoßen können.

// - EVPN Definieren
Einen Lösungsansatz für dieses Problem bietet Ethernet VPN (EVPN/VXLAN) @sajassi_bgp_2015, dabei handelt es sich um eine Ansammlung von Standards, die seit 2011 @narten_problem_2012 von der IETF entwickelt werden, mit dem Ziel, besseren Multi-Tenant-Support in größeren Datacenter-Netzwerken zu erreichen @narten_problem_2014. Auch wenn EVPN meist eingesetzt wird, um Ethernet-Pakete effizient durch ein IP-basiertes Netzwerk zu routen (L2VPN), kann es auch zur Trennung von verschiedenen VRFs auf IP-Ebene verwendet werden (L3VPN) @rosen_bgpmpls_2006 @rabadan_ip_2021.

// - Bedeutung von EVPN für Firewalls
Dies könnte auch für Firewalls relevant sein, da so potenziell mit wenig Control-Plane-Overhead eine große Anzahl an Netzen über ein einfaches Interface an die Firewall angeschlossen werden kann.
Da genau diese Trennung der VRFs auch bei der Anbindung von Firewalls ein Kernproblem ist, lohnt es sich zu evaluieren, wie gut EVPN als Ansatz zur Lösung dieser Probleme funktioniert. Potenziell könnte so mit wenig Overhead eine hohe Anzahl an VRFs an eine Firewall angebunden werden.

== Aufgabenstellung
L3VPN ist ein Standard für die Implementierung von IP Virtual Private Networks (IP VPN) @rosen_bgpmpls_2006, d.h. der Standard wird genutzt, um in großen Netzen segregierte Routing-Tabellen (VRFs) zu ermöglichen. Während L3VPN ursprünglich basierend auf MPLS konzipiert wurde, gibt es auch Ansätze, die gleiche Funktionalität basierend auf EVPN/VXLAN zu implementieren @rabadan_ip_2021. Hierbei werden IP-Präfixe zusammen mit einem Identifier über besondere BGP-Update-Nachrichten verteilt; die IP-Pakete werden dann zusammen mit einem virtuellen Ethernet-Header über einen UDP-Tunnel (VXLAN) übertragen.

Nun soll evaluiert werden, wie diese Technik genutzt werden kann, um Firewalls anzubinden und bestehende Probleme in der Anbindung von diesen zu lösen. Dazu soll ein Ansatz erarbeitet werden, der es erlaubt, Linux-basierte Firewalls über eine EVPN-Fabric an verschiedene VRFs anzubinden. Ein Fokus sollte dabei sowohl auf Sicherheit als auch auf Effizienz und Skalierbarkeit liegen.

Nicht Teil der Bachelorarbeit ist die konkrete Konfiguration der Firewall-Regeln und die Konfiguration des EVPN-Fabrics. Auch die Konfiguration des EVPN-Fabrics sollte sich weitestmöglich auf die Verbindung zwischen Firewall und Fabric beschränken

#bibliography("BA.bib")

#pagebreak()

#import "@preview/tiaoma:0.4.0"

#let qr-display = (href, description) => grid(
  columns: (64pt, auto),
  column-gutter: 1.5em,
  align: (center + horizon, left + horizon),
  [
    #tiaoma.barcode(href, "QRCode", options: (
      scale: 1.5,
    ))
  ],
  [
    *#description*
    #v(0.15em)
    #link(href)[#text[#href]]
  ],
)

#qr-display("https://github.com/isiko/bachelor-thesis", "Typst Code")
Buildt on #datetime.today().display() (Revision #git-revision), without AI
