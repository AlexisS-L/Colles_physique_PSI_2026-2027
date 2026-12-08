#set page(paper: "a4", margin: (x: 1.8cm, y: 1.5cm), footer: align(center)[#text(size: 8pt)[Colleur : SPAETH‐‐LEMARCHAND Alexis]])
#set text(size: 10pt, font: "New Computer Modern", lang: "fr")
#set enum(indent: 0.5em, body-indent: 0.5em, numbering: "1.a)i)")
#set list(indent: 0.5em, body-indent: 0.5em)
#set heading(numbering: none)

#let entete(lettre) = {
  align(center)[
    #text(size: 12pt, weight: "bold")[Colles physique PSI semaine 11 : 07/12/2026]
    #linebreak()
    #text(size: 11pt, weight: "bold")[Sujet #lettre --- Corrigé (usage colleur)]
  ]
  v(6pt)
  line(length: 100%, stroke: 0.5pt)
  v(6pt)
}

#let qdc(corps) = {
  block(width: 100%, inset: 8pt, stroke: 0.5pt, radius: 2pt)[
    #text(weight: "bold", size: 10pt)[Question de cours --- corrigé]
    #v(4pt)
    #corps
  ]
  v(8pt)
}

#let remarque(corps) = {
  block(width: 100%, inset: 7pt, stroke: 0.5pt, radius: 2pt, breakable: false)[
    #text(weight: "bold", size: 9.5pt)[Point de vigilance / note colleur]
    #v(2pt)
    #text(size: 9.5pt)[#corps]
  ]
  v(6pt)
}

#let etape(titre) = {
  v(4pt)
  text(weight: "bold")[#titre]
  v(2pt)
}

#let rappel(corps) = {
  text(style: "italic", size: 9.5pt)[*Rappel de l'énoncé.* #corps]
  v(6pt)
}

#let resultat(corps) = {
  align(center)[#box(stroke: 0.5pt, inset: 6pt)[#corps]]
}

// Fil du raisonnement à dérouler à l'oral avec l'élève (contour seul)
#let fil(titre, corps) = {
  block(width: 100%, inset: 7pt, stroke: (paint: black, thickness: 0.5pt, dash: "dashed"), radius: 2pt, breakable: true)[
    #text(weight: "bold", size: 9.5pt)[#titre]
    #v(2pt)
    #text(size: 9.5pt)[#corps]
  ]
  v(6pt)
}

#let kjmol = $"kJ" dot "mol"^(-1)$
#let jkmol = $"J" dot "K"^(-1) dot "mol"^(-1)$

// ============================================================
// SUJET A --- CORRIGÉ
// ============================================================
#entete("A")

#qdc[
  #rappel[Donner une identité thermodynamique pour un système fermé de composition constante. En déduire les deux autres. Les modifier pour un système de composition variable.]

  #etape[Identité de départ (énergie interne).] Système fermé, composition constante, transformation élémentaire réversible : premier principe $d U = delta W + delta Q$ avec $delta W = -P d V$ et, par le second principe, $delta Q = T d S$. $U$ étant une fonction d'état, la relation vaut pour toute transformation entre deux états voisins :
  #resultat[$ d U = T d S - P d V $]

  #etape[Enthalpie.] Définition $H = U + P V$, donc $d H = d U + P d V + V d P$ :
  #resultat[$ d H = T d S + V d P $]

  #etape[Enthalpie libre.] Définition $G = H - T S$, donc $d G = d H - T d S - S d T$ :
  #resultat[$ d G = - S d T + V d P $]

  #etape[Composition variable.] $G$ dépend aussi des $n_i$ ; on définit le potentiel chimique $mu_i = (partial G \/ partial n_i)_(T, P, n_(j != i))$. Alors
  #resultat[$ d G = - S d T + V d P + sum_i mu_i d n_i $]
  et, en remontant les définitions ($H = G + T S$, $U = H - P V$) :
  #resultat[$ d H = T d S + V d P + sum_i mu_i d n_i, quad d U = T d S - P d V + sum_i mu_i d n_i $]
  Variables naturelles : $(S, V, n_i)$ pour $U$, $(S, P, n_i)$ pour $H$, $(T, P, n_i)$ pour $G$.
]

#remarque[
  - Distinguer intensives ($T$, $P$, $mu_i$) et extensives ($S$, $V$, $n_i$, $U$, $H$, $G$) : chaque terme est un produit intensif $times$ différentielle d'extensive.
  - Le même $mu_i$ apparaît dans les trois identités, mais avec des variables maintenues constantes différentes : $mu_i = (partial U \/ partial n_i)_(S, V, n_j)$ $= (partial H \/ partial n_i)_(S, P, n_j)$ $= (partial G \/ partial n_i)_(T, P, n_j)$.
  - L'identité est valable même pour une transformation irréversible (fonction d'état), mais alors $T d S != delta Q$.
]

= Synthèse de la propanone --- corrigé

*Réaction (en phase gazeuse) :* $"CH"_4 + "CH"_2"CO" = "CH"_3"COCH"_3$, $sum nu_"gaz" = -1$.

== Question 1

#rappel[$n$ moles de chaque réactif, $K^degree = 20$ à $T_1$ : fraction $alpha$ non réagie sous $P = 1$ bar.]

#etape[Tableau d'avancement (en mol).]
#align(center)[
  #table(columns: 5, align: center, stroke: 0.5pt, inset: 4pt,
    [], [CH#sub[4]], [CH#sub[2]CO], [CH#sub[3]COCH#sub[3]], [$n_"tot"$],
    [initial], [$n$], [$n$], [$0$], [$2 n$],
    [équilibre], [$n - xi$], [$n - xi$], [$xi$], [$2 n - xi$],
  )
]
Avec $alpha = (n - xi) \/ n$ : $xi = n (1 - alpha)$, $n - xi = n alpha$, $n_"tot" = n (1 + alpha)$.

#etape[Loi d'action des masses (gaz parfaits, $a_i = P_i \/ P^degree = x_i P \/ P^degree$).]
$ K^degree = frac(x_"prop", x_"CH4" x_"cét") thin frac(P^degree, P) = frac((1 - alpha) \/ (1 + alpha), alpha^2 \/ (1 + alpha)^2) thin frac(P^degree, P) = frac(1 - alpha^2, alpha^2) thin frac(P^degree, P) $
#resultat[$ frac(1 - alpha^2, alpha^2) = K^degree thin P / P^degree $]

#etape[A.N. ($P = P^degree$).] $1 \/ alpha^2 = K^degree + 1 = 21$ :
#resultat[$ alpha = 1 \/ sqrt(21) approx "0,22" $]

== Question 2

#rappel[Pression pour obtenir $alpha = 2 %$.]

D'après la relation encadrée :
$ P = P^degree thin frac(1 - alpha^2, K^degree alpha^2) = 1 times frac(1 - 4 dot 10^(-4), 20 times 4 dot 10^(-4)) $
#resultat[$ P approx 125 "bar" $]

#remarque[
  Le Chatelier : $sum nu_"gaz" < 0$, donc une hausse de $P$ fait diminuer $Q_r$ ($Q_r prop P^(-1)$ à composition fixée) : $Q_r < K^degree$, évolution dans le sens direct. C'est cohérent avec $alpha$ qui diminue quand $P$ augmente. Attention à ne pas oublier $P^degree \/ P$ ni $n_"tot"$ dans les fractions molaires.
]

== Question 3

#rappel[$K^degree (298 "K")$, $S^degree_m$ de la propanone, puis $T_1$ (approximation d'Ellingham).]

#etape[Loi de Hess pour $Delta_r G^degree$ et $Delta_r H^degree$.]
$ Delta_r G^degree (298) = Delta_f G^degree_"prop" - Delta_f G^degree_"CH4" - Delta_f G^degree_"cét" = -"152,7" + "50,81" + "61,86" = -"40,03" "kJ" dot "mol"^(-1) $
$ Delta_r H^degree = -"216,5" + "74,83" + "61,03" = -"80,64" "kJ" dot "mol"^(-1) $

