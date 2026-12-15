"Clap chooses the cloth, and Suri sees what Sacha missed."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv
  v (Village)
  marker (v.fact "primrose-cake-shop-order-spike-location-marker")
  shop (v.fact "primrose-cake-shop")
  spike (v.fact "primrose-cake-shop-order-spike")
  road (v.fact "primrose-road")
  sacha (v.fact "sacha-noel")
  suri (v.fact "suri-noel")
  shelf "spike-try-high-shelf"
  clap "spike-try-clap"
  mat "spike-try-mat"
  cloth "spike-try-cloth"
  tray "spike-try-tray"
  basket "spike-try-basket")

(assert (and (= (marker.one "owner") shop.id)
             (= (marker.one "kept-at") spike.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")
             (marker.allowed? "shift" sacha.id)
             (marker.allowed? "lend" sacha.id)))
(assert (and (= (get shop.fields "access") "public")
             (= (get spike.fields "setting") "inside")
             (= (spike.one "building") shop.id)
             (= (shop.one "street") road.id)))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get suri.fields "pronouns") "she")
             (= (get suri.fields "age") 3)
             (in sacha.id (suri.targets "parent"))
             (in "primrose-clap" (sacha.targets "pets"))))
(assert (= (road.attribute "access") "open"))

(setv
  entry-room road.id
  anchor-facts #("primrose-cake-shop-order-spike-location-marker"
                 "primrose-cake-shop" "primrose-cake-shop-order-spike"
                 "primrose-road" "sacha-noel" "suri-noel"))

(defn marker-place [w]
  (if (= (.get w.positions marker.id) shelf)
    "The marker is on the high shelf at the Order Spike, inside the shop."
    (at-item w marker.id)))

(defn cloth-place [w] (at-item w cloth))
(defn clap-place [w] (at-item w clap))

(defn suri-notice [w]
  (if (in "small-difference" w.story)
    "Suri saw that the brown oval by Clap was a fold in the cloth, not the wooden marker."
    (if (in "notice-clap" w.story)
      "Suri has seen Clap go to the cloth. She hasn't yet explained the brown oval."
      "Suri hasn't yet had a chance to show you where Clap is going.")))

(defn next-try [w]
  (cond
    (in "tray-end" w.story)
      (+ "Sacha chose the tray try. " (marker-place w))
    (in "hand-end" w.story)
      (+ "Sacha chose the hand try and lent you the marker. " (marker-place w))
    (in "tray-marker" w.story)
      (+ "The tray try is ready. " (marker-place w))
    (in "lend-marker" w.story)
      (+ "The hand try is ready. " (marker-place w))
    (in "choose-tray" w.story)
      (+ "The tray is the chosen place; the choice alone didn't move the marker. " (marker-place w))
    (in "choose-hand" w.story)
      (+ "The hand is the chosen place; the choice alone didn't move the marker. " (marker-place w))
    (in "compare-places" w.story)
      "Sacha and Suri have compared the tray with a hand. They haven't chosen either for the next try."
    True
      "The next try hasn't been chosen yet."))

(defn sacha-learning [w]
  (cond
    (in "small-difference" w.story)
      "Sacha learned from Suri that the oval they saw was cloth. Clap went to the cloth; that didn't show that Clap had chosen the marker."
    (in "point-cloth" w.story)
      "Sacha has looked again at the cloth, but Suri hasn't yet explained what she saw."
    (in "notice-clap" w.story)
      "Sacha thought they saw the marker beside Clap."
    True
      "Sacha is watching Clap and hasn't yet made a claim about the brown oval."))

