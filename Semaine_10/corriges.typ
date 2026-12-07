#set page(paper: "a4", margin: (x: 1.8cm, y: 1.5cm), footer: align(center)[#text(size: 8pt)[Colleur : SPAETH‐‐LEMARCHAND Alexis]])
#set text(size: 10pt, font: "New Computer Modern", lang: "fr")
#set enum(indent: 0.5em, body-indent: 0.5em, numbering: "1.a)i)")
#set list(indent: 0.5em, body-indent: 0.5em)
#set heading(numbering: none)

#let entete(lettre) = {
  align(center)[
    #text(size: 12pt, weight: "bold")[Colles physique PSI semaine 10 : 30/11/2026]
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

// ============================================================
// SUJET A --- CORRIGÉ
// ============================================================
#entete("A")

#qdc[
  #rappel[Donner une identité thermodynamique pour un système fermé de composition constante. En déduire les deux autres identités thermodynamiques. Modifier ces identités pour un système de composition variable.]

  #etape[Identité fondamentale (système fermé, composition constante).] Pour une transformation élémentaire entre deux états d'équilibre voisins :
  #resultat[$ dif U = T dif S - P dif V $]
  - Elle relie les variations des *fonctions d'état* $U$, $S$, $V$ : elle est donc vraie pour *toute* transformation élémentaire entre états d'équilibre, réversible ou non. On la justifie sur une transformation réversible ($delta Q = T dif S$ et $delta W = -P dif V$) puis on la généralise, puisque $dif U$ ne dépend pas du chemin.
  - Elle donne $T = (partial U \/ partial S)_V$ et $P = - (partial U \/ partial V)_S$.

  #etape[Enthalpie] $H = U + P V$ : $dif H = dif U + P dif V + V dif P$, donc
  #resultat[$ dif H = T dif S + V dif P $]

  #etape[Enthalpie libre] $G = H - T S$ : $dif G = dif H - T dif S - S dif T$, donc
  #resultat[$ dif G = - S dif T + V dif P $]

  #etape[Composition variable] (espèces $A_i$ en quantités $n_i$). On définit le potentiel chimique de l'espèce $i$ :
  $ mu_i = (frac(partial G, partial n_i))_(T, P, n_(j != i)) $
  et chaque différentielle reçoit le même terme supplémentaire :
  #resultat[$ dif U = T dif S - P dif V + sum_i mu_i dif n_i quad dif H = T dif S + V dif P + sum_i mu_i dif n_i quad dif G = - S dif T + V dif P + sum_i mu_i dif n_i $]
  (Le terme est le même dans les trois, car $H - U = P V$ et $G - H = - T S$ ne dépendent pas explicitement des $n_i$ ; on a aussi $mu_i = (partial U \/ partial n_i)_(S, V, n_(j != i))$.)

  #etape[Intensif / extensif.] $T$, $P$, $mu_i$ sont intensifs ; $U$, $H$, $G$, $S$, $V$, $n_i$ sont extensifs. Chaque terme est un produit « intensif $times$ différentielle d'un extensif ».
]

#remarque[
  - Piège classique : écrire $dif U = delta Q - P dif V$ avec $delta Q = T dif S$ pour une transformation irréversible. L'identité est vraie, mais *pas* l'identification terme à terme $delta Q = T dif S$ (seulement si réversible).
  - Signe de $dif G$ : $- S dif T$ (et non $+ S dif T$). Relance : « que valent $(partial G \/ partial T)_P$ et $(partial G \/ partial P)_T$ ? »
  - Corps pur : $mu = G_m$ (enthalpie libre molaire), par extensivité $G = n G_m (T, P)$.
]

= Transmission par une paroi --- corrigé

*Données dérivées* (à faire calculer) : $c_a = 1 \/ sqrt(rho_a chi_(S,a)) approx 340$ m$dot$s$""^(-1)$ ; $Z_a = rho_a c_a approx 408$ kg$dot$m$""^(-2) dot$s$""^(-1)$ ; $c_b = 1 \/ sqrt(rho_b chi_(S,b)) approx "3,1" dot 10^3$ m$dot$s$""^(-1)$ ; $Z_b = rho_b c_b approx "6,8" dot 10^6$ kg$dot$m$""^(-2) dot$s$""^(-1)$ ; $omega = 2 pi f approx "3,1" dot 10^4$ rad$dot$s$""^(-1)$.

#remarque[
  La question 1 est exactement le modèle de la cloison de leur TD (Ex. 8, question 7 : cloison sans rappel élastique). Un élève qui a fait le TD doit retrouver le résultat vite ; l'intérêt de l'exercice est la question 2 et la lecture du graphe.
]

== Question 1

#rappel[Paroi très mince : exprimer $A(sigma)$, retrouver l'allure du graphe, calculer la pente, trouver une valeur caractéristique de $sigma$ à comparer avec les données.]

#etape[Modèle.] Paroi en $x = 0$, d'épaisseur négligeable devant la longueur d'onde : elle se déplace *en bloc* à la vitesse $V(t)$. On raisonne par unité de surface : masse $sigma$. Air des deux côtés (impédance $Z_a$).
- à gauche : incidente $p_i = P_i e^(i(omega t - k x))$, $v_i = p_i \/ Z_a$ ; réfléchie $p_r = P_r e^(i(omega t + k x))$, $v_r = - p_r \/ Z_a$ ;
- à droite : transmise $p_t = P_t e^(i(omega t - k x))$, $v_t = p_t \/ Z_a$.

#etape[Continuité de la vitesse] (l'air reste collé à la paroi, de part et d'autre) en $x approx 0$ :
$ v_i + v_r = V = v_t quad arrow.double quad P_i - P_r = P_t quad (1) $

#etape[Principe fondamental de la dynamique appliqué à la paroi] (par unité de surface, projeté sur $x$) : elle subit la pression totale à gauche moins la pression totale à droite ($P_0$ se compense) :
$ sigma frac(dif V, dif t) = (p_i + p_r) - p_t quad arrow.double quad i omega sigma frac(P_t, Z_a) = P_i + P_r - P_t quad (2) $

#etape[Résolution.] De (1), $P_r = P_i - P_t$ ; dans (2) : $i omega sigma P_t \/ Z_a = 2 P_i - 2 P_t$, d'où
#resultat[$ frac(P_t, P_i) = frac(1, 1 + i omega sigma \/ (2 Z_a)) $]

#etape[Atténuation.] Même milieu des deux côtés : $I_t \/ I_i = |P_t \/ P_i|^2$ (car $I = |P|^2 \/ (2 Z)$). Et $A = N_i - N_t = 10 log(I_i \/ I_t)$ :
#resultat[$ A(sigma) = 10 log[1 + (frac(omega sigma, 2 Z_a))^2] $]

