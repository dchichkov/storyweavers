"A joke leaves Dev's bag with a choice at its seam."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "dev-patel-cloth-bag")
      dev (v.fact "dev-patel")
      kiran (v.fact "kiran-patel")
      usha (v.fact "usha-patel")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      lane (v.fact "haw-lane"))

(assert (= (bag.one "owner") dev.id))
(assert (= (bag.attribute "base") "cloth"))
(assert (bag.allowed? "shift" dev.id))
(assert (and (= (get dev.fields "pronouns") "he")
             (= (get kiran.fields "pronouns") "they")
             (= (get usha.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("dev-patel-cloth-bag" "dev-patel" "kiran-patel"
                     "usha-patel" "gorsewell-23-well-steps" "well-steps" "haw-lane")
      board "growl-board"
      tray "growl-tray"
      mat "growl-mat"
      pebble "growl-pebble"
      strip "growl-strip"
      cloth "growl-cloth"
      thread "growl-thread"
      drawing "growl-drawing")

(defn bag-place [w]
  (at-item w bag.id))

(defn pebble-place [w]
  (at-item w pebble))

(defn seam-state [w]
  (cond
    (in "sew-seam" w.story)
      (if (in "test-repair" w.story)
        "Usha stitched the open seam. A folded cloth has been used for a gentle test; the seam held during that test."
        "Usha stitched the open seam. The repair has not been tested yet.")
    (in "miss-catch" w.story)
      "The seam opened when Dev shook the bag. The loose edge is still not sewn."
    True
      "The bag's seam has not opened."))

(defn choice-state [w]
  (cond
    (in "choose-sew" w.story)
      "Dev chose to have the seam sewn now."
    (in "choose-keep" w.story)
      "Dev chose to leave the seam open for a closer look."
    (in "compare-plans" w.story)
      "Dev has heard both ideas but has not chosen."
    True
      "Dev has not chosen what to do with the seam."))

(defn joke-state [w]
  (if (in "answer-growl" w.story)
    "Kiran made the growling sound and had slipped a pebble into the bag to make it rattle."
    "Kiran has not explained the growl."))

(defn drawing-place [w]
  (at-item w drawing))

(defn test-state [w]
  (cond
    (in "test-repair" w.story)
      "Kiran gently put a folded cloth into the sewn bag; the seam held during that one test."
    (in "sew-seam" w.story)
      "The seam has been sewn, but Kiran has not tested it."
    True
      "There has not been a test of a sewn seam."))

(setv story-type
  (connected-story
    "Kiran's Growling Bag"
    street.id
    "A growl comes from Dev's small tan bag. Kiran stands beside him on Well Steps, trying not to laugh. Usha has brought a tray and a folded cloth outside; a board and a small mat lie beside the path. Dev has just brought his bag from home. He holds it up and gives it a confused look."
    "Find out what happened to the bag, then help Dev decide what to do with its seam."
    {"sew-end" #("seam-sewn" "The sewn bag rests on the tray, with the folded cloth inside.")
     "keep-end" #("seam-kept" "The open seam rests on the mat, with the pebble beside it.")}
    #(
      (Beat "answer-growl" "answer-growl" kiran.id
        "‘It's awake!’ Kiran says, then makes the growl again without moving their lips. Dev gives them a long look. Kiran laughs. ‘All right, that was me. I slipped a pebble in too, so it would rattle when you picked it up.’ Dev smiles despite himself. He lifts the bag a little higher, listening for the pebble."
        "Kiran explained the growl and the pebble."
        :pattern "answer ?thing about the growl")

      (Beat "miss-catch" "miss-catch" dev.id
        "Dev shakes the bag to hear the rattle. There is a short tearing sound: the seam opens, and the pebble drops through. You reach for the bag, but miss. It lands on the board, while the pebble skips onto the paving. Kiran's smile goes. ‘I thought the pebble was too small to do anything.’ Dev crouches, looking at the loose edge."
        "The catch failed; the bag fell onto the board and the pebble fell onto the paving."
        :after #("answer-growl")
        :reveal #(#(bag.id board) #(pebble street.id))
        :pattern "try to catch the bag with ?thing")

      (Beat "slide-pebble" "slide-pebble" pebble
        "You slide the pebble across the paving and onto the board, away from passing feet. It makes a small, hard click against the wood. Kiran crouches beside you. ‘That was in the bag before Dad shook it,’ they say. Dev asks them not to press it against the open seam; he wants to see the edge as it fell."
        "The visitor moved the pebble onto the board."
        :after #("miss-catch")
        :reveal #(#(pebble board))
        :pattern "slide ?thing onto board")

      (Beat "ask-tear" "ask-tear" dev.id
        "Dev points to the loose edge without pulling it. ‘I shook it, and then I heard the tearing sound. I didn't see the first thread give way.’ His voice is warm, but he takes his time over the words. Kiran says they didn't see it either. Dev would like a bag he can use, and also wants to know what the opening can tell him."
        "Dev separated what he heard from what he saw."
        :after #("slide-pebble")
        :pattern "ask ?thing about the tear")

      (Beat "test-pull" "test-pull" kiran.id
        "Kiran lays a paper strip on the board and holds its two edges together. You pull gently at one edge while they hold the other. The edges slip apart. ‘That looks a bit like it,’ Kiran says. Dev nods, then points out that paper isn't the bag's cloth. The strip can show a way an edge might move, not exactly what happened."
        "Kiran and the visitor tried a pull with a paper strip."
        :after #("ask-tear")
        :reveal #(#(strip board))
        :pattern "test the pull with ?thing")

      (Beat "compare-plans" "compare-plans" usha.id
        "Usha sets her hand beside the tray. ‘I can sew the seam now, if Dev wants. The bag could be used sooner.’ Kiran points to the mat. ‘Or leave it open so we can see both edges later.’ Dev looks from one place to the other. He asks you to help him settle on one plan; neither place has the bag yet."
        "Usha and Kiran offered different plans for the seam."
        :after #("test-pull")
        :pattern "compare the choices with ?thing")

      (Beat "choose-sew" "choose-sew" dev.id
        "‘Let's sew it now,’ Dev says. He wants his shop bag back in use, even if that means the loose edges won't stay as they are. Usha takes a length of thread from her pocket. Kiran asks to see the repair before anything heavy goes inside. The bag remains on the board; Dev points out the empty tray."
        "Dev chose sewing; the bag remained on the board."
        :after #("compare-plans") :group "seam-choice"
        :pattern "choose sewing with ?thing")

      (Beat "shift-tray" "shift-tray" dev.id
        "At Dev's invitation, you lift his bag by its sound edge and settle it on Usha's tray. The tray gives a little clack on the paving. The open seam faces up, and the pebble stays on the board. Usha brings her hands close to the cloth. ‘There's enough light here,’ she says, ‘and I can work without holding the bag in the air.’"
        "The visitor moved Dev's bag from the board onto the tray."
        :after #("choose-sew")
        :reveal #(#(bag.id tray))
        :pattern "move the bag to the tray with ?thing")

      (Beat "sew-seam" "sew-seam" usha.id
        "Usha brings the loose edges together and sews along the opening. Her needle catches the light as her hands move. When she finishes, she cuts the thread and leaves the short end on the tray beside the bag. Dev bends close. ‘That's neat,’ he says. Usha smiles. ‘Let it have a small test before you fill it for the shop.’"
        "Usha sewed the seam and left a short end of thread on the tray."
        :after #("shift-tray")
        :reveal #(#(thread tray))
        :pattern "sew the seam with ?thing")

      (Beat "test-repair" "test-repair" kiran.id
        "Kiran folds the soft cloth once more and eases it into the bag on the tray. Dev steadies the tray while you watch the sewn edge. It holds as the cloth settles. ‘No rattle this time,’ Kiran says, very quietly. Usha laughs. The little test shows what happened with the cloth; it doesn't tell them how the seam would hold a heavy load."
        "Kiran tested the sewn bag with the folded cloth."
        :after #("sew-seam")
        :reveal #(#(cloth bag.id))
        :pattern "test the sewn bag with ?thing")

      (Beat "sew-end" "sew-end" dev.id
        "Dev runs a finger beside the new stitches, not over the needle holes. ‘I can use it again,’ he says, ‘and I'll start with something light.’ Kiran offers him the pebble instead. He gives them a questioning look, and they close their hand around the air above it. The pebble stays on the board. For now, Dev leaves the bag and cloth on the tray."
        "Dev accepted the repair and left the bag on the tray."
        :after #("test-repair")
        :pattern "finish the sewing with ?thing")

      (Beat "choose-keep" "choose-keep" dev.id
        "Dev looks at the edge once more. ‘Not yet, Usha. I want to keep it open and look at how it came apart.’ Usha puts the thread back in her pocket. Kiran smiles, then asks if they can make a drawing of the seam. Dev agrees. The bag is still on the board; the mat beside it is empty."
        "Dev chose to keep the seam open; the bag remained on the board."
        :after #("compare-plans") :group "seam-choice"
        :pattern "choose the open seam with ?thing")

      (Beat "shift-mat" "shift-mat" dev.id
        "Dev holds the board steady while you lift the bag by its sound edge and lay it on the mat. The open seam faces up. The mat gives the tan cloth a dark, plain place to rest, and the loose edge is easy to see. ‘That's it,’ Dev says. He leaves enough space beside the bag for Kiran to look."
        "The visitor moved Dev's bag from the board onto the mat."
        :after #("choose-keep")
        :reveal #(#(bag.id mat))
        :pattern "move the bag to the mat with ?thing")

      (Beat "draw-seam" "draw-seam" kiran.id
        "Kiran takes out a small card and draws two lines for the open edges. You point to the short loose thread, and they add it to the picture. ‘This bit goes here,’ they say, turning the card so Dev can see. They place the drawing on the board. The bag remains on the mat, with the seam open rather than sewn."
        "Kiran drew the open seam and placed the drawing on the board."
        :after #("shift-mat")
        :reveal #(#(drawing board))
        :pattern "draw the seam with ?thing")

      (Beat "place-pebble" "place-pebble" usha.id
        "Usha lifts the pebble from the board and sets it on the mat beside the bag, not inside it. ‘Here's the rattle,’ she says. Kiran compares its round edge with the opening but doesn't push it through. Dev looks at the drawing and then the bag. He can come back to the loose edges without first undoing a repair."
        "Usha placed the pebble beside the open bag."
        :after #("draw-seam")
        :reveal #(#(pebble mat))
        :pattern "set the pebble beside the bag with ?thing")

      (Beat "keep-end" "keep-end" dev.id
        "Dev leans over the mat, his hands in his pockets. ‘I can mend it later,’ he says. ‘For now I want another look at that edge.’ Kiran points to their drawing, pleased with the little line for the thread. Usha tells Dev where she left her sewing thread. The bag stays open on the mat, and the pebble stays beside it."
        "Dev left the seam open for another look."
        :after #("place-pebble")
        :pattern "finish the open seam with ?thing")

      (Beat "why-growl" "why-growl" kiran.id
        "‘I wanted him to think there was an animal in there,’ Kiran says. They make a very small growl, then stop. ‘I didn't think he'd shake it so hard.’ They look toward Dev. ‘Sorry about the bag, Dad.’ Dev gives their shoulder a brief squeeze. He says he knows the joke wasn't meant to break it."
        "Kiran explained the joke and said they were sorry."
        :after #("miss-catch")
        :pattern "ask ?thing why it growled")

      (Beat "bag-history" "bag-history" dev.id
        "Dev describes the bag he brought from home: small, tan cloth, with gray trim and a plain face. He uses it for the shop. ‘It usually lives on a hook,’ he says. ‘I should have looked at the seam before shaking it, but I was trying to find out what was making the noise.’ He gives Kiran a quick smile."
        "Dev described his bag and its usual use."
        :after #("miss-catch")
        :pattern "ask ?thing about the shop bag")

      (Beat "usha-hands" "usha-hands" usha.id
        "Usha rubs her hands together and a little flour falls onto the paving. ‘I was going to use the tray for something else,’ she says. ‘Then I heard the growl.’ Her low laugh comes back as she remembers Dev's face. She is a baker, and her hands are used to careful work, though she says a seam takes a different touch from dough."
        "Usha explained why she came over with the tray."
        :after #("answer-growl")
        :pattern "ask ?thing about her hands")

      (Beat "paper-question" "paper-question" kiran.id
        "Kiran picks up one end of the paper strip without touching the bag. ‘I can make the paper open again,’ they say, ‘but that doesn't mean the bag opened in the same way.’ They let the end settle back on the board. Dev says that is why he wanted to see the actual cloth, not only the little test."
        "Kiran described what the paper test can and cannot show."
        :after #("test-pull")
        :pattern "ask ?thing about the paper test")

      (Beat "witness" "witness" usha.id
        "‘I heard the tearing sound,’ Usha says. ‘When I looked down, I saw the bag fall and the pebble go across the paving. I didn't see which thread moved first.’ She taps the edge of the tray. ‘Dev was holding the bag before that.’ Kiran nods. They remember the noise too, but not a first moving thread."
        "Usha described what she witnessed when the bag fell."
        :after #("miss-catch")
        :pattern "ask ?thing what she saw")
    )
    :rooms [street.id lane.id home.id]
    :closed [home.id]
    :cast {dev.id street.id kiran.id street.id usha.id street.id}
    :props {bag.id dev.id
            board street.id tray street.id mat street.id
            pebble None strip kiran.id cloth street.id thread usha.id drawing None}
    :local {
      board (Entity "feature" "the board" #("board")
        "A small board lies beside the path.")
      tray (Entity "feature" "the tray" #("tray")
        "Usha's tray has a flat surface.")
      mat (Entity "feature" "the dark mat" #("mat")
        "A small dark mat lies beside the board.")
      pebble (Entity "feature" "the pebble" #("pebble")
        "A small, round pebble.")
      strip (Entity "feature" "the paper strip" #("strip" "paper strip")
        "A strip of paper with two edges.")
      cloth (Entity "feature" "the folded cloth" #("cloth" "folded cloth")
        "A soft cloth, folded small.")
      thread (Entity "feature" "the short thread" #("thread" "short thread")
        "A short end of sewing thread.")
      drawing (Entity "feature" "the seam drawing" #("drawing" "seam drawing")
        "Kiran's card shows two lines and a short loose thread.")}
    :fixtures [bag.id board tray mat pebble strip cloth thread drawing]
    :open-holders {board "on" tray "on" mat "on" bag.id "in"}
    :aliases {dev.id #("dev") kiran.id #("kiran") usha.id #("usha")
              bag.id #("bag" "cloth bag")}
    :answers {
      "where is devs bag" bag-place
      "where is the pebble" pebble-place
      "what happened to the seam" seam-state
      "what has dev decided" choice-state
      "what did kiran do" joke-state
      "where is the drawing" drawing-place
      "how was the repair tested" test-state}
    :village v))

(setv common #(
  "answer kiran about the growl"
  "where is devs bag"
  "what happened to the seam"
  "try to catch the bag with dev"
  "where is devs bag"
  "what happened to the seam"
  "where is the pebble"
  "slide pebble onto board"
  "where is the pebble"
  "ask dev about the tear"
  "test the pull with kiran"
  "compare the choices with usha"))

(setv walkthroughs
  {"sew-end"
    (+ common #(
      "what has dev decided"
      "choose sewing with dev"
      "what has dev decided"
      "where is devs bag"
      "move the bag to the tray with dev"
      "where is devs bag"
      "what happened to the seam"
      "sew the seam with usha"
      "what happened to the seam"
      "how was the repair tested"
      "test the sewn bag with kiran"
      "how was the repair tested"
      "finish the sewing with dev"))
   "keep-end"
    (+ common #(
      "what has dev decided"
      "choose the open seam with dev"
      "what has dev decided"
      "where is devs bag"
      "move the bag to the mat with dev"
      "where is devs bag"
      "where is the drawing"
      "draw the seam with kiran"
      "where is the drawing"
      "where is the pebble"
      "set the pebble beside the bag with usha"
      "where is the pebble"
      "finish the open seam with dev"))})

(setv optional-walkthroughs
  {"sew-end"
    (+ common #(
      "ask kiran why it growled"
      "ask dev about the shop bag"
      "ask usha about her hands"
      "ask kiran about the paper test"
      "ask usha what she saw"
      "choose sewing with dev"
      "move the bag to the tray with dev"
      "sew the seam with usha"
      "test the sewn bag with kiran"
      "finish the sewing with dev"))
   "keep-end"
    (+ common #(
      "ask kiran why it growled"
      "ask dev about the shop bag"
      "ask usha about her hands"
      "ask kiran about the paper test"
      "ask usha what she saw"
      "choose the open seam with dev"
      "move the bag to the mat with dev"
      "draw the seam with kiran"
      "set the pebble beside the bag with usha"
      "finish the open seam with dev"))})
