#set page(paper: "a4", margin: (x: 1.8cm, y: 1.5cm))
#set text(size: 10pt, font: "New Computer Modern", lang: "fr")
#set page(footer: align(center)[#text(size: 8pt)[Colleur : SPAETH‐‐LEMARCHAND Alexis]])
#set enum(indent: 0.5em, body-indent: 0.5em)
#set list(indent: 0.5em, body-indent: 0.5em)

#let entete(lettre) = {
  align(center)[
    #text(size: 12pt, weight: "bold")[Colles physique PSI semaine 11 : 07/12/2026]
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

#let ind(corps) = text(style: "italic")[Indication : #corps]
#let kjmol = $"kJ" dot "mol"^(-1)$
#let jkmol = $"J" dot "K"^(-1) dot "mol"^(-1)$

// ==================== SUJET A ====================
#entete("A")

#qdc[
  Donner une identité thermodynamique pour un système fermé de composition constante. En déduire les deux autres identités thermodynamiques. Modifier ces identités pour un système de composition variable.
]

#titre_exo("Synthèse de la propanone")

Le méthane CH#sub[4] réagit avec le cétène CH#sub[2]CO pour donner la propanone selon la réaction en phase gazeuse
$ "CH"_4 "(g)" + "CH"_2"CO(g)" = "CH"_3"COCH"_3 "(g)" $
On se place à une température $T_1$ telle que $K^degree = 20$.

+ Initialement seuls les réactifs CH#sub[4] et CH#sub[2]CO sont présents, en quantité stœchiométrique ($n$ moles chacun) ; calculer la fraction $alpha$ des réactifs qui n'a pas réagi si la pression est maintenue à $1$ bar.
+ Sous quelle pression faut-il travailler pour obtenir une valeur $alpha = 2 %$ avec les mêmes conditions initiales que précédemment ?
+ Déduire des données la valeur de la constante $K^degree (298 "K")$ et de l'entropie molaire standard de la propanone à $298$ K. En admettant que l'enthalpie standard de réaction est indépendante de la température, déterminer la température $T_1$.