#etape[Constante à 298 K.] $Delta_r G^degree = - R T ln K^degree$ :
$ K^degree (298) = exp(frac(40 030, "8,31" times 298)) = exp("16,2") $
#resultat[$ K^degree (298 "K") approx "1,0" dot 10^7 $]

#etape[Entropie standard de réaction, puis de la propanone.] $Delta_r G^degree = Delta_r H^degree - T Delta_r S^degree$, donc
$ Delta_r S^degree = frac(Delta_r H^degree - Delta_r G^degree, T) = frac(-80 640 + 40 030, 298) = -"136,3" "J" dot "K"^(-1) dot "mol"^(-1) $
Loi de Hess : $Delta_r S^degree = S^degree_"prop" - S^degree_"CH4" - S^degree_"cét"$, donc $S^degree_"prop" = -"136,3" + "186,2" + "247,3"$ :
#resultat[$ S^degree_m ("propanone") approx 297 "J" dot "K"^(-1) dot "mol"^(-1) $]

#etape[Température $T_1$.] À $T_1$ : $Delta_r G^degree (T_1) = - R T_1 ln K^degree$ avec $K^degree = 20$, et (Ellingham) $Delta_r G^degree (T_1) = Delta_r H^degree - T_1 Delta_r S^degree$. D'où
$ Delta_r H^degree - T_1 Delta_r S^degree = - R T_1 ln 20 quad => quad T_1 = frac(Delta_r H^degree, Delta_r S^degree - R ln 20) = frac(-80 640, -"136,3" - "24,9") $
#resultat[$ T_1 approx 500 "K" $]

#remarque[
  - Signe de $Delta_r S^degree < 0$ prévisible : $sum nu_"gaz" = -1$ (on « perd » une mole de gaz).
  - Réaction exothermique : $K^degree$ diminue quand $T$ augmente (Van't Hoff), d'où $K^degree$ passe de $10^7$ à 298 K à $20$ à 500 K. Vérification possible par Van't Hoff intégrée.
  - Unités : $Delta_r H^degree$ en J$dot$mol$""^(-1)$ dans les formules avec $R$.
]

#pagebreak()

// ============================================================
// SUJET B --- CORRIGÉ
// ============================================================
#entete("B")

#qdc[
  #rappel[$2 "Fe" + "O"_2 = 2 "FeO"$ ($K_1$) ; $3/2 "Fe" + "O"_2 = 1/2 "Fe"_3"O"_4$ ($K_2$). Exprimer la constante de $6 "FeO" + "O"_2 = 2 "Fe"_3"O"_4$.]

  #etape[Combinaison linéaire.] On cherche $(3) = a (1) + b (2)$. Il faut éliminer Fe et obtenir $2 "Fe"_3"O"_4$ :
  - $4 times (2)$ : $6 "Fe" + 4 "O"_2 = 2 "Fe"_3"O"_4$ ;
  - $3 times (1)$ : $6 "Fe" + 3 "O"_2 = 6 "FeO"$.
  En retranchant : $6 "FeO" + "O"_2 = 2 "Fe"_3"O"_4$, soit $(3) = 4 (2) - 3 (1)$.

  #etape[Additivité des enthalpies libres standard.] $Delta_r G^degree$ est une combinaison linéaire des $mu_i^degree$ pondérés par les $nu_i$, donc $Delta_r G^degree_3 = 4 Delta_r G^degree_2 - 3 Delta_r G^degree_1$. Avec $Delta_r G^degree = - R T ln K$ :
  $ - R T ln K_3 = -4 R T ln K_2 + 3 R T ln K_1 $
  #resultat[$ K_3 = frac(K_2^4, K_1^3) $]
]

#remarque[
  Piège : additionner les constantes au lieu des logarithmes. Une combinaison linéaire de réactions donne un produit de puissances des constantes. Les solides purs ont une activité égale à 1 : $K_1 = P^degree \/ P_("O"_2, "éq")$, etc., ce qui permet de vérifier le résultat directement.
]

= Dissolution d'un gaz dans l'eau --- corrigé

== Question 1

#rappel[Équilibre gaz (pression partielle $P$) / gaz dissous (concentration $c$) : relation entre $c$, $P$ et les potentiels chimiques standard.]

#etape[Potentiels chimiques.]
- Gaz parfait : $mu_g = mu_g^degree (T) + R T ln (P \/ P^degree)$.
- Soluté : $mu_"aq" = mu_"aq"^degree (T) + R T ln (c \/ c^degree)$, avec $c^degree = 1$ mol$dot$L$""^(-1)$.

#etape[Condition d'équilibre entre phases.] Égalité des potentiels chimiques : $mu_g = mu_"aq"$, d'où
#resultat[$ c / c^degree = P / P^degree thin exp(- frac(mu_"aq"^degree - mu_g^degree, R T)) $]
C'est la loi d'action des masses pour $"N"_"2(g)" = "N"_"2(aq)"$, de constante $K^degree (T) = exp(- Delta_"sol" G^degree \/ (R T))$ avec $Delta_"sol" G^degree = mu_"aq"^degree - mu_g^degree$.

== Question 2

#rappel[Effet de $P$ à $T$ fixée.]

À $T$ fixée, le facteur exponentiel est constant : $c = k_H (T) thin P$ (loi de Henry). La concentration dissoute est proportionnelle à la pression partielle du gaz.

== Question 3

#rappel[Solubilité à $P = 4$ bar, sachant $15$ mg$dot$L$""^(-1)$ à $1$ bar et 37 °C.]

Proportionnalité à $T$ fixée : $s(4 "bar") = 4 times 15$ :
#resultat[$ s(4 "bar") = 60 "mg" dot "L"^(-1) $]

#remarque[
  En toute rigueur, c'est la pression partielle de N#sub[2] qui compte (environ 80 % de la pression totale dans l'air respiré). Le rapport 4 est inchangé si la composition du gaz respiré est fixée.
]

== Question 4

#rappel[Volume de N#sub[2] libéré par litre de sang lors d'une remontée de 4 bar à 1 bar ; risque.]

#etape[Masse puis quantité libérée.] $Delta s = 60 - 15 = 45$ mg$dot$L$""^(-1)$, soit $n = (45 dot 10^(-3)) \/ 28 = "1,6" dot 10^(-3)$ mol par litre de sang.

#etape[Volume gazeux (gaz parfait, 37 °C, 1 bar).]
$ V = frac(n R T, P) = frac("1,6" dot 10^(-3) times "8,31" times 310, 10^5) $
#resultat[$ V approx 41 "mL par litre de sang" $]

*Risque :* si la remontée est brutale, le gaz n'a pas le temps d'être évacué par les poumons ; il forme des bulles dans le sang et les tissus (accident de décompression, embolie gazeuse). D'où les paliers de décompression.

== Question 5

#rappel[À $P$ fixée, la solubilité diminue avec $T$ : signe de $Delta_"sol" H^degree$ ?]

À $P$ fixée, $c prop K^degree (T)$ (question 1). Si $c$ diminue quand $T$ augmente, $K^degree$ diminue. Relation de Van't Hoff :
$ frac(d ln K^degree, d T) = frac(Delta_"sol" H^degree, R T^2) < 0 $
#resultat[$ Delta_"sol" H^degree < 0 : "dissolution exothermique" $]

== Question 6

#rappel[Estimer $Delta_"sol" H^degree$ de N#sub[2] entre 10 °C (25 mg$dot$L$""^(-1)$) et 20 °C (20 mg$dot$L$""^(-1)$).]

#etape[Rapport des constantes.] À $P$ fixée, $K^degree_2 \/ K^degree_1 = c_2 \/ c_1 = 20 \/ 25 = "0,80"$.

#etape[Van't Hoff intégrée] ($Delta_"sol" H^degree$ constant sur l'intervalle) :
$ ln frac(K^degree_2, K^degree_1) = - frac(Delta_"sol" H^degree, R) (1 / T_2 - 1 / T_1) quad => quad Delta_"sol" H^degree = - frac(R ln("0,80"), 1 \/ T_2 - 1 \/ T_1) $
avec $T_1 = 283$ K, $T_2 = 293$ K : $1 \/ T_2 - 1 \/ T_1 = -"1,20" dot 10^(-4)$ K$""^(-1)$ et $ln("0,80") = -"0,223"$.
#resultat[$ Delta_"sol" H^degree approx -15 "kJ" dot "mol"^(-1) $]

