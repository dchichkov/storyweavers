"Two meanings beside Hana's paint board."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "hana-kish-cloth-bag")
      hana (v.fact "hana-kish")
      aki (v.fact "aki-kish")
      home (v.fact "hazelcross-25-long-paddock")
      street (v.fact "long-paddock")
      panel "hana-board-paint-panel"
      crate "hana-board-crate"
      stand "hana-board-stand"
      paper "hana-board-paper")

(assert (and (= (get hana.fields "pronouns") "she")
             (= (get aki.fields "pronouns") "they")))
(assert (and (= (bag.one "owner") hana.id)
             (bag.allowed? "shift" hana.id)
             (bag.allowed? "lend" hana.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (get bag.fields "use") "shop")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("hana-kish-cloth-bag" "hana-kish" "aki-kish"
                     "hazelcross-25-long-paddock" "long-paddock"))

(defn bag-place [w]
  (at-item w bag.id))

(defn paper-place [w]
  (at-item w paper))

(defn words-state [w]
  (cond
    (in "meaning" w.story)
      "Hana means near the board, not touching it. The paper test showed why that difference matters."
    (in "near-test" w.story)
      "The paper has been tried touching the board and near it. Hana has not yet settled what she means."
    (in "hear-words" w.story)
      "Hana said to put the bag by the board. That could mean touching the board or simply near it."
    True
      "Hana has not yet explained where she wants the bag."))

(defn promise-state [w]
  (cond
    (in "lend-bag" w.story)
      "Aki remembered their promise to ask first. Hana has lent them the bag for the move to the crate."
    (in "choose-stand" w.story)
      "Aki remembered their promise to ask first. Hana chose to move her bag herself."
    (in "try-bag" w.story)
      "Aki remembered their promise to ask Hana before touching her things. Hana has not lent them the bag."
    True
      "Aki has not yet spoken about their promise."))

(defn paint-state [w]
  (cond
    (in "see-mark" w.story)
      "Aki noticed a gray mark on the paper after its edge touched the wet paint. The bag did not touch the paint."
    (in "touch-test" w.story)
      "The paper touched the wet stripe and picked up a gray mark. Aki has not yet pointed it out."
    True
      "The gray stripe on the board is wet. The paper has not touched it."))

(defn choice-state [w]
  (cond
    (in "crate-end" w.story)
      "Hana's bag is on the crate, where Aki set it after Hana lent it to them."
    (in "stand-end" w.story)
      "Hana's bag is on the stand, where she set it herself."
    (in "crate-check" w.story)
      "The bag is on the crate; Hana and Aki have looked at its position."
    (in "stand-check" w.story)
      "The bag is on the stand; Hana and Aki have looked at its position."
    (in "place-crate" w.story)
      "Aki has set the bag on the crate."
    (in "lend-bag" w.story)
      "Hana lent Aki the bag for the move to the crate. Aki has not set it down yet."
    (in "place-stand" w.story)
      "Hana has set the bag on the stand."
    (in "choose-crate" w.story)
      "Hana chose the crate. She has not yet lent Aki the bag."
    (in "choose-stand" w.story)
      "Hana chose the stand. She has not yet moved the bag."
    True
      "Hana has not yet chosen a resting place for the bag."))

(setv story-type
  (connected-story
    "Hana and the Wet Gray Stripe"
    street.id
    "Aki catches a paper square just before it blows against a wet gray stripe. A small paint board leans beside a folding stand on Long Paddock; a crate stands a little way off. Hana holds her brown cloth shopping bag. ‘Put it by the board,’ she says, and Aki looks from the bag to the wet paint. Their hand stops in the air."
    "Work out what Hana means, then help her put her bag somewhere she chooses."
    {"stand-end" #("bag-on-stand" "The bag rests on the stand, near the board but clear of the wet stripe.")
     "crate-end" #("bag-on-crate" "The bag rests on the crate, near the board but clear of the wet stripe.")}
    #(
      (Beat "try-bag" "try-bag" aki.id
        "You ask Aki to move the bag at once. Their hand drops. ‘I promised Hana I'd ask before I touched her things,’ they say softly. ‘I nearly forgot.’ Hana keeps hold of the bag, looking at the gray stripe. ‘I'm glad you stopped. I haven't said who should move it yet.’ Aki lets out a breath and points at the paper instead."
        "Aki stopped trying to move and remembered their promise."
        :pattern "try moving the bag with ?thing")

      (Beat "hear-words" "hear-words" hana.id
        "‘By the board,’ Hana says again, in her low voice. ‘I want it close while I finish here, then I'll take it to the shop.’ Aki points first to the board's painted face and then to the space beside it. ‘Close enough to touch, or just close?’ Hana looks at both places. ‘I didn't say, did I? Let's find out what those words could do.’"
        "Hana's instruction has two possible readings."
        :after #("try-bag")
        :pattern "hear the instruction from ?thing")

      (Beat "touch-test" "touch-test" hana.id
        "At Hana's nod, you lift the paper square from the crate and press its edge against the board. It stays there for a moment, touching the gray stripe. ‘That is one way to put something by it,’ Hana says. The paint has a sharp smell. Aki leans close without touching the paper; Hana keeps her bag well away from the board."
        "The visitor tested the touching reading with the paper."
        :after #("hear-words")
        :reveal #(#(paper panel))
        :pattern "test touching the board with ?thing")

      (Beat "see-mark" "see-mark" aki.id
        "‘Oh,’ Aki says. They point to a gray mark spreading across the paper's edge. They had thought the stripe looked dry from where they stood. Hana bends to see it too. ‘The bag would have picked that up,’ she says. Aki's face grows warm. ‘I was ready to put it right there. I'm glad we used paper first.’"
        "Aki saw the wet paint mark and recognized their mistake."
        :after #("touch-test")
        :pattern "spot the mark with ?thing")

      (Beat "near-test" "near-test" aki.id
        "You lift the paper by its clean corner and set it back on the crate. The gray edge faces up. There is air between the paper and the painted board, but the two are still close enough to reach from the same place. Aki looks along the gap. ‘That's by it too,’ they say. Hana gives a quick smile and nods."
        "The visitor tested the near reading without touching the board."
        :after #("see-mark")
        :reveal #(#(paper crate))
        :pattern "test the space beside the board with ?thing")

      (Beat "meaning" "settle-meaning" hana.id
        "Hana holds her bag up by its firm grip. ‘I meant near the board, with a gap. Not against the paint.’ She looks at the paper's gray edge, then at the clean cloth. ‘I should have said that.’ Aki points out two places with room for the gap: the folding stand and the crate. Hana studies them before choosing either one."
        "Hana settled on the near reading."
        :after #("near-test")
        :pattern "settle the meaning with ?thing")

      (Beat "choose-stand" "choose-stand" hana.id
        "Hana points to the folding stand. ‘I'll use that. I can set the bag there myself, and the grip will be easy to reach when I leave.’ Aki steps aside to give her room. She still holds the bag; pointing has not moved it. The paper remains on the crate, with its gray mark facing up in the light."
        "Hana chose to move her own bag to the stand."
        :after #("meaning") :group "resting-place"
        :pattern "choose the stand with ?thing")

      (Beat "place-stand" "place-stand" hana.id
        "At your signal, Hana carries the bag across the short gap and settles it on the stand. The brown cloth lies clear of the painted board, and the grip rests on top. She takes her hand away. Aki watches the gap instead of the bag alone. ‘I can see daylight there,’ they say. The bag stays where Hana placed it."
        "Hana moved her bag onto the stand."
        :after #("choose-stand")
        :reveal #(#(bag.id stand))
        :pattern "guide the bag to the stand with ?thing")

      (Beat "stand-check" "stand-check" aki.id
        "Aki crouches beside the stand and looks from the bag's edge to the board. ‘A whole gap,’ they say, holding a finger up to show its width without touching either thing. Hana checks from the other side. The bag's grip is still easy for her to reach. Aki grins. ‘Your words make a better picture now than they did before.’"
        "Aki and Hana checked the gap beside the stand."
        :after #("place-stand")
        :pattern "check the stand gap with ?thing")

      (Beat "stand-end" "finish-stand" hana.id
        "Hana leaves the bag on the stand for now and turns back to the board. ‘When I'm ready for the shop, I'll know which side to reach from.’ Aki lifts the marked paper by its clean corner to show her, then leaves it on the crate. ‘Next time I hear “by”,’ they say, ‘I might ask how close.’ Hana laughs. ‘Please do.’"
        "Hana left her bag on the stand."
        :after #("stand-check")
        :pattern "finish beside the stand with ?thing")

      (Beat "choose-crate" "choose-crate" hana.id
        "Hana points to the crate. ‘There's room beside the paper. Aki, would you like to set my bag there for me?’ Aki's face lights up, but they keep their hands at their sides. Hana still holds the bag; choosing a place has not moved it or put it in anyone else's hands. The clean part of the crate waits beside the marked square."
        "Hana chose the crate and offered Aki the job."
        :after #("meaning") :group "resting-place"
        :pattern "choose the crate with ?thing")

      (Beat "lend-bag" "lend-bag" hana.id
        "‘May I take it to the crate?’ Aki asks. ‘Yes, for that,’ Hana says, and passes them the bag by its grip. Aki holds it away from the wet board. The paper is still on the crate; the bag is not there yet. ‘Thanks for asking,’ Hana adds. Aki gives a small bow with their free hand. ‘I did remember this time.’"
        "Hana lent Aki her bag for the move to the crate."
        :after #("choose-crate")
        :reveal #(#(bag.id aki.id))
        :pattern "ask for the bag with ?thing")

      (Beat "place-crate" "place-crate" aki.id
        "You point to the clean part of the crate. Aki carries the bag around the board and sets it there, beside the paper but not on its gray edge. They let go of the grip. Hana watches the cloth settle. ‘That leaves the mark where we can see it,’ she says. Aki steps back, leaving both the paper and the bag visible."
        "Aki moved the lent bag onto the crate."
        :after #("lend-bag")
        :reveal #(#(bag.id crate))
        :pattern "guide the bag to the crate with ?thing")

      (Beat "crate-check" "crate-check" hana.id
        "Hana looks down between the bag and the board. The crate is close to the board, but the cloth does not touch the paint. Aki points to the paper's gray edge. ‘That can stay facing up. It won't meet the bag there.’ Hana shifts her view, not the bag, and agrees. The two things sit side by side on the crate."
        "Hana checked the bag and paper on the crate."
        :after #("place-crate")
        :pattern "check the crate gap with ?thing")

      (Beat "crate-end" "finish-crate" aki.id
        "Aki takes their hand away from the crate and looks at Hana. ‘The short loan is finished,’ they say. ‘Your bag is here when you want it.’ Hana smiles. ‘And the paper can show me which stripe not to touch.’ She leaves the bag on the crate for now. Aki turns the clean side of their own hand toward her in a little wave."
        "Aki finished the agreed move and left the bag on the crate."
        :after #("crate-check")
        :pattern "finish beside the crate with ?thing")

      (Beat "promise-talk" "recall-promise" aki.id
        "Aki tells you about the promise in their soft voice. ‘Hana and I agreed I'd ask before touching her things. It isn't hard to ask, but I can be quick with my hands when I want to help.’ They look at Hana. ‘Stopping gives her a chance to say what she wants.’ Hana nods. ‘And it gives me a chance to say it clearly.’"
        "Aki explained the promise to ask before touching Hana's things."
        :after #("try-bag")
        :pattern "ask ?thing about the promise")

      (Beat "mark-talk" "remember-mark" aki.id
        "‘I saw the gray stripe before we tried the paper,’ Aki says. ‘I thought it was dry. I only saw the mark after the paper touched it.’ They hold a finger and thumb a little way apart. ‘From here, a smooth stripe and a dry stripe can look much the same.’ Hana thanks them for saying what they saw and what they only guessed."
        "Aki separated what they saw from what they guessed."
        :after #("see-mark")
        :pattern "ask ?thing about the gray mark")

      (Beat "bag-talk" "describe-bag" hana.id
        "Hana describes the bag she uses for shopping. ‘It's small and light, and the cloth has a good firm grip. I like the plain brown side; I don't want a gray mark from a hand across it.’ She smiles at Aki. ‘A paper mark is much easier to keep as a reminder.’ She does not ask anyone to move the bag while she speaks."
        "Hana described her cloth shopping bag."
        :after #("try-bag")
        :pattern "ask ?thing about her shopping bag")

      (Beat "word-talk" "consider-words" aki.id
        "Aki says the word again: ‘By.’ They point to a space close to their boot, then to the boot itself. ‘I could use it either way. If I only hear the word, I can't tell which picture Hana has in her head.’ Hana says she sometimes uses the same word without thinking about the gap. Aki nods. ‘That's why I want to ask.’"
        "Aki explained the two possible pictures."
        :after #("hear-words")
        :pattern "ask ?thing about the word by")

      (Beat "stand-talk" "describe-stand" hana.id
        "Hana shows you the folding stand without moving anything on it. ‘It has a broad enough top for the bag, and I can see the board from here. The crate has a broad top too.’ She measures a gap with her hands. ‘Either place can be near without making the cloth touch the wet stripe. I can choose which I want.’"
        "Hana described the two places near the board."
        :after #("meaning")
        :pattern "ask ?thing about the stand")

      (Beat "path-talk" "consider-path" aki.id
        "Aki looks along the paved way. ‘I want people to have room to pass, even while we're looking at the board,’ they say. They point along the open side of the stand and crate. ‘We can stay close to our things instead of spreading across the path.’ Hana moves one boot nearer the edge and gives Aki a quick nod."
        "Aki noticed the open way along the paving."
        :after #("meaning")
        :pattern "ask ?thing about the path")

      (Beat "paper-talk" "read-paper" aki.id
        "Aki studies the small paper square. One edge carries the gray mark from the board; the other corner is clean. ‘It gave us an answer without using Hana's bag for the test,’ they say. Hana tilts her head. ‘And it didn't choose a resting place for me. I still had to say what I wanted.’ Aki smiles at the difference."
        "Aki considered what the paper test did and did not decide."
        :after #("near-test")
        :pattern "study the paper with ?thing")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {hana.id street.id aki.id street.id}
    :props {bag.id hana.id panel street.id crate street.id
            stand street.id paper crate}
    :local {
      panel (Entity "feature" "the paint board" #("board" "paint board")
                    "A small board leans beside the stand. Its gray stripe is wet.")
      crate (Entity "feature" "the crate" #("crate")
                    "A low crate with a broad top stands near the board.")
      stand (Entity "feature" "the folding stand" #("stand")
                    "A folding stand has a broad top near the board.")
      paper (Entity "feature" "the paper square" #("paper" "square")
                    "A small square of paper with a folded corner.")}
    :fixtures [bag.id panel crate stand paper]
    :open-holders {panel "on" crate "on" stand "on"}
    :aliases {hana.id #("hana") aki.id #("aki") bag.id #("bag" "cloth bag")}
    :answers {"where is the bag" bag-place
              "where is the paper" paper-place
              "what did hana mean" words-state
              "what did aki promise" promise-state
              "what happened to the paint" paint-state
              "what has hana chosen" choice-state}
    :village v))

(setv common
  #("try moving the bag with aki"
    "where is the bag?"
    "where is the paper?"
    "hear the instruction from hana"
    "test touching the board with hana"
    "where is the bag?"
    "where is the paper?"
    "spot the mark with aki"
    "test the space beside the board with aki"
    "where is the bag?"
    "where is the paper?"
    "settle the meaning with hana"))

(setv walkthroughs
  {"stand-end"
    (+ common #("choose the stand with hana"
                "where is the bag?"
                "guide the bag to the stand with hana"
                "where is the bag?"
                "where is the paper?"
                "check the stand gap with aki"
                "finish beside the stand with hana"))
   "crate-end"
    (+ common #("choose the crate with hana"
                "where is the bag?"
                "ask for the bag with hana"
                "where is the bag?"
                "guide the bag to the crate with aki"
                "where is the bag?"
                "where is the paper?"
                "check the crate gap with hana"
                "finish beside the crate with aki"))})

(setv optional-walkthroughs
  {"stand-end"
    (+ common #("ask aki about the promise"
                "ask aki about the gray mark"
                "ask hana about her shopping bag"
                "ask aki about the word by"
                "ask hana about the stand"
                "ask aki about the path"
                "study the paper with aki"
                "choose the stand with hana"
                "guide the bag to the stand with hana"
                "check the stand gap with aki"
                "finish beside the stand with hana"))
   "crate-end"
    (+ common #("choose the crate with hana"
                "ask for the bag with hana"
                "guide the bag to the crate with aki"
                "ask aki about the promise"
                "ask aki about the gray mark"
                "ask hana about her shopping bag"
                "ask aki about the word by"
                "ask hana about the stand"
                "ask aki about the path"
                "study the paper with aki"
                "check the crate gap with hana"
                "finish beside the crate with aki"))})
