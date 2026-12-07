#set page(paper: "a4", margin: (x: 1.8cm, y: 1.5cm))
#set text(size: 10pt, font: "New Computer Modern", lang: "fr")
#set page(footer: align(center)[#text(size: 8pt)[Colleur : SPAETH‐‐LEMARCHAND Alexis]])
#set enum(indent: 0.5em, body-indent: 0.5em)
#set list(indent: 0.5em, body-indent: 0.5em)

#let entete(lettre) = {
  align(center)[
    #text(size: 12pt, weight: "bold")[Colles physique PSI semaine 10 : 30/11/2026]
    #linebreak()
    #text(size: 11pt, weight: "bold")[Sujet #lettre]
  ]
  v(6pt)
  line(length: 100%, stroke: 0.5pt)
  v(6pt)
}

#let qdc(corps) = {
  block(width: 100%, inset: 8pt, stroke: 0.5pt, radius: 2pt)[
    #text(weight: "bold", size: 10pt)[Question de cours]
    #v(4pt)
    #corps
  ]
  v(10pt)
}

#let titre_exo(nom, source: none) = {
  v(4pt)
  text(weight: "bold", size: 11pt)[#nom]
  if source != none {
    text(size: 10pt, style: "italic")[ (#source)]
  }
  v(4pt)
}

#let nan = text(style: "italic")[(application numérique non demandée)]

// ==================== SUJET A ====================
#entete("A")

#qdc[
  Donner une identité thermodynamique pour un système fermé de composition constante. En déduire les deux autres identités thermodynamiques. Modifier ces identités pour un système de composition variable.
]

#titre_exo("Transmission par une paroi")

On étudie l'atténuation $A$ d'une onde sonore harmonique, plane, se propageant dans l'air, arrivant sous incidence normale sur une épaisseur $e$ de béton, définie par $A = N_i - N_t$, où $N_i$ et $N_t$ représentent les niveaux sonores (en dB) des ondes acoustiques incidente et transmise dans l'air de l'autre côté de la paroi.

On donne : $rho_"béton" = 2200$ kg$dot$m$""^(-3)$ ; $rho_"air" = "1,2"$ kg$dot$m$""^(-3)$ ; $chi_(S, "air") = "7,2" dot 10^(-6)$ Pa$""^(-1)$ ; $chi_(S, "béton") = "4,7" dot 10^(-11)$ Pa$""^(-1)$ ; ainsi que $Z = p \/ v = rho c$ et $c = 1 \/ sqrt(rho chi_S)$.

Le graphe $A(sigma)$, où $sigma$ représente la masse surfacique de la paroi, est donné ci-dessous pour une onde de fréquence $f = 5$ kHz.

#align(center)[#image("Images/attenuation_enonce.png", width: 82%)]

+ On suppose que la paroi de béton est d'épaisseur très faible. Exprimer $A(sigma)$, où $sigma$ est la masse surfacique de la paroi de béton, et retrouver l'allure du graphe. Calculer la pente et trouver une valeur caractéristique de $sigma$ à comparer avec les données numériques.
+ On suppose maintenant que la paroi possède une épaisseur non négligeable. Préciser quantitativement ce critère. Interpréter alors le graphe et exhiber les différences avec la première situation. Peut-on utiliser le béton comme isolant sur une large gamme de fréquences ?

#pagebreak()

// ==================== SUJET B ====================
#entete("B")

#qdc[
  Montrer qu'au cours d'une transformation spontanée d'un système fermé en contact avec un milieu extérieur à température et pression fixées, l'enthalpie libre du système ne peut que décroître.
]

#titre_exo("Conduites inclinées et rampe de goutte-à-goutte")

On étudie l'écoulement stationnaire et incompressible d'eau (masse volumique $mu$, viscosité $eta$) dans des conduites cylindriques. On note $z$ l'altitude et $g$ l'intensité de la pesanteur.

*I. Conduite inclinée*

+ Une conduite de rayon $R$ et de longueur $L$ est inclinée d'un angle $alpha$ par rapport à l'horizontale ; l'écoulement y est laminaire. Reprendre la démarche du cours pour adapter la loi de Hagen-Poiseuille à cette situation, en faisant l'hypothèse d'une pression uniforme sur chaque section droite.
+ Montrer que le résultat s'écrit $Delta tilde(P) = display(frac(8 eta L, pi R^4)) D_v$, où $tilde(P)$ s'exprime en fonction de $P$, $z$, $mu$ et $g$. Quels sont les « moteurs » de l'écoulement ?
+ La résistance hydraulique est-elle modifiée par l'inclinaison ? Exprimer la différence $P_e - P_s$ entre les pressions d'entrée et de sortie d'une conduite *montante* de dénivelé $Delta h$, en fonction de $D_v$. Proposer un schéma électrique équivalent.

*II. Une grosse conduite ou cent petites ?*

#set enum(start: 4)
+ On compare une conduite de diamètre $d_1 = 10$ cm et un ensemble de $100$ conduites en parallèle de diamètre $d_2 = 1$ cm, de même longueur et de même dénivelé. Comparer les sections totales, puis les différences de pression nécessaires pour assurer un même débit total $D_v$ en écoulement laminaire. Commenter.
+ On prend $D_v = 5$ L$dot$s$""^(-1)$, $mu = 10^3$ kg$dot$m$""^(-3)$, $eta = 10^(-3)$ Pa$dot$s. Calculer le nombre de Reynolds dans chacun des deux systèmes ; conclure. À l'aide de la relation de Darcy-Weisbach $Delta tilde(P) = Lambda thin display(frac(L, d)) thin display(frac(mu V^2, 2))$ et du diagramme de Moody (conduites supposées lisses), déterminer le rapport des pertes de charge des deux systèmes et le comparer à celui de la question 4.