#remarque[
  Le signe négatif est cohérent avec la question 5. Bien convertir les températures en kelvins ; une erreur de signe dans $1 \/ T_2 - 1 \/ T_1$ est classique.
]

#pagebreak()

// ============================================================
// SUJET C --- CORRIGÉ
// ============================================================
#entete("C")

#qdc[
  #rappel[À l'aide de la définition de l'enthalpie libre, démontrer $Delta_r G (T, P, xi) = R T ln (Q_r \/ K^0 (T))$.]

  #etape[Enthalpie libre de réaction.] Pour un système siège de la réaction $sum_i nu_i A_i = 0$ : $d G = - S d T + V d P + sum_i mu_i d n_i$ et $d n_i = nu_i d xi$, donc
  $ d G = - S d T + V d P + (sum_i nu_i mu_i) d xi, quad Delta_r G = (frac(partial G, partial xi))_(T, P) = sum_i nu_i mu_i $

  #etape[Potentiels chimiques.] $mu_i = mu_i^degree (T) + R T ln a_i$ (expression admise ; $a_i = P_i \/ P^degree$ pour un gaz parfait, $c_i \/ c^degree$ pour un soluté, $1$ pour un solide ou liquide pur et pour le solvant). Donc
  $ Delta_r G = sum_i nu_i mu_i^degree + R T sum_i nu_i ln a_i = Delta_r G^degree (T) + R T ln Q_r, quad Q_r = product_i a_i^(nu_i) $

  #etape[Équilibre.] À l'équilibre (à $T$, $P$ fixées, $G$ minimale en $xi$) : $Delta_r G = 0$ et $Q_r = K^0$, d'où $Delta_r G^degree (T) = - R T ln K^0 (T)$.

  #etape[Conclusion.]
  #resultat[$ Delta_r G = - R T ln K^0 + R T ln Q_r = R T ln frac(Q_r, K^0) $]
  Sens d'évolution ($d G = Delta_r G thin d xi <= 0$ à $T$, $P$ fixées) : $Q_r < K^0 => d xi > 0$ (sens direct) ; $Q_r > K^0 => d xi < 0$.
]

#remarque[
  Bien citer l'expression admise de $mu_i$ et les activités. $K^0$ ne dépend que de $T$ ; $Q_r$ dépend de la composition et de $P$.
]

= Déshydratation de la magnésie --- corrigé

*Notations.* $T = 423$ K, $V = 10^(-2)$ m$""^3$, $R T \/ V = "3,52" dot 10^5$ Pa$dot$mol$""^(-1) = "3,52"$ bar$dot$mol$""^(-1)$. Réaction (1) : $"Mg(OH)"_"2(s)" = "MgO"_"(s)" + "H"_2"O"_"(g)"$.

#fil[Fil conducteur à faire dérouler à l'élève][
  Les deux solides sont purs (activité 1), donc $Q_r = p \/ P^degree$ ne dépend que de la pression de vapeur. Équilibre possible seulement si les deux solides sont présents : sinon rupture d'équilibre et la vapeur se comporte comme un gaz parfait seul. Quatre domaines : vapeur + MgO ; plateau à $p_e$ ; vapeur + Mg(OH)#sub[2] ; plateau à $p_s$ (eau liquide).
]

== Question 1

#rappel[$K^degree$ de (1) ; pression de vapeur quand les trois espèces coexistent.]

Activités : $a_"Mg(OH)2" = a_"MgO" = 1$ (solides purs), $a_"H2O" = p \/ P^degree$ (gaz parfait). Donc $K^degree (T) = p_"éq" \/ P^degree$.
#resultat[$ "Trois espèces à l'équilibre" : p = K^degree (T) P^degree = p_e = "1,01" "bar" $]

== Question 2

#rappel[Paramètres intensifs libres quand les trois espèces coexistent ; comparaison avec un corps pur diphasé.]

- Paramètres intensifs : $T$ et $p$ (les solides sont purs : pas de fraction molaire à fixer).
- Relation imposée par l'équilibre : $K^degree (T) = p \/ P^degree$.
#resultat[$ 2 - 1 = 1 "paramètre intensif libre" $]
Si on fixe $T$, la pression est imposée ($p = p_e (T)$), exactement comme pour un corps pur liquide/vapeur : $p = p_"sat" (T)$, courbe d'équilibre dans le diagramme $(P, T)$.

== Question 3

#rappel[Quantité de MgO introduite.]

$M("MgO") = "24,3" + "16,0" = "40,3"$ g$dot$mol$""^(-1)$.
#resultat[$ n_"MgO" = 50 \/ "40,3" approx "1,24" "mol" $]

== Question 4

#rappel[Premier domaine : pourquoi pas de Mg(OH)#sub[2] ? $p(n)$ et $n_1$.]

#etape[Sens d'évolution.] Supposons qu'il se forme un peu de Mg(OH)#sub[2]. Tant que $p < p_e$ : $Q_r = p \/ P^degree < K^degree$, donc (1) évolue dans le sens direct : Mg(OH)#sub[2] se déshydrate aussitôt. Il ne peut donc pas exister : pas d'équilibre chimique (rupture d'équilibre), le système est MgO + vapeur.

#etape[Pression.] Toute la vapeur reste gazeuse : $p = n R T \/ V$ (droite passant par l'origine).

#etape[Fin du domaine.] $p = p_e$ pour
$ n_1 = frac(p_e V, R T) = frac("1,01" dot 10^5 times 10^(-2), "8,31" times 423) $
#resultat[$ n_1 approx "0,29" "mol" $]

== Question 5

#rappel[Deuxième domaine : la vapeur réagit avec MgO, $p = p_e$ ; valeur $n_2$.]

#etape[Sens d'évolution.] Pour $n > n_1$, sans réaction on aurait $p > p_e$, soit $Q_r > K^degree$ : (1) évolue dans le sens inverse, $"MgO" + "H"_2"O"_"(g)" -> "Mg(OH)"_2$.

#etape[Tableau d'avancement] de l'hydratation (avancement $xi'$, en mol) :
#align(center)[
  #table(columns: 4, align: center, stroke: 0.5pt, inset: 4pt,
    [], [MgO], [H#sub[2]O(g)], [Mg(OH)#sub[2]],
    [initial], [$n_"MgO"$], [$n$], [$0$],
    [équilibre], [$n_"MgO" - xi'$], [$n - xi'$], [$xi'$],
  )
]

#etape[Équilibre.] Les trois espèces coexistent, donc $p = p_e$ (question 1) : $n - xi' = n_1$, d'où $xi' = n - n_1$. La vapeur ajoutée au-delà de $n_1$ est entièrement consommée : *plateau* $p = p_e$.

#etape[Limite.] Cet équilibre existe tant que $xi' <= n_"MgO"$ (MgO non épuisé) :
#resultat[$ n_2 = n_1 + n_"MgO" approx "0,29" + "1,24" = "1,53" "mol" $]

== Question 6

#rappel[Troisième domaine : $p(n)$, valeur $n_3$ pour laquelle $p = p_s$.]