(setv story-type
  (connected-story
    "Suri and the Brown Oval"
    road.id
    "Outside Primrose Cake Shop, Clap turns away from Sacha and heads straight for a folded cloth. Suri follows with one small step. Sacha squints at a brown oval beside the fold. ‘Is that the marker?’ they ask. The shop's order marker should be inside, at the Order Spike. Sacha had wanted to try a clear way to show where an order can wait."
    "Help Suri show Sacha what Clap chose, then prepare a different way to show the order marker."
    {"tray-end" #("marker-on-tray" "The wooden marker remains visible on the tray outside the shop.")
     "hand-end" #("marker-in-hand" "You hold the borrowed marker outside the shop.")}
    #(
      (Beat "notice-clap" "notice-clap" suri.id
        "Clap passes Sacha and goes to the edge of the mat, right beside the cloth. Suri points. ‘Clap there!’ she says, bright with surprise. Sacha bends to see the brown oval by the fold. ‘I thought the marker was inside,’ they say. ‘Has Clap found it out here?’ Suri shakes her head, but Sacha is still looking at the mat."
        "Clap chose the cloth, and Sacha thought a brown oval was the marker."
        :reveal #(#(clap mat))
        :pattern "notice clap with ?thing")

      (Beat "point-cloth" "point-cloth" sacha.id
        "You point to the fold without disturbing Clap. Sacha moves a little to one side, and the brown shape changes as the cloth lifts in the air. ‘Oh,’ they say. ‘I saw an oval and jumped to the wrong thing.’ From here they can see the cloth, but they still want to know exactly what Suri noticed from her lower view."
        "Sacha looked again at the changing fold."
        :after #("notice-clap")
        :pattern "point out the cloth to ?thing")

      (Beat "small-difference" "small-difference" suri.id
        "Suri crouches and points to the brown edge. ‘Cloth, not wood,’ she says. She opens her hand to show the shape, then points toward the shop. Sacha follows her finger. ‘You're right. I haven't brought the marker out at all.’ Suri smiles at being heard. Clap stays beside the cloth, with no interest in Sacha's pointing hand."
        "Suri corrected Sacha: the oval was a fold of cloth."
        :after #("point-cloth")
        :pattern "hear the small difference from ?thing")

      (Beat "fetch-marker" "fetch-marker" sacha.id
        "Sacha goes inside to the Order Spike and comes back with the small wooden marker in their hand. It is brown, oval and plain, with a round edge. ‘This is the one,’ they say, showing it to Suri. ‘The shop owns it, and I can shift it. I won't leave it where the cloth can hide it.’"
        "Sacha brought the shop's marker from its high shelf."
        :after #("small-difference")
        :reveal #(#(marker.id sacha.id))
        :pattern "ask ?thing for the marker")

      (Beat "test-view" "test-view" sacha.id
        "Sacha holds the marker up by one edge. ‘I wanted a clear place to show where an order can wait,’ they say. ‘I thought I could tell what was there at a glance. I was wrong about that fold.’ They would like the next try to give Suri a good view too, rather than relying on one quick look."
        "Sacha wants a clearer view for the next try."
        :after #("fetch-marker")
        :pattern "test the view with ?thing")

      (Beat "compare-places" "compare-places" suri.id
        "Suri points first to the tray and then to your hand. ‘There. Or there,’ she says. The tray is clear, while the cloth is still on the mat. Sacha thinks either a raised tray or a hand could show the marker, but wants the cloth moved before the try. Suri waits for you to help choose; the marker stays with Sacha."
        "Suri suggested the tray or a hand for the next try."
        :after #("test-view")
        :pattern "compare the places with ?thing")

      (Beat "choose-tray" "choose-tray" sacha.id
        "You point to the tray. Sacha nods. ‘Let's try a place that stays still, then we can both step back and see it.’ Suri taps the air over the tray without touching it. Sacha keeps the marker in their hand for now and asks you to move the cloth to the basket before they set the marker down."
        "The tray was chosen, but the marker has not moved."
        :after #("compare-places")
        :group "marker-choice"
        :pattern "choose the tray with ?thing")

      (Beat "basket-cloth" "basket-cloth" cloth
        "You lift the cloth by its free edge and lay it in the basket. The fold opens as it leaves the mat, and the brown oval disappears. Clap remains at the edge of the mat. Suri looks into the basket and says, ‘All cloth!’ The tray is clear, and Sacha still holds the wooden marker."
        "You moved the cloth from the mat to the basket."
        :after #("choose-tray")
        :reveal #(#(cloth basket))
        :pattern "lift the cloth to the basket with ?thing")

      (Beat "tray-marker" "tray-marker" sacha.id
        "Sacha lays the marker flat on the tray. Its plain brown face is easy to see against the light surface, and the cloth is in the basket rather than beside it. Suri leans toward the tray, then steps back. ‘Wood,’ she says. Sacha grins. ‘Yes. Now let's see it from where we were standing before.’"
        "Sacha placed the marker on the tray."
        :after #("basket-cloth")
        :reveal #(#(marker.id tray))
        :pattern "set the marker on the tray with ?thing")

      (Beat "tray-view" "tray-view" suri.id
        "You and Suri take a few steps back along the paving. She points at the tray and says, ‘There!’ Sacha stays near the shop and asks whether she means the wood or the cloth. Suri points first to the marker, then to the basket. The two are in different places, and she can see which is which from here."
        "Suri identified the marker on the tray from farther back."
        :after #("tray-marker")
        :pattern "check the tray view with ?thing")

      (Beat "tray-end" "tray-end" sacha.id
        "Sacha joins you and looks toward the tray. ‘A clear place, and a second look,’ they say softly. Suri points at the marker once more, then turns toward Clap. The marker stays on the tray for this try; Sacha can take it back inside later. The cloth rests in the basket, away from the plain face of the marker."
        "The tray try ends with the marker on the tray."
        :after #("tray-view")
        :pattern "finish the tray try with ?thing")

      (Beat "choose-hand" "choose-hand" sacha.id
        "You offer an open hand. Sacha considers it and says, ‘I can lend it to you for the try. Suri can tell us what she sees from her height.’ They don't pass the marker over yet. The cloth needs another place first, so it won't make the same brown fold next to Clap while you look."
        "The hand was chosen, but Sacha still holds the marker."
        :after #("compare-places")
        :group "marker-choice"
        :pattern "choose the hand with ?thing")

      (Beat "tray-cloth" "tray-cloth" cloth
        "You lift the cloth from the mat and spread it across the tray. The brown fold opens into a long strip. Clap stays by the mat, watching the movement. Suri points at the strip. ‘Big cloth,’ she says. The basket remains empty, and Sacha keeps the little wooden marker in their hand while you make room."
        "You moved the cloth from the mat to the tray."
        :after #("choose-hand")
        :reveal #(#(cloth tray))
        :pattern "spread the cloth on the tray with ?thing")

      (Beat "lend-marker" "lend-marker" sacha.id
        "Sacha places the small marker in your open hand. ‘Just for this try,’ they say. The wood feels smooth, and the round edge rests against your fingers. Suri studies it from below, then looks at the long cloth on the tray. You can hold the marker where she asks; Sacha watches rather than taking it back."
        "Sacha lent you the actual wooden marker."
        :after #("tray-cloth")
        :reveal #(#(marker.id "pack"))
        :pattern "borrow the marker from ?thing")

      (Beat "hand-view" "hand-view" suri.id
        "Suri raises her hand a little. You hold the marker where she points, away from the long cloth. ‘Wood here,’ she says, then turns and points at the tray. ‘Cloth there.’ Sacha crouches beside her to share her view. From that height the marker is clear in your hand, with the cloth spread behind and to one side."
        "Suri directed the height and identified the borrowed marker."
        :after #("lend-marker")
        :carry #(marker.id)
        :pattern "show the marker low to ?thing")

      (Beat "hand-end" "hand-end" sacha.id
        "Sacha stands and offers Suri a hand. ‘I wouldn't have picked that height by myself,’ they say. Suri gives you a quick smile and points to Clap. You still hold the borrowed marker; Sacha asks for it back when the try is over. The cloth stays spread on the tray, its long shape quite different from the wood."
        "The hand try ends with the visitor holding the borrowed marker."
        :after #("hand-view")
        :carry #(marker.id)
        :pattern "finish the hand try with ?thing")

      (Beat "ask-first-look" "ask-first-look" sacha.id
        "‘I only saw the brown edge for a moment,’ Sacha says. ‘I knew the marker was meant to be inside, but I thought someone might have brought it out.’ They smile at Suri. ‘She was nearer the mat than I was. She saw the edge lead straight into the rest of the cloth.’ Suri makes a little oval with her fingers."
        "Sacha explained the mistaken first look."
        :after #("small-difference")
        :pattern "ask ?thing about the first look")

      (Beat "ask-clap" "ask-clap" suri.id
        "Suri points toward the place where Clap went. ‘Clap chose cloth,’ she says. Sacha adds, ‘We saw Clap go there. We don't know what Clap wanted from it.’ Suri nods and makes a soft sound to get Clap's attention. She doesn't ask Clap to repeat the choice, and Sacha doesn't move the pet for her."
        "Suri described Clap's earlier choice."
        :after #("small-difference")
        :pattern "ask ?thing about clap")

      (Beat "ask-shelf" "ask-shelf" sacha.id
        "Sacha describes the high shelf at the Order Spike. ‘That's where the marker is kept. It belongs to the shop, not to me, but I'm allowed to shift it and lend it.’ They show Suri an oval with a finger in the air. ‘It's plain on both sides. There isn't a picture to help us tell it from a distance.’"
        "Sacha described the marker and its usual shelf."
        :after #("fetch-marker")
        :pattern "ask ?thing about the shelf")

      (Beat "ask-height" "ask-height" suri.id
        "Suri puts her hand low, then a little higher. ‘Here,’ she says, and looks up at you. Sacha crouches to share her view. From down there, the edge of the tray and a hand can make different shapes against the road. ‘Let her tell us what she sees,’ Sacha says. Suri raises her hand again, pleased with the question."
        "Suri showed the height from which she wants to look."
        :after #("compare-places")
        :pattern "ask ?thing about her view")

      (Beat "ask-order" "ask-order" sacha.id
        "‘A marker can show a place, but it can't tell me whether someone can actually see that place,’ Sacha says. ‘I want to find that out before an order is waiting here.’ They glance toward Suri. ‘And next time I see a brown oval, I'll ask her what she sees before I say what it is.’ Suri laughs at the oval in their hands."
        "Sacha explained why the view matters for an order."
        :after #("compare-places")
        :pattern "ask ?thing about the order")
    )
    :rooms [road.id spike.id shop.id]
    :cast {sacha.id road.id suri.id road.id}
    :props {marker.id shelf
            shelf spike.id
            clap road.id
            mat road.id
            cloth mat
            tray road.id
            basket road.id}
    :local {shelf (Entity "feature" "the high shelf" #("high shelf" "shelf")
                    "The high shelf at the Order Spike is kept by the shop.")
            clap (Entity "feature" "Clap" #("clap")
                   "Clap is Sacha's pet.")
            mat (Entity "feature" "the small mat" #("mat")
                  "A small mat lies on the paving outside the shop.")
            cloth (Entity "feature" "the brown cloth" #("cloth")
                    "A brown cloth can fold into a small oval or spread into a long strip.")
            tray (Entity "feature" "the light tray" #("tray")
                   "A light tray stands outside the shop, with a flat surface.")
            basket (Entity "feature" "the open basket" #("basket")
                     "An open basket stands near the mat.")}
    :details {road.id "The paving runs past the wide window of Primrose Cake Shop."
              spike.id "The Order Spike is inside the shop. A high shelf stands above the public counter."
              shop.id "The cake shop has a wide window and a high front step."
              sacha.id "Sacha speaks softly and watches Suri with a quick smile."
              suri.id "Suri has gray curls and a bright voice."
              marker.id "A small, plain, brown wooden oval with a round edge."}
    :aliases {sacha.id #("sacha") suri.id #("suri")
              marker.id #("marker" "order marker")}
    :fixtures [marker.id shelf clap mat cloth tray basket]
    :open-holders {mat "on" tray "on" basket "in"}
    :answers {"where is the marker" marker-place
              "where is the cloth" cloth-place
              "where is clap" clap-place
              "what did suri notice" suri-notice
              "what is the next try" next-try
              "what did sacha learn" sacha-learning}
    :village v))

(setv common
  #("notice clap with suri"
    "where is clap"
    "point out the cloth to sacha"
    "what did suri notice"
    "hear the small difference from suri"
    "what did suri notice"
    "where is the marker"
    "ask sacha for the marker"
    "where is the marker"
    "test the view with sacha"
    "compare the places with suri"))

