"A cluck, a loan, and a little grain on Primrose Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "primrose-clap-feed-scoop")
      sacha (v.fact "sacha-noel")
      blythe (v.fact "blythe-pope")
      arno (v.fact "arno-noel")
      clap (v.fact "primrose-clap")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      bag "clap-joke-grain-bag"
      grain "clap-joke-grain"
      patch "clap-joke-patch"
      tin "clap-joke-tin"
      tray "clap-joke-tray"
      card "clap-joke-card"
      stones "clap-joke-stones")

(assert (and (= (scoop.one "owner") sacha.id)
             (scoop.allowed? "lend" sacha.id)
             (scoop.allowed? "shift" sacha.id)))
(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.attribute "loan") "ask")
             (= (scoop.one "used-with") clap.id)))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get blythe.fields "pronouns") "she")
             (= (get arno.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (and (= (get clap.fields "species") "hen")
             (= (clap.one "owner") sacha.id)
             (in sacha.id (blythe.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("primrose-clap-feed-scoop" "sacha-noel" "blythe-pope"
                     "arno-noel" "primrose-clap" "primrose-21-primrose-road"
                     "primrose-road"))

(defn things-place [w]
  (+ (at-item w scoop.id) " " (at-item w grain) " " (at-item w card)))

(defn scoop-place [w] (at-item w scoop.id))
(defn grain-place [w] (at-item w grain))
(defn card-place [w] (at-item w card))

(defn loan-state [w]
  (cond
    (in "return-scoop" w.story)
    "Sacha has taken the scoop back inside. Blythe's loan is over."
    (in "extend-loan" w.story)
    "Sacha agreed that Blythe can keep the scoop long enough to finish this tin. Blythe will return it afterward."
    (in "request-time" w.story)
    "Blythe has asked for more time. Sacha has not answered yet."
    (in "return-choice" w.story)
    "Blythe chose to return the scoop now; it has not been returned yet."
    (in "due" w.story)
    "Blythe borrowed the scoop for the grain. Sacha needs it back now unless they agree to more time."
    True
    "Blythe borrowed Sacha's scoop to fill a tin with grain for Clap. Sacha expected it back before feeding Clap."))

(defn joke-state [w]
  (cond
    (in "spill" w.story)
    "Arno shook stones in a tin to sound like Clap. He then tipped the grain bag, and grain fell onto the patch."
    (in "unmask" w.story)
    "Arno has shown you the stones he shook. The grain is still in its bag."
    True
    "A cluck has come from beside the grain bag. You have not found out what made it."))

(defn plan-state [w]
  (cond
    (in "card-end" w.story)
    "The grain is in the tin, the card is on the tray, and Sacha has the scoop back inside."
    (in "scoop-end" w.story)
    "The grain is in the tin. Blythe has the scoop for the short time Sacha agreed."
    (in "scoop-tray" w.story)
    "The grain is in the tin and Blythe has set the scoop on the tray."
    (in "scoop-grain" w.story)
    "Blythe used the scoop to move the grain into the tin."
    (in "park-card" w.story)
    "The grain is in the tin and the card is back on the tray."
    (in "card-grain" w.story)
    "The grain is in the tin; the card is still by the patch."
    (in "slide-card" w.story)
    "The card is by the patch, ready to help lift the grain."
    (in "return-choice" w.story)
    "Blythe chose to return the scoop and use the card for the grain."
    (in "request-time" w.story)
    "Blythe chose to ask for more time with the scoop."
    (in "compare" w.story)
    "Blythe can return the scoop and use a card, or ask Sacha for more time with it."
    True
    "No plan for the spilled grain has been chosen."))

(setv story-type
 (connected-story
  "Arno's Cluck and Blythe's Borrowed Scoop"
  road.id
  "‘Cluck!’ A tin rattles beside a bag of grain on Primrose Road. Arno looks at the bag with very round eyes. Blythe has borrowed Sacha's little feed scoop to fill a tin for Clap, and Sacha is waiting nearby. Clap is inside at home. Arno presses his lips together, but another cluck nearly gets out."
  "Find out what fell, then help Blythe settle the loan and finish filling the tin."
  {"card-end" #("card-and-return" "Sacha has the scoop back, and the filled tin waits on the road.")
   "scoop-end" #("scoop-and-extension" "Blythe has the scoop for the agreed short period of extra time, and the filled tin waits on the road.")}
  #(
    (Beat "unmask" "unmask-cluck" arno.id
     "You point to Arno's shaking hand. He opens it to show two little stones. ‘Clap has learned to fit in a tin,’ he says, then gives a soft laugh. Blythe opens her eyes wider. ‘Has it learned to fill this tin too?’ Sacha laughs with them. Arno puts the stones on the tray and reaches for the grain bag."
     "Arno showed the stones behind his joke."
     :reveal #(#(stones tray))
     :pattern "unmask the cluck with ?thing")

    (Beat "spill" "trace-spill" arno.id
     "You ask Arno to show how he made the sound. He reaches past the bag for the stones, catches a handle with his sleeve, and tips it. Grain slides onto the clear patch with a dry hiss. ‘Oh. That wasn't the joke,’ he says. Blythe steadies the bag. The stones stay on the tray, and the grain lies outside the bag."
     "Arno tipped the bag and spilled the grain."
     :after #("unmask") :reveal #(#(grain patch))
     :pattern "trace the sound with ?thing")

    (Beat "show-spill" "show-spill" sacha.id
     "You point out the grain before anyone steps across the patch. Sacha bends to see it. ‘That was meant for Clap's tin,’ they say, softly enough that Arno has to stop talking to hear. He pulls his boot back. Blythe looks from the grain to the small scoop in her hand, then toward Sacha. The open tin is beside the bag."
     "Sacha saw where the grain fell."
     :after #("spill") :pattern "show the spill to ?thing")

    (Beat "due" "hear-deadline" blythe.id
     "Blythe says, ‘I borrowed the scoop to fill this tin for later. I said I'd bring it back before Sacha fed Clap.’ Sacha nods. ‘I need it now for the feed inside. There's more grain there, but I left my scoop with you.’ Blythe looks at the unfinished tin. She hadn't expected a little cluck to cost her the time."
     "Blythe explained why the borrowed scoop is due."
     :after #("show-spill") :pattern "hear about the loan from ?thing")

    (Beat "compare" "compare-ways" arno.id
     "Arno points to a stiff card on the tray. ‘We could slide that under the grain if the scoop goes back.’ Blythe tests the air above the patch with her hand. ‘Or I could ask Sacha for a little longer. The scoop is easier, but it isn't mine to keep.’ Sacha waits for Blythe to decide what she wants to ask."
     "Arno and Blythe found two ways to finish."
     :after #("due") :pattern "compare ways to finish with ?thing")

    (Beat "return-choice" "choose-return" blythe.id
     "Blythe draws a breath. ‘Sacha should have the scoop now. Let's try Arno's card.’ She keeps the scoop in her hand while she speaks; she hasn't passed it over yet. Arno turns the card so its straight edge faces the patch. Sacha holds out a hand, ready to take the scoop when Blythe gives it back."
     "Blythe chose to return the scoop and use the card."
     :after #("compare") :group "clap-joke-choice"
     :pattern "choose the card with ?thing")

    (Beat "return-scoop" "return-scoop" blythe.id
     "Blythe gives the green scoop to Sacha. Its round edge catches a little light as they turn toward home. Sacha takes it inside, puts it back on its shelf, and comes out again. ‘Thank you,’ they say. ‘I can feed Clap now.’ Blythe opens her empty hand toward the patch. ‘All right. Let's see what that card can do.’"
     "Blythe returned the scoop; Sacha put it inside."
     :after #("return-choice") :reveal #(#(scoop.id home.id))
     :pattern "return the scoop with ?thing")

    (Beat "slide-card" "slide-card" arno.id
     "You take the stiff card from the tray and slide its straight edge beside the grain. Arno crouches on the other side. ‘I thought it was too thin,’ he says, pressing a corner flat. The card bends a little but doesn't fold. Blythe holds the tin near the patch, leaving you room to bring the grain across."
     "The card moved from the tray to the patch."
     :after #("return-scoop") :reveal #(#(card patch))
     :pattern "slide the card with ?thing")

    (Beat "card-grain" "sweep-card" arno.id
     "You ease the card under the grain while Arno guides the loose bits toward its edge. The first lift leaves a thin line on the patch. ‘Again,’ he says, and this time he holds the card level while you bring it to the tin. The grain rattles into the tin. Blythe smiles at the sound and keeps the tin steady."
     "The card helped move the grain from the patch to the tin."
     :after #("slide-card") :reveal #(#(grain tin))
     :pattern "sweep the grain with ?thing")

    (Beat "park-card" "park-card" arno.id
     "Arno looks at the card's dusty edge. You turn it over and set it back on the tray, clear of the grain tin. ‘It worked,’ he says, ‘but the scoop would have been quicker.’ Blythe agrees. She tips the tin just enough to see the grain inside, then sets it level again. The patch is clear of the spilled grain."
     "The card returned to the tray."
     :after #("card-grain") :reveal #(#(card tray))
     :pattern "settle the card with ?thing")

    (Beat "card-end" "finish-card" sacha.id
     "Sacha comes close enough to hear Arno's account of the card. ‘A thin edge can be useful,’ they say. Arno grins and gives the tray a little tap, then catches himself before the stones can rattle. Blythe leaves the filled tin beside the bag for Sacha. From inside the house comes a soft cluck, this time without Arno's help."
     "The card route ended with the filled tin outside."
     :after #("park-card")
     :pattern "finish the card job with ?thing")

    (Beat "request-time" "request-time" blythe.id
     "Blythe looks at the grain, then at Sacha. ‘May I keep the scoop until this tin is filled? I can bring it straight back after that.’ She does not start using the scoop while she waits. Sacha considers the open tin and the small patch of grain. Arno holds still beside the bag, with his hands well away from its handles."
     "Blythe asked for more time; Sacha has not answered."
     :after #("compare") :group "clap-joke-choice"
     :pattern "request more time with ?thing")

    (Beat "extend-loan" "extend-loan" sacha.id
     "Sacha nods. ‘Yes. Finish this tin, then bring the scoop back. Clap can wait that little while.’ Blythe thanks them and turns the scoop in her hand, ready to use its round edge. Arno lets out the breath he was holding. Sacha points to the tin: ‘That is the job I agreed to, not another bag after it.’"
     "Sacha agreed to let Blythe keep the scoop until this tin is filled."
     :after #("request-time")
     :pattern "hear the answer from ?thing")

    (Beat "scoop-grain" "scoop-grain" blythe.id
     "You hold the tin steady while Blythe works the scoop under the grain. Its light tin edge makes a soft scrape on the patch. She tips the grain into the waiting tin, then uses the scoop once more for the bits at the edge. Arno peers in. ‘That sounds much more like a real feed tin than my stones did.’"
     "Blythe used the scoop to move the grain into the tin."
     :after #("extend-loan") :reveal #(#(grain tin))
     :pattern "steady the tin for ?thing")

    (Beat "scoop-tray" "rest-scoop" blythe.id
     "Blythe taps the scoop lightly against the tin so the last grain falls in. Then she lays the scoop on the tray while she closes the filled tin. Arno watches the green scoop settle beside his stones. ‘I didn't think a joke could make so much work,’ he says. Blythe answers, ‘It made us find two ways to do it.’"
     "Blythe set the scoop on the tray after filling the tin."
     :after #("scoop-grain") :reveal #(#(scoop.id tray))
     :pattern "rest the scoop with ?thing")

    (Beat "scoop-end" "finish-scoop" blythe.id
     "Blythe picks the scoop up from the tray. ‘This goes back next,’ she tells Sacha, holding it ready to return. Sacha takes the filled tin and sets it beside the bag, still outside. Arno picks up neither the stones nor the bag. Instead he gives a very small cluck with his mouth, and Sacha gives him a long look and a smile."
     "Blythe holds the scoop ready to return after the extra time."
     :after #("scoop-tray") :reveal #(#(scoop.id blythe.id))
     :pattern "finish the scoop job with ?thing")

    (Beat "why-loan" "hear-ownership" sacha.id
     "Sacha explains that the small green scoop belongs to them and is normally kept on the shelf at home. ‘Blythe asked to borrow it for this tin, and I said yes,’ they tell you. ‘It fits a hand well, and its round edge is good for the grain.’ They smile at Blythe. ‘I do like knowing when to expect it back.’"
     "Sacha described their scoop and the loan."
     :after #("due") :pattern "hear about the scoop from ?thing")

    (Beat "joke-story" "hear-joke" arno.id
     "Arno demonstrates his cluck without touching the stones. It comes out as a squeak, and he laughs. ‘The stones made the good part,’ he says. ‘I wanted Blythe to think Clap had come outside to inspect her work.’ He looks at the bag handle. ‘When I reached back for them, my sleeve caught it. I didn't mean to tip the bag.’"
     "Arno explained his joke and his mistake."
     :after #("spill") :pattern "hear the joke from ?thing")

    (Beat "blythe-saw" "hear-witness" blythe.id
     "‘I heard the rattle and nearly looked for the hen,’ Blythe says. ‘Then I saw Arno's face. I was watching him, not the bag, when his sleeve caught the handle.’ She gives him a warm look. ‘I can laugh and still wish the grain had stayed where it was.’ Arno makes a face at his own sleeve."
     "Blythe described what she saw before the spill."
     :after #("spill") :pattern "hear what happened from ?thing")

    (Beat "card-idea" "hear-card-idea" arno.id
     "Arno describes the card with his hands, making a flat shape and then a small bend. ‘The edge can get under things if it lies flat,’ he says. ‘I used a card to gather crumbs once, but grain rolls more.’ He squints at the patch. ‘I'd keep the tin close, so we don't have to carry the grain far on it.’"
     "Arno explained his idea for using the card."
     :after #("compare") :pattern "hear the card idea from ?thing")

    (Beat "clap-inside" "hear-hen" sacha.id
     "‘Clap is our black hen,’ Sacha says. ‘It knows the sound of feed. That was why Arno's rattle made Blythe look up.’ They glance toward home. ‘Clap is inside, not hiding in that little tin.’ Arno tries to look disappointed. Sacha's smile gives him away before he can begin another cluck."
     "Sacha spoke about Clap and the feed sound."
     :after #("unmask") :pattern "hear about clap from ?thing")

    (Beat "blythe-work" "hear-tin-plan" blythe.id
     "Blythe says she wanted to fill the little tin so Sacha would have grain ready for Clap later. ‘I thought the scoop would make it a quick job,’ she says. ‘I didn't count on a hen made of stones.’ She gives Arno a sideways smile. ‘The tin only needs this grain. I wasn't planning to fill another one today.’"
     "Blythe explained the purpose and limit of her job."
     :after #("due") :pattern "hear the tin plan from ?thing")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {sacha.id road.id blythe.id road.id arno.id road.id}
  :props {scoop.id blythe.id
          bag road.id grain bag patch road.id tin road.id tray road.id
          card tray stones None}
  :local
  {bag (Entity "feature" "the grain bag" #("grain bag" "bag")
               "An open bag for Clap's grain, with handles that can catch on a sleeve.")
   grain (Entity "feature" "the grain" #("grain" "feed")
                 "A small amount of dry grain for Clap.")
   patch (Entity "feature" "the clear patch" #("patch" "clear patch")
                 "A clear patch beside the paved path.")
   tin (Entity "feature" "the grain tin" #("grain tin" "tin")
               "A small tin for grain for Clap.")
   tray (Entity "feature" "the little tray" #("tray" "little tray")
                "A flat tray beside the grain bag.")
   card (Entity "feature" "the stiff card" #("card" "stiff card")
                "A stiff card with one straight edge.")
   stones (Entity "feature" "the two stones" #("stones" "two stones")
                  "Two little stones that can rattle in a tin.")}
  :fixtures [scoop.id bag grain patch tin tray card stones]
  :open-holders {bag "in" patch "on" tin "in" tray "on"}
  :aliases {sacha.id #("sacha") blythe.id #("blythe") arno.id #("arno")
            scoop.id #("scoop" "feed scoop")}
  :answers {"where are the things" things-place
            "where is the scoop" scoop-place
            "where is the grain" grain-place
            "where is the card" card-place
            "what is the loan" loan-state
            "what was the cluck" joke-state
            "what is the plan" plan-state}
  :village v))

(setv common
  #("unmask the cluck with arno"
    "where are the things"
    "trace the sound with arno"
    "where are the things"
    "show the spill to sacha"
    "hear about the loan from blythe"
    "compare ways to finish with arno"))

(setv walkthroughs
  {"card-end"
   (+ common
      #("choose the card with blythe"
        "where are the things"
        "return the scoop with blythe"
        "where are the things"
        "slide the card with arno"
        "where are the things"
        "sweep the grain with arno"
        "where are the things"
        "settle the card with arno"
        "where are the things"
        "finish the card job with sacha"))
   "scoop-end"
   (+ common
      #("request more time with blythe"
        "hear the answer from sacha"
        "where are the things"
        "steady the tin for blythe"
        "where are the things"
        "rest the scoop with blythe"
        "where are the things"
        "finish the scoop job with blythe"
        "where are the things"))})

(setv optional-walkthroughs
  {"card-end"
   (+ common
      #("hear about the scoop from sacha"
        "hear the joke from arno"
        "hear what happened from blythe"
        "hear the card idea from arno"
        "hear about clap from sacha"
        "hear the tin plan from blythe"
        "choose the card with blythe"
        "where are the things"
        "return the scoop with blythe"
        "where are the things"
        "slide the card with arno"
        "where are the things"
        "sweep the grain with arno"
        "where are the things"
        "settle the card with arno"
        "where are the things"
        "finish the card job with sacha"))
   "scoop-end"
   (+ common
      #("request more time with blythe"
        "hear the answer from sacha"
        "where are the things"
        "steady the tin for blythe"
        "where are the things"
        "rest the scoop with blythe"
        "where are the things"
        "hear about the scoop from sacha"
        "hear the joke from arno"
        "hear what happened from blythe"
        "hear the card idea from arno"
        "hear about clap from sacha"
        "hear the tin plan from blythe"
        "finish the scoop job with blythe"
        "where are the things"))})
