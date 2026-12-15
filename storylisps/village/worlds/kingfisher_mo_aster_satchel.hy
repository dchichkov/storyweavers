"A rehearsal on Leat Road changes when a joke makes a page fly."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "mo-aster-satchel")
      mo (v.fact "mo-aster")
      liv (v.fact "liv-aster")
      beni (v.fact "beni-saab")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road"))

(assert (= (satchel.one "owner") mo.id))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "loan") "ask")
             (satchel.allowed? "shift" mo.id)
             (satchel.allowed? "lend" mo.id)))
(assert (and (= (get mo.fields "pronouns") "they")
             (= (get liv.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (in mo.id (liv.targets "child"))))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("mo-aster-satchel" "mo-aster" "liv-aster" "beni-saab"
                     "kingfisher-23-leat-road" "leat-road")
      page "aster-rehearsal-page"
      patch "aster-rehearsal-patch"
      tin "aster-rehearsal-tin"
      stand "aster-rehearsal-stand"
      bench "aster-rehearsal-bench"
      peg "aster-rehearsal-peg"
      board "aster-rehearsal-board")

(defn satchel-place [w]
  (at-item w satchel.id))

(defn page-place [w]
  (at-item w page))

(defn tin-place [w]
  (at-item w tin))

(defn joke-state [w]
  (if (in "show-tin" w.story)
    "Beni showed the little tin. He had made its sound with a pebble, not a bird."
    "Beni has made a rattling sound, but he hasn't shown what made it."))

(defn mo-plan [w]
  (cond
    (in "bag-page" w.story)
      "Mo wanted the page in the satchel for the next part. You put it there; the satchel is on the bench."
    (in "board-page" w.story)
      "Mo wanted the page on the board for the next part. You put it there; the satchel is on the peg."
    (in "bench-bag" w.story)
      "Mo chose the bag plan and set the satchel on the bench. The page isn't in it yet."
    (in "peg-bag" w.story)
      "Mo chose the board plan and hung the satchel on the peg. The page isn't on the board yet."
    (in "choose-bag" w.story)
      "Mo chose to use the satchel, but hasn't moved it yet."
    (in "choose-board" w.story)
      "Mo chose to show the page on the board, but hasn't moved the satchel yet."
    (in "offer-paths" w.story)
      "Mo has heard both ideas and hasn't chosen one yet."
    True
      "Mo wants to rehearse their words. They haven't chosen what to do with the page afterward."))

(defn rehearsal-state [w]
  (cond
    (in "board-end" w.story)
      "The page is on the board for people to read while Mo speaks."
    (in "bag-end" w.story)
      "The page is in the satchel, and Mo has tried speaking without it in view."
    (in "board-test" w.story)
      "Beni has tried listening with the page on the board."
    (in "bag-test" w.story)
      "Liv has tried listening while the page stays in the satchel."
    (in "try-pause" w.story)
      "Liv and Mo tried a pause after a sound; Beni listened to the words that followed."
    (in "read-page" w.story)
      "Mo has read the page with you, but hasn't yet tried the new pause."
    True
      "The rehearsal stopped at Beni's sound. Mo hasn't yet tried the words with a pause."))

(setv story-type
 (connected-story
  "Mo and the Bird in the Bag"
  road.id
  "A little rattle cuts across Mo's rehearsal on Leat Road. ‘A bird in your bag!’ Beni says, hiding one hand behind his back. Mo's eyes go wide; they tip their gray satchel to listen. Liv catches Beni's smile, but Mo is already looking for the bird. A corner of paper sticks out of the bag, and the breeze lifts it."
  "Help Mo recover their words and make something useful of the interruption."
  {"bag-end" #("words-from-memory"
               "Mo's voice carries down the road without a page in their hands. Liv listens all the way to the last word.")
   "board-end" #("words-in-view"
                 "Mo speaks beside the displayed page. Beni follows the words with his eyes, then looks up to listen.")}
  #(
   (Beat "satchel-talk" "satchel-talk" mo.id
    "Mo holds the small gray satchel against their coat. ‘It's mine,’ they say, with a quick smile that has not quite settled. ‘My page is in here. I brought it from home for the words.’ They touch the cloth at the opening. ‘Please ask me before you borrow my bag. I can move it myself.’ Liv waits while Mo listens for another rattle."
    "Mo explained whose satchel it is and asked to handle it." 
    :pattern "ask ?thing about the satchel")

   (Beat "tilt-bag" "tilt-bag" mo.id
    "Mo tips the satchel a little farther. The page slides out, brushes a boot and lands on a clear patch of pavement. For a moment Mo looks at the bag instead of the page. ‘Did it get out?’ they ask. Liv points down without stepping on the paper. Beni's smile begins to fade. Nothing winged has come out of the satchel."
    "Mo tipped the satchel and the page fell onto the patch."
    :reveal #(#(page patch))
    :pattern "listen at the bag with ?thing")

   (Beat "show-tin" "show-tin" beni.id
    "Beni brings his hidden hand round. A pebble jumps inside a little tin when he shakes it. ‘No bird,’ he says. ‘I thought you'd laugh at me looking for one.’ Mo folds their arms. ‘I was looking for it in my bag.’ Beni sets the tin on the stand and lets the pebble go still. ‘I should have told you sooner,’ he says."
    "Beni showed the source of the rattle and set the tin on the stand."
    :after #("tilt-bag") :reveal #(#(tin stand))
    :pattern "find the sound with ?thing")

   (Beat "gather-page" "gather-page" mo.id
    "You crouch beside the patch and ask Mo if you may lift the page. ‘Yes, please. Hold the top, not the wet mark,’ they say. You pick it up by one corner and hold it in your hand. There is a faint gray mark at the edge, but the writing is still clear. Mo lets out a breath and comes close enough to read with you."
    "With Mo's agreement you lifted the page from the pavement."
    :after #("tilt-bag" "show-tin") :reveal #(#(page "pack"))
    :pattern "gather the page with ?thing")

   (Beat "read-page" "read-page" mo.id
    "You hold the page steady while Mo reads: ‘The water was quiet. Then a little boat came round the bend.’ Mo tries the next line softly and stops. ‘I knew that bit before the noise,’ they say. Liv asks them to try the first words once more, without hurrying. This time Mo looks up at the bend in the road before saying ‘boat.’"
    "Mo read their words and tried looking up from the page."
    :after #("gather-page") :carry #(page)
    :pattern "read the page with ?thing")

   (Beat "try-pause" "try-pause" liv.id
    "Liv taps one boot on the paving. Mo stops at the sound, waits for it to end, and then says the line about the boat. Beni, who had been watching Liv's foot, looks up at Mo. ‘I heard the boat that time,’ he says. Liv smiles. ‘The sound doesn't have to be part of the words. It can give us a moment to listen again.’"
    "Liv and Mo tried a pause after a sound."
    :after #("read-page") :carry #(page)
    :pattern "try the pause with ?thing")

   (Beat "hear-difference" "hear-difference" beni.id
    "Beni asks Mo to say the line once without waiting after Liv's tap. Mo does, and the first word is almost lost under the sound. ‘I missed it,’ Beni admits. ‘I was still looking at the boot.’ He asks for the line again. With the pause, he hears it. Mo grins at him. ‘You can be the audience, but no more birds in bags.’"
    "Beni heard the difference a pause made to his listening."
    :after #("try-pause")
    :pattern "compare the sounds with ?thing")

   (Beat "offer-paths" "offer-paths" mo.id
    "You offer Mo two ways to go on. They could keep the page in their satchel and try the words from memory. Or you could set the page on the little board, where Beni can follow it while Mo speaks. Liv says both would let them use the pause. Mo studies the page in your hand, then looks from the bench to the board."
    "You offered Mo a choice between a page in the satchel and a page on the board."
    :after #("hear-difference") :carry #(page)
    :pattern "offer the next part to ?thing")

   (Beat "choose-bag" "choose-bag" mo.id
    "‘In my satchel,’ Mo says. ‘I want to see if the words will come when I can't see them.’ They look at Liv. ‘You can help me if I stop.’ Liv agrees to wait before helping, so Mo has time to find the next word. Mo is still holding the satchel; you still have the page. The bench beside the stand is clear."
    "Mo chose the satchel plan without moving the bag or page."
    :after #("offer-paths") :group "page-plan"
    :pattern "choose the bag plan with ?thing")

   (Beat "bench-bag" "bench-bag" mo.id
    "Mo carries the satchel to the bench and sets it on the seat, with its opening toward you. The gray cloth settles against the wood. ‘You can put the page in now,’ they say, keeping one hand on the bag until it is steady. The page is still in your hand. Liv moves to the end of the bench, ready to listen rather than read."
    "Mo placed the satchel on the bench and invited you to put the page inside."
    :after #("choose-bag") :reveal #(#(satchel.id bench))
    :pattern "settle the satchel with ?thing")

   (Beat "bag-page" "bag-page" mo.id
    "You slide the page into Mo's satchel. Its corner catches on the cloth, so you lift it and try again; this time the page goes in flat. Mo watches your hands and nods. The page is no longer in your hand, and the satchel stays on the bench. ‘I can't see the words now,’ Mo says. They take one breath and face Liv."
    "You put the actual page in the satchel on the bench."
    :after #("bench-bag") :carry #(page) :reveal #(#(page satchel.id))
    :pattern "return the page inside with ?thing")

   (Beat "bag-test" "bag-test" liv.id
    "Liv taps her boot once. Mo waits, then says, ‘The water was quiet.’ A long silence follows. Liv keeps her mouth shut, though her lips move. Mo squeezes their hands together. ‘Then a little boat came round the bend!’ The last word comes out so loudly that Beni laughs, this time without hiding anything. Mo laughs too and asks to try the line once more."
    "Mo found the next words without looking at the page."
    :after #("bag-page")
    :pattern "listen without the page with ?thing")

   (Beat "bag-end" "bag-end" mo.id
    "Mo starts again, waiting after the tap. The first line is quiet; the boat comes round the bend in a voice that Beni can hear from the stand. ‘I nearly asked Liv for it,’ Mo says, ‘but I found it.’ They leave the satchel on the bench for the moment. Liv claps once, and Beni claps after her, a little too late."
    "Mo completed the memory rehearsal with the page in the satchel."
    :after #("bag-test")
    :pattern "finish the memory part with ?thing")

   (Beat "choose-board" "choose-board" mo.id
    "‘On the board,’ Mo says. ‘Beni can see the words he missed. I want him to listen to me and not only look down.’ Beni puts a hand to his chest. ‘A hard job for an audience of one.’ Mo points out the little peg beside the board as a place for their satchel. They haven't hung it up, and you still hold the page."
    "Mo chose the board plan without moving the bag or page."
    :after #("offer-paths") :group "page-plan"
    :pattern "choose the board plan with ?thing")

   (Beat "peg-bag" "peg-bag" mo.id
    "Mo lifts the satchel by its firm grip and hangs it on the little peg beside the board. It settles with its plain gray side toward the road. Mo tests the grip with one finger, then lets go. ‘There. I can see my bag and the board at the same time.’ You still hold the page; the board is clear for it."
    "Mo hung the satchel on the peg beside the board."
    :after #("choose-board") :reveal #(#(satchel.id peg))
    :pattern "hang the satchel with ?thing")

   (Beat "board-page" "board-page" mo.id
    "Mo holds the board steady while you set the page under its two small clips. You lift the lower edge so the words sit straight, then let go. The page stays on the board, no longer in your hand. Beni steps back to make room for Mo. ‘I can read it from here,’ he says. Mo points above the first line. ‘And look at me there.’"
    "You placed the page on the board for Beni to read."
    :after #("peg-bag") :carry #(page) :reveal #(#(page board))
    :pattern "show the page on the board with ?thing")

   (Beat "board-test" "board-test" beni.id
    "Liv taps her boot, and Beni looks down at the page at once. Mo waits. Beni keeps reading silently until Mo says, ‘Up here!’ His head comes up, and Mo begins the line about the boat. ‘I missed the start again,’ he says. They try once more: he looks at the page before the tap, then at Mo after it. This time he hears every word."
    "Beni tried looking at the page first and at Mo after the pause."
    :after #("board-page")
    :pattern "try the listening game with ?thing")

   (Beat "board-end" "board-end" mo.id
    "Mo points to the page, then drops their hand. Liv's boot taps; Beni looks up. ‘The water was quiet,’ Mo says, and goes on to the boat. Beni keeps his eyes on Mo until the line ends. ‘I didn't have to read while you were talking,’ he says. Mo gives the page a little wave. It stays on the board beside their hanging satchel."
    "Mo completed the rehearsal with the page displayed on the board."
    :after #("board-test")
    :pattern "finish the audience part with ?thing")

   (Beat "ask-joke" "ask-joke" beni.id
    "Beni rubs the back of his neck. ‘I wanted to hear Mo laugh. I didn't think they'd tip the bag.’ Mo says, ‘I thought you could hear something I couldn't.’ Beni nods. ‘Next time I'll tell you it's a game before I make the sound.’ Mo considers that. ‘Then I might make one too, and you can guess.’"
    "Beni explained the mistake he made with the joke."
    :after #("show-tin")
    :pattern "ask ?thing about the joke")

   (Beat "ask-words" "ask-words" mo.id
    "Mo says they like the word ‘bend’ best. ‘The boat can be coming, but you can't see it yet.’ They make a little curve in the air with one finger. Liv says that gave her a picture before Mo reached the end of the line. ‘That's why I want a pause,’ Mo says. ‘Not a big one. Just enough for the boat to come round.’"
    "Mo explained why the bend matters in their words."
    :after #("read-page")
    :pattern "ask ?thing about the bend")

   (Beat "ask-listening" "ask-listening" liv.id
    "Liv says she nearly supplied the next word the first time Mo stopped. ‘I know the line, and my mouth was ready before Mo was.’ She presses her lips together to show you, then laughs. ‘A listener can wait without leaving someone alone. If Mo asks for help, I'll give it. If they are thinking, I can give them a little time.’"
    "Liv described how she can leave room for Mo to find a word."
    :after #("try-pause")
    :pattern "ask ?thing about waiting")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {mo.id road.id liv.id road.id beni.id road.id}
  :props {satchel.id mo.id page satchel.id tin beni.id
          patch road.id stand road.id bench road.id peg road.id board road.id}
  :local {
    page (Entity "feature" "the rehearsal page" #("page")
           "A page with Mo's lines about quiet water and a little boat.")
    tin (Entity "feature" "the little tin" #("tin")
          "A little tin with a pebble inside.")
    patch (Entity "feature" "the clear patch" #("patch")
            "A clear patch of pavement beside the stand.")
    stand (Entity "feature" "the little stand" #("stand")
            "A small stand beside the public path.")
    bench (Entity "feature" "the small bench" #("bench")
            "A small wooden bench beside the stand.")
    peg (Entity "feature" "the little peg" #("peg")
          "A little peg beside the board.")
    board (Entity "feature" "the little board" #("board")
            "A board with two small clips for a page.")}
  :fixtures [satchel.id page tin patch stand bench peg board]
  :open-holders {satchel.id "in" patch "on" stand "on"
                 bench "on" peg "on" board "on"}
  :aliases {mo.id #("mo") liv.id #("liv") beni.id #("beni")
            satchel.id #("satchel")}
  :answers {"where is mos satchel" satchel-place
            "where is the page" page-place
            "where is the tin" tin-place
            "what did beni do" joke-state
            "what is mo planning" mo-plan
            "what happened to the rehearsal" rehearsal-state}
  :village v))

