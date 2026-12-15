"Jay's paper boat finds two ways across Nettle End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "coppermead-27-nettle-end")
      street (v.fact "nettle-end")
      mika (v.fact "mika-north")
      jay (v.fact "jay-north")
      dock "nettle-boat-near-dock"
      river "nettle-boat-river"
      landing "nettle-boat-far-dock"
      boat "nettle-boat-paper-boat"
      star "nettle-boat-paper-star"
      ticket "nettle-boat-price-ticket")

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") street.id))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get jay.fields "pronouns") "they")))
(assert (and (in jay.id (home.targets "residents"))
             (in mika.id (jay.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("coppermead-27-nettle-end" "nettle-end"
                     "mika-north" "jay-north"))

(defn boat-place [w] (at-item w boat))
(defn star-place [w] (at-item w star))

(defn crossing-state [w]
  (if (in "try-crossing" w.story)
    "Jay pushed the boat onto the blue cloth. The star slipped off; the cloth caught it."
    "Jay has not yet tried to push the boat across the cloth."))

(defn plan-state [w]
  (cond
    (in "ferry-end" w.story) "The ferry has reached the far dock."
    (in "shop-end" w.story) "The boat is a shop counter at the near dock."
    (in "choose-ferry" w.story) "You chose the ferry. The choice itself did not move the boat."
    (in "choose-shop" w.story) "You chose the shop. The choice itself did not move the boat."
    True "Jay has offered you a part in the game, but no route has been chosen."))

(defn boat-load [w]
  (setv star-on (= (.get w.positions star) boat)
        ticket-on (= (.get w.positions ticket) boat))
  (cond
    (and star-on ticket-on) "The paper star and the price ticket are on the boat."
    star-on "The paper star is on the boat."
    ticket-on "The price ticket is on the boat. The star is somewhere else."
    True "Neither the star nor the price ticket is on the boat."))

(setv story-type
  (connected-story
    "Jay's Boat and the Song Shop"
    street.id
    "A paper star flies off a boat and catches against Jay's boot. ‘My passenger!’ Jay cries. Mika bends to help, but Jay quickly picks the star up first and laughs. Outside 27 Nettle End, a blue cloth lies between two small boxes on the paving. Jay puts the star back on the folded boat and asks whether you can be the pilot."
    "Join Jay's game and decide what the paper boat will become."
    {"ferry-end" #("star-across" "The star has a landing on the far side.")
     "shop-end" #("song-shop" "The little shop is open at the near dock.")}
    #(
      (Beat "answer-call" "answer-call" jay.id
        "Jay holds out both hands as if they are calling across a great stretch of water. ‘Pilot, are you there? My boat can carry one very important star.’ Their blue eyes are bright behind their glasses. The star rests on the boat's flat paper deck. Mika stands beside the cloth, trying not to laugh at the size of the journey."
        "Jay offered you the part of pilot."
        :pattern "answer the pilot call from ?thing")

      (Beat "try-crossing" "try-crossing" jay.id
        "Jay gives the boat a push from the near box. ‘It'll slide all the way,’ they say. Instead, the paper catches on a fold in the cloth. The boat stops in the middle, and the star slips off onto the blue cloth. Jay looks at it. ‘Oh. My boat is better at stopping than going.’ Mika's hand hovers, but they wait for you."
        "Jay's push stopped the boat and sent the star onto the cloth."
        :after #("answer-call")
        :reveal #(#(boat river) #(star river))
        :pattern "test the crossing with ?thing")

      (Beat "rescue-star" "rescue-star" star
        "You lift the paper star from the cloth by one point. It has a soft crease but is still in one piece. Jay holds the near box steady while you set the star on it, clear of the boat. ‘The passenger can wait here,’ they say. Mika gives the cloth a gentle tap; the fold that caught the boat is still visible."
        "You moved the star from the cloth to the near dock."
        :after #("try-crossing")
        :reveal #(#(star dock))
        :pattern "rescue ?thing from the river")

      (Beat "hear-mika" "hear-mika" mika.id
        "Mika crouches beside the blue cloth, their hair in a woven strand falling forward. ‘I thought the boat would slide too,’ they say quietly. They press the fold with one finger, then let it spring up again. ‘It isn't a flat floor.’ Jay wants to send the star somewhere important. Mika would rather find a way that does not crease it again."
        "Mika noticed the fold and wants the star kept whole."
        :after #("rescue-star")
        :pattern "study the fold with ?thing")

      (Beat "accept-job" "accept-job" jay.id
        "Jay offers you an imaginary hat. ‘The pilot gets to decide,’ they say. ‘We can carry the boat across and give the star a landing. Or the boat can be a shop counter, and the star can be the first thing on show.’ Mika asks what a star costs. Jay grins. ‘That's for the shopkeeper to find out.’"
        "Jay gave you the choice of a ferry or a shop."
        :after #("hear-mika")
        :pattern "accept the pilot job from ?thing")

      (Beat "choose-ferry" "choose-ferry" jay.id
        "You choose the ferry. Jay raises an arm toward the far box. ‘A long journey, then! I'll tell the passenger when to hold on.’ Mika asks whether the boat will go over or along the cloth. You suggest carrying it over the fold. Jay nods, and makes a low sound like a boat's horn. Nothing has moved yet."
        "You chose to carry the ferry across."
        :after #("accept-job") :group "boat-plan"
        :pattern "choose the ferry with ?thing")

      (Beat "lift-ferry" "lift-ferry" jay.id
        "You lift the paper boat from the blue cloth and hold it in both hands. Jay watches the pointed ends wobble. ‘That's a very good sea,’ they tell the cloth. ‘But this boat needs a pilot with hands.’ Mika shifts back to give you room beside the boxes. The star waits on the near dock, where you left it."
        "You lifted the boat from the cloth."
        :after #("choose-ferry")
        :reveal #(#(boat "pack"))
        :pattern "lift the ferry with ?thing")

      (Beat "load-ferry" "load-ferry" jay.id
        "Jay points to the star. You take it from the near box and settle it on the flat deck of the boat you are holding. One point hangs over the edge, so you turn it a little. ‘Room for everyone,’ Jay says, although there is only one passenger. Mika watches the paper settle and keeps their hands at their sides."
        "You placed the star on the carried boat."
        :after #("lift-ferry") :carry #(boat)
        :reveal #(#(star boat))
        :pattern "load the passenger with ?thing")

      (Beat "land-ferry" "land-ferry" jay.id
        "You carry the boat over the fold and lower it onto the far box. The star stays on its deck. Jay makes the horn sound again, this time very softly, and puts a finger beside the box for a landing stage. ‘Welcome,’ they tell the star. Mika leans close enough to see its little crease without touching it."
        "You landed the boat with its star on the far dock."
        :after #("load-ferry") :carry #(boat)
        :reveal #(#(boat landing))
        :pattern "land the ferry with ?thing")

      (Beat "ferry-end" "ferry-end" mika.id
        "Jay gives the star an imaginary bow from the other side of the cloth. ‘You made it across.’ The paper boat and its passenger remain on the far box. Mika looks down at their boots, then speaks in their quiet voice. ‘I think my boots would like tickets too.’ Jay considers them. ‘They'll have to come one at a time.’"
        "The ferry reached the far dock."
        :after #("land-ferry")
        :pattern "welcome the passenger with ?thing")

      (Beat "choose-shop" "choose-shop" jay.id
        "You choose the shop. Jay looks at the little boat and then at the near box. ‘A boat shop? No, a shop made out of a boat!’ Mika asks whether there will be anything to buy. Jay points to the star and gives you a nod with a straight face. For the moment, the boat stays on the cloth and the star stays on the box."
        "You chose to make the boat into a shop counter."
        :after #("accept-job") :group "boat-plan"
        :pattern "choose the shop with ?thing")

      (Beat "turn-counter" "turn-counter" jay.id
        "You lift the boat off the cloth and turn it over on the near box. Its broad paper bottom makes a small counter. Jay holds the box while you find a place where the boat will stay. ‘That end can be the door,’ they say, pointing to one sharp fold. Mika peers at the other end. ‘A very narrow door.’"
        "You turned the boat over on the near dock."
        :after #("choose-shop")
        :reveal #(#(boat dock))
        :pattern "turn the counter with ?thing")

      (Beat "display-star" "display-star" jay.id
        "You pick up the star from beside the boat and set it on the turned paper bottom. Jay moves their hand over it like a shop awning, then takes the hand away so everyone can see. ‘Our first thing for sale,’ they say. Mika asks whether the star knows. Jay leans close. ‘It says yes, if it can stay on show.’"
        "You placed the star on the boat counter."
        :after #("turn-counter")
        :reveal #(#(star boat))
        :pattern "display the star with ?thing")

      (Beat "price-star" "price-star" jay.id
        "Jay tears a small piece from their own spare paper and writes ONE SONG on it. You lay the ticket beside the star on the boat counter. ‘A whole song?’ Mika asks. Jay thinks for a moment. ‘A short one. We don't want the queue to get tired.’ The ticket and the star fit together on the little paper surface."
        "You placed Jay's song ticket beside the star."
        :after #("display-star")
        :reveal #(#(ticket boat))
        :pattern "price the star with ?thing")

      (Beat "shop-end" "shop-end" mika.id
        "Mika hums two small notes and stops. Jay waits with a hand to their ear. ‘Is that the whole song?’ Mika looks at the star on its paper counter. ‘It's the part my boots know.’ Jay accepts it and leaves the star on show, beside the ticket. Mika's boots remain on the paving, just outside the very narrow shop door."
        "Jay opened the shop and accepted Mika's short song."
        :after #("price-star")
        :pattern "visit the song shop with ?thing")

      (Beat "ask-star" "ask-star" jay.id
        "Jay shows you how they made the star from a scrap of paper, folding each point against a thumbnail. ‘It's not a real passenger,’ they say, ‘but it can still have a good day.’ They like the point that is a little shorter than the others. ‘That one can be its nose. Stars must need noses when they eat.’"
        "Jay described their paper star."
        :after #("answer-call")
        :pattern "ask ?thing about the star")

      (Beat "ask-home" "ask-home" mika.id
        "Mika glances toward the white trim of their home. ‘Jay asked for somewhere wide enough for a sea,’ they say. ‘The paving seemed easier than our floor today.’ Their quick smile returns. Jay says a sea ought to have room for a boat to turn around. Mika looks at the paper boat and says, ‘A small sea, then.’"
        "Mika explained why the game is outside."
        :after #("answer-call")
        :pattern "ask ?thing about the sea")

      (Beat "ask-mistake" "ask-mistake" jay.id
        "Jay remembers the first push and looks at the cloth, thinking. ‘I thought the boat would go straight. I didn't see that fold until it stopped.’ They put a finger in the air and draw the path they had expected. ‘The star went a different way from the boat. That was the part I didn't plan.’"
        "Jay explained what surprised them about the push."
        :after #("try-crossing")
        :pattern "ask ?thing about the first push")

      (Beat "ask-witness" "ask-witness" mika.id
        "Mika describes what they saw when Jay pushed the boat: the paper caught, the boat stopped, and the star slipped away. ‘I nearly reached for it at once,’ they say. ‘Then I saw you were close enough to help.’ They rub a finger over their own sleeve, showing how the paper caught at the fold in the cloth."
        "Mika described the earlier crossing attempt."
        :after #("try-crossing")
        :pattern "ask ?thing what they saw")

      (Beat "ask-pilot" "ask-pilot" jay.id
        "‘A pilot has a very fine hat,’ Jay says, tapping their own bare head. ‘An imaginary one, so it fits everybody.’ They explain that the pilot also gets to decide what happens to the boat. Mika asks whether a shopkeeper can wear the hat too. ‘Of course,’ Jay says. ‘The hat doesn't mind changing jobs.’"
        "Jay described the pilot's imaginary hat and job."
        :after #("accept-job")
        :pattern "ask ?thing about the pilot")

      (Beat "ask-song" "ask-song" mika.id
        "Mika says they know a song with only two notes. ‘It isn't a long song,’ they admit. ‘I keep trying, but I forget the rest.’ Jay offers to sing along, but first wants to know whether the two notes are high or low. Mika hums one of each. Jay tries them in the other order and calls that a completely different song."
        "Mika shared their two-note song with Jay."
        :after #("accept-job")
        :pattern "ask ?thing about a song")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {mika.id street.id jay.id street.id}
    :props {dock street.id river street.id landing street.id
            boat dock star boat ticket None}
    :local {
      dock (Entity "feature" "near dock" #("near box" "dock")
             "A small box at one end of the blue cloth.")
      river (Entity "feature" "blue cloth" #("cloth" "river")
              "A blue cloth spread on the paving, with a fold across its middle.")
      landing (Entity "feature" "far dock" #("far box" "landing")
                "A small box at the far end of the blue cloth.")
      boat (Entity "item" "paper boat" #("boat")
             "Jay's folded paper boat has a broad, flat middle.")
      star (Entity "item" "paper star" #("star" "passenger")
             "Jay's paper star has one point a little shorter than the others.")
      ticket (Entity "item" "price ticket" #("ticket")
               "A small paper ticket says ONE SONG.")}
    :fixtures [dock river landing boat star ticket]
    :open-holders {dock "on" river "on" landing "on" boat "on"}
    :aliases {mika.id #("mika") jay.id #("jay")}
    :details {street.id "Nettle End bends past the white trim of 27. The paving is firm beneath the little blue cloth."}
    :answers {
      "where is the boat" boat-place
      "where is the star" star-place
      "what happened at the crossing" crossing-state
      "what is the plan" plan-state
      "what is on the boat" boat-load}
    :village v))

(setv common
  #("answer the pilot call from jay"
    "where is the boat"
    "where is the star"
    "test the crossing with jay"
    "where is the boat"
    "where is the star"
    "rescue star from the river"
    "where is the star"
    "study the fold with mika"
    "accept the pilot job from jay"))

(setv walkthroughs
  {"ferry-end"
   (+ common
      #("choose the ferry with jay"
        "where is the boat"
        "lift the ferry with jay"
        "where is the boat"
        "where is the star"
        "load the passenger with jay"
        "where is the star"
        "where is the boat"
        "land the ferry with jay"
        "where is the boat"
        "where is the star"
        "welcome the passenger with mika"))
   "shop-end"
   (+ common
      #("choose the shop with jay"
        "where is the boat"
        "turn the counter with jay"
        "where is the boat"
        "where is the star"
        "display the star with jay"
        "where is the star"
        "what is on the boat"
        "price the star with jay"
        "what is on the boat"
        "visit the song shop with mika"))})

(setv optional-walkthroughs
  {"shop-end"
   (+ common
      #("ask jay about the star"
        "ask mika about the sea"
        "ask jay about the first push"
        "ask mika what they saw"
        "ask jay about the pilot"
        "ask mika about a song"
        "choose the shop with jay"
        "turn the counter with jay"
        "display the star with jay"
        "price the star with jay"
        "visit the song shop with mika"))})