*III. Portée d'une rampe de goutte-à-goutte*

Une cuve ouverte alimente une rampe de rayon intérieur $a$ et de longueur $L$, bouchée à son extrémité ; la surface libre de la cuve est à la hauteur $H$ au-dessus de l'entrée de la rampe. Des goutteurs régulièrement répartis, débouchant à l'air libre (pression $P_0$), prélèvent un débit $q$ par unité de longueur de rampe, supposé constant ; ils ne fonctionnent que si la pression dans la rampe reste supérieure à $P_0 + P_"min"$. Un point de la rampe est repéré par sa distance $x$ à l'entrée. On néglige les pertes de charge entre la cuve et la rampe et on suppose l'écoulement laminaire dans la rampe.

#set enum(start: 6)
+ La rampe est horizontale.
  #set enum(numbering: "a)", start: 1)
  + Exprimer le débit $D(x)$ dans la rampe.
  + En appliquant la loi de Poiseuille à un tronçon de longueur $dif x$, établir l'équation vérifiée par $P(x)$, puis exprimer $P(x)$.
  + En déduire la longueur maximale $L_(max, 0)$ de la rampe.
#set enum(numbering: "1.", start: 7)
+ La rampe descend désormais en faisant un angle $alpha$ avec l'horizontale.
  #set enum(numbering: "a)", start: 1)
  + Comparer, sur toute la longueur $L$, la perte de charge visqueuse et le gain de pression dû à la descente. Pour quel angle $alpha_1$ ces deux effets sont-ils égaux lorsque $L = L_(max, 0)$ ? Application numérique pour $H = 2$ m et $L_(max, 0) approx 180$ m ; commenter.
  + Exprimer $P(x)$. Où la pression est-elle minimale dans la rampe ? En déduire $L_max (alpha)$.
#set enum(numbering: "1.", start: 8)
+ La rampe monte maintenant en faisant un angle $beta$ avec l'horizontale. Où la pression est-elle minimale ? Exprimer $L_max (beta)$, étudier les cas $beta$ petit et $beta$ grand, et comparer à la rampe descendante.

#set enum(numbering: "1.", start: 1)
#pagebreak()

// ==================== SUJET C ====================
#entete("C")

#qdc[
  Montrer qu'au cours d'une transition de phase isotherme et isobare, l'évolution se fait dans le sens des potentiels chimiques décroissants.
]

#titre_exo("Question ouverte : la voix à l'hélium")

Lorsqu'on inspire l'hélium d'un ballon de baudruche puis qu'on parle, la voix paraît nettement plus aiguë (« voix de canard »).

Proposer une explication physique de ce phénomène et en estimer quantitativement l'ampleur.

_Données éventuellement utiles :_ constante des gaz parfaits $R = "8,31"$ J$dot$K$""^(-1) dot$mol$""^(-1)$ ; air : $M = 29$ g$dot$mol$""^(-1)$, $gamma = "1,4"$ ; hélium : $M = "4,0"$ g$dot$mol$""^(-1)$, $gamma = 5 \/ 3$.

#pagebreak()

// ==================== SUJET D ====================
#entete("D")

#qdc[
  Rappeler (sans démonstration) la formule de l'intensité sonore ainsi que le niveau sonore, en donnant les dimensions des grandeurs mises en jeu.
]

#titre_exo("Couche anti-reflet, échographie")

On s'intéresse à la transmission d'une onde plane progressive ultrasonore arrivant sous incidence normale sur une interface air/tissus musculaires. On modélise ainsi un système d'échographie, dans lequel l'onde ultrasonore doit être transmise le plus efficacement possible aux tissus musculaires afin d'étudier leurs caractéristiques.

Les impédances acoustiques $Z = mu c$ de l'air et des tissus musculaires valent $Z_a = "4,0" dot 10^2$ kg$dot$m$""^(-2) dot$s$""^(-1)$ et $Z_m = "1,7" dot 10^6$ kg$dot$m$""^(-2) dot$s$""^(-1)$.

+ Calculer le coefficient de transmission en puissance à l'interface air-muscle et commenter.
+ Pour supprimer l'onde réfléchie dans l'air, on interpose entre l'air et les tissus une couche d'épaisseur $e$ et d'impédance $Z_i$. Les interfaces sont les plans $z = 0$ (air/couche) et $z = e$ (couche/tissus) ; on note $k_a$, $k_i$ et $k_m$ les nombres d'onde dans les trois milieux. On suppose que la couche joue parfaitement son rôle (aucune onde réfléchie dans l'air) et qu'il n'existe aucune réflexion au sein des tissus.
  #set enum(numbering: "a)")
  + Quelles ondes existent dans chacun des trois milieux ? Écrire, sans les résoudre, les conditions de passage en $z = 0$ et en $z = e$.
  + On admet que l'élimination des amplitudes conduit à
    $ frac(Z_i - Z_a, Z_i + Z_a) = frac(Z_i - Z_m, Z_i + Z_m) thin e^(-2 i k_i e) . $
    En déduire les épaisseurs $e$ possibles et la valeur de $Z_i$ en fonction de $Z_a$ et $Z_m$. Application numérique pour $Z_i$.
#set enum(numbering: "1.", start: 3)
+ Interpréter physiquement ces deux conditions, en raisonnant sur les ondes réfléchies par les interfaces $z = 0$ et $z = e$. Quelle analogie peut-on faire en optique ?
+ Un matériau d'impédance $Z_i$ est-il facile à trouver ? Pourquoi, en pratique, applique-t-on un gel sur la peau du patient avant une échographie ? Quelle limite présente une couche anti-reflet pour une impulsion ultrasonore brève ?
