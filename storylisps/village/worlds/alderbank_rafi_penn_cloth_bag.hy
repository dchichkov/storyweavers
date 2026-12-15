"Rafi's bag catches on a rough board on Brook Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "rafi-penn-cloth-bag")
      rafi (v.fact "rafi-penn")
      jules (v.fact "jules-penn")
      home (v.fact "alderbank-23-brook-turn")
      road (v.fact "brook-turn")
      shed (v.fact "brook-cycle-shed")
      board "penn-snag-board"
      apple "penn-snag-apple"
      thread "penn-snag-thread"
      sample "penn-snag-sample"
      patch "penn-snag-patch"
      arrow "penn-snag-arrow")

(assert (= (bag.attribute "base") "cloth"))
(assert (= (bag.one "owner") rafi.id))
(assert (and (bag.allowed? "shift" rafi.id) (bag.allowed? "lend" rafi.id)))
(assert (and (= (get rafi.fields "pronouns") "he")
             (= (get jules.fields "pronouns") "he")
             (in rafi.id (jules.targets "child"))))
(assert (and (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (get shed.fields "access") "staff")))

(setv entry-room road.id
      anchor-facts #("rafi-penn-cloth-bag" "rafi-penn" "jules-penn"
                     "alderbank-23-brook-turn" "brook-turn" "brook-cycle-shed"))

(defn bag-place [w]
  (at-item w bag.id))

(defn seam-state [w]
  (cond
    (in "stitch-seam" w.story)
      "Jules stitched the split closed. The old loose thread is separate from his new stitches."
    (in "free-bag" w.story)
      "The seam split when Rafi tried to free the caught bag. It has not been stitched closed."
    True
      "The bag is caught on the board. Rafi has not yet tried to pull it free."))

(defn choice-state [w]
  (cond
    (in "choose-mend" w.story)
      "Rafi chose to have Jules mend the seam now."
    (in "choose-evidence" w.story)
      "Rafi chose to keep the split as it is so he can show how it caught."
    True
      "Rafi has not chosen whether to mend the seam or keep the split."))

(defn apple-place [w]
  (at-item w apple))

(defn thread-place [w]
  (at-item w thread))

(defn bag-view [w]
  (setv place (.get w.positions bag.id))
  (cond
    (= place board)
      "The bag is on the board. The side with the caught seam can be inspected there."
    (= place jules.id)
      "Jules has the bag. He can handle it, but it is not on the board for ordinary inspection."
    (= place rafi.id)
      "Rafi has the bag. It is not on the board for ordinary inspection."
    (= place "pack")
      "You have the bag. It is no longer on the board."
    True
      "The bag is not on the board."))