Pour $n > n_2$, MgO est épuisé ($xi' = n_"MgO"$) : nouvelle rupture d'équilibre (il manque MgO). $Q_r > K^degree$ voudrait encore le sens inverse, mais il n'y a plus de MgO : Mg(OH)#sub[2] est stable seul avec la vapeur. Vapeur restante : $n - n_"MgO"$.
#resultat[$ p = (n - n_"MgO") frac(R T, V) $]
Droite de même pente $R T \/ V$ que dans le domaine 1, décalée de $n_"MgO"$. Fin du domaine pour $p = p_s$ :
$ n_3 = n_"MgO" + frac(p_s V, R T) = "1,24" + frac("5,06" dot 10^5 times 10^(-2), "8,31" times 423) $
#resultat[$ n_3 approx "1,24" + "1,44" = "2,68" "mol" $]

== Question 7

#rappel[Quatrième domaine : justifier $p = p_s$ ; stabilité de Mg(OH)#sub[2].]

Pour $n > n_3$, l'eau se condense : eau liquide et vapeur coexistent. Équilibre d'un corps pur sous deux phases : $mu_"liq" (T, p) = mu_"vap" (T, p)$, d'où $p = p_s (T)$ : *plateau* à $p_s$, la vapeur ajoutée se liquéfie. Mg(OH)#sub[2] reste stable car $p = p_s > p_e$, donc $Q_r > K^degree$ : pas de déshydratation possible.

== Question 8

#rappel[Graphe $p = f(n)$ pour $n in [0, 4]$ mol.]

#align(center)[
#box(width: 11cm, height: 6cm, {
  let X(n) = 1.2cm + n * 2.3cm
  let Y(p) = 5.2cm - p * 0.8cm
  // axes
  place(line(start: (X(0), Y(0)), end: (X(4.25), Y(0)), stroke: 0.6pt))
  place(line(start: (X(0), Y(0)), end: (X(0), Y(6.2)), stroke: 0.6pt))
  place(dx: X(4.25) + 2pt, dy: Y(0) - 6pt, text(size: 8.5pt)[$n$ (mol)])
  place(dx: X(0) - 0.3cm, dy: Y(6.2) - 0.5cm, text(size: 8.5pt)[$p$ (bar)])
  // courbe
  let pts = ((0, 0), (0.287, 1.01), (1.528, 1.01), (2.68, 5.06), (4, 5.06))
  for i in range(pts.len() - 1) {
    let (a, b) = (pts.at(i), pts.at(i + 1))
    place(line(start: (X(a.at(0)), Y(a.at(1))), end: (X(b.at(0)), Y(b.at(1))), stroke: 1.2pt))
  }
  // repères
  for (nv, lab) in ((0.287, $n_1$), (1.528, $n_2$), (2.68, $n_3$), (4, $4$)) {
    place(line(start: (X(nv), Y(0)), end: (X(nv), Y(0) + 3pt), stroke: 0.5pt))
    place(dx: X(nv) - 6pt, dy: Y(0) + 5pt, text(size: 8.5pt)[#lab])
  }
  for (pv, lab, nend) in ((1.01, $p_e$, 0.287), (5.06, $p_s$, 2.68)) {
    place(line(start: (X(0), Y(pv)), end: (X(0) - 3pt, Y(pv)), stroke: 0.5pt))
    place(dx: X(0) - 0.75cm, dy: Y(pv) - 5pt, text(size: 8.5pt)[#lab])
    place(line(start: (X(0), Y(pv)), end: (X(nend), Y(pv)), stroke: (thickness: 0.4pt, dash: "dotted")))
  }
  place(dx: X(0.03), dy: Y(2.6), text(size: 8pt)[1])
  place(dx: X(0.8), dy: Y(1.01) - 14pt, text(size: 8pt)[2])
  place(dx: X(1.95), dy: Y(3.6), text(size: 8pt)[3])
  place(dx: X(3.3), dy: Y(5.06) - 14pt, text(size: 8pt)[4])
})]

Pentes des parties croissantes : $R T \/ V approx "3,5"$ bar$dot$mol$""^(-1)$ ; plateaux à $p_e = "1,01"$ bar (de $n_1 = "0,29"$ à $n_2 = "1,53"$ mol) et $p_s = "5,06"$ bar (au-delà de $n_3 = "2,68"$ mol).

== Question 9

#rappel[Nombre de paramètres intensifs indépendants dans chaque domaine.]

#align(center)[
  #table(columns: 4, align: (left, left, left, center), stroke: 0.5pt, inset: 4pt,
    [Domaine], [Phases], [Relation imposée], [Nombre],
    [1 : $0 < n < n_1$], [MgO, vapeur], [aucune (pas d'équilibre)], [2 ($T$, $p$)],
    [2 : $n_1 < n < n_2$], [MgO, Mg(OH)#sub[2], vapeur], [$K^degree (T) = p \/ P^degree$], [1],
    [3 : $n_2 < n < n_3$], [Mg(OH)#sub[2], vapeur], [aucune (pas d'équilibre)], [2 ($T$, $p$)],
    [4 : $n > n_3$], [Mg(OH)#sub[2], liquide, vapeur], [$mu_"liq" = mu_"vap"$, soit $p = p_s (T)$], [1],
  )
]
Les plateaux correspondent aux domaines où un seul paramètre est libre : à $T$ fixée, $p$ est imposée.

#remarque[
  - Activité des solides purs égale à 1 : $Q_r$ ne dépend pas des quantités de solides, d'où le plateau.
  - Rupture d'équilibre : possible uniquement parce qu'un réactif ou produit est une phase condensée pure qui peut disparaître.
  - À ma connaissance, $p_e = "1,01"$ bar à 150 °C n'est pas une valeur réaliste pour Mg(OH)#sub[2] (déshydratation plutôt à plus haute température). Cela ne change rien à la méthode ; je ne l'ai pas vérifié.
  - Les valeurs $n_1$, $n_2$, $n_3$ dépendent légèrement de $T = 423$ ou $"423,15"$ K (à $plus.minus "0,01"$ mol près).
]

#pagebreak()

// ============================================================
// SUJET D --- CORRIGÉ
// ============================================================
#entete("D")

#qdc[
  #rappel[$2 "Zn"_"(s)" + "O"_"2(g)" = 2 "ZnO"_"(s)"$ ($Delta_r H_1^0$) ; $"ZnO"_"(s)" = "ZnO"_((ell))$ ($Delta_r H_2^0$). Réaction de formation de $"ZnO"_((ell))$ et enthalpie de formation.]

  #etape[Réaction de formation.] Formation d'*une* mole de ZnO($ell$) à partir des éléments dans leur état standard de référence :
  #resultat[$ "Zn"_"(s)" + 1/2 "O"_"2(g)" = "ZnO"_((ell)) $]

  #etape[Combinaison.] $1/2 times (1)$ : $"Zn"_"(s)" + 1/2 "O"_"2(g)" = "ZnO"_"(s)"$, puis $+ (2)$ : $"ZnO"_"(s)" = "ZnO"_((ell))$. La somme donne la réaction de formation. $H$ étant une fonction d'état (loi de Hess) :
  #resultat[$ Delta_f H^degree ("ZnO"_((ell))) = 1/2 Delta_r H_1^0 + Delta_r H_2^0 $]
]

#remarque[
  - Coefficient 1 devant le composé formé (d'où le $1/2$), et éléments dans leur état standard de *référence* à la température considérée.
  - Note colleur (à ma connaissance, non vérifié ici) : ZnO ne fond qu'à très haute température (vers 2000 °C), où le zinc n'est plus solide (ébullition vers 900 °C) ; l'état de référence de Zn serait alors gazeux. La QdC est formelle, ne pas en faire un piège.
]

= Déflagration, détonation et bruit d'une explosion H#sub[2]-air --- corrigé

#fil[Repères pour le colleur][
  *Fil conducteur.* Chimie : énergie $q$ libérée $->$ front de réaction : une seule équation ($star$) $->$ deux régimes : $D << c_u$ (déflagration, quasi isobare, $r = T_b \/ T_u$ : on retrouve la température de flamme) et $D >= D_"CJ"$ (détonation) $->$ $D_"CJ"$ = racine double, gaz brûlé sonique par rapport au front ($v_b = c_b$) $->$ le front est une caractéristique C#super[+], coupé de l'arrière $->$ bonus : l'explosion comme source sonore sphérique.

  *Durées indicatives.* QdC 5 min ; partie I 8 min ; partie II 20 min ; partie III en bonus. Si l'élève est en retard, résumer Q5-Q6 et aller à Q7-Q9. Il n'est pas grave qu'il ne finisse pas.

  *Valeurs du sujet :* $q = "3,42"$ MJ$dot$kg$""^(-1)$ ; $T_f approx 3040$ K ; $K^degree_2 (T_f) approx "1,5" dot 10^(-2)$ ; $r_"défl" approx "6,8"$ ; $D_"CJ" approx 2035$ m$dot$s$""^(-1)$ ; $mu_b \/ mu_u = "1,75"$ ; $P_b = "16,2"$ bar ; $v_b = c_b = 1163$ m$dot$s$""^(-1)$ ; amplitude à 30 m $approx "1,2"$ kPa.
]

== Partie I --- Question 1

#rappel[Réaction (1), $Delta_r H^degree_1$, énergie $q$ par kilogramme de mélange frais.]

#etape[Réaction (1)] (N#sub[2] inerte) : $2 "H"_"2(g)" + "O"_"2(g)" + "3,76" "N"_"2(g)" = 2 "H"_2"O"_"(g)" + "3,76" "N"_"2(g)"$.

#etape[Loi de Hess :] $Delta_r H^degree_1 = sum_i nu_i Delta_f H^degree_i$. Les corps simples dans leur état standard de référence (H#sub[2], O#sub[2], N#sub[2]) ont $Delta_f H^degree = 0$ :
#resultat[$ Delta_r H^degree_1 = 2 Delta_f H^degree ("H"_2"O"_"(g)") = -"483,6" "kJ" dot "mol"^(-1) $]

#etape[Énergie massique.] Pour $xi = 1$ mol, masse de mélange $m = 2 times "2,0" + "32,0" + "3,76" times "28,0" = "141,3"$ g :
$ q = frac(- Delta_r H^degree_1, m) = frac("483,6" dot 10^3, "0,1413") $
#resultat[$ q approx "3,42" dot 10^6 "J" dot "kg"^(-1) $]

#remarque[
  $Delta_r H^degree$ dépend de l'écriture de la réaction (coefficient 2). N#sub[2] n'intervient pas dans la loi de Hess, mais il compte dans la masse (ici) et dans la capacité thermique (question 2).
]

== Partie I --- Question 2

#rappel[Température de flamme $T_f$ en réacteur isobare adiabatique (combustion totale) ; crédibilité.]

#etape[Premier principe.] Monobare et adiabatique : $Delta H = Q_p = 0$ (isenthalpique).

#etape[Chemin fictif] ($H$ fonction d'état) :
- réaction totale à $T_u$ ($xi_max = 1$ mol) : $Delta H_1 = xi_max Delta_r H^degree_1$ ;
- échauffement isobare des produits et de l'inerte de $T_u$ à $T_f$ : $Delta H_2 = (2 c_(p,m)("H"_2"O") + "3,76" thin c_(p,m)("N"_2)) (T_f - T_u)$.

$ Delta H_1 + Delta H_2 = 0 quad => quad T_f = T_u - frac(xi_max Delta_r H^degree_1, 2 c_(p,m)("H"_2"O") + "3,76" thin c_(p,m)("N"_2)) $

#etape[A.N.] $sum n_i c_(p,m,i) = 2 times "33,6" + "3,76" times "29,1" = "176,6"$ J$dot$K$""^(-1)$, $T_f = 298 + 483 600 \/ "176,6"$ :
#resultat[$ T_f approx 3040 "K" $]

*Crédibilité :* trop élevé. (i) $c_(p,m)$ est prise à sa valeur à 298 K alors qu'elle augmente nettement avec $T$ (effet dominant) ; (ii) la dissociation de H#sub[2]O (question 3) absorbe de l'énergie.

#remarque[
  Oublier N#sub[2] dans $sum n_i c_(p,m,i)$ donnerait environ 7500 K. Valeurs de référence (mon calcul complet, voir fin) : environ 2520 K avec $c_p (T)$ réel sans dissociation, environ 2390 K avec dissociation.
]