#align(center)[
  #table(columns: 4, align: center + horizon, stroke: 0.5pt, inset: 5pt,
    [], [CH#sub[4] (g)], [CH#sub[2]CO (g)], [CH#sub[3]COCH#sub[3] (g)],
    [$Delta_f H^degree$ (#kjmol)], [$-"74,83"$], [$-"61,03"$], [$-"216,5"$],
    [$Delta_f G^degree$ (#kjmol)], [$-"50,81"$], [$-"61,86"$], [$-"152,7"$],
    [$S^degree_m$ (#jkmol)], [$"186,2"$], [$"247,3"$], [?],
  )
]

_Donnée :_ $R = "8,31" "J" dot "K"^(-1) dot "mol"^(-1)$.

#pagebreak()

// ==================== SUJET B ====================
#entete("B")

#qdc[
  On considère les réactions $2 "Fe"_"(s)" + "O"_"2(g)" = 2 "FeO"_"(s)"$ et $3/2 "Fe"_"(s)" + "O"_"2(g)" = 1/2 "Fe"_3"O"_"4(s)"$ de constantes thermodynamique $K_1$ et $K_2$. Exprimer en fonction de $K_1$ et $K_2$ la constante thermodynamique de la réaction $6 "FeO"_"(s)" + "O"_"2(g)" = 2 "Fe"_3"O"_"4(s)"$.
]

#titre_exo("Dissolution d'un gaz dans l'eau")

+ Un gaz en contact avec de l'eau se dissout partiellement dans celle-ci. En écrivant la condition d'équilibre entre le gaz (assimilé au gaz parfait) à la pression partielle $P$ et sa forme dissoute, considérée comme un soluté dans l'eau à la concentration $c$, établir la relation entre $c$, $P$ et les potentiels chimiques standard du gaz et du gaz dissous.
+ Comment la concentration de gaz dissous évolue-t-elle lorsque la pression extérieure $P$ est modifiée à température $T$ constante ?
+ La solubilité à $P^degree = 1$ bar du diazote dans le sang est d'environ $15$ mg$dot$L$""^(-1)$ à la température du corps $37 degree$C. La calculer à la pression $P = 4$ bar, présente par exemple lors d'une plongée à $30$ m de profondeur.
+ Lors d'une remontée à la surface après une plongée à $30$ m de profondeur, la pression passe de $4$ bar à $1$ bar. Calculer le volume de diazote gazeux libéré par litre de sang. Quel est le risque couru par le plongeur si la remontée est brutale ?
+ De manière générale, la concentration de gaz dissous à pression fixée diminue avec la température. Que peut-on en déduire sur le signe de l'enthalpie standard de solubilisation du gaz $Delta_"sol" H^degree (T)$ ?
+ Estimer $Delta_"sol" H^degree$ pour le diazote dans la plage $10 degree$C -- $20 degree$C, sachant que sa solubilité dans l'eau sous pression atmosphérique décroît de $25$ mg$dot$L$""^(-1)$ à $10 degree$C à $20$ mg$dot$L$""^(-1)$ à $20 degree$C.

_Données :_ $M("N"_2) = 28$ g$dot$mol$""^(-1)$ ; $R = "8,31" "J" dot "K"^(-1) dot "mol"^(-1)$.

#pagebreak()

// ==================== SUJET C ====================
#entete("C")

#qdc[
  À l'aide de la définition de l'enthalpie libre, démontrer la relation
  $ Delta_r G(T, P, xi) = R T ln frac(Q_r (T, P, xi), K^0(T)) $
]

#titre_exo("Déshydratation de la magnésie")

En l'absence d'eau liquide, l'hydroxyde de magnésium Mg(OH)#sub[2] se déshydrate en oxyde de magnésium solide MgO et en vapeur d'eau sèche H#sub[2]O(g) :
$ "Mg(OH)"_"2(s)" = "MgO"_"(s)" + "H"_2"O"_"(g)" quad (1) $
Dans un récipient initialement vide, de volume $V = 10$ dm$""^3$ constant, on introduit une masse $m = 50$ g d'oxyde de magnésium et le système est porté à $theta = 150 degree$C, température maintenue constante. Une quantité $n$ de vapeur d'eau est ensuite introduite progressivement ($n$ variant de $0$ à $4$ mol). La vapeur d'eau est assimilée à un gaz parfait ; le volume des solides et du liquide est négligeable.

+ Exprimer la constante d'équilibre $K^degree$ de la réaction (1). Que vaut la pression $p$ de vapeur d'eau lorsque les trois espèces coexistent à l'équilibre ? \
  #ind[activité d'un solide pur, activité d'un gaz parfait.]
+ Lorsque les trois espèces coexistent à l'équilibre, combien de paramètres intensifs peut-on fixer librement ? Comparer avec un corps pur en équilibre sous deux phases. \
  #ind[lister les paramètres intensifs, puis les relations imposées par l'équilibre.]
+ Calculer la quantité de matière $n_"MgO"$ introduite.
+ _Premier domaine._ Pour de faibles valeurs de $n$, pourquoi Mg(OH)#sub[2] ne peut-il pas apparaître ? Exprimer $p$ en fonction de $n$, puis la valeur $n_1$ de $n$ pour laquelle $p$ atteint $p_e$. \
  #ind[comparer le quotient de réaction $Q_r$ de (1) à $K^degree$ et en déduire le sens d'évolution.]
+ _Deuxième domaine._ Pour $n > n_1$, montrer que la vapeur ajoutée réagit avec MgO (sens inverse de (1)) et que $p$ reste égale à $p_e$. Jusqu'à quelle valeur $n_2$ ce régime persiste-t-il ? \
  #ind[dresser un tableau d'avancement de la réaction $"MgO"_"(s)" + "H"_2"O"_"(g)" = "Mg(OH)"_"2(s)"$.]
+ _Troisième domaine._ Que se passe-t-il pour $n > n_2$ ? Exprimer $p$ en fonction de $n$ et la valeur $n_3$ pour laquelle $p$ atteint $p_s$.
+ _Quatrième domaine._ Pour $n > n_3$, justifier que $p = p_s$. Mg(OH)#sub[2] reste-t-il stable ?
+ Tracer le graphe $p = f(n)$ pour $n$ compris entre $0$ et $4$ mol.
+ Déterminer le nombre de paramètres intensifs indépendants pour chacun des domaines mis en évidence.

_Données :_ à $theta = 150 degree$C, la pression d'équilibre de la déshydratation de l'hydroxyde de magnésium est $p_e = "1,01"$ bar, et la pression de vapeur saturante de l'eau (pression d'équilibre eau liquide / eau gazeuse) est $p_s = "5,06"$ bar. $M("Mg") = "24,3"$ g$dot$mol$""^(-1)$ ; $M("O") = "16,0"$ g$dot$mol$""^(-1)$ ; $R = "8,31" "J" dot "K"^(-1) dot "mol"^(-1)$.