(setv walkthroughs
  {"tray-end"
    (+ common
      #("what is the next try"
        "choose the tray with sacha"
        "what is the next try"
        "where is the cloth"
        "lift the cloth to the basket with cloth"
        "where is the cloth"
        "where is the marker"
        "set the marker on the tray with sacha"
        "where is the marker"
        "check the tray view with suri"
        "finish the tray try with sacha"))
   "hand-end"
    (+ common
      #("what is the next try"
        "choose the hand with sacha"
        "what is the next try"
        "where is the cloth"
        "spread the cloth on the tray with cloth"
        "where is the cloth"
        "where is the marker"
        "borrow the marker from sacha"
        "where is the marker"
        "show the marker low to suri"
        "finish the hand try with sacha"))})

(setv optional-walkthroughs
  {"tray-end"
    (+ common
      #("ask sacha about the first look"
        "ask suri about clap"
        "ask sacha about the shelf"
        "ask suri about her view"
        "ask sacha about the order"
        "choose the tray with sacha"
        "where is the cloth"
        "lift the cloth to the basket with cloth"
        "where is the cloth"
        "where is the marker"
        "set the marker on the tray with sacha"
        "where is the marker"
        "check the tray view with suri"
        "finish the tray try with sacha"))
   "hand-end"
    (+ common
      #("choose the hand with sacha"
        "where is the cloth"
        "spread the cloth on the tray with cloth"
        "where is the cloth"
        "where is the marker"
        "borrow the marker from sacha"
        "where is the marker"
        "show the marker low to suri"
        "ask sacha about the first look"
        "ask suri about clap"
        "ask sacha about the shelf"
        "ask suri about her view"
        "ask sacha about the order"
        "finish the hand try with sacha"))})