== Partie I --- Question 3

#rappel[(a) $K^degree_2 (T_f)$ ; (b) effet de $P$ et de $T$ sur la dissociation ; (c) effet sur $T_f$.]

#etape[(a) Approximation d'Ellingham.] Pour (2) :
$ Delta_r H^degree_2 = - Delta_f H^degree ("H"_2"O"_"(g)") = +"241,8" "kJ" dot "mol"^(-1) $
$ Delta_r S^degree_2 = S^degree_m ("H"_2) + 1/2 S^degree_m ("O"_2) - S^degree_m ("H"_2"O") = "130,7" + "102,6" - "188,8" = +"44,5" "J" dot "K"^(-1) dot "mol"^(-1) $
$ Delta_r G^degree_2 (T_f) = Delta_r H^degree_2 - T_f Delta_r S^degree_2 = 241 800 - 3036 times "44,5" approx "106,7" "kJ" dot "mol"^(-1) $
$ K^degree_2 = exp(- frac(Delta_r G^degree_2, R T_f)) = exp(- frac(106 700, "8,31" times 3036)) = exp(-"4,23") $
#resultat[$ K^degree_2 (T_f) approx "1,5" dot 10^(-2) $]

#etape[(b) Quotient de réaction] (gaz parfaits, $a_i = n_i P \/ (n_"tot" P^degree)$) :
$ Q_r = frac(n_("H"_2) thin n_("O"_2)^(1\/2), n_("H"_2"O")) (frac(P, n_"tot" P^degree))^(1\/2) $
- $P$ augmente à $T$ et composition fixées : $K^degree_2$ inchangé, $Q_r$ augmente ($prop P^(1\/2)$) donc $Q_r > K^degree_2$ : évolution dans le sens inverse, *la dissociation recule* (Le Chatelier : $sum nu_"gaz" = +1\/2 > 0$).
- $T$ augmente : Van't Hoff, $d ln K^degree_2 \/ d T = Delta_r H^degree_2 \/ (R T^2) > 0$ (réaction endothermique) : $K^degree_2$ augmente, *la dissociation augmente*.

#etape[(c) Effet sur $T_f$.] La dissociation est endothermique : elle consomme une partie de l'énergie libérée, donc *$T_f$ réelle est plus faible*.

Ordre de grandeur (à donner en indication, hors de portée sans calculatrice) : avec $alpha$ le taux de dissociation, à partir de $2 "H"_2"O" + "3,76" "N"_2$ : $n_("H"_2) = 2 alpha$, $n_("O"_2) = alpha$, $n_("H"_2"O") = 2 (1 - alpha)$, $n_"tot" = "5,76" + alpha$ et
$ K^degree_2 = frac(alpha^(3\/2), (1 - alpha) sqrt("5,76" + alpha)) (P / P^degree)^(1\/2) $
Résolution numérique : $alpha approx "0,10"$ à 1 bar, $alpha approx "0,04"$ à 16 bar ($alpha prop P^(-1\/3)$ pour $alpha << 1$). Pour $alpha = "0,10"$, énergie absorbée $2 alpha Delta_r H^degree_2 approx 48$ kJ, soit 10 % de $|Delta_r H^degree_1|$ : $T_f$ baisse d'au plus 275 K.

#remarque[
  Avec les vraies données thermodynamiques, $K^degree_2$ est environ 3,5 fois plus grand que la valeur d'Ellingham vers 3000 K (mon calcul) : ne pas surinterpréter $alpha$. La suite n'utilise que $q$.
]

== Partie II --- Question 4

#rappel[Conservation du débit massique et de la quantité de mouvement ; $v_b = r D$, $P_b = P_u + mu_u D^2 (1 - r)$ ; $mu_u$, $c_u$.]

#etape[Système fermé.] Gaz compris à $t$ entre deux sections $S$ encadrant le front (à gauche dans les gaz frais, à droite dans les gaz brûlés). Régime stationnaire dans le référentiel du front : entre $t$ et $t + d t$, tout se passe comme si une masse $d m_e = mu_u D S d t$ entrait à gauche à la vitesse $D$ et une masse $d m_s = mu_b v_b S d t$ sortait à droite à la vitesse $v_b$.

#etape[Masse.] La masse du système fermé est constante et la partie entre les sections est stationnaire : $d m_e = d m_s$, soit
#resultat[$ mu_u D = mu_b v_b quad => quad v_b = frac(mu_u, mu_b) D = r D $]

#etape[Quantité de mouvement (PFD, projection sur l'axe).] Variation de quantité de mouvement du système fermé : $d p = d m thin (v_b - D)$ ; forces : pressions sur les deux sections, $(P_u - P_b) S$ (pesanteur et viscosité négligées). Donc $mu_u D S d t (v_b - D) = (P_u - P_b) S d t$ :
#resultat[$ P_b = P_u + mu_u D (D - v_b) = P_u + mu_u D^2 (1 - r) $]