#pagebreak()

// ==================== SUJET D ====================
#[
#set text(size: 8.5pt)
#set par(spacing: 0.5em, leading: 0.47em)
#set enum(spacing: 0.42em)
#entete("D")

#qdc[
  Soient les équations-bilan :
  $ 2 "Zn"_"(s)" + "O"_"2(g)" = 2 "ZnO"_"(s)" quad Delta_r H_1^0 quad quad quad "ZnO"_"(s)" = "ZnO"_((ell)) quad Delta_r H_2^0 $
  Donner la réaction de formation $"ZnO"_((ell))$ puis déterminer l'enthalpie de formation de $"ZnO"_((ell))$ à partir de $Delta_r H_1^0$ et $Delta_r H_2^0$.
]

#titre_exo("Déflagration, détonation et bruit d'une explosion hydrogène-air")

Le mélange stœchiométrique $2 "H"_2 + "O"_2 + "3,76" "N"_2$ (l'air est modélisé par $"O"_2 + "3,76" "N"_2$), initialement à $T_u = 298$ K et $P_u = "1,01" dot 10^5$ Pa, peut brûler de deux façons : en une _déflagration_ (flamme lente, vitesse $D tilde.op 1$ m$dot$s$""^(-1)$) ou en une _détonation_ (front supersonique, $D tilde.op 1$ km$dot$s$""^(-1)$). On cherche à comprendre cette différence (parties I et II), puis à estimer le son émis par l'explosion d'un ballon de gaz (partie III).

_Données :_ $R = "8,31" "J" dot "K"^(-1) dot "mol"^(-1)$ ; $P^degree = 1$ bar ; $M("H"_2) = "2,0"$, $M("O"_2) = "32,0"$, $M("N"_2) = "28,0"$ g$dot$mol$""^(-1)$ ; $Delta_f H^degree ("H"_2"O"_"(g)") = -"241,8"$ #kjmol ; $S^degree_m$ (#jkmol) : $"H"_2$ : $"130,7"$ ; $"O"_2$ : $"205,2"$ ; $"H"_2"O"_"(g)"$ : $"188,8"$ ; capacités thermiques molaires $c_(p,m)$ (supposées constantes) : $"H"_2"O"_"(g)"$ : $"33,6"$ ; $"N"_2$ : $"29,1"$ #jkmol. On se place dans l'approximation d'Ellingham.

*Partie I : chimie de la combustion*

1. Écrire la réaction (1) de combustion de 2 mol de H#sub[2] dans ce mélange (produits : H#sub[2]O(g) et N#sub[2] inerte). Calculer $Delta_r H^degree_1$ puis l'énergie $q$ libérée par kilogramme de mélange frais.
2. La combustion est totale, dans un réacteur isobare adiabatique, à partir de $T_u$. Établir et calculer la température de flamme $T_f$. Ce résultat est-il crédible ? #ind[chemin fictif du cours : réaction totale à $T_u$, puis échauffement isobare des produits et de l'inerte.]
3. À ces températures, H#sub[2]O se dissocie : $"H"_2"O"_"(g)" = "H"_"2(g)" + 1/2 "O"_"2(g)"$ (2). (a) Calculer $K^degree_2 (T_f)$. (b) Exprimer $Q_r$ de (2) en fonction des quantités de matière, de $n_"tot"$ et de $P$ ; comment évolue la dissociation si $P$ augmente, à $T$ et composition fixées ? si $T$ augmente ? (c) Quel est l'effet de la dissociation sur $T_f$ ? _Dans la suite, on ne réutilise de cette partie que $q$._

#grid(columns: (1fr, 4.8cm), column-gutter: 8pt,
[
*Partie II : front de réaction plan, relations de saut*

Le front est plan, mince et stationnaire dans son référentiel ; de chaque côté, la pression $P$, la masse volumique $mu$ et la vitesse sont uniformes. Les gaz frais (indice $u$) arrivent à la vitesse $D$ ; les gaz brûlés (indice $b$) repartent à la vitesse $v_b$. Tout le gaz est un gaz parfait de rapport $gamma = "1,25"$ (valeur effective) et de masse molaire constante, d'enthalpie massique $h = gamma P \/ ((gamma - 1) mu)$ et de célérité $c = sqrt(gamma P \/ mu)$. La réaction libère l'énergie massique $q$ de la question 1. On admet le bilan d'énergie $h_u + D^2 \/ 2 + q = h_b + v_b^2 \/ 2$. On pose $r = mu_u \/ mu_b$ et on note $c_u$ la célérité dans les gaz frais.
],
box(width: 100%, height: 3.1cm, {
  place(dy: 0.5cm, rect(width: 100%, height: 1.4cm, stroke: 0.5pt))
  place(dx: 50%, dy: 0.4cm, line(start: (0pt, 0pt), end: (0pt, 1.6cm), stroke: (thickness: 0.9pt, dash: "dashed")))
  place(dx: 3pt, dy: 0.6cm, text(size: 7.5pt)[gaz frais $(u)$])
  place(dx: 3pt, dy: 1.0cm, text(size: 7.5pt)[$mu_u$, $P_u$])
  place(dx: 3pt, dy: 1.4cm, text(size: 7.5pt)[$D -->$])
  place(dx: 54%, dy: 0.6cm, text(size: 7.5pt)[gaz brûlés $(b)$])
  place(dx: 54%, dy: 1.0cm, text(size: 7.5pt)[$mu_b$, $P_b$])
  place(dx: 54%, dy: 1.4cm, text(size: 7.5pt)[$v_b -->$])
  place(dx: 25%, dy: 2.05cm, text(size: 7.5pt)[front de réaction])
  place(dx: 3pt, dy: 2.45cm, text(size: 7.5pt, style: "italic")[référentiel du front])
}))