#etape[Allure et pente.]
- $sigma << sigma_c$ : $A approx 0$ (paroi trop légère, elle suit le mouvement de l'air) ;
- $sigma >> sigma_c$ : $A approx 20 log sigma + 20 log(omega \/ 2 Z_a)$, droite en échelle logarithmique de *pente 20 dB par décade* (6 dB par doublement de la masse) : c'est la « loi de masse » des acousticiens.

#etape[Valeur caractéristique.] La transition se fait pour $omega sigma_c \/ (2 Z_a) = 1$ (alors $A = 3$ dB) :
#resultat[$ sigma_c = frac(2 Z_a, omega) approx "2,6" dot 10^(-2) "kg" dot "m"^(-2) $]
Sur le graphe, la courbe quitte $0$ dB vers $10^(-2)$ et vaut $3$ dB vers $"2,6" dot 10^(-2)$ kg$dot$m$""^(-2)$ : accord. Vérification de la droite : pour $sigma = 1$ kg$dot$m$""^(-2)$, $20 log(omega \/ 2 Z_a) approx 32$ dB, comme sur le graphe.

#remarque[
  - Pièges : oublier la pression *réfléchie* dans le bilan des forces ; écrire $A = 10 log |P_i \/ P_t|$ (il faut le carré : $20 log$ sur les amplitudes, $10 log$ sur les intensités).
  - Pourquoi peut-on écrire les conditions en $x approx 0$ alors que la paroi bouge ? Le déplacement est d'ordre 1 (approximation acoustique) : l'erreur commise est d'ordre 2.
  - Ordre de grandeur parlant : un mur de béton de $1$ cm a $sigma = 22$ kg$dot$m$""^(-2)$, donc $A approx 59$ dB à $5$ kHz dans ce modèle.
]

== Question 2

#rappel[Paroi d'épaisseur non négligeable : critère quantitatif, interprétation du graphe, différences avec la question 1 ; le béton est-il isolant sur une large gamme de fréquences ?]

#etape[Critère.] La paroi se déplace en bloc seulement si elle est mince devant la longueur d'onde *dans le béton* :
$ lambda_b = frac(c_b, f) approx frac("3,1" dot 10^3, 5 dot 10^3) approx "0,62" "m" $
Critère : $e << lambda_b$, soit en masse surfacique $sigma = rho_b e << rho_b lambda_b approx "1,4" dot 10^3$ kg$dot$m$""^(-2)$. En pratique les courbes se séparent dès $k_b e tilde "0,3"$, c'est-à-dire $sigma tilde 10^2$ kg$dot$m$""^(-2)$ (cohérent avec le graphe).

#etape[Ce qui change physiquement.] Une onde se propage *dans* le béton et fait des allers-retours entre les deux faces (comme dans une corde ou un câble entre deux extrémités) : il faut tenir compte des réflexions multiples dans la paroi.

#etape[Lecture du graphe (trait plein).]
- *Plafond* : l'atténuation sature vers $78$ dB au lieu de croître indéfiniment. Ordre de grandeur : $20 log(Z_b \/ 2 Z_a) approx 78$ dB (c'est la valeur pour une paroi « quart d'onde », la plus isolante).
- *Creux* : $A = 0$ (paroi transparente) pour $sigma approx 680$ et $1370$ kg$dot$m$""^(-2)$. Ce sont les épaisseurs
  #resultat[$ e = n frac(lambda_b, 2), quad sigma_n = n frac(rho_b lambda_b, 2) approx n times 684 "kg" dot "m"^(-2) $]
  Interprétation : l'aller-retour dans la paroi vaut $2 e = n lambda_b$, les ondes multiplement réfléchies ressortent toutes en phase côté transmis : *résonance* de la paroi (analogue des modes propres d'une corde de longueur $n lambda \/ 2$).

#etape[Différences avec la paroi mince.] Paroi mince : $A$ croît sans limite avec $sigma$ (loi de masse). Paroi épaisse : plafond, puis alternance de maxima et de creux de transparence quand $sigma$ (ou $f$) augmente.

#etape[Le béton isolant ?] Pour une épaisseur donnée, il existe des fréquences de transparence $f_n = n c_b \/ (2 e)$ : pour un mur de $20$ cm, $f_n approx n times "7,8"$ kHz, dans l'audible. De plus, aux basses fréquences, la loi de masse donne une atténuation qui décroît avec $f$ ($A$ dépend de $omega sigma$). Le béton seul n'est donc pas un bon isolant sur une large gamme de fréquences (dans ce modèle sans dissipation).

#align(center)[#image("Images/attenuation_corrige.png", width: 92%)]

#remarque[
  - Pour le colleur (non exigible) : la courbe en trait plein correspond à $ T = frac(I_t, I_i) = frac(4, 4 cos^2(k_b e) + (Z_b \/ Z_a + Z_a \/ Z_b)^2 sin^2(k_b e)) $ J'ai vérifié numériquement qu'elle reproduit le graphe du TD (plafond $"78,5"$ dB, creux en $684$ et $1368$ kg$dot$m$""^(-2)$) et qu'elle redonne la loi de masse quand $k_b e << 1$.
  - Le plafond n'est atteint que si $sin^2(k_b e) = 1$, c'est-à-dire pour $e = lambda_b \/ 4$ (modulo $lambda_b \/ 2$).
  - Culture, hors modèle : dans les vrais murs, la dissipation dans le matériau atténue les creux, et d'autres effets (ondes de flexion de la paroi) interviennent ; c'est pourquoi on utilise des parois doubles séparées d'un isolant.
]

#pagebreak()

// ============================================================
// SUJET B --- CORRIGÉ
// ============================================================
#entete("B")

#qdc[
  #rappel[Montrer qu'au cours d'une transformation spontanée d'un système fermé en contact avec un milieu extérieur à température et pression fixées, l'enthalpie libre du système ne peut que décroître.]

  *Cadre.* Système fermé, en contact avec un thermostat de température $T_0$ et une atmosphère de pression $P_0$. État initial et état final d'équilibre avec $T = T_0$ et $P = P_0$ (monotherme, monobare). Seul travail : celui des forces de pression extérieures.

  #etape[Premier principe] : $Delta U = W + Q$ avec $W = - P_0 Delta V$ (pression extérieure constante).

  #etape[Second principe] : $Delta S = S_e + S_c$ avec $S_e = Q \/ T_0$ (échange avec un seul thermostat) et $S_c >= 0$.

  #etape[Variation de $G = U + P V - T S$.] Comme $P_i = P_f = P_0$ et $T_i = T_f = T_0$ :
  $ Delta G = Delta U + P_0 Delta V - T_0 Delta S = (Q - P_0 Delta V) + P_0 Delta V - T_0 (frac(Q, T_0) + S_c) $
  #resultat[$ Delta G = - T_0 S_c <= 0 quad arrow.double quad S_c = - frac(Delta G, T_0) $]
  Pour une transformation isotherme et isobare ($T = T_0$ et $P = P_0$ à chaque instant), le même calcul sur une étape élémentaire donne $dif G = - T_0 thin delta S_c <= 0$ : $G$ ne peut que décroître, et l'équilibre est atteint quand $G$ est minimale. $G$ joue le rôle de *potentiel thermodynamique* pour ces transformations.
]

#remarque[
  - Hypothèse indispensable souvent oubliée : pas d'autre travail que celui des forces de pression (sinon $Delta G <= W_"utile"$ : pile, électrolyse).
  - Piège : utiliser $dif G = - S dif T + V dif P = 0$ et conclure que $G$ est constante. Cette identité ne vaut qu'à *composition fixée* ; lors d'une transformation spontanée (réaction, changement d'état), la composition change.
  - Relance possible : définir $G^* = U + P_0 V - T_0 S$ pour une transformation seulement monotherme et monobare ; elle décroît aussi.
]