(setv story-type
 (connected-story
  "Rafi and the Splintered Board"
  road.id
  "An apple rolls onto a little wooden board beside the pavement. Rafi reaches for it, and his gray cloth bag catches on a splinter at the board's edge. He stops with the bag in his hand. Jules is beside him, already bending to see what caught. The apple rocks once, then settles. A soft tearing sound comes from the cloth."
  "Help Rafi deal with the caught bag and decide what should happen to its seam."
  {"mend-end" #("mended-bag" "Rafi has his bag back, with the seam stitched closed.")
   "evidence-end" #("bag-as-evidence" "You have Rafi's bag on loan, with the split still visible.")}
  #((Beat "notice-catch" "notice-catch" rafi.id
     "Rafi holds his hand very still. ‘I only wanted the apple,’ he says in a low voice. A little gray thread runs from the bag to a pale splinter on the board. Jules crouches, but keeps his hands back. ‘I can see where it caught,’ he says. Rafi asks you to look before he tries to free it."
     "Rafi showed you the catch before moving the bag."
     :pattern "notice the catch with ?thing")

    (Beat "free-bag" "free-bag" rafi.id
     "Rafi gives the bag a small pull. It does not come free as he expects: the seam opens with a sharp little tear. ‘Oh,’ he says. Jules lifts the cloth off the splinter, and Rafi lays the bag on the board. A loose gray thread stays at the rough edge. The apple has stopped rolling beside it."
     "Rafi's pull failed to free the bag cleanly; the seam split."
     :after #("notice-catch")
     :reveal #(#(bag.id board) #(thread board))
     :pattern "free the bag with ?thing")

    (Beat "spread-seam" "spread-seam" rafi.id
     "Rafi turns the bag on the board so the split faces up. The two cloth edges lie a little apart; the plain gray face is otherwise much as it was. ‘It was together before I pulled,’ he says. Jules points without touching. You can see the rough board edge and the loose thread in the same light."
     "Rafi exposed the split seam on the board."
     :after #("free-bag")
     :pattern "spread the seam with ?thing")

    (Beat "compare-ways" "compare-ways" jules.id
     "Jules studies the split. ‘I can stitch it now,’ he says softly. ‘Then Rafi can use the bag again, but the open edges won't show the catch in the same way.’ Rafi touches the board beside the cloth. ‘I want to show you how it happened,’ he says. Jules nods. ‘We can leave it open for that, too.’"
     "Jules and Rafi named two different ways to deal with the seam."
     :after #("spread-seam")
     :pattern "compare the two ways with ?thing")

    (Beat "test-paper" "test-paper" jules.id
     "Jules puts a small piece of paper on the board. He folds its edge, then opens it and asks you to trace the line with a finger. ‘You can still see a fold,’ he says, ‘but it isn't an open split.’ Rafi tries it too. ‘So a stitch would show something different,’ he says. Jules agrees."
     "The paper showed Rafi that a closed line and an open split look different."
     :after #("compare-ways")
     :reveal #(#(sample board))
     :pattern "test the paper with ?thing")

    (Beat "choose-mend" "choose-mend" rafi.id
     "Rafi looks from the paper to his bag. ‘I'd like the seam closed now,’ he says. ‘I want to use it again.’ Jules offers to stitch it with a little patch from his pocket. Rafi agrees, then points to the loose thread so Jules can see where the cloth caught. The bag stays on the board for the moment."
     "Rafi chose a repair; the bag has not changed hands yet."
     :after #("test-paper")
     :group "seam-choice"
     :pattern "choose the repair with ?thing")

    (Beat "lend-to-jules" "lend-to-jules" rafi.id
     "Rafi lifts his bag from the board and passes it to Jules. ‘Please give it back when you've finished,’ he says. Jules takes it gently by the sound side, leaving the split clear for his own hands. The little gray thread remains beside the splinter. Rafi puts one finger on the empty place where the bag lay."
     "Rafi lent his bag to Jules for the repair."
     :after #("choose-mend")
     :reveal #(#(bag.id jules.id))
     :pattern "lend the bag to jules with ?thing")

    (Beat "stitch-seam" "stitch-seam" jules.id
     "Jules takes a small cloth patch from his pocket and sets it behind the split. His needle goes in and out while Rafi counts the stitches under his breath. Jules draws the edges together and ties the thread. ‘There,’ he says, holding the bag in his hands. The patch is attached at the seam; the old loose thread is still on the board."
     "Jules stitched the seam closed with a patch."
     :after #("lend-to-jules")
     :reveal #(#(patch bag.id))
     :pattern "stitch the seam with ?thing")

    (Beat "mend-end" "mend-end" jules.id
     "Jules puts the mended bag into Rafi's hands. Rafi turns it toward the light and runs a finger beside the new stitches. ‘It's mine again,’ he says with a smile. ‘And I can tell you where the sound came from.’ Jules points to the thread on the board. ‘That bit can stay there while we move the board away.’"
     "Jules returned the mended bag to Rafi."
     :after #("stitch-seam")
     :reveal #(#(bag.id rafi.id))
     :pattern "return the mended bag with ?thing")

    (Beat "choose-evidence" "choose-evidence" rafi.id
     "Rafi looks at the open edges for a long moment. ‘Please don't stitch it yet,’ he says. ‘I want you to see the bit that pulled apart.’ Jules puts his needle away again. ‘All right. The bag is yours to decide about.’ Rafi wants to show the split to the visitor, but the bag remains on the board."
     "Rafi chose to preserve the split; the bag has not changed hands yet."
     :after #("test-paper")
     :group "seam-choice"
     :pattern "choose the open seam with ?thing")

    (Beat "mark-catch" "mark-catch" rafi.id
     "Rafi asks you to help him remember which edge caught. You draw an arrow on a small paper strip and set it beside the splinter. Rafi points from the arrow to the loose gray thread. ‘This way, not the other way,’ he says. Jules leans over the board and follows the line with his eyes. Nobody moves the bag."
     "You made an arrow beside the splinter Rafi identified."
     :after #("choose-evidence")
     :reveal #(#(arrow board))
     :pattern "mark the catch with ?thing")

    (Beat "lift-evidence" "lift-evidence" rafi.id
     "Rafi slides both hands under the bag and lifts it from the board. He holds the cloth without pulling the open edges apart. The arrow and loose thread remain beside the splinter. ‘Can you hold it for me while I show you?’ he asks. Jules says Rafi can lend it if he wants; the bag is still in Rafi's hands."
     "Rafi lifted the bag with the open seam and offered to lend it."
     :after #("mark-catch")
     :reveal #(#(bag.id rafi.id))
     :pattern "lift the open bag with ?thing")

    (Beat "evidence-end" "evidence-end" rafi.id
     "Rafi passes the bag into your hands. He points to the split, then to the arrow and the loose thread on the board. ‘The board held this bit, and I pulled that way,’ he says. Jules follows his finger. ‘Now I see what you wanted to show me.’ Rafi asks you to keep the bag for a moment, still open."
     "Rafi lent you the bag with the split still open."
     :after #("lift-evidence")
     :reveal #(#(bag.id "pack"))
     :pattern "receive the open bag from ?thing")

    (Beat "catch-apple" "catch-apple" apple
     "You pick up the apple from the board. It is cool and a little dusty where it rolled against the wood. Rafi had been watching the caught cloth and did not notice it settle. ‘It didn't get far,’ he says in a pleased voice. Jules moves his knee aside so you have room to hold the apple without reaching over the splinter."
     "You picked up the apple from the board."
     :after #("free-bag")
     :reveal #(#(apple "pack"))
     :pattern "rescue the apple from ?thing")

    (Beat "return-apple" "return-apple" rafi.id
     "You offer the apple to Rafi, and he takes it in his free hand. He rubs the dusty side with his sleeve, then looks at the board again. ‘I thought it was going all the way down the street,’ he says. Jules smiles. The apple has only a little mark from the wood, and Rafi keeps hold of it."
     "You returned the apple to Rafi."
     :after #("catch-apple")
     :carry #(apple)
     :reveal #(#(apple rafi.id))
     :pattern "return the apple to ?thing")

    (Beat "rafi-witness" "rafi-witness" rafi.id
     "Rafi shows you the direction of his pull with his empty hand. ‘I went back this way,’ he says, drawing a short line in the air. ‘I thought it would just come off.’ He remembers the little tear because he heard it before he saw the split. Jules listens without asking Rafi to make the sound again."
     "Rafi described the pull and the sound he heard."
     :after #("free-bag")
     :pattern "ask ?thing about the pull")

    (Beat "board-witness" "board-witness" jules.id
     "Jules points out the pale splinter at the edge of the board. It stands up just enough to catch a thread. ‘I saw the cloth held here,’ he says. ‘I didn't see which stitch went first.’ He traces the wood beside the splinter rather than pressing it flat. Rafi watches his finger and nods at the spot."
     "Jules identified the splinter but did not claim to see the first stitch break."
     :after #("free-bag")
     :pattern "ask ?thing about the board")

    (Beat "rafi-wish" "rafi-wish" rafi.id
     "‘I like taking my own bag to the shop,’ Rafi says. ‘But I don't want everyone to say I just pulled it for no reason.’ He points toward the rough board. ‘The apple was moving and the bag got caught.’ He gives a quick smile. ‘You saw that bit too, didn't you?’ You tell him what you saw."
     "Rafi explained why both the bag and the cause matter to him."
     :after #("free-bag")
     :pattern "ask ?thing why it matters")

    (Beat "jules-work" "jules-work" jules.id
     "Jules glances toward the cycle shed farther along Brook Turn. ‘At work I often look for the small part that stopped a wheel,’ he says. ‘This isn't a wheel, but I still want to see what caught before I change anything.’ He rubs a thumb over his own sleeve. ‘I can sew a small seam, though I'm a mechanic.’"
     "Jules explained why he wanted to see the catch."
     :after #("free-bag")
     :pattern "ask ?thing about his work")

    (Beat "tell-witness" "tell-witness" jules.id
     "You tell Jules what you saw: Rafi reached for the apple, the bag caught, and the pull opened the seam. Jules listens, then asks whether you saw the first thread break. You didn't. ‘Neither did I,’ he says. Rafi points out that all three of you heard the tear. Jules thanks you for keeping those two things apart."
     "You told Jules what you saw and what you did not see."
     :after #("test-paper")
     :pattern "tell the story to ?thing")

    (Beat "evidence-wish" "evidence-wish" rafi.id
     "Rafi holds his two hands a little apart. ‘I want the edges like that until I've shown you,’ he says. ‘Then I can ask Jules about sewing them.’ He is not promising to leave the bag split forever. Jules says he can wait. Rafi grins at the paper fold: ‘That one can stay shut if it wants.’"
     "Rafi explained that keeping the split is a choice for now."
     :after #("choose-evidence")
     :pattern "ask ?thing how long to wait")

    (Beat "mend-wish" "mend-wish" jules.id
     "Jules describes the little patch he plans to use. ‘It'll sit behind the split, with the new stitches holding the edges,’ he says. ‘The old loose thread won't be the thread I sew with.’ Rafi asks whether the patch will show. Jules says the stitches will show on the outside, even though most of the patch will be inside."
     "Jules described his patch and new stitches."
     :after #("choose-mend")
     :pattern "ask ?thing about the patch"))
  :rooms [road.id home.id shed.id]
  :closed [home.id shed.id]
  :cast {rafi.id road.id jules.id road.id}
  :props {bag.id rafi.id board road.id apple board thread None
          sample None patch None arrow None}
  :local {board (Entity "feature" "the wooden board" #("board")
                        "A small wooden board with a rough edge.")
          apple (Entity "feature" "the apple" #("apple")
                        "A small apple with a mark from the wood.")
          thread (Entity "feature" "the loose gray thread" #("thread")
                         "A short piece of gray thread.")
          sample (Entity "feature" "the paper sample" #("sample" "paper")
                         "A small piece of paper with a fold.")
          patch (Entity "feature" "the cloth patch" #("patch")
                        "A small cloth patch for the seam.")
          arrow (Entity "feature" "the paper arrow" #("arrow")
                        "A paper strip with an arrow drawn on it.")}
  :details {bag.id "Rafi's small gray cloth bag has a plain face and a round edge."
            road.id "Brook Turn curves past the home and the cycle shed. A small board rests beside the paved way."}
  :aliases {rafi.id #("rafi") jules.id #("jules") bag.id #("bag")}
  :fixtures [bag.id board apple thread sample patch arrow]
  :open-holders {board "on" bag.id "on"}
  :answers {"where is rafis bag" bag-place
            "what happened to the seam" seam-state
            "what did rafi choose" choice-state
            "where is the apple" apple-place
            "where is the loose thread" thread-place
            "can i inspect the bag" bag-view}
  :village v))

