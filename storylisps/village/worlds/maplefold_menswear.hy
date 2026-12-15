"Ray's paper shop meets a blue tide on Maple Drive."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      shop (v.fact "maplefold-menswear")
      road (v.fact "maple-drive")
      tom (v.fact "tom-soto")
      ray (v.fact "ray-soto")
      home (v.fact "maplefold-21-maple-drive")
      stand "blue-tide-stand"
      tray "blue-tide-tray"
      window "blue-tide-window"
      boat "blue-tide-boat"
      card "blue-tide-card"
      cup "blue-tide-cup"
      water "blue-tide-water"
      cloth "blue-tide-cloth"
      stripe "blue-tide-stripe")

(assert (= (shop.one "street") road.id))
(assert (shop.allowed? "manage" tom.id))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get ray.fields "pronouns") "he")
             (in tom.id (ray.targets "parent"))))
(assert (= (get home.fields "access") "family"))

(setv entry-room road.id
      anchor-facts #("maplefold-menswear" "maple-drive" "tom-soto"
                     "ray-soto" "maplefold-21-maple-drive"))

(defn card-place [w] (at-item w card))
(defn boat-place [w] (at-item w boat))
(defn water-place [w] (at-item w water))

(defn card-state [w]
  (cond
    (in "press-card" w.story)
      "The card has been pressed on the cloth. Its blue mark is still there."
    (in "lift-card" w.story)
      "The wet card is on the stand, away from the water."
    (in "load-boat" w.story)
      "The wet card is aboard the paper boat."
    (in "spill-tide" w.story)
      "Water reached the card in the tray. Its blue mark is wet."
    (in "send-card" w.story)
      "The card is in the empty tray. The blue mark is dry."
    True "The dry card is on the stand."))

(defn boat-state [w]
  (cond
    (in "notice-stripe" w.story)
      "A blue stripe has shown up on the paper boat. The card is still aboard."
    (in "sail-boat" w.story)
      "The boat is at the paper window with the wet card aboard. Ray hasn't checked the fold yet."
    (in "load-boat" w.story)
      "The wet card is aboard the boat on the stand."
    (in "return-boat" w.story)
      "Ray has his boat. He folded it closed without putting the wet card in it."
    (in "choose-flat" w.story)
      "Ray plans to keep the boat dry; it is still on the stand."
    (in "choose-boat" w.story)
      "Ray plans to send the card by boat; the card is not aboard yet."
    True "The paper boat is on the stand."))

(defn plan-state [w]
  (cond
    (in "boat-end" w.story)
      "The boat reached the paper window with the card aboard."
    (in "flat-end" w.story)
      "The card is on the cloth and Ray has his dry boat."
    (in "choose-boat" w.story)
      "You chose the boat route with Ray."
    (in "choose-flat" w.story)
      "You chose to lift the card out and keep the boat dry."
    (in "weigh-routes" w.story)
      "Ray is waiting for your choice: send the card by boat or lift it out flat."
    (in "spill-tide" w.story)
      "The card is wet. Ray has not yet offered the two routes."
    True "Ray has not yet needed a rescue plan."))

(defn tide-state [w]
  (cond
    (in "spill-tide" w.story)
      "Ray tipped the cup into the tray. The water reached the card there."
    (in "send-card" w.story)
      "The card is in the tray, but Ray has not tipped the cup."
    True "The cup is upright and the tray is empty."))