= Conduites inclinées et rampe de goutte-à-goutte --- corrigé

#remarque[
  Exercice long : il n'est pas question de tout traiter. Viser I (Q1 à Q3), Q4, puis Q6 et Q7.a). Q5 (Moody), Q7.b) et Q8 sont à donner aux élèves qui avancent vite. Toutes les applications numériques ci-dessous sont mes calculs (à vérifier) ; seules celles de Q5 et Q7.a) sont demandées.
]

== Question 1

#rappel[Conduite de rayon $R$, de longueur $L$, inclinée de $alpha$ ; adapter la démonstration de Hagen-Poiseuille, pression uniforme sur chaque section droite.]

*Paramétrage.* Axe $O x$ selon l'axe de la conduite, orienté vers le haut ; altitude $z = x sin alpha$. Écoulement laminaire, stationnaire, incompressible, invariant par rotation autour de l'axe : $arrow(v) = v(r) arrow(e)_x$.

#etape[Accélération nulle.] Stationnaire : pas de terme local. Terme convectif : $(arrow(v) dot arrow("grad")) arrow(v) = v thin partial v \/ partial x thin arrow(e)_x = 0$ car $v$ ne dépend pas de $x$ (incompressibilité : $"div" arrow(v) = partial v \/ partial x = 0$).

#etape[Système.] Cylindre de fluide coaxial, de rayon $r$, compris entre $x$ et $x + dif x$. Forces projetées sur $arrow(e)_x$ :
- pression sur les deux disques : $[P(x) - P(x + dif x)] pi r^2 = - frac(dif P, dif x) pi r^2 dif x$ ;
- poids : $- mu g sin alpha thin pi r^2 dif x$ (composante le long de l'axe) ;
- viscosité sur la surface latérale (fluide extérieur sur le cylindre) : $eta frac(dif v, dif r) thin 2 pi r dif x$.

#etape[PFD] (accélération nulle) :
$ - (frac(dif P, dif x) + mu g sin alpha) pi r^2 + 2 pi r eta frac(dif v, dif r) = 0 $
On pose $tilde(P) = P + mu g z$ : comme $dif z \/ dif x = sin alpha$, la parenthèse vaut $dif tilde(P) \/ dif x$ :
$ frac(dif tilde(P), dif x) = frac(2 eta, r) frac(dif v, dif r) $
Le membre de gauche ne dépend que de $x$, celui de droite que de $r$ : les deux sont égaux à une constante, $dif tilde(P) \/ dif x = - Delta tilde(P) \/ L$, avec $Delta tilde(P) = tilde(P)_e - tilde(P)_s$.

#etape[Profil de vitesse.] $dif v \/ dif r = - Delta tilde(P) thin r \/ (2 eta L)$ ; on intègre avec la condition d'adhérence $v(R) = 0$ :
#resultat[$ v(r) = frac(Delta tilde(P), 4 eta L) (R^2 - r^2) $]

== Question 2

#rappel[Montrer que $Delta tilde(P) = 8 eta L D_v \/ (pi R^4)$ ; exprimer $tilde(P)$ ; quels sont les moteurs de l'écoulement ?]

#etape[Débit.] $D_v = integral_0^R v(r) 2 pi r dif r = frac(Delta tilde(P), 4 eta L) 2 pi [frac(R^4, 2) - frac(R^4, 4)] = frac(pi R^4, 8 eta L) Delta tilde(P)$ :
#resultat[$ Delta tilde(P) = frac(8 eta L, pi R^4) D_v quad "avec" quad tilde(P) = P + mu g z $]

#etape[Moteurs.] $tilde(P)$ est la *pression motrice*. L'écoulement va des $tilde(P)$ élevés vers les $tilde(P)$ faibles ; il a deux moteurs : la différence de pression, et la composante du poids le long de la conduite. Exemple : une conduite descendante ouverte à l'air libre à ses deux bouts ($P_e = P_s = P_0$) s'écoule sous le seul effet du poids.

#remarque[
  - Rigoureusement, c'est $tilde(P)$ (et non $P$) qui est uniforme sur une section droite : la projection transverse donne la statique des fluides dans la section. L'écart, $mu g R cos alpha$, est négligeable pour une conduite fine. Accepter l'hypothèse de l'énoncé.
  - Pièges : signe de la composante du poids ; oublier l'adhérence ; intégrer $v$ sur $r$ sans le facteur $2 pi r dif r$.
]

== Question 3

#rappel[La résistance hydraulique est-elle modifiée ? $P_e - P_s$ pour une conduite montante de dénivelé $Delta h$ ; schéma électrique équivalent.]

#etape[Résistance.] $R_h = 8 eta L \/ (pi R^4)$ ne dépend que de $eta$, $L$, $R$ : elle n'est *pas* modifiée par l'inclinaison. Le poids n'intervient que dans le terme moteur.

#etape[Pressions vraies.] $Delta tilde(P) = (P_e + mu g z_e) - (P_s + mu g z_s)$ avec $z_s - z_e = Delta h$ :
#resultat[$ P_e - P_s = R_h D_v + mu g Delta h $]

#etape[Schéma électrique équivalent.] Analogie : pression $<->$ potentiel, débit volumique $<->$ intensité, $R_h <->$ résistance. La relation $P_e - P_s = R_h D_v + mu g Delta h$ est celle d'un dipôle « résistance $R_h$ en série avec un générateur idéal de tension $E = mu g Delta h$ » (modèle de Thévenin), comme $U = R i + E$ pour un récepteur :
#align(center)[
  #box(width: 9cm, height: 1.6cm, {
    place(dx: 0pt, dy: 18pt, text[$P_e$])
    place(dx: 18pt, dy: 24pt, line(length: 40pt))
    place(dx: 58pt, dy: 17pt, rect(width: 50pt, height: 14pt, stroke: 0.6pt))
    place(dx: 72pt, dy: 0pt, text(size: 9pt)[$R_h$])
    place(dx: 108pt, dy: 24pt, line(length: 40pt))
    place(dx: 148pt, dy: 12pt, circle(radius: 12pt, stroke: 0.6pt))
    place(dx: 148pt, dy: 24pt, line(length: 24pt))
    place(dx: 132pt, dy: -4pt, text(size: 9pt)[$E = mu g Delta h$])
    place(dx: 172pt, dy: 24pt, line(length: 40pt))
    place(dx: 216pt, dy: 18pt, text[$P_s$])
    place(dx: 30pt, dy: 34pt, text(size: 9pt)[$D_v arrow.r$])
  })
]
- Conduite montante : le générateur s'oppose à l'écoulement (il faut « payer » $mu g Delta h$ pour monter l'eau) ; conduite descendante ($Delta h < 0$) : il est moteur.
- À débit nul, on retrouve la statique des fluides : $P_e - P_s = mu g Delta h$ (tension « à vide » du générateur).

#remarque[
  - On ne peut pas définir une « résistance équivalente » incluant le poids : la relation entre $P_e - P_s$ et $D_v$ est *affine*, pas linéaire. La « résistance » $(P_e - P_s) \/ D_v$ dépendrait du débit.
  - Piège : signe de $mu g Delta h$ selon que la conduite monte ou descend.
]