(setv q "where is the page"
      common #("ask mo about the satchel"
               q
               "listen at the bag with mo"
               q
               "find the sound with beni"
               q
               "gather the page with mo"
               q
               "read the page with mo"
               "try the pause with liv"
               "compare the sounds with beni"
               "offer the next part to mo"))

(setv walkthroughs
 {"bag-end"
  (+ common #("choose the bag plan with mo"
              q
              "settle the satchel with mo"
              q
              "return the page inside with mo"
              q
              "listen without the page with liv"
              "finish the memory part with mo"))
  "board-end"
  (+ common #("choose the board plan with mo"
              q
              "hang the satchel with mo"
              q
              "show the page on the board with mo"
              q
              "try the listening game with beni"
              "finish the audience part with mo"))})

(setv optional-common
 #("ask mo about the satchel"
   q
   "listen at the bag with mo"
   q
   "find the sound with beni"
   "ask beni about the joke"
   "gather the page with mo"
   q
   "read the page with mo"
   "ask mo about the bend"
   "try the pause with liv"
   "ask liv about waiting"
   "compare the sounds with beni"
   "offer the next part to mo"))

(setv optional-walkthroughs
 {"bag-end"
  (+ optional-common #("choose the bag plan with mo"
                       "what is mo planning"
                       "settle the satchel with mo"
                       "where is mos satchel"
                       "return the page inside with mo"
                       q
                       "listen without the page with liv"
                       "finish the memory part with mo"))
  "board-end"
  (+ optional-common #("choose the board plan with mo"
                       "what is mo planning"
                       "hang the satchel with mo"
                       "where is mos satchel"
                       "show the page on the board with mo"
                       q
                       "try the listening game with beni"
                       "finish the audience part with mo"))})