(setv story-type
 (connected-story
  "Ray's Blue Tide"
  road.id
  "A paper boat darts across a little stand and catches against a folded window. Ray Soto catches the stand before it follows. ‘The shop is floating away,’ he says, very quietly. Tom, his father, laughs and steadies a cup. Outside Maplefold Menswear, Ray has made a shop for a parcel card. He needs a visitor to decide how the parcel will travel."
  "Play Ray's shop game and decide what to do when the parcel meets the tide."
  {"boat-end" #("blue-boat" "The card stays aboard at the paper window; a blue stripe remains on Ray's boat.")
   "flat-end" #("dry-boat" "The card rests on the cloth, and Ray holds his boat.")}

  #((Beat "hail-ray" "hail-ray" ray.id
     "Ray pushes his glasses up and gives you a quick smile. ‘You're just in time. The parcel has to reach the shop before the tide.’ He points at a card with a blue mark, then at a folded paper boat. Tom holds the stand steady with one hand. ‘I thought he was making a shop,’ he says. ‘Now it has a sea too.’"
     "Ray invited the visitor into his game."
     :pattern "hail ?thing")

    (Beat "open-game" "open-game" ray.id
     "Ray touches the little paper window. ‘This is the shop window. The real shop is behind us, but this one can go anywhere.’ The card is the parcel; the tray is the sea. Tom offers the small cup on the stand for the tide, and Ray makes a low sound like a wave. Nothing has gone into the tray yet."
     "Ray made the stand into a shop and a sea."
     :after #("hail-ray") :pattern "open the paper shop with ?thing")

    (Beat "send-card" "send-card" card
     "At your signal Ray slides the parcel card from the stand into the empty tray. It lands with a little tap, blue mark up. ‘The customer wants it at the window,’ he says. Tom raises the hair above one eye. ‘That's a long way across a dry sea.’ Ray reaches for the cup, sure that a little water will make the crossing more real."
     "Ray placed the card in the empty tray."
     :after #("open-game") :reveal #(#(card tray))
     :pattern "send ?thing across the tray")

    (Beat "spill-tide" "spill-tide" ray.id
     "Ray means to pour beside the card, but the cup tips farther than he expects. Water runs into the tray and under the parcel. ‘Oh! I only wanted a narrow sea.’ He sets the cup down in the tray. Tom sees the blue mark soften at one edge. Ray stops the game noise and looks at the wet card."
     "Ray tipped the cup; water reached the card."
     :after #("send-card") :reveal #(#(cup tray) #(water tray))
     :pattern "test the tide with ?thing")

    (Beat "weigh-routes" "weigh-routes" ray.id
     "Ray holds his hands over the tray without touching the card. ‘It could still go by boat,’ he says. ‘Or you could lift it out flat and leave the boat dry.’ He wants the parcel to reach the window, but he also likes his boat. Tom lets him explain both ways. Ray asks you to be the customer and choose."
     "Ray offered the visitor two routes for the wet card."
     :after #("spill-tide") :pattern "weigh the routes with ?thing")

    (Beat "choose-boat" "choose-boat" ray.id
     "You choose the boat. Ray's face lights up. ‘A proper crossing! I'll keep the shop window ready.’ Tom looks at the wet card and then at the paper fold. ‘Let's see what happens,’ he says. Ray does not touch either thing yet; the card remains in the tray and the boat stays on the stand, waiting for you to load it."
     "The visitor chose the boat route."
     :after #("weigh-routes") :group "parcel-route"
     :pattern "choose the boat route with ?thing")

    (Beat "load-boat" "load-boat" card
     "You lift the damp card by its dry corner and set it in the paper boat on the stand. The blue mark faces up. Ray leans close enough to see the boat settle, but he leaves its sides alone. ‘The parcel is aboard,’ he says. A little water shines at the card's lower edge where it touches the fold."
     "The visitor loaded the wet card into the boat."
     :after #("choose-boat") :reveal #(#(card boat))
     :pattern "load ?thing aboard")

    (Beat "sail-boat" "sail-boat" boat
     "You slide the boat along the stand and bring it to rest at the paper window. The card stays inside, and Ray makes a soft rushing sound for the crossing. Tom taps the window as if he were a customer waiting on the other side. ‘Delivery for the shop,’ he says. Ray reaches toward the boat, then stops to look at its fold."
     "The visitor moved the loaded boat to the paper window."
     :after #("load-boat") :reveal #(#(boat window))
     :pattern "sail ?thing to the window")

    (Beat "notice-stripe" "notice-stripe" ray.id
     "Ray points to a blue stripe spreading along the boat's inner fold. The wet mark on the card has touched the paper. ‘I didn't want a blue boat,’ he says. Tom turns the stand a little so Ray can see without lifting the parcel. Ray is quiet for a moment. Then he says, ‘It did get there. But the stripe got there too.’"
     "The wet card left a blue stripe on the boat."
     :after #("sail-boat") :reveal #(#(stripe boat))
     :pattern "show the blue fold to ?thing")

    (Beat "boat-end" "boat-end" ray.id
     "Ray leaves the parcel aboard at the window. He presses the unmarked side of the boat with one finger and studies the stripe on the other. ‘Next time the customer might ask for a dry boat,’ he says. Tom gives the paper window a little tap. ‘This customer has a parcel to collect.’ Ray smiles, though he keeps looking at the blue fold."
     "The parcel reached the window in the marked boat."
     :after #("notice-stripe") :pattern "finish the crossing with ?thing")

    (Beat "choose-flat" "choose-flat" ray.id
     "You choose to lift the card out flat and keep the boat dry. Ray looks from the tray to the window. ‘Then the customer has to come to the parcel,’ he says, and gives you a small nod, all business. Tom points to the clear part of the stand. For now the card is still wet in the tray, and the boat has not moved."
     "The visitor chose to lift the card out flat."
     :after #("weigh-routes") :group "parcel-route"
     :pattern "choose the flat route with ?thing")

    (Beat "lift-card" "lift-card" card
     "You take the card by one corner and lift it from the tray to a clear place on the stand. A drop stays behind in the tray. Ray watches the blue mark without putting the boat near it. ‘The parcel has come ashore,’ he says. Tom moves his hand away from the stand to give you room, and the boat remains dry beside the window."
     "The visitor lifted the wet card onto the stand."
     :after #("choose-flat") :reveal #(#(card stand))
     :pattern "lift ?thing clear")

    (Beat "return-boat" "return-boat" ray.id
     "Ray picks up the boat and folds its sides together. He holds it by the dry end, away from the card. ‘It can wait for another parcel,’ he says. Tom asks whether the customer minds coming to the stand instead of the window. Ray gives you a quick look of hope. The boat is in his hand; the damp card is still on the stand."
     "Ray picked up and holds the dry boat."
     :after #("lift-card") :reveal #(#(boat ray.id))
     :pattern "return the dry boat to ?thing")

    (Beat "press-card" "press-card" card
     "You slide the card onto the folded cloth and press its dry corner gently. Tom holds the cloth still while Ray watches. The wet shine grows less, although the blue mark has spread at its edge. ‘The customer can see the address again,’ Ray says. He keeps the boat in his hand, and the card remains on the cloth rather than going back into it."
     "The visitor pressed the card on the cloth."
     :after #("return-boat") :reveal #(#(card cloth))
     :pattern "press ?thing on the cloth")

    (Beat "flat-end" "flat-end" ray.id
     "Ray comes around to your side of the stand and acts the customer. He bends to read the blue mark on the card, then gives a little bow. ‘My parcel! I had to walk, but here it is.’ Tom smiles at the boat in Ray's hand. Ray leaves the card on the cloth and begins to imagine what the next parcel might contain."
     "The card remains on the cloth while Ray holds the boat."
     :after #("press-card") :pattern "finish the collection with ?thing")

    (Beat "clock-talk" "clock-talk" tom.id
     "Tom glances toward Maplefold Menswear. ‘I work there,’ he says. ‘Inside, I can hear the clock when it's quiet.’ His voice is bright, but he keeps it low enough for Ray to continue speaking. ‘A shop doesn't usually travel by sea. I rather like that this one can.’ He smiles at Ray's paper window without moving any of the things on the stand."
     "Tom described the shop where he works."
     :after #("hail-ray") :pattern "ask ?thing about the clock")

    (Beat "shop-talk" "shop-talk" tom.id
     "Tom says the real shop has a wide window and a wooden wall. ‘I measure things there. Ray's shop seems to sell a journey instead.’ He watches Ray for a moment, then adds, ‘I won't decide the price. The person running the shop is much better at making up that part.’ Ray hears him and lifts his chin, pleased to be given the job."
     "Tom compared his work with Ray's game."
     :after #("hail-ray") :pattern "ask ?thing about the real shop")

    (Beat "name-talk" "name-talk" ray.id
     "‘The Blue Tide Shop,’ Ray says when you ask its name. He says it once more, more softly, as if trying the sound against the paper window. ‘It can sell a parcel to anyone who can find it.’ Tom asks whether a boat can be a customer. Ray thinks hard. ‘Only if it has somewhere to keep what it pays with.’"
     "Ray named his paper shop."
     :after #("open-game") :pattern "ask ?thing to name the shop")

    (Beat "customer-talk" "customer-talk" ray.id
     "Ray explains that the customer can ask for a parcel but cannot tell the sea what to do. ‘The sea might listen,’ he says, ‘but it might be busy.’ Tom makes a low rushing sound and Ray laughs. The customer gets to make choices too, Ray says. He likes it when another person can change how his game goes."
     "Ray explained the visitor's part in the game."
     :after #("open-game") :pattern "ask ?thing about the customer")

    (Beat "paper-talk" "paper-talk" tom.id
     "Tom remembers seeing the water reach the card. ‘Paper can take a little while to dry,’ he says. ‘That blue edge changed as soon as it got wet.’ He doesn't claim to know what a customer would want. ‘Ray made the boat, and you have the parcel to think about. I can hold the cloth if you need another hand.’"
     "Tom offered a hand with the cloth."
     :after #("spill-tide") :pattern "ask ?thing about the wet paper")

    (Beat "mistake-talk" "mistake-talk" ray.id
     "‘I thought the cup would stop sooner,’ Ray says. He shows you the small space he meant to fill, holding a finger and thumb close together. ‘Then it went all the way under the card.’ Tom doesn't laugh at that. Ray looks at his own fingers and opens them wider. ‘That was a much bigger tide than I planned.’"
     "Ray described the tide he had meant to make."
     :after #("spill-tide") :pattern "ask ?thing about the big tide"))

  :rooms [road.id shop.id home.id]
  :closed [home.id]
  :cast {ray.id road.id tom.id road.id}
  :props {stand road.id tray stand window stand boat stand card stand
          cup stand cloth stand water None stripe None}
  :local
  {stand (Entity "feature" "the little stand" #("stand")
           "A little stand holds Ray's paper shop beside the public path.")
   tray (Entity "feature" "the shallow tray" #("tray")
          "A shallow tray is Ray's sea.")
   window (Entity "feature" "the paper window" #("window")
            "A folded paper window stands on the little stand.")
   boat (Entity "feature" "the paper boat" #("boat")
          "A folded paper boat has room for a small card.")
   card (Entity "feature" "the parcel card" #("card" "parcel")
          "A small card has a blue mark on one side.")
   cup (Entity "feature" "the small cup" #("cup")
         "A small cup makes a useful tide for a shallow tray.")
   water (Entity "feature" "the tide water" #("water" "tide")
           "A little water in Ray's game.")
   cloth (Entity "feature" "the folded cloth" #("cloth")
           "A folded cloth rests on the stand.")
   stripe (Entity "feature" "the blue stripe" #("stripe")
            "A blue stripe marks the inner fold of the paper boat.")}
  :fixtures [stand tray window boat card cup cloth water stripe]
  :open-holders {stand "on" tray "in" window "on" boat "in" cloth "on"}
  :aliases {ray.id #("ray") tom.id #("tom")}
  :answers {"where is the card" card-place
            "where is the boat" boat-place
            "where is the water" water-place
            "what happened to the card" card-state
            "what happened to the boat" boat-state
            "what is the plan" plan-state
            "what happened to the tide" tide-state}
  :village v))

(setv common
 #("hail ray"
   "where is the card"
   "where is the boat"
   "open the paper shop with ray"
   "where is the card"
   "send parcel card across the tray"
   "where is the card"
   "where is the water"
   "what happened to the tide"
   "test the tide with ray"
   "where is the water"
   "what happened to the tide"
   "what happened to the card"
   "weigh the routes with ray"
   "what is the plan"))

(setv boat-route
 #("choose the boat route with ray"
   "what is the plan"
   "where is the card"
   "where is the boat"
   "load parcel card aboard"
   "where is the card"
   "where is the boat"
   "what happened to the boat"
   "sail paper boat to the window"
   "where is the card"
   "where is the boat"
   "what happened to the boat"
   "show the blue fold to ray"
   "what happened to the boat"
   "finish the crossing with ray"))

(setv flat-route
 #("choose the flat route with ray"
   "what is the plan"
   "where is the card"
   "where is the boat"
   "lift parcel card clear"
   "where is the card"
   "where is the boat"
   "return the dry boat to ray"
   "where is the card"
   "where is the boat"
   "what happened to the boat"
   "press parcel card on the cloth"
   "where is the card"
   "what happened to the card"
   "finish the collection with ray"))

(setv walkthroughs
 {"boat-end" (+ common boat-route)
  "flat-end" (+ common flat-route)})

(setv optional-common
 #("hail ray"
   "ask tom about the clock"
   "ask tom about the real shop"
   "open the paper shop with ray"
   "ask ray to name the shop"
   "ask ray about the customer"
   "where is the card"
   "send parcel card across the tray"
   "where is the card"
   "where is the water"
   "test the tide with ray"
   "where is the water"
   "ask tom about the wet paper"
   "ask ray about the big tide"
   "weigh the routes with ray"))

(setv optional-walkthroughs
 {"boat-end" (+ optional-common boat-route)
  "flat-end" (+ optional-common flat-route)})