== Question 4

#rappel[Une conduite de $d_1 = 10$ cm contre $100$ conduites en parallèle de $d_2 = 1$ cm, même longueur, même dénivelé : sections totales, différences de pression à débit égal (laminaire). Commenter.]

#etape[Sections totales.] $S_1 = pi d_1^2 \/ 4$ et $S_2 = 100 times pi d_2^2 \/ 4 = pi (10 d_2)^2 \/ 4 = S_1$ : *identiques*. À débit total égal, la vitesse débitante est la même.

#etape[Résistances.] $R_h prop 1 \/ R^4$ : une petite conduite a une résistance $(d_1 \/ d_2)^4 = 10^4$ fois plus grande. $100$ conduites en parallèle (même $Delta tilde(P)$, débits qui s'ajoutent) : $R_"éq" = R_(h,2) \/ 100$.
#resultat[$ R_"éq" = 100 thin R_(h,1) quad arrow.double quad Delta tilde(P)_2 = 100 thin Delta tilde(P)_1 "à débit égal" $]

#etape[Terme de poids.] Chaque petite conduite a le même dénivelé : les $100$ « générateurs » $mu g Delta h$ sont identiques et en parallèle. Le terme $mu g Delta h$ est donc le même pour les deux systèmes ; seul le terme visqueux est multiplié par $100$.

#etape[Commentaire.] À section totale égale, la surface de paroi est $10$ fois plus grande (périmètre total $100 pi d_2 = 10 pi d_1$) et les gradients de vitesse sont plus forts : le frottement est bien plus important. D'où la structure des réseaux de distribution : de grosses conduites pour transporter l'eau sur de longues distances, et de petites conduites seulement sur les derniers mètres (réseau arborescent).

_Pour le colleur, $L = 10$ m_ : en laminaire on aurait $Delta tilde(P)_1 approx 20$ Pa et $Delta tilde(P)_2 approx "2,0" dot 10^3$ Pa pour $D_v = 5$ L$dot$s$""^(-1)$, mais l'écoulement n'est pas laminaire (Q5).

#remarque[
  Piège : additionner les résistances de conduites en parallèle (comme en série) ; ou conclure que « la section est plus petite » alors qu'elle est la même.
]

== Question 5

#rappel[$D_v = 5$ L$dot$s$""^(-1)$ : nombres de Reynolds ; puis rapport des pertes de charge avec Darcy-Weisbach $Delta tilde(P) = Lambda (L \/ d) (mu V^2 \/ 2)$ et le diagramme de Moody (conduites lisses) ; comparer à Q4.]

#etape[Vitesse débitante] (même section totale, donc même $V$) : $V = 4 D_v \/ (pi d_1^2) approx "0,64"$ m$dot$s$""^(-1)$.

#etape[Reynolds] $"Re" = mu V d \/ eta$ :
#resultat[$ "Re"_1 approx "6,4" dot 10^4, quad "Re"_2 approx "6,4" dot 10^3 $]
Les deux sont au-delà de la zone critique : écoulements *turbulents*. L'hypothèse laminaire de Q4 ne s'applique pas.

#etape[Lecture du diagramme de Moody] (courbe « smooth pipes ») : $Lambda_1 approx "0,020"$ et $Lambda_2 approx "0,035"$.

#etape[Rapport des pertes de charge.] Même $L$, même $V$ :
$ frac(Delta tilde(P)_2, Delta tilde(P)_1) = frac(Lambda_2, Lambda_1) times frac(d_1, d_2) approx "1,75" times 10 $
#resultat[$ Delta tilde(P)_2 \/ Delta tilde(P)_1 approx 18 quad "(au lieu de 100 en laminaire)" $]

#etape[Comparaison et cohérence.] En laminaire, $Lambda = 64 \/ "Re" prop 1 \/ d$ à $V$ fixé, donc le rapport vaut $(d_1 \/ d_2)^2 = 100$ : on retrouve Q4. En turbulent, $Lambda$ dépend peu de $"Re"$ : le rapport tombe vers $d_1 \/ d_2 = 10$. Les petites conduites restent pénalisées, mais beaucoup moins que ne le prédit le modèle laminaire, car la grosse conduite, très turbulente, dissipe elle aussi beaucoup.

_Pour le colleur ($L = 10$ m)_ : $Delta tilde(P)_1 approx 400$ Pa et $Delta tilde(P)_2 approx "7,1" dot 10^3$ Pa, soit $20$ et $"3,5"$ fois plus que les valeurs laminaires de Q4.

#remarque[
  - Rugosité du TD d'origine ($epsilon = 2 thin mu$m) : $epsilon \/ d = 2 dot 10^(-5)$ et $2 dot 10^(-4)$, négligeable à ces Reynolds ; d'où « conduites lisses ».
  - Contrôle (hors programme) : Blasius $Lambda approx "0,316" "Re"^(-1\/4)$ donne $"0,0199"$ et $"0,0354"$ ; l'équation de Colebrook donne les mêmes valeurs.
  - Pièges : prendre la vitesse dans une petite conduite égale à $V \/ 100$ (le débit est divisé par $100$, mais la section aussi) ; utiliser le rayon dans $"Re"$ ou dans $L \/ d$.
]

== Question 6

*Notations.* $R' = 8 eta \/ (pi a^4)$ : résistance hydraulique *linéique* de la rampe (une longueur $ell$ de rampe a pour résistance $R' ell$).

=== Question 6.a)

#rappel[Rampe horizontale : exprimer le débit $D(x)$.]

Régime stationnaire, eau incompressible : bilan de volume sur la portion de rampe comprise entre $x$ et le bout bouché $L$. Ce qui entre en $x$ ressort par les goutteurs situés entre $x$ et $L$ :
#resultat[$ D(x) = q (L - x) $]
Le débit vaut $q L$ à l'entrée et s'annule au bout bouché.

=== Question 6.b)

#rappel[Poiseuille sur un tronçon $dif x$ : équation vérifiée par $P(x)$, puis $P(x)$.]

#etape[Loi de Poiseuille sur le tronçon $[x, x + dif x]$.] Le débit n'y varie que de $q dif x$, infiniment petit : on l'assimile à $D(x)$. La résistance du tronçon est $R' dif x$ :
$ P(x) - P(x + dif x) = R' dif x thin D(x) quad arrow.double quad frac(dif P, dif x) = - R' q (L - x) $
#etape[Condition à l'entrée.] Pertes négligées entre la cuve et la rampe, et statique dans la cuve : $P(0) = P_0 + mu g H$.
#etape[Intégration :]
#resultat[$ P(x) = P_0 + mu g H - R' q (L x - frac(x^2, 2)) $]
Profil parabolique décroissant, de pente nulle au bout bouché (où le débit est nul) : cohérent.

=== Question 6.c)

#rappel[En déduire la longueur maximale $L_(max,0)$.]

La pression est minimale au bout : $P(L) = P_0 + mu g H - R' q L^2 \/ 2$. Condition $P(L) >= P_0 + P_"min"$ :
#resultat[$ L_(max,0) = sqrt(frac(2 (mu g H - P_"min"), R' q)) = sqrt(frac(pi a^4 (mu g H - P_"min"), 4 eta q)) $]

