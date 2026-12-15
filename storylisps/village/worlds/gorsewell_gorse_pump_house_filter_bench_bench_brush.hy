"A paper boat meets a stone on Gorse Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "gorse-pump-house-filter-bench-bench-brush")
      house (v.fact "gorse-pump-house")
      bench (v.fact "gorse-pump-house-filter-bench")
      street (v.fact "gorse-way")
      lou (v.fact "lou-hart")
      kit (v.fact "kit-hart"))

(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "loan") "ask")))
(assert (and (= (brush.one "owner") house.id)
             (= (brush.one "kept-at") bench.id)))
(assert (and (brush.allowed? "shift" lou.id)
             (brush.allowed? "lend" lou.id)))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get kit.fields "pronouns") "he")
             (in lou.id (kit.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (= (get house.fields "access") "staff")
             (= (get bench.fields "access") "staff")))

(setv entry-room street.id
      anchor-facts #("gorse-pump-house-filter-bench-bench-brush"
                     "gorse-pump-house"
                     "gorse-pump-house-filter-bench"
                     "gorse-way"
                     "lou-hart"
                     "kit-hart")
      launch "quay-launch-patch"
      shoal "quay-stone-channel"
      bank "quay-far-bank"
      edge "quay-paving-edge"
      supply "quay-supply-patch"
      bridge-site "quay-bridge-site"
      landing "quay-tray-landing"
      boat "quay-paper-boat"
      ticket "quay-paper-ticket"
      stone "quay-channel-stone"
      grit "quay-loose-grit"
      card "quay-bridge-card"
      tray "quay-small-tray")

(defn boat-place [w]
  (at-item w boat))

(defn ticket-place [w]
  (at-item w ticket))

(defn brush-place [w]
  (at-item w brush.id))

(defn card-place [w]
  (at-item w card))

(defn tray-place [w]
  (at-item w tray))

(defn channel-state [w]
  (cond
    (in "sweep-grit" w.story)
    "Lou swept the loose grit to the edge. The stone is still in Kit's channel."
    (in "test-channel" w.story)
    "Kit's first try stopped at the stone. Loose grit is still beside it."
    True
    "Kit has laid out a channel with a stone and some loose grit. He hasn't tried the boat through it yet."))

(defn voyage-plan [w]
  (cond
    (in "card-end" w.story)
    "The boat reached the far bank by the card bridge."
    (in "tray-end" w.story)
    "The boat reached the landing on the tray."
    (in "choose-card" w.story)
    "Kit and the visitor chose the card bridge."
    (in "choose-tray" w.story)
    "Kit and the visitor chose the tray."
    (in "compare-routes" w.story)
    "Kit is waiting for the visitor to choose the card bridge or the tray."
    True
    "Kit has not offered the two routes yet."))

(defn lou-work [w]
  (cond
    (or (in "card-end" w.story) (in "tray-end" w.story))
    "Lou used the brush outside and returned it to the Filter Bench."
    (in "sweep-grit" w.story)
    "Lou brought the brush outside and used it to sweep the grit."
    (in "bring-brush" w.story)
    "Lou brought the brush outside; they haven't swept the grit yet."
    (in "ask-brush" w.story)
    "Lou said they could bring the brush from its shelf."
    True
    "Lou hasn't been asked to bring the brush."))