4. Écrire la conservation du débit massique et de la quantité de mouvement à travers le front. En déduire $v_b = r D$ et $P_b = P_u + mu_u D^2 (1 - r)$. Calculer $mu_u$ et $c_u$. #ind[système fermé formé du gaz compris entre deux sections $S$ encadrant le front, entre $t$ et $t + d t$.]
5. En reportant dans le bilan d'énergie, on obtient l'équation ($star$) ci-dessous (calcul admis : on exprime $h_u$ et $h_b$ avec $P_u \/ mu_u = c_u^2 \/ gamma$ et $mu_b = mu_u \/ r$, on remplace $P_b$ et $v_b$ par leurs expressions de la question 4, on multiplie par $2(gamma - 1)$ et on ordonne selon les puissances de $r$) :
  $ (gamma + 1) D^2 r^2 - 2 (c_u^2 + gamma D^2) r + [2 c_u^2 + (gamma - 1) D^2 + 2 (gamma - 1) q] = 0 quad (star) $
  Vérifier que pour $q = 0$ (front sans réaction, simple choc) $r = 1$ est solution. Exprimer l'autre solution en fonction de $M = D \/ c_u$.
6. _Déflagration._ Pour $D << c_u$, simplifier ($star$) et montrer que $r approx 1 + (gamma - 1) q \/ c_u^2$. Montrer que cela s'écrit $r = T_b \/ T_u$ avec $T_b = T_u + q \/ c_p$, où $c_p = gamma R \/ ((gamma - 1) M_u)$ est la capacité thermique massique : que reconnaît-on ? Pour $D = S_L = "2,1"$ m$dot$s$""^(-1)$ (vitesse d'une flamme H#sub[2]-air), calculer $r$, $v_b$ et $P_b - P_u$. Conclure sur l'hypothèse « isobare » de la question 2 et sur l'approximation acoustique.
7. _Détonation._ Montrer que le discriminant réduit de ($star$) vaut $Delta' = (D^2 - c_u^2)^2 - 2 (gamma^2 - 1) q D^2$. En déduire que, pour $D > c_u$, une solution n'existe que si $D >= D_"CJ"$ (vitesse de Chapman-Jouguet) ; exprimer et calculer $D_"CJ"$. #ind[poser $Q = sqrt(2 (gamma^2 - 1) q)$.]
8. Pour $D = D_"CJ"$, ($star$) a une racine double : l'exprimer. Montrer que $v_b = c_b$, avec $c_b^2 = gamma P_b \/ mu_b$. Calculer $mu_b \/ mu_u$, $P_b$ et $v_b$. #ind[exprimer $P_b \/ mu_u$ avec la question 4.]
9. _Rappel._ Une petite perturbation de pression avance à la célérité $c$ par rapport au gaz où elle se trouve. Dans le référentiel du front, les gaz brûlés s'en éloignent à la vitesse $v_b$ : un signal envoyé vers le front dans ces gaz avance donc à $c_b - v_b$. (Dans le référentiel du laboratoire, les gaz brûlés ont la vitesse $w = D - v_b$ et ce signal avance à $w + c_b$ : on l'appelle _caractéristique_ C#super[+].) Calculer $c_b - v_b$ et $w + c_b$ pour $D = D_"CJ"$. Si $c_b > v_b$, un signal venu de l'arrière peut-il rattraper le front ? Pourquoi une détonation qui se propage seule, sans piston derrière elle, s'établit-elle à $D = D_"CJ"$ ?