(setv bag-question "where is rafis bag"
      common #("notice the catch with rafi"
               bag-question
               "free the bag with rafi"
               bag-question
               "spread the seam with rafi"
               bag-question
               "compare the two ways with jules"
               "test the paper with jules"
               bag-question)
      mend-route #("choose the repair with rafi"
                   bag-question
                   "lend the bag to jules with rafi"
                   bag-question
                   "stitch the seam with jules"
                   bag-question
                   "return the mended bag with jules")
      evidence-route #("choose the open seam with rafi"
                       bag-question
                       "mark the catch with rafi"
                       bag-question
                       "lift the open bag with rafi"
                       bag-question
                       "receive the open bag from rafi"))

(setv walkthroughs
  {"mend-end" (+ common mend-route)
   "evidence-end" (+ common evidence-route)})

(setv optional-walkthroughs
  {"mend-end"
   (+ common
      #("ask rafi about the pull"
        "ask jules about the board"
        "ask rafi why it matters"
        "ask jules about his work"
        "tell the story to jules"
        "rescue the apple from apple"
        "where is the apple"
        "return the apple to rafi"
        "where is the apple"
        "choose the repair with rafi"
        "ask jules about the patch"
        bag-question
        "lend the bag to jules with rafi"
        bag-question
        "stitch the seam with jules"
        "what happened to the seam"
        bag-question
        "return the mended bag with jules"))
   "evidence-end"
   (+ common
      #("ask rafi about the pull"
        "ask jules about the board"
        "rescue the apple from apple"
        "where is the apple"
        "return the apple to rafi"
        "tell the story to jules"
        "choose the open seam with rafi"
        "ask rafi how long to wait"
        bag-question
        "mark the catch with rafi"
        bag-question
        "lift the open bag with rafi"
        bag-question
        "receive the open bag from rafi"))})