#etape[A.N.] Masse molaire des gaz frais : $M_u = "141,3" \/ "6,76" = "20,9"$ g$dot$mol$""^(-1)$ (6,76 mol de gaz pour $xi = 1$).
$ mu_u = frac(P_u M_u, R T_u) = frac("1,01" dot 10^5 times "20,9" dot 10^(-3), "8,31" times 298) quad ; quad c_u = sqrt(frac(gamma P_u, mu_u)) = sqrt(frac("1,25" times "1,01" dot 10^5, "0,855")) $
#resultat[$ mu_u approx "0,855" "kg" dot "m"^(-3) quad ; quad c_u approx 385 "m" dot "s"^(-1) $]

#remarque[
  Même démarche que la relation de Joukowsky (bilan sur système fermé entre $t$ et $t + d t$). Ne pas confondre l'indice $u$ (gaz frais) avec l'indice 1 des perturbations acoustiques. On verra $r > 1$ en déflagration (dilatation) et $r < 1$ en détonation (compression).
]

== Partie II --- Question 5

#rappel[Équation ($star$) admise ; vérifier $r = 1$ pour $q = 0$ ; autre solution en fonction de $M = D \/ c_u$.]

#etape[Démonstration de ($star$) (pour le colleur).]
- Gaz frais : $P_u \/ mu_u = c_u^2 \/ gamma$, donc $h_u = frac(gamma, gamma - 1) frac(P_u, mu_u) = frac(c_u^2, gamma - 1)$.
- Gaz brûlés : $1 \/ mu_b = r \/ mu_u$, donc $h_b = frac(gamma, gamma - 1) frac(r P_b, mu_u)$. Avec la question 4, $frac(P_b, mu_u) = frac(c_u^2, gamma) + D^2 (1 - r)$, d'où
  $ h_b = frac(r c_u^2, gamma - 1) + frac(gamma r (1 - r) D^2, gamma - 1) $
- Vitesse : $v_b^2 = r^2 D^2$.

Le bilan d'énergie $h_u + D^2 \/ 2 + q = h_b + v_b^2 \/ 2$ devient
$ frac(c_u^2, gamma - 1) + frac(D^2, 2) + q = frac(r c_u^2, gamma - 1) + frac(gamma r (1 - r) D^2, gamma - 1) + frac(r^2 D^2, 2) $
On multiplie par $2 (gamma - 1)$ pour chasser les dénominateurs :
$ 2 c_u^2 + (gamma - 1) D^2 + 2 (gamma - 1) q = 2 r c_u^2 + 2 gamma r D^2 - 2 gamma r^2 D^2 + (gamma - 1) r^2 D^2 $
On regroupe tout à droite selon les puissances de $r$ : terme en $r^2 D^2$ : $-2 gamma + gamma - 1 = -(gamma + 1)$ ; terme en $r$ : $2 (c_u^2 + gamma D^2)$ ; terme constant : $-[2 c_u^2 + (gamma - 1) D^2 + 2 (gamma - 1) q]$. En changeant le signe :
#resultat[$ (gamma + 1) D^2 r^2 - 2 (c_u^2 + gamma D^2) r + [2 c_u^2 + (gamma - 1) D^2 + 2 (gamma - 1) q] = 0 quad (star) $]

#etape[Cas $q = 0$.] En $r = 1$ : $(gamma + 1) D^2 - 2 c_u^2 - 2 gamma D^2 + 2 c_u^2 + (gamma - 1) D^2 = 0$ : $r = 1$ est solution (front sans effet).

#etape[Autre solution] par le produit des racines $r_1 r_2 = [2 c_u^2 + (gamma - 1) D^2] \/ [(gamma + 1) D^2]$ avec $r_1 = 1$ et $D = M c_u$ :
#resultat[$ r_2 = frac(mu_u, mu_b) = frac(2 + (gamma - 1) M^2, (gamma + 1) M^2) quad "soit" quad frac(mu_b, mu_u) = frac((gamma + 1) M^2, (gamma - 1) M^2 + 2) $]
C'est la relation de saut d'un *choc* non réactif (Rankine-Hugoniot) : compression ($mu_b > mu_u$) si $M > 1$ ; pour $M -> infinity$, $mu_b \/ mu_u -> (gamma + 1) \/ (gamma - 1) = 9$ ici.

== Partie II --- Question 6

#rappel[Déflagration $D << c_u$ : $r approx 1 + (gamma - 1) q \/ c_u^2$ ; lien avec la température de flamme ; A.N. pour $S_L = "2,1"$ m$dot$s$""^(-1)$ ; conclusions.]

#etape[Simplification.] Pour $D << c_u$, les termes en $D^2$ de ($star$) sont négligeables devant ceux en $c_u^2$ et en $q$ (a posteriori : $(gamma + 1) D^2 r^2 approx 460$ m$""^2 dot$s$""^(-2)$ contre $2 c_u^2 r approx 2 dot 10^6$ m$""^2 dot$s$""^(-2)$) :
$ - 2 c_u^2 r + 2 c_u^2 + 2 (gamma - 1) q approx 0 $
#resultat[$ r approx 1 + frac((gamma - 1) q, c_u^2) $]
(L'autre racine de ($star$) est énorme, $r tilde.op 3 dot 10^4$, soit $mu_b approx 0$ : non physique.)

#etape[Lien avec le cours (température de flamme).] Gaz parfait : $c_u^2 = gamma R T_u \/ M_u$, donc
$ frac((gamma - 1) q, c_u^2) = frac(q, T_u) thin frac((gamma - 1) M_u, gamma R) = frac(q, c_p T_u) quad "avec" quad c_p = frac(gamma R, (gamma - 1) M_u) $
d'où $r = (T_u + q \/ c_p) \/ T_u = T_b \/ T_u$. Or, à pression constante et masse molaire constante, $mu prop 1 \/ T$ : $mu_u \/ mu_b = T_b \/ T_u$. On reconnaît $T_b = T_u + q \/ c_p$ : *la température de flamme isobare adiabatique* (bilan $Delta H = 0$ de la question 2, écrit par unité de masse).

A.N. : $c_p = "1,25" times "8,31" \/ ("0,25" times "20,9" dot 10^(-3)) approx 1990$ J$dot$K$""^(-1) dot$kg$""^(-1)$, $T_b approx 298 + "3,42" dot 10^6 \/ 1990 approx 2020$ K.
#resultat[$ r approx 1 + frac("0,25" times "3,42" dot 10^6, "1,48" dot 10^5) approx "6,8" $]

#etape[Vitesse et pression pour $D = S_L = "2,1"$ m$dot$s$""^(-1)$.] $v_b = r D approx 14$ m$dot$s$""^(-1)$ et (question 4) $P_b - P_u = - mu_u D^2 (r - 1) = -"0,855" times "2,1"^2 times "5,8"$ :
#resultat[$ P_b - P_u approx -22 "Pa" approx -2 dot 10^(-4) P_u $]

#etape[Conclusions.]
- Pression constante à $2 dot 10^(-4)$ près : l'hypothèse « isobare » de la question 2 est justifiée pour une déflagration.
- Mach du front $D \/ c_u approx 5 dot 10^(-3) << 1$ : vitesses très petites devant la célérité, surpression très petite devant $P_u$ : on est dans le cadre des hypothèses de l'approximation acoustique.
- Les gaz brûlés sont environ 7 fois moins denses : la flamme « pousse » les gaz frais devant elle.

#remarque[
  Écart avec $T_f approx 3040$ K de la question 2 : $gamma = "1,25"$ correspond à un $c_p$ effectif de 1990 J$dot$K$""^(-1) dot$kg$""^(-1)$, alors que le $c_p$ à 298 K de la question 2 vaut $"176,6" \/ "0,1413" approx 1250$ J$dot$K$""^(-1) dot$kg$""^(-1)$. Le $c_p$ effectif tient compte de la hausse de $c_p$ avec $T$ ; la valeur réelle (2390 K) est entre les deux. C'est pour cela que la partie II n'utilise que $q$. Ici $r > 1$ : dilatation, et légère *dépression*.
]

== Partie II --- Question 7

