"A paper boat finds two ways to move."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "brook-cycle-shed-bench-bay-bench-brush")
      bay (v.fact "brook-cycle-shed-bench-bay")
      shed (v.fact "brook-cycle-shed")
      road (v.fact "brook-turn")
      row (v.fact "miller-row")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      board "boat-play-board"
      mat "boat-play-mat"
      strip "boat-play-strip"
      landing "boat-play-landing"
      tray "boat-play-tray"
      dish "boat-play-dish"
      grit "boat-play-grit"
      boat "boat-play-paper-boat")

(assert (and (= (brush.one "owner") shed.id)
             (= (brush.one "kept-at") bay.id)
             (brush.allowed? "lend" jules.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "hue") "blue")
             (= (get brush.fields "use") "sweep")))
(assert (and (= (get bay.fields "access") "staff")
             (= (get shed.fields "access") "staff")))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")
             (in rafi.id (jules.targets "child"))))
(assert (and (= (road.attribute "access") "open")
             (in row.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("brook-cycle-shed-bench-bay-bench-brush"
                     "brook-cycle-shed-bench-bay"
                     "brook-cycle-shed"
                     "brook-turn"
                     "miller-row"
                     "jules-penn"
                     "rafi-penn"))

(defn boat-place [w]
  (at-item w boat))

(defn boat-shape [w]
  (cond
    (in "fold-boat" w.story)
      "Rafi opened the folds again. The boat has raised sides."
    (in "first-try" w.story)
      "Rafi's first push pressed the boat flat. Its folds are still there."
    True
      "The paper boat has raised sides, although it has tipped over."))

(defn brush-place [w]
  (at-item w brush.id))

(defn grit-place [w]
  (at-item w grit))

(defn first-try [w]
  (if (in "first-try" w.story)
    "Rafi tried to stand the boat up. His finger pressed it flat, and it slid from the board onto the mat."
    "Rafi hasn't tried to stand the tipped boat up yet."))

(defn game-plan [w]
  (cond
    (in "settle-boat" w.story)
      "Rafi's raised boat is in the tray, ready to sway."
    (in "fold-boat" w.story)
      "Rafi has opened the folds and is holding the raised boat."
    (in "choose-rock" w.story)
      "Rafi chose to open the folds and try the tray; the choice alone didn't move the boat."
    (in "catch-boat" w.story)
      "The flat boat reached the landing patch. Rafi can send it along the strip again."
    (in "slide-boat" w.story)
      "Rafi set the flat boat on the strip; it hasn't reached the landing patch yet."
    (in "choose-slide" w.story)
      "Rafi chose a sliding game; the choice alone didn't move the boat."
    (in "talk-game" w.story)
      "Rafi can choose the flat slide or open the folds for a rocking game."
    (in "first-try" w.story)
      "The flat boat slid farther than Rafi expected. He hasn't chosen a game yet."
    True
      "Rafi wants a game he can play with his own hands."))

(defn brush-loan [w]
  (cond
    (in "return-brush" w.story)
      "Jules lent the brush and now has it back."
    (in "lend-brush" w.story)
      "Jules lent the brush for the strip; it hasn't been returned to him yet."
    True
      "Jules hasn't lent the brush for this game."))

(setv story-type
  (connected-story
    "Rafi and the Boat That Went Flat"
    road.id
    "A paper boat tips over on a little board outside Brook Cycle Shed. Rafi reaches for it, then stops with one finger in the air. ‘I can do it,’ he says. Jules watches from the edge of the public path. A line of grit lies across the board's smooth strip, and a small tray waits beside a cloth mat."
    "Help Rafi find a game he can play for himself."
    {"slide-end" #("flat-boat" "The flat boat rests on the landing patch, ready for another slide.")
     "rock-end" #("raised-boat" "The raised boat rests in the tray, ready to sway again.")}
    #(
      (Beat "notice-boat" "notice-boat" rafi.id
        "Rafi points at the boat lying on its side. ‘It was standing a moment ago. I made it from one piece of paper.’ He puts his hand behind his back when Jules bends toward the board. ‘Please let me try first.’ Jules straightens. The breeze lifts a corner of the paper, but the boat stays where it fell."
        "Rafi wants to try with his own hands."
        :pattern "ask ?thing what fell")

      (Beat "first-try" "first-try" rafi.id
        "Rafi sets a fingertip against the high side and pushes. The paper folds under his finger. Instead of standing up, the boat goes flat and slips right off the board onto the cloth mat. ‘Oh!’ He looks at it, then gives a little laugh. ‘It went farther like that.’ Jules had reached out, but Rafi got there first."
        "Rafi pressed the boat flat and sent it onto the mat."
        :after #("notice-boat")
        :reveal #(#(boat mat))
        :pattern "watch ?thing try the boat")

      (Beat "compare-slide" "compare-slide" rafi.id
        "Rafi holds his finger at the board's edge, showing where the boat started to slip. ‘When it was tall, it just tipped. When it went flat, it slid all the way there.’ He points to the mat. Jules squints along the board. ‘That's a good find,’ he says. Rafi smiles, though he still looks at the folded sides."
        "Rafi noticed that the flat boat slid farther."
        :after #("first-try")
        :pattern "compare the slide with ?thing")

      (Beat "grit-plan" "grit-plan" jules.id
        "Jules touches the edge of the board, not the boat. A few grains catch the light across its smooth strip. ‘That grit may stop the paper. The shed has a bench brush I can lend you for a sweep.’ Rafi peers close. ‘Then can I do the boat?’ Jules nods. ‘The boat is yours to play with. I'll leave it to you.’"
        "Jules suggested clearing the strip before Rafi plays."
        :after #("compare-slide")
        :pattern "ask ?thing about the grit")

      (Beat "lend-brush" "lend-brush" jules.id
        "Jules goes into the shed and returns with the Bench Bay bench brush. Its blue wood feels light in your hand, and the grip is firm. ‘You can borrow it for the strip,’ he says. ‘I'll take it back when you're done.’ Rafi watches the brush rather than reaching for it. Jules leaves the paper boat where it is."
        "Jules lent the actual bench brush to the visitor."
        :after #("grit-plan")
        :reveal #(#(brush.id "pack"))
        :pattern "ask ?thing to lend the brush")

      (Beat "sweep-strip" "sweep-strip" brush.id
        "You sweep the grit along the smooth strip and into the little dish. The brush makes a soft sound against the board; a last grain taps the edge of the dish. Rafi leans down to see the clear strip. ‘Now the paper won't have to climb those,’ he says. The flat boat is still on the mat, beyond the end of the board."
        "The visitor swept the grit from the strip into the dish."
        :after #("lend-brush")
        :carry #(brush.id)
        :reveal #(#(grit dish))
        :pattern "sweep the strip with ?thing")

      (Beat "return-brush" "return-brush" jules.id
        "You offer the brush back. Jules takes it by its blue wooden grip and gives the face a quick look. ‘Thanks. I'll put it on its shelf when we go in.’ He keeps it in his hand for now. Rafi runs a finger beside the clear strip, then pulls his hand away from the boat. He is thinking about what to try."
        "Jules has the borrowed brush back in his hand."
        :after #("sweep-strip")
        :carry #(brush.id)
        :reveal #(#(brush.id jules.id))
        :pattern "give the brush back to ?thing")

      (Beat "talk-game" "talk-game" rafi.id
        "Rafi points first to the flat boat and then to the empty tray. ‘I could slide it on the board. Or I could open it up and make it sway in the tray.’ Jules says the tray can rest on the mat if Rafi wants it. ‘Which would you like to help me try?’ Rafi asks you. Neither of you moves the boat yet."
        "Rafi offered a slide or a rocking game."
        :after #("return-brush")
        :pattern "ask ?thing about the game")

      (Beat "choose-slide" "choose-slide" rafi.id
        "‘The slide,’ you say. Rafi grins. ‘The flat boat can be fast. I thought flat was bad at first.’ He points from the mat to the clear strip and then to the landing patch at the far end of the board. Jules stays beside him with the brush. The boat remains on the mat while Rafi works out where to start."
        "Rafi chose the flat slide; the boat remains on the mat."
        :after #("talk-game")
        :group "boat-game"
        :pattern "choose the flat boat with ?thing")

      (Beat "slide-boat" "slide-boat" rafi.id
        "You steady the board while Rafi picks up his flat boat and sets it at the near end of the strip. He presses one corner down with care, then lets go. The paper stays there. ‘I can start it myself,’ he says. Jules keeps his hands at his sides. The landing patch is clear at the other end of the board."
        "Rafi moved the flat boat from the mat to the strip."
        :after #("choose-slide")
        :reveal #(#(boat strip))
        :pattern "set up the slide with ?thing")

      (Beat "catch-boat" "catch-boat" rafi.id
        "Rafi gives the paper a small push. It slips along the clear strip, turns a little, and reaches the landing patch. You hold a hand beyond the patch, but the boat stops before it reaches your fingers. ‘I did that one,’ Rafi says, with his glasses low on his nose. He pushes them up and studies the boat's crooked path."
        "Rafi sent the flat boat onto the landing patch."
        :after #("slide-boat")
        :reveal #(#(boat landing))
        :pattern "send the boat across with ?thing")

      (Beat "slide-end" "slide-end" rafi.id
        "Rafi asks you to keep the board steady for one more turn, but leaves the boat on the landing patch while he decides where to start. Jules smiles. ‘You found a way to use the flat side.’ Rafi shakes his head. ‘I found a way to make it go fast.’ He places one finger beside the paper, ready but not pushing yet."
        "Rafi can play another slide with the boat on the landing patch."
        :after #("catch-boat")
        :pattern "finish the sliding game with ?thing")

      (Beat "choose-rock" "choose-rock" rafi.id
        "‘Let's open it up,’ you say. Rafi traces a fold in the air. ‘Then it can sway like a boat again.’ Jules points to the tray beside the mat and offers to help you set it down. Rafi doesn't pick up the paper yet. He watches the tray and waits for a place to put the raised boat when it is ready."
        "Rafi chose to open the boat; it remains on the mat."
        :after #("talk-game")
        :group "boat-game"
        :pattern "choose the raised boat with ?thing")

      (Beat "brace-tray" "brace-tray" jules.id
        "You lift the empty tray onto the cloth mat. Jules holds one edge while you press the mat flat beneath it. The tray sits without sliding; its shallow sides leave room for the paper boat to tip. Rafi gives the near edge a little tap and watches the tray stay still. ‘All right,’ he says. ‘Now I can do the folds.’"
        "The visitor moved the tray onto the mat."
        :after #("choose-rock")
        :reveal #(#(tray mat))
        :pattern "brace the tray with ?thing")

      (Beat "fold-boat" "fold-boat" rafi.id
        "Rafi picks the flat boat up from the mat. He opens one side, then the other, using both thumbs. One fold catches, and for a moment he frowns. You hold the tray still rather than taking the paper. Rafi tries the fold from its other end. It opens. ‘There,’ he says. He holds up a small boat with raised sides."
        "Rafi opened the folds and holds the raised boat."
        :after #("brace-tray")
        :reveal #(#(boat rafi.id))
        :pattern "fold the boat with ?thing")

      (Beat "settle-boat" "settle-boat" rafi.id
        "Rafi lowers the raised boat into the tray. It tips against one side, so he shifts it toward the middle and takes his hands away. He taps the tray's edge; the paper rocks and settles upright. ‘Again,’ he says, and taps a little more softly. You let go of the tray. It stays on the mat with the boat inside."
        "Rafi placed the raised boat in the tray."
        :after #("fold-boat")
        :reveal #(#(boat tray))
        :pattern "settle the boat with ?thing")

      (Beat "rock-end" "rock-end" rafi.id
        "Rafi kneels beside the mat, close enough to reach either edge of the tray. He tries a tap with one finger and watches the boat lean. ‘It nearly went over,’ he says, pleased rather than worried. Jules makes a small rocking motion with his free hand, but doesn't touch the tray. Rafi is already ready to try another tap."
        "Rafi can make the raised boat sway in the tray himself."
        :after #("settle-boat")
        :pattern "finish the rocking game with ?thing")

      (Beat "remember-push" "remember-push" rafi.id
        "‘I meant to make it stand,’ Rafi says, showing you the push in the air. ‘My finger went right over the side instead.’ He spreads his hands flat and moves them across each other. ‘I didn't know the paper could go so far that way.’ He laughs at the surprise again. He is talking about his first try, not making another push."
        "Rafi described his first push."
        :after #("first-try")
        :pattern "ask ?thing about the first push")

      (Beat "brush-detail" "brush-detail" jules.id
        "Jules points toward the shed. ‘The brush has a high shelf in Bench Bay. It's for sweeping, and the shed owns it. I can lend it when there's a job for it.’ He describes the plain blue wood and the round edge with a quick movement of his hand. ‘It's light enough to hold without a big push.’"
        "Jules described the shed's brush and its shelf."
        :pattern "ask ?thing about the bench brush")

      (Beat "fold-detail" "fold-detail" rafi.id
        "Rafi draws a small angle in the air. ‘The sides have folds here. They can lie flat, or I can open them with my thumbs.’ He looks at your hands. ‘You don't have to do the folds for me. You can keep the tray still if I want it.’ He gives you a quick, firm nod."
        "Rafi explained how he can use the folds."
        :after #("compare-slide")
        :pattern "ask ?thing about the folds")

      (Beat "sweep-detail" "sweep-detail" jules.id
        "‘The grit made a little line across the strip,’ Jules says. ‘I thought it might catch the paper, so you swept it into the dish.’ He touches the board beside the strip with one finger. ‘A light sweep was enough for this bit.’ Rafi makes a sweeping sound under his breath, then looks back toward his game."
        "Jules recalled why the strip was swept."
        :after #("sweep-strip")
        :pattern "ask ?thing about the sweep")
     )
    :rooms [road.id row.id shed.id bay.id]
    :closed [shed.id bay.id]
    :cast {jules.id road.id rafi.id road.id}
    :props {brush.id bay.id
            board road.id mat road.id strip board landing board
            tray road.id dish road.id grit strip boat board}
    :local {board (Entity "feature" "the play board" #("board")
                    "A small board with a smooth strip and a landing patch.")
            mat (Entity "feature" "the cloth mat" #("mat")
                    "A cloth mat beside the board.")
            strip (Entity "feature" "the smooth strip" #("strip")
                    "A smooth strip running along the play board.")
            landing (Entity "feature" "the landing patch" #("landing patch")
                    "A patch at the far end of the board.")
            tray (Entity "feature" "the small tray" #("tray")
                    "A shallow tray with room for a paper boat.")
            dish (Entity "feature" "the little dish" #("dish")
                    "A little dish beside the board.")
            grit (Entity "feature" "the grit" #("grit")
                    "A few grains of grit.")
            boat (Entity "feature" "the paper boat" #("boat" "paper boat")
                    "A boat made from folded paper.")}
    :details {road.id "The paved public path bends past Brook Cycle Shed."
              row.id "Miller Row joins Brook Turn."
              brush.id "A light, blue wooden bench brush with a firm grip and a round edge."}
    :aliases {jules.id #("jules")
              rafi.id #("rafi")
              brush.id #("brush" "bench brush")}
    :fixtures [board mat strip landing tray dish grit boat]
    :open-holders {board "on" mat "on" strip "on" landing "on"
                   tray "in" dish "in"}
    :answers {"where is the boat" boat-place
              "what shape is the boat" boat-shape
              "where is the brush" brush-place
              "where is the grit" grit-place
              "what did rafi try" first-try
              "what can rafi play" game-plan
              "what did jules lend" brush-loan}
    :village v))

(setv common
  #("ask rafi what fell"
    "where is the boat"
    "watch rafi try the boat"
    "where is the boat"
    "what shape is the boat"
    "compare the slide with rafi"
    "ask jules about the grit"
    "where is the brush"
    "ask jules to lend the brush"
    "where is the brush"
    "where is the grit"
    "sweep the strip with brush"
    "where is the grit"
    "where is the brush"
    "give the brush back to jules"
    "where is the brush"
    "ask rafi about the game"
    "where is the boat"))

(setv walkthroughs
  {"slide-end"
    (+ common
       #("choose the flat boat with rafi"
         "where is the boat"
         "set up the slide with rafi"
         "where is the boat"
         "send the boat across with rafi"
         "where is the boat"
         "finish the sliding game with rafi"))
   "rock-end"
    (+ common
       #("choose the raised boat with rafi"
         "where is the boat"
         "brace the tray with jules"
         "where is the boat"
         "fold the boat with rafi"
         "where is the boat"
         "what shape is the boat"
         "settle the boat with rafi"
         "where is the boat"
         "finish the rocking game with rafi"))})

(setv optional-walkthroughs
  {"slide-end"
    (+ common
       #("ask jules about the bench brush"
         "ask rafi about the first push"
         "ask rafi about the folds"
         "ask jules about the sweep"
         "go to miller row"
         "go to brook turn"
         "choose the flat boat with rafi"
         "set up the slide with rafi"
         "send the boat across with rafi"
         "what can rafi play"
         "finish the sliding game with rafi"))
   "rock-end"
    (+ common
       #("choose the raised boat with rafi"
         "brace the tray with jules"
         "fold the boat with rafi"
         "ask jules about the bench brush"
         "ask rafi about the first push"
         "ask rafi about the folds"
         "ask jules about the sweep"
         "settle the boat with rafi"
         "what can rafi play"
         "finish the rocking game with rafi"))})