_Ordre de grandeur (colleur)_ : $a = 7$ mm, goutteurs de $2$ L/h tous les $50$ cm ($q approx "1,1" dot 10^(-6)$ m$""^2 dot$s$""^(-1)$), $H = 2$ m, $P_"min" = 0$ : $R' q approx "1,2"$ Pa$dot$m$""^(-2)$ et $L_(max,0) approx 180$ m.

#remarque[
  - *Piège principal* : raisonner comme si tout le débit $q L$ traversait toute la rampe, donc $Delta P = R' (q L) L$. On trouve $L$ trop petit d'un facteur $sqrt(2)$. Le facteur $1\/2$ vient de ce que le débit *moyen* dans la rampe est $q L \/ 2$.
  - Vérification a posteriori du laminaire (si le temps le permet) : à l'entrée, $"Re" = 2 mu q L \/ (pi a eta) approx "1,8" dot 10^4$ pour $L = 180$ m. L'entrée de la rampe est *turbulente* : les pertes réelles sont plus fortes et la portée réelle plus courte. Lien avec Q5 : dans un vrai réseau, seule la fin des rampes est laminaire.
  - On a négligé l'énergie cinétique à l'entrée : $mu V^2 \/ 2 tilde 10^3$ Pa contre $mu g H approx 2 dot 10^4$ Pa.
]

== Question 7

*Paramétrage.* La rampe descend : $z = - x sin alpha$ ($z = 0$ à l'entrée). D'après Q1-Q2, la loi de Poiseuille s'écrit sur la pression motrice $tilde(P) = P + mu g z$ : $dif tilde(P) \/ dif x = - R' q (L - x)$, avec $tilde(P)(0) = P_0 + mu g H$.

=== Question 7.a)

#rappel[Comparer, sur toute la longueur $L$, la perte de charge visqueuse et le gain de pression dû à la descente ; angle $alpha_1$ où ils sont égaux pour $L = L_(max,0)$ ; application numérique pour $H = 2$ m, $L_(max,0) approx 180$ m.]

#etape[Les deux termes.]
- *Frein* (viscosité) : perte de pression motrice sur toute la rampe, $tilde(P)(0) - tilde(P)(L) = R' q L^2 \/ 2$ (même calcul qu'en 6.b).
- *Moteur* (poids) : en descendant de $L sin alpha$, la pression vraie gagne $mu g L sin alpha$ (puisque $P = tilde(P) - mu g z$).
#etape[Rapport frein / moteur :]
$ Gamma = frac(R' q L^2 \/ 2, mu g L sin alpha) = frac(R' q L, 2 mu g sin alpha) $
#etape[Angle $alpha_1$.] $Gamma = 1$ avec $L = L_(max,0)$. Or, d'après 6.c) (avec $P_"min" = 0$), $R' q L_(max,0)^2 = 2 mu g H$, donc $R' q L_(max,0) \/ (2 mu g) = H \/ L_(max,0)$ :
#resultat[$ sin alpha_1 = frac(H, L_(max,0)) quad arrow.double quad alpha_1 approx frac(2, 180) "rad" approx "0,6" degree $]

#fil[Ce qu'il faut faire dire à l'élève][
  - L'angle critique est celui pour lequel *la rampe descend d'une hauteur égale à celle de la cuve* ($L sin alpha_1 = H$).
  - À partir de là, la pente compense à elle seule tous les frottements : tout se passe comme si la cuve avait doublé de hauteur.
  - Il suffit d'une pente de $0,6 degree$, imperceptible à l'œil. À $1 degree$, une rampe de $180$ m descend déjà de $"3,1"$ m, plus que la hauteur de la cuve : $Gamma approx "0,6"$, le poids l'emporte.
  - Conclusion : en laminaire, la pente du terrain domine très vite les pertes visqueuses. C'est pour cela que les réseaux d'irrigation suivent les courbes de niveau ou utilisent des goutteurs autorégulants.
]

=== Question 7.b)

#rappel[Exprimer $P(x)$ ; où la pression est-elle minimale ? En déduire $L_max (alpha)$.]

#etape[Pression vraie.] $P = tilde(P) - mu g z = tilde(P) + mu g x sin alpha$ :
#resultat[$ P(x) = P_0 + mu g H + mu g sin alpha thin x - R' q (L x - frac(x^2, 2)) $]

#etape[Variations.] $frac(dif P, dif x) = mu g sin alpha - R' q (L - x)$.
- Au début (débit élevé), les frottements dominent si $R' q L > mu g sin alpha$ : la pression baisse.
- *Au bout*, $dif P \/ dif x = mu g sin alpha > 0$ : la pression *remonte* (le débit y est presque nul, le poids domine).
Le minimum n'est donc *pas* au bout de la rampe. On pose
$ s = frac(mu g sin alpha, R' q) quad "(longueur de fin de rampe où le poids l'emporte)" $
- Si $L <= s$ : $P$ croissante, minimum en $x = 0$, où $P = P_0 + mu g H$ : condition toujours vérifiée.
- Si $L > s$ : minimum en $x^* = L - s$.

#etape[Valeur du minimum.] Avec $mu g sin alpha = R' q s$ :
$ P(x^*) - P_0 - mu g H = R' q [s x^* - L x^* + frac(x^(*2), 2)] = R' q thin x^* [- x^* + frac(x^*, 2)] = - frac(R' q thin x^(*2), 2) $
d'où $P(x^*) = P_0 + mu g H - R' q (L - s)^2 \/ 2$. Condition $P(x^*) >= P_0 + P_"min"$ :
#resultat[$ L_max (alpha) = frac(mu g sin alpha, R' q) + sqrt(frac(2 (mu g H - P_"min"), R' q)) = s(alpha) + L_(max,0) $]
Le gain de portée dû à la pente est *additif* et proportionnel à $sin alpha$. Pour $alpha = alpha_1$, $s = L_(max,0) \/ 2$ : la portée est multipliée par $"1,5"$.

_Ordres de grandeur (colleur)_ : à $1 degree$, $s approx 145$ m et $L_max approx 330$ m (contre $180$ m à plat).

#fil[Le piège à faire découvrir][
  - L'erreur attendue : imposer la condition en $x = L$, comme en 6.c). On trouve $L = s + sqrt(s^2 + L_(max,0)^2)$, soit environ $380$ m à $1 degree$ : trop grand.
  - Pour une rampe de $380$ m, la pression descend sous $P_0$ entre $x approx 90$ m et la fin de la rampe : la plupart des goutteurs de la deuxième moitié ne débitent plus, alors que la condition au bout est respectée.
  - Image : le profil de pression est un « creux ». Il faut chercher le point le plus bas du creux, pas regarder le bord.
]

== Question 8

#rappel[Rampe montante d'angle $beta$ : position du minimum, $L_max (beta)$, cas $beta$ petit et grand, comparaison avec la descente.]

#etape[Pression.] $z = + x sin beta$ :
$ P(x) = P_0 + mu g H - mu g sin beta thin x - R' q (L x - frac(x^2, 2)) $
Les deux termes font baisser la pression : $P$ décroît partout, le minimum est bien *au bout* ($x = L$). Ici, la condition en bout de rampe est la bonne.