*Partie III (si le temps le permet) : le bruit de l'explosion.* Un ballon sphérique de rayon $R_0 = 10$ cm, rempli du mélange, est allumé en son centre. On modélise l'explosion par une sphère de gaz au repos à $t = 0$, à la surpression uniforme $Delta P_0 = 7$ bar (valeur obtenue pour une combustion à volume constant), dans l'air ambiant ($P_0 = P_u$, $c_0 = 340$ m$dot$s$""^(-1)$). On note $P_1 (r, t)$ la surpression, solution de l'équation de d'Alembert du cours ; pour un champ à symétrie sphérique, $Delta P_1 = (1 \/ r) thin partial^2 (r P_1) \/ partial r^2$.

10. Comparer le temps de combustion $R_0 \/ D_"CJ"$ au temps acoustique $R_0 \/ c_0$ : en quoi justifie-t-on une explosion « instantanée » ? Et pour une déflagration ?
11. Montrer que $psi = r P_1$ vérifie l'équation de d'Alembert à une dimension. Donner sa solution générale $psi = F (r - c_0 t) + G (r + c_0 t)$ (comme pour la corde vibrante) ; que représentent $F$ et $G$ ?
12. Traduire les conditions : $P_1$ fini en $r = 0$ ; $P_1 (r, 0) = Delta P_0$ pour $r < R_0$ et $0$ pour $r > R_0$ ; vitesse nulle à $t = 0$, d'où $partial P_1 \/ partial t (r, 0) = 0$ d'après $chi_S thin partial P_1 \/ partial t + "div" arrow(v)_1 = 0$. En déduire $G$ en fonction de $F$, puis que $F$ est impaire (on prolongera $psi (r, 0)$ de façon impaire). Montrer que, pour $r > R_0$, $P_1 (r, t) = Delta P_0 (r - c_0 t) \/ (2 r)$ si $|r - c_0 t| < R_0$, et $0$ sinon.
13. Tracer $P_1 (t)$ en un point $r$ fixé. Donner l'amplitude et la durée du signal ; calculer l'amplitude à $r = 30$ m. Comparer avec l'onde sphérique harmonique du cours, $P_1 = (A \/ r) cos(omega t - k r)$, et discuter la validité de l'approximation acoustique.
]
