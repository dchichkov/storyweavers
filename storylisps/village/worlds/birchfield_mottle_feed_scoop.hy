"Anwar and Naji find two ways to hold a sack open."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "birchfield-mottle-feed-scoop")
      anwar (v.fact "anwar-hess")
      naji (v.fact "naji-hess")
      home (v.fact "birchfield-25-lime-fold")
      mottle (v.fact "birchfield-mottle")
      street (v.fact "lime-fold")
      patch "mottle-sack-patch"
      sack "mottle-sack-grain-sack"
      grain "mottle-sack-measure"
      spill "mottle-sack-spill"
      bin "mottle-sack-bin"
      tray "mottle-sack-tray"
      tin "mottle-sack-feed-tin"
      board "mottle-sack-folded-board")

(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get naji.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))
(assert (and (= (scoop.one "owner") anwar.id)
             (scoop.allowed? "lend" anwar.id)
             (scoop.allowed? "shift" anwar.id)))
(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.one "used-with") mottle.id)))
(assert (in anwar.id (naji.targets "parent")))

(setv entry-room street.id
      anchor-facts #("birchfield-mottle-feed-scoop"
                     "anwar-hess" "naji-hess" "birchfield-25-lime-fold"
                     "birchfield-mottle" "lime-fold"))

(defn sack-place [w] (at-item w sack))
(defn scoop-place [w] (at-item w scoop.id))
(defn grain-place [w] (at-item w grain))

(defn promise-state [w]
  (cond
    (in "lend-scoop" w.story)
      "Anwar said he would ask before passing the scoop. Naji asked, and Anwar agreed to lend it to him."
    (in "recall-promise" w.story)
      "Anwar promised Naji that he would ask before passing the scoop to anyone else. He has not lent it for this task."
    True
      "You haven't heard what Anwar promised Naji about passing the scoop."))

(defn spill-state [w]
  (cond
    (in "sweep-spill" w.story)
      "The spilled grain is in the bin, separate from the grain in the sack."
    (in "try-sack" w.story)
      "Naji's first try scattered a little grain onto the patch."
    True
      "No grain has spilled onto the patch yet."))

(defn plan-state [w]
  (cond
    (in "turns-end" w.story)
      "Naji and Anwar took turns holding the sack. Anwar has it now."
    (in "support-end" w.story)
      "The folded board supports the sack. Naji has the scoop Anwar lent him."
    (in "turns-grip" w.story)
      "Naji is holding the sack for the first turn."
    (in "make-support" w.story)
      "The sack is supported by the folded board."
    (in "choose-turns" w.story)
      "You chose to take turns. The sack has not been lifted yet."
    (in "choose-support" w.story)
      "You chose to make a support. The sack has not been lifted yet."
    (in "compare-ways" w.story)
      "You can take turns holding the sack or make a support from the board."
    True
      "No way of holding the sack has been chosen."))

(defn board-state [w]
  (if (in "make-support" w.story)
      "The board is folded up around the sack and supports it."
      "The board is on the patch. Its crease could be used to make a support."))