(setv story-type
  (connected-story
    "Kit's Boat and the Stone Channel"
    street.id
    "A paper boat slides along a card on Gorse Way. Kit Hart gives a small shout: the boat is heading for the edge of his game. A paper ticket travels inside it. Lou Hart is nearby, watching Kit's imaginary journey. On the paving, a stone and loose grit lie between the launch patch and a far bank. Kit wants a passenger to arrive without the boat being crushed."
    "Help Kit get his boat and its ticket past the stone."
    {"card-end" #("boat-at-bank" "The boat rests at the far bank with its ticket inside.")
     "tray-end" #("boat-on-tray" "The boat rests on the tray at Kit's landing, with its ticket inside.")}
    #(
      (Beat "catch-boat" "catch-boat" kit.id
        "You catch the paper boat just before it slides off Kit's launch patch. Its pointed bow bends under your fingertip but bends back up again. Kit crouches beside you, eyes wide. ‘That was the first bit of the journey,’ he says. You set the boat on his stone channel, with the little ticket still inside. Lou watches from a step away."
        "The visitor caught the boat and set it on the channel."
        :reveal #(#(boat shoal))
        :pattern "catch the boat with ?thing")

      (Beat "test-channel" "test-channel" kit.id
        "Kit gives the stern a careful push. The bow catches against the stone and stops; the ticket tips out onto the paving. ‘Oh. I thought it would go round,’ he says. He starts to push again, then stops himself when the paper creases. The boat is still on the channel, and the ticket lies beside it among the loose grit."
        "Kit's first push stopped at the stone and spilled the ticket."
        :after #("catch-boat")
        :reveal #(#(ticket shoal))
        :pattern "try the channel with ?thing")

      (Beat "read-ticket" "read-ticket" kit.id
        "Kit points to the little ticket without picking it up. A crooked blue line runs across the paper. ‘That's the way home for the passenger,’ he says. ‘The passenger is very small. You can't see them.’ He wants the ticket to travel in the boat, not be carried ahead on its own. A grain of grit rests on one corner of the line."
        "Kit explained why the ticket should travel in the boat."
        :after #("test-channel")
        :pattern "read the ticket with ?thing")

      (Beat "call-lou" "call-lou" lou.id
        "Lou comes closer and crouches on the other side of the channel. ‘A busy bit of water,’ they say, looking at Kit's stone. Kit points out the ticket, and Lou notices the grit beside it. They would like to clear that loose grit without rubbing the ticket against the paving. ‘I know a small brush that might do it,’ they say."
        "Lou noticed the grit and suggested a small brush."
        :after #("read-ticket")
        :pattern "invite ?thing to the channel")

      (Beat "ask-brush" "ask-brush" lou.id
        "‘The Filter Bench brush is small,’ Lou says. ‘It belongs at the pump house, and I can bring it out for a moment.’ They hold a hand above the grit, showing where the brush could pass without touching the paper. Kit looks at the stone. ‘Will it sweep that away too?’ Lou smiles. ‘Not that one. It's much too big.’"
        "Lou offered to bring the pump house brush for the loose grit."
        :after #("call-lou")
        :pattern "ask ?thing about the brush")

      (Beat "bring-brush" "bring-brush" lou.id
        "Lou goes into the pump house and returns with the Filter Bench brush in their hand. Its blue finish is dull, and its wooden base fits neatly in their grip. ‘I asked you to wait outside because I'm getting a work tool,’ they say. Kit leans forward to see it. Lou keeps hold of the brush while the boat and ticket stay where they are."
        "Lou brought the actual Filter Bench brush outside."
        :after #("ask-brush")
        :reveal #(#(brush.id lou.id))
        :pattern "ask ?thing to bring the brush")

      (Beat "sweep-grit" "sweep-grit" lou.id
        "At your suggestion, Lou sets the brush against the loose grit, clear of the ticket. One short sweep sends the grains to the edge of the paving. The stone stays in the channel. Kit peers at the clean space and tries to imagine the boat there. ‘It still can't turn that corner,’ he says. Lou lifts the brush and waits for his idea."
        "Lou swept the loose grit to the paving edge."
        :after #("bring-brush")
        :reveal #(#(grit edge))
        :pattern "clear the grit with ?thing")

      (Beat "compare-routes" "compare-routes" kit.id
        "Kit sets a finger beside the stone, then points to a stiff card and a small tray. ‘A bridge could take the boat over the stone. Or the tray could be a bigger boat and carry it round.’ He considers both. ‘You're the captain. Which way should we try?’ The paper boat and its ticket remain on the channel while he waits."
        "Kit offered a bridge or a tray and gave the visitor the choice."
        :after #("sweep-grit")
        :pattern "compare the routes with ?thing")

      (Beat "choose-card" "choose-card" kit.id
        "You choose the card bridge. Kit holds his hands apart to show where he thinks its ends should rest. ‘The little boat can go under its own sail,’ he says, then looks at its bare paper mast. ‘Well, if it had one.’ Lou keeps the brush clear of the game. The card has not moved, and neither has the boat."
        "The visitor chose the bridge without moving the boat."
        :after #("compare-routes")
        :group "voyage-choice"
        :pattern "choose the bridge with ?thing")

      (Beat "set-bridge" "set-bridge" kit.id
        "You lift the stiff card from the supply patch and set it across Kit's bridge place, with one end beyond the stone. Kit presses the near end with a fingertip. It dips, then rests firm. ‘That's a very high bridge for a small passenger,’ he says. The paper boat is still beside the stone; you have made a route, not sent it yet."
        "The visitor set the card at the bridge place."
        :after #("choose-card")
        :reveal #(#(card bridge-site))
        :pattern "set the bridge with ?thing")

      (Beat "slide-boat" "slide-boat" kit.id
        "Kit holds the near end of the card while you ease the boat up and across. The paper makes a soft scraping sound. At the far end you set the boat on Kit's far bank, beyond the stone. Kit takes his hand away from the card. ‘The passenger made it,’ he begins, then notices the ticket still lying on the channel."
        "The visitor moved the boat across the bridge to the far bank."
        :after #("set-bridge")
        :reveal #(#(boat bank))
        :pattern "slide the boat with ?thing")

      (Beat "card-ticket" "card-ticket" kit.id
        "You lift the ticket by its clean corner and carry it across the short space to the boat. Kit holds the paper sides apart while you slip the ticket inside. The blue line is visible between the pointed ends. ‘Now the passenger knows which way home is,’ he says. The bridge remains across its place, and the boat rests on the far bank."
        "The visitor placed the ticket in the boat at the far bank."
        :after #("slide-boat")
        :reveal #(#(ticket boat))
        :pattern "settle the bridge ticket with ?thing")

      (Beat "card-end" "card-end" lou.id
        "Lou takes the brush back inside and returns to Kit. They find him looking from the bridge to the boat on the far bank. ‘It went over,’ he tells them, holding his hand high above the stone. Lou follows the route with one finger in the air. Kit quietly salutes you like a captain, careful not to knock his paper passenger over."
        "Lou returned the brush; the boat remains at the far bank."
        :after #("card-ticket")
        :reveal #(#(brush.id bench.id))
        :pattern "finish the bridge voyage with ?thing")

      (Beat "choose-tray" "choose-tray" kit.id
        "You choose the tray. Kit turns it in his mind, his hands making a wide shape around the little paper boat. ‘A boat carrying a boat,’ he says. ‘The passenger gets two tickets next time.’ Lou laughs, but Kit shakes his head at once: this time there is only one. The tray and the paper boat have not moved yet."
        "The visitor chose the tray without moving the boat."
        :after #("compare-routes")
        :group "voyage-choice"
        :pattern "choose the tray with ?thing")

      (Beat "set-tray" "set-tray" kit.id
        "You bring the small tray from the supply patch to Kit's landing beside the channel. Its edge makes a light tap on the paving. Kit checks the space between the tray and the stone. ‘The big boat can come right up here,’ he says. The paper boat and the ticket are still on the channel, waiting to be lifted aboard."
        "The visitor moved the tray to the landing."
        :after #("choose-tray")
        :reveal #(#(tray landing))
        :pattern "set the tray with ?thing")

      (Beat "lift-boat" "lift-boat" kit.id
        "You lift the paper boat with both hands and set it on the tray. Kit steadies the edge of the tray, watching the pointed bow. The boat rocks once and comes to rest without touching the stone. ‘The big boat didn't even need a bridge,’ he says. Then he sees the ticket beside the channel. The way home for the passenger is still there."
        "The visitor placed the boat on the tray."
        :after #("set-tray")
        :reveal #(#(boat tray))
        :pattern "lift the boat with ?thing")

      (Beat "tray-ticket" "tray-ticket" kit.id
        "You take the ticket by its clean corner and slip it into the boat on the tray. Kit leans close enough to see the blue line inside. ‘There you are,’ he says to the small passenger. He lets go of the tray and gives its side a very gentle tap. The paper boat stays upright, and the ticket stays inside it."
        "The visitor placed the ticket in the boat on the tray."
        :after #("lift-boat")
        :reveal #(#(ticket boat))
        :pattern "settle the tray ticket with ?thing")

      (Beat "tray-end" "tray-end" lou.id
        "Lou takes the brush back inside and returns to Kit. He points to the tray at the landing. ‘This boat gave that boat a ride,’ he says. Lou bends to see the little ticket inside and asks whether the larger boat needs a captain too. Kit looks at you. ‘I think we already have one.’ He leaves both boats where they are."
        "Lou returned the brush; the boat remains on the tray."
        :after #("tray-ticket")
        :reveal #(#(brush.id bench.id))
        :pattern "finish the tray voyage with ?thing")

      (Beat "voyage-story" "voyage-story" kit.id
        "Kit looks at you without a smile. ‘The passenger has been away a long time,’ he says. He holds a finger and thumb close together to show just how small the passenger is. ‘There was a shop, but it was closed, and then there was the sea.’ He glances at Lou. ‘You can be the captain. A captain gets to decide the way.’"
        "Kit made the visitor the captain of his imaginary journey."
        :pattern "ask ?thing about the voyage")

      (Beat "shelf-story" "shelf-story" lou.id
        "‘The brush has a high shelf at the Filter Bench,’ Lou says. ‘I brought it out because the loose grit was so close to Kit's ticket.’ They show you with a small movement of their hand how little space the brush needs. ‘It's good for a narrow bit of work.’ Kit makes the same movement with his finger, but keeps it away from the paper."
        "Lou described the shelf for the brush and its small size."
        :after #("bring-brush")
        :pattern "ask ?thing about the shelf")

      (Beat "first-try-story" "first-try-story" kit.id
        "Kit points to the stone. ‘I thought the boat would turn when it touched that,’ he says. ‘Instead it stopped, and the ticket fell out.’ He bends his finger at the middle to show the turn he had expected. ‘I nearly pushed harder. That might have made the bow flat.’ He straightens his finger again and gives you a quick smile."
        "Kit described the mistake he made on the first try."
        :after #("test-channel")
        :pattern "ask ?thing about the first try")
      )
    :rooms [street.id house.id bench.id]
    :closed [house.id bench.id]
    :cast {lou.id street.id kit.id street.id}
    :props {brush.id bench.id
            launch street.id shoal street.id bank street.id edge street.id
            supply street.id bridge-site street.id landing street.id
            boat launch ticket boat stone shoal grit shoal card supply tray supply}
    :local
      {launch (Entity "feature" "launch patch" #("launch patch")
                "A patch of paving Kit uses as the start of his journey.")
       shoal (Entity "feature" "stone channel" #("channel")
               "A patch of paving Kit uses as a channel.")
       bank (Entity "feature" "far bank" #("bank")
              "A patch of paving beyond Kit's stone.")
       edge (Entity "feature" "paving edge" #("edge")
              "The edge of the paving beside Kit's game.")
       supply (Entity "feature" "supply patch" #("supply patch")
                "A patch of paving beside Kit's game.")
       bridge-site (Entity "feature" "bridge place" #("bridge place")
                     "The place Kit has picked for a bridge over the stone.")
       landing (Entity "feature" "tray landing" #("landing")
                 "A place beside the channel where the tray can rest.")
       boat (Entity "feature" "paper boat" #("boat")
              "A little paper boat with a pointed bow and space inside.")
       ticket (Entity "feature" "paper ticket" #("ticket")
                "A small paper ticket with a crooked blue line.")
       stone (Entity "feature" "channel stone" #("stone")
               "A stone in the way of Kit's channel.")
       grit (Entity "feature" "loose grit" #("grit")
              "A few loose grains from the paving.")
       card (Entity "feature" "bridge card" #("card")
              "A stiff piece of card, wide enough for the paper boat.")
       tray (Entity "feature" "small tray" #("tray")
              "A small tray with room for the paper boat.")}
    :details {brush.id "A small blue brush with a plain wooden base and a firm grip."}
    :aliases {lou.id #("lou") kit.id #("kit") brush.id #("brush" "bench brush")}
    :fixtures [brush.id launch shoal bank edge supply bridge-site landing
               boat ticket stone grit card tray]
    :open-holders {launch "on" shoal "on" bank "on" edge "on" supply "on"
                   bridge-site "on" landing "on" boat "in" tray "on"}
    :answers {"where is the boat" boat-place
              "where is the ticket" ticket-place
              "where is the brush" brush-place
              "where is the card" card-place
              "where is the tray" tray-place
              "what blocks the channel" channel-state
              "what is the voyage plan" voyage-plan
              "what did lou do" lou-work}
    :village v))

(setv common
  #("ask kit about the voyage"
    "where is the boat"
    "catch the boat with kit"
    "where is the boat"
    "try the channel with kit"
    "where is the boat"
    "read the ticket with kit"
    "invite lou to the channel"
    "ask lou about the brush"
    "where is the boat"
    "ask lou to bring the brush"
    "where is the boat"
    "clear the grit with lou"
    "where is the boat"
    "compare the routes with kit"))

(setv bridge-route
  #("where is the boat"
    "choose the bridge with kit"
    "where is the boat"
    "set the bridge with kit"
    "where is the boat"
    "slide the boat with kit"
    "where is the boat"
    "settle the bridge ticket with kit"
    "where is the boat"
    "finish the bridge voyage with lou"))

(setv tray-route
  #("where is the boat"
    "choose the tray with kit"
    "where is the boat"
    "set the tray with kit"
    "where is the boat"
    "lift the boat with kit"
    "where is the boat"
    "settle the tray ticket with kit"
    "where is the boat"
    "finish the tray voyage with lou"))

(setv walkthroughs
  {"card-end" (+ common bridge-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"card-end" (+ common
                 #("ask lou about the shelf" "ask kit about the first try")
                 bridge-route)
   "tray-end" (+ common
                 #("ask kit about the first try" "ask lou about the shelf")
                 tray-route)})
