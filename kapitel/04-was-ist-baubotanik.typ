// ─────────────────────────────────────────────────────────────
//  Kapitel 04 – Was ist Baubotanik?   (BEISPIELKAPITEL)
//  Zeigt alle Bausteine: Auftakt mit Bild, Einstieg, Begriff, Steckbrief,
//  Zitat, Foto in Spalte, Foto über die Seite, Doppelseite, Quellen.
// ─────────────────────────────────────────────────────────────
#import "/vorlage/bausteine.typ": *

#show: kapitel.with(
  nummer: "04",
  titel: [Was ist Baubotanik?],
  untertitel: [Bauen mit lebenden Pflanzen],
  bild: "weidenblaetter",
  vorspann: [
    Ein Gebäude, das wächst. Eine Brücke, die sich selbst repariert. Was nach
    Märchen klingt, ist ein junges Forschungsfeld zwischen Architektur, Botanik
    und Ingenieurwesen – mit Wurzeln, die Jahrhunderte zurückreichen.
  ],
)

= Lebende Tragwerke

#einstieg[Baubotanik verbindet][ die Wörter _Bau_ und _Botanik_. Gemeint ist eine
Bauweise, bei der lebende Bäume selbst zu tragenden Elementen werden: Sie
werden mit technischen Bauteilen so kombiniert, dass beide zu einer einzigen
pflanzlich-technischen Struktur zusammenwachsen @baunetz. Das Gebäude ist damit
nie fertig. Es wächst, verdickt sich, umschließt Schrauben und Stahlknoten und
verändert sich mit jeder Jahreszeit.]

Als Forschungsfeld begründet hat die Baubotanik der Architekt Ferdinand Ludwig.
Die Arbeit begann 2007 am Institut Grundlagen moderner Architektur und
Entwerfen (IGMA) der Universität Stuttgart @baunetz @tum2018. Heute lehrt
Ludwig als Professor an der Technischen Universität München @tum2018.

#begriff[Verwachsung (Inoskulation)][Wenn zwei Äste oder Stämme dauerhaft
aneinandergepresst werden, können Rinde und Holzgewebe miteinander verwachsen.
Aus zwei Pflanzen wird an dieser Stelle eine – die Grundlage jeder
baubotanischen Verbindung @tum2018.]

Der Gedanke dahinter ist so einfach wie radikal: Pflanzen sollen in der Stadt
keinen zusätzlichen Platz brauchen, sondern Teil der Konstruktion sein. Wo
Stein, Beton und Asphalt sich aufheizen, spenden lebende Tragwerke Schatten und
kühlen durch Verdunstung @tum2018 @baunetz.

#notiz[Hier könnte eine Illustration „Wie Holz verwächst" stehen: Querschnitt
durch zwei verschraubte Stämme nach 1, 5 und 15 Jahren. Kandidat für eine
eigene Zeichnung unter `bilder/illustrationen/`.]

= Uralte Vorbilder

Neu ist die Idee nicht. Im Nordosten Indiens, im Bundesstaat Meghalaya, leiten
Menschen seit Generationen die Luftwurzeln des Gummibaums _Ficus elastica_ über
Flüsse und Schluchten, bis daraus begehbare Brücken werden. Ein Forschungsteam um
Ferdinand Ludwig hat zwischen 2015 und 2017 insgesamt 76 dieser Brücken
dokumentiert. Ihre Spannweiten reichen von 2 bis 52,7 Metern, und einige sind
nach Einschätzung der Autoren mehrere hundert Jahre alt @ludwig2019.

#foto("wurzelbruecke-doppeldecker", hoehe: 95mm)

Auch in Europa gibt es eine Tradition: die _Tanzlinden_. Vom Mittelalter bis
ins 19.~Jahrhundert zog man in Deutschland die Äste von Linden so, dass in der Krone
ein grüner Tanzboden Platz fand @baunetz.

#zitat(quelle: [Ferdinand Ludwig, TUM 2018])[Alles was lebt, kann sterben,
daher gibt es immer ein Risiko.]

= Die Methode der Pflanzenaddition

Ein Baum braucht Jahrzehnte, um die Größe eines Gebäudes zu erreichen. Die
Baubotanik umgeht das mit einem Kunstgriff, der _Pflanzenaddition_: Viele junge
Bäume werden so angeordnet und miteinander verbunden, dass sie zu einer Einheit
zusammenwachsen und schnell das gewünschte grüne Volumen bilden @tum2018.

Die unteren Pflanzen stehen dabei im Boden, die oberen in Containern auf einem
temporären Stahlgerüst. Die Stämme werden miteinander verschraubt, Rinde und
Holz verwachsen über die Jahre. Trägt die Struktur sich selbst, kann das Gerüst
entfernt werden @tum2018.

#steckbrief([Baubotanischer Turm], (
  ([Jahr], [2009]),
  ([Pflanzen], [mehrere hundert Silberweiden _(Salix alba)_]),
  ([Höhe], [knapp 9 m, drei Geschosse]),
  ([Grundfläche], [ca. 8 m²]),
  ([Methode], [Pflanzenaddition auf sieben Ebenen, demontierbares Stahlrohrgerüst]),
  ([Entwurf], [Ferdinand Ludwig, Cornelius Hackenbracht]),
), quellen: [@tum-turm])

Der Baubotanische Turm von 2009 war das erste Projekt, das mit Pflanzenaddition
gebaut wurde @tum-turm. Drei Jahre später folgte für die Landesgartenschau in
Nagold der Platanenkubus: ein Würfel mit zehn Metern Kantenlänge, dessen Wände
aus jungen Platanen in Containern auf sechs Ebenen wachsen @tum-kubus.

#foto("platanenkubus", breite: "seite", hoehe: 110mm, platzierung: top)

#steckbrief([Platanenkubus Nagold], (
  ([Jahr], [2012, Landesgartenschau Nagold]),
  ([Pflanzen], [junge Platanen in Containern auf sechs Ebenen]),
  ([Größe], [10 m Kantenlänge]),
  ([Entwurf], [Ferdinand Ludwig, Daniel Schönle (ludwig.schönle)]),
  ([Tragwerk], [Brocke Ingenieure]),
), quellen: [@tum-kubus])

Ludwig selbst betont, dass Baubotanik immer ein Wagnis bleibt: Lebendes kann
sterben. Entwürfe, die den natürlichen Wuchsformen der Pflanzen folgen,
verringern dieses Risiko @tum2018. Genau deshalb braucht die Planung Wissen aus
Botanik, Forstwirtschaft und Gartenbau, um das Wachstum abschätzen und lenken zu
können @tum2018 @baunetz.

#notiz[Annahmen in diesem Kapitel: Alle Fakten sind mit Quellen belegt. Die
Fotos des Turms und des Kubus fehlen noch – Bildrechte bei ludwig.schönle bzw.
der TUM anfragen. Die Unsplash-Fotos sind frei nutzbar (Unsplash-Lizenz),
Nennung im Bildnachweis erfolgt automatisch.]

#doppelseite("wurzelbruecke-panorama")