#etape[Condition.] $P(L) >= P_0 + P_"min"$ :
$ frac(R' q, 2) L^2 + mu g sin beta thin L - (mu g H - P_"min") <= 0 $
On pose $s' = mu g sin beta \/ (R' q)$ et $L_0 = L_(max,0)$ : $L^2 + 2 s' L - L_0^2 <= 0$, dont la racine positive donne
#resultat[$ L_max (beta) = - s' + sqrt(s'^2 + L_0^2) $]

#etape[Cas limites.]
- $s' << L_0$ (pente faible) : $L_max approx L_0 - s'$. Au premier ordre, même correction qu'en descente, au signe près.
- $s' >> L_0$ (pente forte) : $L_max approx L_0^2 \/ (2 s') = (mu g H - P_"min") \/ (mu g sin beta)$, soit
  #resultat[$ L_max sin beta approx H - frac(P_"min", mu g) $]
  La viscosité ne joue plus : c'est de la statique pure. Le bout de la rampe peut au mieux monter jusqu'au niveau de la surface libre de la cuve (moins la hauteur correspondant à $P_"min"$).

#etape[Comparaison avec la descente.]
- Pente faible : $L_max approx L_0 plus.minus s$, symétrique.
- Pente forte : en montée, *plafond absolu* $H \/ sin beta$ ; en descente, *aucun* plafond ($L_max$ croît comme $sin alpha$), car au bout de la rampe le débit tend vers $0$ et le poids finit toujours par l'emporter.

_Ordres de grandeur (colleur), à $1 degree$_ : montée $approx 88$ m (plafond hydrostatique $115$ m), à plat $approx 180$ m, descente $approx 330$ m.

#remarque[
  - Vérifier l'homogénéité : $s'$ est une longueur ($"Pa" dot "m"^(-1) \/ ("Pa" dot "m"^(-2))$).
  - Piège : reprendre la formule de la descente en changeant seulement le signe de $s$. On obtiendrait $L_0 - s'$, qui devient négatif pour une pente forte : absurde. C'est la position du minimum qui change.
]

#pagebreak()

// ============================================================
// SUJET C --- CORRIGÉ
// ============================================================
#entete("C")

#qdc[
  #rappel[Montrer qu'au cours d'une transition de phase isotherme et isobare, l'évolution se fait dans le sens des potentiels chimiques décroissants.]

  *Système.* Corps pur, fermé, sous deux phases $(1)$ et $(2)$ (par exemple liquide et vapeur), de quantités $n_1$ et $n_2$, à $T$ et $P$ fixées. Fermé : $n_1 + n_2 = n$ constant, donc $dif n_1 = - dif n_2$.

  #etape[Enthalpie libre.] $G$ est extensive et, pour un corps pur, le potentiel chimique est l'enthalpie libre molaire : $mu_k = G_(m,k)(T, P)$. Donc
  $ G = n_1 mu_1 (T, P) + n_2 mu_2 (T, P) $

  #etape[Variation à $T$ et $P$ fixées.] Identité de la QdC « identités thermodynamiques » à composition variable, avec $dif T = 0$ et $dif P = 0$ :
  $ dif G = mu_1 dif n_1 + mu_2 dif n_2 = (mu_2 - mu_1) dif n_2 $

  #etape[Second principe.] Transformation spontanée isotherme et isobare : $dif G = - T thin delta S_c <= 0$ (décroissance de $G$). Donc
  #resultat[$ (mu_2 - mu_1) thin dif n_2 <= 0 $]
  Si $mu_1 > mu_2$, alors $dif n_2 > 0$ : la matière passe de la phase de potentiel chimique le plus élevé vers celle de potentiel chimique le plus faible. *L'évolution se fait dans le sens des potentiels chimiques décroissants.*

  #etape[Équilibre.] Les deux phases coexistent à l'équilibre si et seulement si $mu_1 (T, P) = mu_2 (T, P)$. Cette relation lie $T$ et $P$ : $P = P_"éq" (T)$, ce qui définit une *courbe d'équilibre* dans le diagramme $(P, T)$. Hors de cette courbe, la phase de plus faible $mu$ est seule stable et la transition va jusqu'au bout.
]

#remarque[
  - Pièges : oublier la contrainte $dif n_1 = - dif n_2$ (système fermé) ; se tromper de signe dans l'inégalité ; dire que $mu$ dépend de $n$ (pour un corps pur, $mu$ ne dépend que de $T$ et $P$).
  - Relance : « pourquoi l'eau liquide à $-5 degree$C sous $1$ bar finit-elle par geler ? » ($mu_"solide" < mu_"liquide"$ ; la surfusion est un état métastable).
]

#pagebreak()

= Question ouverte : la voix à l'hélium --- corrigé

#remarque[
  - Question ouverte : laisser l'élève proposer un modèle, puis le guider par les relances ci-dessous. Le cœur de la question est un *piège de raisonnement* : identifier ce qui est imposé (la fréquence ou la longueur d'onde) et par quoi.
  - Ne pas recommander l'expérience : inspirer de l'hélium pur prive de dioxygène (risque d'asphyxie).
]

#fil[Fil du raisonnement attendu][
  + *Production de la voix* (modèle « source-filtre »).
    - La *source* : les cordes vocales (plis vocaux) vibrent à la fréquence fondamentale $f_0$ ($100$ à $200$ Hz environ) et envoient dans le conduit vocal des bouffées d'air périodiques, riches en harmoniques $n f_0$.
    - Le *filtre* : le conduit vocal (du larynx aux lèvres, longueur $L approx 17$ cm) est un tube résonant. Ses résonances, les *formants*, amplifient les harmoniques proches et donnent le timbre (c'est ce qui distingue un « a » d'un « i »).
  + *Modèle du tube* : quasi fermé côté glotte (nœud de vitesse), ouvert aux lèvres (nœud de surpression), comme le tuyau d'orgue du TD. Résonances :
    $ f_n = (2 n - 1) frac(c, 4 L) $
    Dans l'air ($c approx 343$ m$dot$s$""^(-1)$) : $f_1 approx 500$ Hz, $f_2 approx 1500$ Hz, $f_3 approx 2500$ Hz. Ce sont les formants classiques d'une voyelle neutre.
  + *Célérité dans un gaz parfait* : $c = sqrt(gamma R T \/ M)$. À $20 degree$C : air $approx 343$ m$dot$s$""^(-1)$, hélium $approx 1007$ m$dot$s$""^(-1)$.
    #resultat[$ frac(c_"He", c_"air") = sqrt(frac(gamma_"He", gamma_"air") frac(M_"air", M_"He")) = sqrt(frac(5\/3, "1,4") times frac(29, 4)) approx "2,9" $]
  + *Effet sur les formants* : la géométrie du conduit ne change pas, donc les longueurs d'onde de résonance non plus. Les formants sont multipliés par $"2,9"$ : environ $1500$, $4400$ et $7400$ Hz.
  + *Effet sur la fondamentale* : $f_0$ est fixée par la mécanique des cordes vocales (masse, tension), pas par le gaz qui les entoure. Elle ne change pas.
  + *Conclusion* : la *hauteur* de la voix ne change pas ; c'est le *timbre* qui change. Les harmoniques aiguës sont renforcées, d'où une voix nasillarde perçue comme « plus aiguë » (voix de canard plutôt que voix d'enfant).
]