(setv story-type
  (connected-story
    "Naji's Fold in the Board"
    street.id
    "A sack gives a sudden rustle on Lime Fold. Naji catches its mouth before the grain can pour out, but the top keeps folding over his hand. Anwar has a feed tin ready for Mottle and wants to measure grain into it. A folded board lies nearby. Naji looks at you. ‘Could you give us another pair of hands?’"
    "Help Anwar and Naji get a measure of grain into the tin."
    {"turns-end" #("turns" "Anwar holds the sack for the next turn; the filled tin is on the tray.")
     "support-end" #("support" "The board holds the sack open, and Naji has the scoop Anwar lent him.")}
    #(
      (Beat "try-sack" "try-sack" naji.id
        "Naji tries to pull both sides of the sack open at once. The mouth opens wide, then one side slips under his wrist. A little grain falls onto the patch. He catches the sack before it tips any farther. ‘I thought I could do it,’ he says, looking at the scattered grain. ‘I can't hold it open and reach in as well.’"
        "Naji's first try scattered a little grain."
        :reveal #(#(spill patch))
        :pattern "try the sack with ?thing")

      (Beat "sweep-spill" "sweep-spill" patch
        "You crouch and sweep the scattered grain into the nearby bin with the side of your hand. It makes a dry, light sound against the bottom. Naji keeps the sack upright while you work. ‘Not back in here,’ he says, holding its mouth away from the patch. When you stand, the little spill is in the bin, apart from the grain still in the sack."
        "The spilled grain went into the bin."
        :after #("try-sack")
        :reveal #(#(spill bin))
        :pattern "sweep the grain from ?thing")

      (Beat "recall-promise" "recall-promise" naji.id
        "Naji rubs his wrist and looks toward the house. ‘We need Mottle's scoop. Dad, remember what you said when I wanted to borrow it?’ Anwar smiles. ‘I'd ask before passing it to anyone else. I remember.’ Naji nods. He isn't asking for the scoop yet; he wants the promise heard before anybody decides who will use it. The sack gives another soft rustle."
        "Anwar remembered his promise to ask before passing the scoop."
        :after #("sweep-spill")
        :pattern "remember the promise with ?thing")

      (Beat "fetch-scoop" "fetch-scoop" anwar.id
        "‘I'll get it,’ Anwar says. He goes inside while you and Naji stay on the street. A moment later he returns with Mottle's small blue scoop, its round tin edge catching the light. He sets it on the tray beside the empty feed tin. ‘It lives on the shelf,’ he says. ‘Let's keep it here where we can see it while we work out the sack.’"
        "Anwar brought the scoop outside and set it on the tray."
        :after #("recall-promise")
        :reveal #(#(scoop.id tray))
        :pattern "fetch the scoop with ?thing")

      (Beat "test-mouth" "test-mouth" naji.id
        "You hold one side of the mouth of the sack while Naji lifts the other. For a moment the opening makes a wide oval. When you let your side go, it folds in again. Naji gives a short laugh. ‘There. It isn't just me.’ The sack stays on the patch. The grain is low enough that neither of you needs to lift it merely to see the problem."
        "The sack mouth folded when one hand let go."
        :after #("fetch-scoop")
        :pattern "test the sack mouth with ?thing")

      (Beat "compare-ways" "compare-ways" anwar.id
        "Anwar turns the board over with his boot. ‘We could fold this up around the sack,’ he says. Naji has another idea: ‘Or I could hold the mouth, and you could measure. Then you could hold it while I get my hands back.’ Anwar looks at you. ‘The board would leave both our hands free. Which would you rather help us try?’ Nothing has moved yet."
        "Anwar and Naji offered a support or taking turns."
        :after #("test-mouth")
        :pattern "weigh the two ways with ?thing")

      (Beat "choose-turns" "choose-turns" naji.id
        "‘Let's take turns,’ you say. Naji draws his sleeves back a little. ‘I'll hold the sack first. Dad can use the scoop, and then he can hold the sack while I let go.’ Anwar agrees and points to the empty tin on the tray. The sack is still on the patch, and the scoop is still on the tray. Naji waits for you to help him start."
        "You chose to take turns; the sack has not moved."
        :after #("compare-ways") :group "sack-choice"
        :pattern "choose turns with ?thing")

      (Beat "turns-grip" "turns-grip" naji.id
        "You steady the bottom while Naji lifts the sack and gathers its sides in his hands. The mouth opens between his thumbs. ‘That's better,’ he says, though his arms are already working. He holds it close enough to the tray for Anwar to reach the grain. You let go of the bottom once Naji has his grip, ready to take it again if he asks."
        "Naji lifted and holds the sack for the first turn."
        :after #("choose-turns")
        :reveal #(#(sack naji.id))
        :pattern "steady the sack for ?thing")

      (Beat "turns-load" "turns-load" anwar.id
        "Anwar takes his scoop from the tray and reaches into the sack Naji is holding. The tin makes a small scrape against the grain. He lifts one level measure, holding it above the open sack so that any loose grains fall back inside. ‘Keep that side just there,’ he says softly. Naji tightens his grip, and the mouth stays open until the scoop is clear."
        "Anwar holds the scoop with a measure of grain."
        :after #("turns-grip")
        :reveal #(#(scoop.id anwar.id) #(grain scoop.id))
        :pattern "measure grain with ?thing")

      (Beat "turns-pour" "turns-pour" anwar.id
        "Anwar tips the scoop over the feed tin. Grain rattles into it, and one last bit takes a moment to slide around the scoop's curved edge. Naji watches without letting the sack mouth fold. ‘I didn't know that would be so loud,’ he says. Anwar gives the empty scoop a small shake over the tin, then holds it still while Naji waits for his turn to end."
        "Anwar poured the measure into the feed tin."
        :after #("turns-load")
        :reveal #(#(grain tin))
        :pattern "pour the measure with ?thing")

      (Beat "turns-end" "turns-end" anwar.id
        "Anwar sets the scoop back on the tray, then takes the sack from Naji. Naji opens and closes his hands and smiles at the marks the folded top left on his fingers. ‘Your turn,’ he says. Anwar holds the sack upright while Naji brings its sides together. The feed tin stays on the tray, with the measure inside it, ready to be taken in for Mottle."
        "Anwar took the sack; the filled tin and scoop remain on the tray."
        :after #("turns-pour")
        :reveal #(#(scoop.id tray) #(sack anwar.id))
        :pattern "change hands with ?thing")

      (Beat "choose-support" "choose-support" naji.id
        "‘Let's use the board,’ you say. Naji studies its crease and bends his knees beside it. ‘If we make the sides stand up, the sack might sit between them.’ Anwar likes the idea of having both hands free, but he doesn't move the scoop. The board and sack are still where they were. Naji waits for you to help shape the support."
        "You chose the board; the sack has not moved."
        :after #("compare-ways") :group "sack-choice"
        :pattern "choose the board with ?thing")

      (Beat "make-support" "make-support" board
        "You fold the board along its crease while Naji holds the ends. Together you set the sack between its raised sides. The board spreads a little, then catches under the weight; the sack stays upright when you both let go. Naji lifts the mouth and leaves its sides against the board. ‘Look, no hands,’ he says. Anwar gives the board a gentle push, and it stays in place."
        "The folded board now supports the sack."
        :after #("choose-support")
        :reveal #(#(sack board))
        :pattern "fold a support from ?thing")

      (Beat "lend-scoop" "lend-scoop" anwar.id
        "Naji looks at the scoop on the tray. ‘Could I do the measuring?’ he asks. You put the question to Anwar, Naji's father, who picks up the scoop but doesn't pass it at once. ‘Naji, do you want to borrow it?’ he asks. ‘Yes, please.’ Anwar puts it in Naji's hand. ‘Then it's yours to use for this measure.’ Naji curls his fingers around the firm grip."
        "Anwar asked Naji and lent him the scoop."
        :after #("make-support")
        :reveal #(#(scoop.id naji.id))
        :pattern "ask ?thing to lend the scoop")

      (Beat "support-load" "support-load" naji.id
        "Naji reaches into the sack with the scoop Anwar lent him. The folded board holds the mouth apart, leaving his other hand free to steady the edge. He lifts a measure and pauses above the sack. ‘I nearly filled it too high,’ he says. With one careful movement he lets a little grain slide back. Anwar watches, hands clear of the scoop, while Naji levels the measure."
        "Naji holds the scoop with a measure of grain."
        :after #("lend-scoop")
        :reveal #(#(grain scoop.id))
        :pattern "level the measure with ?thing")

      (Beat "support-pour" "support-pour" naji.id
        "Naji carries the scoop the short distance to the tray and tips its contents into the feed tin. The grain rattles against the bottom. He waits for the last bit to slide from the oval scoop, then turns it upright. Behind him the sack remains between the sides of the board. ‘I didn't have to ask anyone to hold it,’ he says, and he sounds rather pleased."
        "Naji poured the measure into the feed tin."
        :after #("support-load")
        :reveal #(#(grain tin))
        :pattern "tip the measure with ?thing")

      (Beat "support-end" "support-end" naji.id
        "Naji keeps the borrowed scoop in his hand and bends to see how the board is holding. He presses one side of the sack inward; it snaps back against the fold. ‘I can bring the tin in now,’ he says. Anwar reaches for the tin, then waits for Naji to finish looking. The sack remains supported, and the filled tin is still on the tray."
        "The board holds the sack; Naji keeps the borrowed scoop."
        :after #("support-pour")
        :pattern "finish at the board with ?thing")

      (Beat "naji-spill" "naji-spill" naji.id
        "‘It slipped here,’ Naji says, showing you the side of his wrist. ‘I pulled the top apart, and that side came down before I could catch it.’ He makes the movement slowly in the air, away from the sack. ‘I thought a bigger opening would make it easier. I didn't think about what would happen when I reached for the scoop.’ He looks a little less worried now."
        "Naji showed how his first grip slipped."
        :after #("try-sack")
        :pattern "ask ?thing what slipped")

      (Beat "mottle-talk" "mottle-talk" anwar.id
        "‘Mottle is at home,’ Anwar says. ‘This grain is for its feed tin. I want a measure ready to take inside, rather than carrying the whole sack in and out.’ He describes the hen's brown back and white front, then smiles. ‘It knows the sound of grain. I expect it will hear the tin before it sees me.’ He lets you listen to the quiet street for a moment."
        "Anwar spoke about Mottle and the feed tin."
        :pattern "ask ?thing about mottle")

      (Beat "feel-board" "feel-board" board
        "You run a finger along the crease in the wooden board. One side bends a little more easily than the other, and the edge feels smooth under your thumb. Naji notices what you are doing. ‘That fold might be useful,’ he says. You press lightly on either side to feel how it moves, then take your hand away. There is room for the sack between the sides."
        "You felt the fold in the board."
        :pattern "feel the fold in ?thing")

      (Beat "promise-talk" "promise-talk" naji.id
        "Naji explains why he wanted Anwar to remember. ‘Last time I reached for the scoop, Dad said he'd rather know who had it. So he promised to ask before passing it on, and I said I'd ask too.’ He draws a line across his palm with one finger. ‘That way neither of us has to guess.’ He is talking about what they agreed before today, not a new loan."
        "Naji explained the earlier agreement about the scoop."
        :after #("recall-promise")
        :pattern "ask ?thing about the promise")

      (Beat "spill-talk" "spill-talk" anwar.id
        "Anwar taps the side of the bin with his boot. ‘That little bit landed on the patch, so we'll leave it apart from the feed,’ he says. He doesn't sound cross. ‘The sack is awkward. I might have made the same grab.’ Naji gives him a sideways look. ‘You might have?’ Anwar laughs. ‘All right. I have done it before, with a sack at the store.’"
        "Anwar kept the spilled grain separate and recalled his own mistake."
        :after #("sweep-spill")
        :pattern "ask ?thing about the spill")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {anwar.id street.id naji.id street.id mottle.id home.id}
    :props {scoop.id home.id
            patch street.id sack patch grain sack spill None
            bin street.id tray street.id tin tray board patch}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch beside the paved street.")
      sack (Entity "feature" "the grain sack" #("sack")
        "A sack with a soft top that folds easily.")
      grain (Entity "feature" "the grain measure" #("measure" "grain")
        "A small measure of dry grain for Mottle.")
      spill (Entity "feature" "the spilled grain" #("spill")
        "A little grain that fell onto the patch.")
      bin (Entity "feature" "the small bin" #("bin")
        "A small open bin beside the patch.")
      tray (Entity "feature" "the feed tray" #("tray")
        "A shallow tray with room for the feed tin and scoop.")
      tin (Entity "feature" "the feed tin" #("tin")
        "An open tin for the measured feed.")
      board (Entity "feature" "the folded board" #("board")
        "A short wooden board with a crease across it.")}
    :details {scoop.id "Mottle's small blue feed scoop has a round edge and a firm grip."
              anwar.id "Anwar Hess speaks softly and has a quick smile."
              naji.id "Naji Hess has brown hair woven into a strand and a quick smile."
              street.id "The paved walk runs along Lime Fold. A patch beside it has room for the sack and tray."
              home.id "25 Lime Fold is Anwar and Naji's home."
              mottle.id "Mottle is a small hen with a white front and a brown back."}
    :aliases {anwar.id #("anwar")
              naji.id #("naji")
              mottle.id #("mottle")
              scoop.id #("scoop" "feed scoop")}
    :fixtures [scoop.id patch sack grain spill bin tray tin board]
    :open-holders {patch "on" sack "in" bin "in" tray "on"
                   tin "in" board "on" scoop.id "in"}
    :answers {"where is the sack" sack-place
              "where is mottles scoop" scoop-place
              "where is the grain measure" grain-place
              "what did anwar promise" promise-state
              "what happened to the spill" spill-state
              "what is the plan" plan-state
              "how is the board" board-state}
    :village v))

(setv common
  #("try the sack with naji"
    "what happened to the spill"
    "sweep the grain from patch"
    "what happened to the spill"
    "remember the promise with naji"
    "where is mottles scoop"
    "fetch the scoop with anwar"
    "where is mottles scoop"
    "test the sack mouth with naji"
    "weigh the two ways with anwar"))

(setv walkthroughs
  {"turns-end"
   (+ common
      #("where is the sack"
        "choose turns with naji"
        "where is the sack"
        "steady the sack for naji"
        "where is the sack"
        "where is the grain measure"
        "measure grain with anwar"
        "where is the grain measure"
        "pour the measure with anwar"
        "where is the grain measure"
        "change hands with anwar"
        "where is the sack"))
   "support-end"
   (+ common
      #("where is the sack"
        "choose the board with naji"
        "where is the sack"
        "fold a support from board"
        "where is the sack"
        "what did anwar promise"
        "ask anwar to lend the scoop"
        "what did anwar promise"
        "where is the grain measure"
        "level the measure with naji"
        "where is the grain measure"
        "tip the measure with naji"
        "where is the grain measure"
        "finish at the board with naji"
        "where is mottles scoop"))})

(setv optional-walkthroughs
  {"support-end"
   (+ common
      #("ask naji what slipped"
        "ask anwar about mottle"
        "feel the fold in board"
        "ask naji about the promise"
        "ask anwar about the spill"
        "choose the board with naji"
        "fold a support from board"
        "ask anwar to lend the scoop"
        "level the measure with naji"
        "tip the measure with naji"
        "finish at the board with naji"))})