#rappel[Discriminant réduit de ($star$) ; condition $D >= D_"CJ"$ pour $D > c_u$ ; expression et valeur de $D_"CJ"$.]

#etape[Discriminant réduit] ($a r^2 + 2 b' r + c = 0$, $Delta' = b'^2 - a c$, avec $b' = -(c_u^2 + gamma D^2)$) :
$ Delta' = (c_u^2 + gamma D^2)^2 - (gamma + 1) D^2 [2 c_u^2 + (gamma - 1) D^2 + 2 (gamma - 1) q] $
$ = c_u^4 + 2 gamma c_u^2 D^2 + gamma^2 D^4 - 2 (gamma + 1) c_u^2 D^2 - (gamma^2 - 1) D^4 - 2 (gamma^2 - 1) q D^2 $
Termes en $c_u^2 D^2$ : $2 gamma - 2 gamma - 2 = -2$ ; termes en $D^4$ : $gamma^2 - gamma^2 + 1 = 1$. D'où
#resultat[$ Delta' = (D^2 - c_u^2)^2 - 2 (gamma^2 - 1) q D^2 $]

#etape[Condition d'existence.] Solutions réelles $<=> Delta' >= 0 <=> |D^2 - c_u^2| >= Q D$ avec $Q = sqrt(2 (gamma^2 - 1) q)$. Pour $D > c_u$ : $D^2 - Q D - c_u^2 >= 0$, trinôme en $D$ de racine positive $(Q + sqrt(Q^2 + 4 c_u^2)) \/ 2$ :
#resultat[$ D >= D_"CJ" = frac(Q + sqrt(Q^2 + 4 c_u^2), 2) quad (D_"CJ" approx Q "si" c_u << Q) $]

#etape[A.N.] $Q = sqrt(2 times "0,5625" times "3,42" dot 10^6) approx 1962$ m$dot$s$""^(-1)$ ; $D_"CJ" = (1962 + sqrt(1962^2 + 4 times 385^2)) \/ 2$ :
#resultat[$ D_"CJ" approx 2035 "m" dot "s"^(-1) approx "5,3" thin c_u $]

#remarque[
  - *Zone interdite.* Pour $D < c_u$, la condition $c_u^2 - D^2 >= Q D$ donne $D <= (-Q + sqrt(Q^2 + 4 c_u^2)) \/ 2 approx 73$ m$dot$s$""^(-1)$. Aucune solution stationnaire pour $73 < D < 2035$ m$dot$s$""^(-1)$ : branche déflagration ($S_L approx 2$ m$dot$s$""^(-1)$) et branche détonation sont séparées.
  - Sensibilité au $gamma$ effectif : avec $gamma = "1,4"$ on trouverait environ 2600 m$dot$s$""^(-1)$ (+30 %).
]

== Partie II --- Question 8

#rappel[Racine double en $D_"CJ"$ ; montrer $v_b = c_b$ ; valeurs de $mu_b \/ mu_u$, $P_b$, $v_b$.]

#etape[Racine double] $r = -b' \/ a$ :
#resultat[$ r_"CJ" = frac(c_u^2 + gamma D_"CJ"^2, (gamma + 1) D_"CJ"^2) $]

#etape[Montrons $v_b = c_b$.] $c_b^2 = gamma P_b \/ mu_b = gamma r P_b \/ mu_u$ et, par la question 4, $P_b \/ mu_u = c_u^2 \/ gamma + D^2 (1 - r)$ :
$ c_b^2 = r [c_u^2 + gamma D^2 (1 - r)], quad v_b^2 = r^2 D^2 $
$c_b^2 = v_b^2 <=> c_u^2 + gamma D^2 (1 - r) = r D^2 <=> r (gamma + 1) D^2 = c_u^2 + gamma D^2 <=> r = r_"CJ"$.
#resultat[$ "À" D = D_"CJ" : v_b = c_b quad "(gaz brûlés soniques par rapport au front)" $]

#etape[A.N.] $r_"CJ" = ("1,48" dot 10^5 + "1,25" times 2035^2) \/ ("2,25" times 2035^2) approx "0,571"$ :
#resultat[$ mu_b \/ mu_u approx "1,75" quad ; quad P_b = P_u + mu_u D^2 (1 - r) approx "16,2" "bar" quad ; quad v_b = c_b approx 1163 "m" dot "s"^(-1) $]

#remarque[
  $v_b = c_b$ est une *conséquence* de la racine double, pas une hypothèse. Le front est supersonique par rapport aux gaz frais ($"5,3" c_u$) mais sonique par rapport aux gaz brûlés. Compression ($r < 1$) et forte surpression : contraste complet avec la déflagration.
]

== Partie II --- Question 9

#rappel[$c_b - v_b$ et $w + c_b$ en $D_"CJ"$ ; rattrapage du front ; pourquoi $D = D_"CJ"$.]

#etape[Valeurs.] $c_b - v_b = 0$. Labo : $w = D - v_b = 2035 - 1163 = 872$ m$dot$s$""^(-1)$, $w + c_b = 872 + 1163 = 2035$ m$dot$s$""^(-1)$ :
#resultat[$ w + c_b = D_"CJ" : "le front avance exactement comme la caractéristique C"^+ "des gaz brûlés" $]

#etape[Interprétation.]
- Si $c_b > v_b$ : un signal émis dans les gaz brûlés rattrape le front. Pour $D > D_"CJ"$ (solution « forte », pour laquelle on admet $v_b < c_b$), les *détentes* qui suivent l'expansion des produits derrière le front le rattrapent et l'affaiblissent : cette vitesse ne peut être maintenue que si un piston pousse les gaz brûlés.
- Si $c_b = v_b$ : aucun signal ne rattrape le front ; il est « coupé » de l'arrière et avance à vitesse constante, quoi qu'il se passe derrière.
- $D < D_"CJ"$ : pas de solution stationnaire (question 7).

Une détonation qui se propage seule s'établit donc à $D = D_"CJ"$ (critère de Chapman-Jouguet).

#remarque[
  Ce choix de $D_"CJ"$ parmi les $D >= D_"CJ"$ n'est *pas* démontré par les lois de conservation : c'est un argument physique (le plan sonique fait « point de blocage »). L'élève doit le présenter comme tel. L'hypothèse $v_b < c_b$ pour la racine forte est admise.
]

== Partie III --- Question 10

#rappel[Comparer $R_0 \/ D_"CJ"$ et $R_0 \/ c_0$ ; explosion « instantanée » ; cas d'une déflagration.]

$R_0 \/ D_"CJ" = "0,10" \/ 2035 approx 49$ µs et $R_0 \/ c_0 = "0,10" \/ 340 approx 294$ µs : le front traverse le ballon environ 6 fois plus vite que le son. Le gaz a fini de brûler avant que l'onde sonore n'ait pu sortir du ballon : on modélise l'état initial par du gaz brûlé au repos, à volume constant, à la surpression $Delta P_0$.

*Déflagration :* $R_0 \/ S_L = "0,10" \/ "2,1" approx 48$ ms $>> R_0 \/ c_0$ : la pression a le temps de s'équilibrer pendant la combustion (question 6), pas de surpression initiale ; la source est une lente dilatation et le son émis est bien plus faible.

#remarque[Rapport 6 : « instantané » est une approximation raisonnable, pas excellente.]

== Partie III --- Question 11

#rappel[$psi = r P_1$ vérifie d'Alembert 1D ; solution générale ; rôle de $F$ et $G$.]

Équation de d'Alembert du cours : $partial^2 P_1 \/ partial t^2 = c_0^2 Delta P_1 = (c_0^2 \/ r) thin partial^2 (r P_1) \/ partial r^2$. En multipliant par $r$ (indépendant de $t$) :
#resultat[$ frac(partial^2 psi, partial t^2) = c_0^2 frac(partial^2 psi, partial r^2) quad => quad psi = F(r - c_0 t) + G(r + c_0 t) $]
Comme pour la corde vibrante : $F$ est une onde progressive vers les $r$ croissants (*divergente*), $G$ une onde vers les $r$ décroissants (*convergente*). Donc $P_1 = [F(r - c_0 t) + G(r + c_0 t)] \/ r$ : amplitude en $1 \/ r$, comme l'onde sphérique du cours $(A \/ r) cos(omega t - k r)$, qui est le cas particulier $F$ sinusoïdale, $G = 0$.