#fil[Le piège de raisonnement][
  - Réponse attendue de la plupart des élèves : « $f = c \/ lambda$, $c$ est multipliée par $3$, donc la voix est $3$ fois plus aiguë (environ une octave et demie) ».
  - Question de relance : « Dans $f = c \/ lambda$, qui impose quoi ? » Dans une *corde vibrante* ou un *tube résonant*, c'est la géométrie qui impose $lambda$, donc $f$ suit $c$ : vrai pour les formants. Pour une *source* qui vibre à une fréquence donnée (cordes vocales, haut-parleur), c'est $f$ qui est imposée, et c'est $lambda$ qui change avec $c$.
  - Argument de vérification : si la hauteur était multipliée par $3$, quelqu'un qui *chante* une note dans l'hélium la chanterait une octave et demie plus haut. Ce n'est pas le cas : on chante la même note, avec un timbre différent.
]

*Relances possibles.*
- *Mélange réel* : les poumons contiennent un mélange d'hélium et d'air. Pour $80 %$ d'hélium (en quantité de matière), j'obtiens $M approx 9$ g$dot$mol$""^(-1)$, $gamma approx "1,59"$ (moyenne pondérée des capacités thermiques) et $c approx 650$ m$dot$s$""^(-1)$, soit un facteur d'environ $"1,9"$ seulement.
- *Pourquoi $gamma$ ?* La compression dans l'onde sonore est adiabatique (les échanges thermiques sont trop lents à l'échelle d'une période) : $chi_S = 1 \/ (gamma P)$, et non $chi_T = 1 \/ P$.
- *Effet inverse* : avec l'hexafluorure de soufre ($M = 146$ g$dot$mol$""^(-1)$, $gamma approx "1,1"$), $c approx 135$ m$dot$s$""^(-1)$ et la voix paraît grave (formants divisés par environ $"2,5"$).
- *Pourquoi le tube est-il quasi fermé côté glotte ?* Les cordes vocales sont fermées la plus grande partie de la période : l'impédance y est très grande devant celle du conduit.

#remarque[
  Sources consultées pour l'explication (fondamentale inchangée, formants décalés) : J. Wolfe, « Speech and helium speech », UNSW (newt.phys.unsw.edu.au/jw/speechmodel.html) ; « Why does inhaling helium make one's voice sound strange? », _Scientific American_. Les valeurs numériques (célérités, formants, mélange) sont mes calculs.
]

#pagebreak()

// ============================================================
// SUJET D --- CORRIGÉ
// ============================================================
#entete("D")

#qdc[
  #rappel[Rappeler (sans démonstration) la formule de l'intensité sonore ainsi que le niveau sonore, en donnant les dimensions des grandeurs mises en jeu.]

  *Vecteur densité de courant énergétique* (admis) : $arrow(Pi) = p thin arrow(v)$, avec $p$ la surpression (Pa = kg$dot$m$""^(-1) dot$s$""^(-2)$) et $arrow(v)$ la vitesse (m$dot$s$""^(-1)$). Donc $[Pi]$ = W$dot$m$""^(-2)$ = kg$dot$s$""^(-3)$.

  *Intensité sonore* : valeur moyenne temporelle de la norme du vecteur densité de courant énergétique,
  $ I = chevron.l ||arrow(Pi)|| chevron.r quad ("W" dot "m"^(-2)) ; quad "OPPH" : I = frac(P_m^2, 2 Z) = frac(Z V_m^2, 2) $
  *Niveau d'intensité sonore* :
  #resultat[$ I_"dB" = 10 log(frac(I, I_0)), quad I_0 = 10^(-12) "W" dot "m"^(-2) $]
  $I_"dB"$ est sans dimension, exprimé en décibels ; $I_0$ est le seuil d'audibilité vers $1$ kHz.

  *Ordres de grandeur* : conversation $approx 60$ dB, seuil de douleur $approx 120$ dB. Doubler l'intensité ajoute $3$ dB.
]

#remarque[
  - Pièges : prendre $log$ népérien ; écrire $20 log$ sur l'intensité (le $20 log$ s'applique au rapport des *amplitudes* de pression) ; oublier la moyenne temporelle.
  - Relance possible : intensité à $120$ dB dans l'air, $P_m = sqrt(2 Z I) approx 30$ Pa $<< P_0$ (approximation acoustique valable).
]

= Couche anti-reflet, échographie --- corrigé

#remarque[
  - Version « oralisée » de l'exercice 8 du TD19 : la relation de la question 6 du TD est donnée, l'élève n'a pas à faire l'algèbre des conditions de passage. Le cœur de l'exercice est l'interprétation (questions 3 et 4). *À rediscuter avant la colle.*
  - Valeurs numériques recalculées (et vérifiées par un calcul matriciel de la transmission à travers la couche) : elles coïncident avec celles proposées la semaine dernière.
]

== Question 1

#rappel[Coefficient de transmission en puissance à l'interface air-muscle ; commenter.]

#etape[Formule] (QdC « coefficients de réflexion et de transmission », incidence normale) :
$ T = frac(4 Z_a Z_m, (Z_a + Z_m)^2) approx frac(4 Z_a, Z_m) quad "car" Z_a << Z_m $
#resultat[$ T approx "9,4" dot 10^(-4) approx "0,09" % quad arrow.double quad "atténuation" -10 log T approx 30 "dB" $]

#etape[Commentaire.] La quasi-totalité de l'énergie est réfléchie ($r_p = (Z_m - Z_a) \/ (Z_m + Z_a) approx +1$ : l'air voit le muscle comme une paroi rigide). Avec une couche d'air entre la sonde et la peau, l'échographie serait impossible : il faudrait de plus traverser l'interface une seconde fois pour revenir à la sonde ($T^2 approx 10^(-6)$, soit $-60$ dB).

== Question 2

=== Question 2.a)

#rappel[Ondes présentes dans les trois milieux ; conditions de passage en $z = 0$ et $z = e$, sans les résoudre.]

#etape[Ondes] (notation complexe, facteur $e^(i omega t)$ omis ; $p = plus.minus Z v$ selon le sens de propagation) :
- air ($z < 0$) : incidente seulement (pas d'onde réfléchie) : $p = p_0 e^(-i k_a z)$, $v = p \/ Z_a$ ;
- couche ($0 < z < e$) : une onde aller et une onde retour (réfléchie sur l'interface $z = e$) :
  $ p = p_+ e^(-i k_i z) + p_- e^(i k_i z), quad v = frac(p_+ e^(-i k_i z) - p_- e^(i k_i z), Z_i) $
- tissus ($z > e$) : transmise seulement : $p = p_t e^(-i k_m (z - e))$, $v = p \/ Z_m$.

#etape[Conditions de passage] : continuité de la surpression et de la vitesse (cf. QdC sur les interfaces).
- en $z = 0$ : $p_0 = p_+ + p_-$ et $p_0 \/ Z_a = (p_+ - p_-) \/ Z_i$ ;
- en $z = e$ : $p_+ e^(-i k_i e) + p_- e^(i k_i e) = p_t$ et $(p_+ e^(-i k_i e) - p_- e^(i k_i e)) \/ Z_i = p_t \/ Z_m$.

#remarque[
  Pour le colleur, obtention de la relation admise : en $z = 0$, on tire $p_+ = p_0 (1 + Z_i \/ Z_a) \/ 2$ et $p_- = p_0 (1 - Z_i \/ Z_a) \/ 2$, donc $p_- \/ p_+ = (Z_a - Z_i) \/ (Z_a + Z_i)$. En $z = e$ : $p_- \/ p_+ = e^(-2 i k_i e) (Z_m - Z_i) \/ (Z_m + Z_i)$. En égalant et en multipliant par $-1$, on obtient la relation de l'énoncé.
]

=== Question 2.b)