== Partie III --- Question 12

#rappel[Conditions en $r = 0$ et à $t = 0$ ; $G$ en fonction de $F$ ; $F$ impaire ; $P_1 (r, t)$ pour $r > R_0$.]

#etape[$P_1$ fini en $r = 0$ :] $psi (0, t) = 0$ pour tout $t >= 0$, soit $F(-c_0 t) + G(c_0 t) = 0$. Donc $G(s) = -F(-s)$ pour $s >= 0$ et
$ psi (r, t) = F(r - c_0 t) - F(-r - c_0 t) $

#etape[Vitesse initiale nulle.] $arrow(v)_1 (r, 0) = arrow(0)$, donc $"div" arrow(v)_1 = 0$ à $t = 0$ et, par $chi_S partial P_1 \/ partial t + "div" arrow(v)_1 = 0$, $partial P_1 \/ partial t (r, 0) = 0$, soit
$ frac(partial psi, partial t) (r, 0) = - c_0 [F'(r) - F'(-r)] = 0 $
$F'$ est paire, donc $F$ est impaire (à une constante près, qui s'élimine dans $F(r - c_0 t) - F(-r - c_0 t)$).

#etape[Surpression initiale.] $psi (r, 0) = F(r) - F(-r) = 2 F(r)$ pour $r > 0$. Or $psi (r, 0) = r Delta P_0$ pour $r < R_0$ et $0$ pour $r > R_0$, donc (prolongement impair) :
$ F(s) = Delta P_0 thin s \/ 2 "pour" |s| < R_0, quad F(s) = 0 "pour" |s| > R_0 $

#etape[Pour $r > R_0$ et $t >= 0$ :] $-r - c_0 t < -R_0$, donc $F(-r - c_0 t) = 0$ et $P_1 = F(r - c_0 t) \/ r$ :
#resultat[$ P_1 (r, t) = frac(Delta P_0 (r - c_0 t), 2 r) "si" |r - c_0 t| < R_0, quad P_1 = 0 "sinon" $]

#remarque[
  L'onde convergente $G$ ne disparaît pas : elle se réfléchit en $r = 0$ (d'où $G(s) = -F(-s)$) et ressort comme onde divergente. Sans elle, on obtiendrait la moitié du signal. Analogie : corde fixée à une extrémité, méthode du prolongement impair.
]

== Partie III --- Question 13

#rappel[Allure de $P_1 (t)$ en $r$ fixé ; amplitude, durée ; valeur à 30 m ; comparaison avec l'OSPH du cours ; validité.]

#grid(columns: (1fr, 6.2cm), column-gutter: 10pt, [
À $r$ fixé, $P_1 = 0$ jusqu'à $t = (r - R_0) \/ c_0$ ; elle saute à $+Delta P_0 R_0 \/ (2 r)$, décroît linéairement, s'annule en $t = r \/ c_0$, atteint $-Delta P_0 R_0 \/ (2 r)$ en $t = (r + R_0) \/ c_0$, puis revient à 0. Signal en « N » (surpression puis dépression), d'intégrale temporelle nulle.
#resultat[$ "Amplitude" frac(Delta P_0 R_0, 2 r) ; quad "durée" frac(2 R_0, c_0) approx "0,59" "ms" $]
À $r = 30$ m : $7 dot 10^5 times "0,10" \/ 60 approx "1,2"$ kPa.
], box(width: 100%, height: 3.4cm, {
  let x0 = 0.3cm
  let y0 = 1.7cm
  place(line(start: (x0, y0), end: (6cm, y0), stroke: 0.5pt))
  place(line(start: (x0, 0.1cm), end: (x0, 3.3cm), stroke: 0.5pt))
  place(dx: 5.7cm, dy: y0 + 3pt, text(size: 8pt)[$t$])
  place(dx: x0 + 3pt, dy: 0cm, text(size: 8pt)[$P_1$])
  // N
  place(line(start: (x0, y0), end: (1.6cm, y0), stroke: 1.1pt))
  place(line(start: (1.6cm, y0), end: (1.6cm, 0.4cm), stroke: 1.1pt))
  place(line(start: (1.6cm, 0.4cm), end: (4.2cm, 3.0cm), stroke: 1.1pt))
  place(line(start: (4.2cm, 3.0cm), end: (4.2cm, y0), stroke: 1.1pt))
  place(line(start: (4.2cm, y0), end: (5.6cm, y0), stroke: 1.1pt))
  place(dx: 0.9cm, dy: y0 + 4pt, text(size: 7pt)[$(r - R_0) \/ c_0$])
  place(dx: 2.95cm, dy: y0 + 4pt, text(size: 7pt)[$r \/ c_0$])
  place(dx: 4.3cm, dy: y0 - 0.45cm, text(size: 7pt)[$(r + R_0) \/ c_0$])
  place(dx: 1.75cm, dy: 0.25cm, text(size: 7pt)[$+Delta P_0 R_0 \/ (2 r)$])
}))

*Comparaison avec l'OSPH du cours.* Points communs : onde divergente, amplitude en $1 \/ r$ (atténuation géométrique, conservation de l'énergie sur une sphère), retard $r \/ c_0$. Différence : forme quelconque (impulsion) au lieu d'un cosinus ; ici la forme est fixée par la condition initiale.

*Validité.* Critère de l'approximation acoustique $|P_1| << P_0$ : $r >> Delta P_0 R_0 \/ (2 P_0) approx "0,35"$ m. À 30 m, $P_1 \/ P_0 approx "1,2" %$ : valable. À 3 m, $P_1 approx 12$ kPa, soit 12 % de $P_0$ : limite. Au voisinage du ballon ($r tilde.op R_0$), $P_1 tilde.op P_0$ : onde de choc, hors du modèle linéaire.

#remarque[
  - Ne pas confondre $Delta P_0 = 7$ bar (ballon à volume constant après combustion) et $P_b = 16$ bar (derrière le front de détonation, pendant 49 µs seulement).
  - Limites du modèle : gaz initial uniforme et au repos ; propagation linéaire ; même $c_0$ dans le ballon et dans l'air.
]

#fil[Valeurs de référence (calcul complet, pour le colleur)][
  Mes calculs avec Cantera 3.2.0 (mécanisme `h2o2.yaml`, équilibre chimique, $2 "H"_2 + "O"_2 + "3,76" "N"_2$ à 298 K et 1 atm), non recoupés avec une table primaire (par exemple NASA CEA) :
  - déflagration (isobare adiabatique, équilibre) : $T_b approx 2390$ K, $mu_u \/ mu_b approx "6,9"$ (sujet : $r = "6,8"$) ; sans dissociation avec $c_p (T)$ réel : 2520 K ;
  - explosion à volume constant : $T approx 2760$ K, $P approx "8,0"$ bar, soit $Delta P_0 approx 7$ bar (valeur donnée dans le sujet) ;
  - détonation CJ : $D approx 1977$ m$dot$s$""^(-1)$, $P_b approx "15,9"$ bar, $T_b approx 2960$ K, $mu_b \/ mu_u approx "1,80"$, $v_b = c_b approx 1097$ m$dot$s$""^(-1)$ (sujet : 2035 m$dot$s$""^(-1)$, 16,2 bar, 1,75, 1163 m$dot$s$""^(-1)$).

  Le modèle du sujet surestime $D_"CJ"$ de 3 % et $P_b$ de 2 %. La littérature donne environ 1950 m$dot$s$""^(-1)$ pour la vitesse CJ théorique de H#sub[2]-air stœchiométrique (arXiv 2509.10169). Vitesse de flamme laminaire mesurée : 2,1 à 2,2 m$dot$s$""^(-1)$ (Stanford, FFCM, cible fls_1a). Définition de la condition CJ (gaz sonique, « point de blocage ») : Wikipedia, « Chapman-Jouguet condition ». L'équation ($star$), $Delta'$, $D_"CJ"$ et la solution de la partie III sont mes dérivations, vérifiées numériquement.
]