#rappel[À partir de $(Z_i - Z_a) \/ (Z_i + Z_a) = (Z_i - Z_m) \/ (Z_i + Z_m) e^(-2 i k_i e)$ : épaisseurs possibles et $Z_i$ ; application numérique pour $Z_i$.]

#etape[Le facteur de phase doit être réel.] Le membre de gauche et la fraction de droite sont réels (et non nuls, sinon $Z_i = Z_a$ et $Z_i = Z_m$ en même temps). Donc $e^(-2 i k_i e)$ est réel : il vaut $+1$ ou $-1$.

#etape[Le cas $+1$ est impossible.] On aurait $(Z_i - Z_a) \/ (Z_i + Z_a) = (Z_i - Z_m) \/ (Z_i + Z_m)$. Or la fonction $x |-> (Z_i - x) \/ (Z_i + x)$ est strictement décroissante : cela imposerait $Z_a = Z_m$.

#etape[Donc $e^(-2 i k_i e) = -1$] : $2 k_i e = (2 n + 1) pi$, avec $k_i = 2 pi \/ lambda_i$ :
#resultat[$ e = (2 n + 1) frac(lambda_i, 4), quad n in NN quad "(couche « quart d'onde »)" $]

#etape[Impédance.] $(Z_i - Z_a)(Z_i + Z_m) = - (Z_i - Z_m)(Z_i + Z_a)$. On développe : $Z_i^2 + Z_i Z_m - Z_a Z_i - Z_a Z_m = - Z_i^2 - Z_i Z_a + Z_m Z_i + Z_m Z_a$, soit $2 Z_i^2 = 2 Z_a Z_m$ :
#resultat[$ Z_i = sqrt(Z_a Z_m) approx "2,6" dot 10^4 "kg" dot "m"^(-2) dot "s"^(-1) $]
(moyenne géométrique des deux impédances). Avec ces deux conditions, la transmission est *totale* ($T = 1$) à la fréquence de conception.

#remarque[
  Piège : oublier de justifier que $e^(-2 i k_i e)$ est réel, ou éliminer le cas $+1$ sans argument.
]

== Question 3

#rappel[Interpréter physiquement les deux conditions à l'aide des ondes réfléchies par les interfaces $z = 0$ et $z = e$ ; analogie en optique.]

#fil[Interprétation à construire avec l'élève][
  - Deux ondes partent vers l'air : celle réfléchie directement sur la face $z = 0$, et celle qui a traversé la couche, s'est réfléchie sur la face $z = e$ et est ressortie.
  - *Condition de phase (épaisseur)* : la seconde a parcouru $2 e$ de plus, soit un déphasage $2 k_i e$. Pour $e = lambda_i \/ 4$, l'aller-retour vaut $lambda_i \/ 2$ : déphasage de $pi$, les deux ondes sont en *opposition de phase*. (Les deux coefficients de réflexion en surpression $r_1 = (Z_i - Z_a) \/ (Z_i + Z_a)$ et $r_2 = (Z_m - Z_i) \/ (Z_m + Z_i)$ sont tous deux positifs, car $Z_a < Z_i < Z_m$ : aucun déphasage supplémentaire à la réflexion.)
  - *Condition d'amplitude (impédance)* : pour que les ondes réfléchies se compensent, les deux interfaces doivent réfléchir « autant » : $r_1 = r_2$, soit $Z_i \/ Z_a = Z_m \/ Z_i$, c'est-à-dire $Z_i = sqrt(Z_a Z_m)$. Le saut d'impédance est partagé en deux sauts égaux.
  - *Où va l'énergie ?* Elle n'est pas détruite : si rien n'est réfléchi, tout est transmis aux tissus.
  - *Analogie optique* : couches antireflets des verres de lunettes et des objectifs. Couche d'épaisseur $lambda \/ (4 n)$ et d'indice $n_"couche" = sqrt(n_"air" n_"verre")$ (en optique, l'indice joue le rôle de l'impédance).
]

#remarque[
  - Honnêteté du raisonnement : ici $r_1 = r_2 approx "0,97"$ ; l'onde qui pénètre dans la couche y fait de *nombreux* allers-retours. L'argument à deux ondes ne donne que les conditions de phase et d'« équilibre » des interfaces ; c'est la somme de toutes les réflexions multiples (contenue dans la relation admise) qui annule exactement l'onde réfléchie. En optique, où les contrastes d'indice sont faibles, l'argument à deux ondes est quantitatif.
  - Lien avec le sujet A : même physique que les creux de transparence de la paroi épaisse ($e = n lambda_b \/ 2$), mais pour deux milieux extérieurs différents.
]

== Question 4

#rappel[Un matériau d'impédance $Z_i$ est-il facile à trouver ? Pourquoi un gel en échographie ? Limite d'une couche anti-reflet pour une impulsion brève ?]

#etape[Le matériau.] $Z_i approx "2,6" dot 10^4$ kg$dot$m$""^(-2) dot$s$""^(-1)$, environ $65$ fois l'air mais $60$ fois moins que l'eau. Les liquides et les solides sont au-dessus de $10^6$, les gaz vers $10^2$ à $10^3$ : il faudrait un matériau intermédiaire, très léger et très compressible (matériau très poreux). Ce n'est pas la solution retenue en pratique.

#etape[Le gel.] Il chasse l'air entre la sonde et la peau. Le gel est essentiellement de l'eau : $Z_"gel" approx "1,5" dot 10^6$, très proche de $Z_m$, d'où $T approx "0,996"$ entre gel et tissus. On ne cherche pas à adapter l'air : *on le supprime*.

#etape[Limite d'une couche anti-reflet.] La condition $e = lambda_i \/ 4$ dépend de la fréquence ($lambda_i = c_i \/ f$) : l'adaptation n'est parfaite qu'à une fréquence (et à ses multiples impairs). Une impulsion brève de durée $tau$ a un spectre de largeur $Delta f tilde 1 \/ tau$ : ses composantes éloignées de la fréquence de conception sont en partie réfléchies. On choisit la couche la plus mince ($n = 0$), dont la bande passante est la plus large.

#remarque[
  - Culture (à présenter comme telle) : dans les sondes réelles, des couches d'adaptation quart d'onde sont bien utilisées, mais entre la céramique piézoélectrique (impédance très élevée) et les tissus ; le gel assure le contact avec la peau.
  - Relance pour un 5/2 : avec $n$ grand, pourquoi la bande passante diminue-t-elle ? (le déphasage $2 k_i e$ varie d'autant plus vite avec $f$ que $e$ est grand).
]
