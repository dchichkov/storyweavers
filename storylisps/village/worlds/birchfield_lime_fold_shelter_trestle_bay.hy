"Mae and Anwar find another use for Trestle Bay."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bay (v.fact "lime-fold-shelter-trestle-bay")
      road (v.fact "orchard-bank")
      shelter (v.fact "lime-fold-shelter")
      anwar (v.fact "anwar-hess")
      mae (v.fact "mae-cole")
      fold (v.fact "lime-fold")
      paper "trestle-sign-paper"
      patch "trestle-sign-patch"
      counter "trestle-sign-counter"
      floor "trestle-sign-floor"
      band "trestle-sign-band")

(assert (= (get bay.fields "access") "public"))
(assert (and (= (bay.attribute "ground") "tile")
             (= (bay.attribute "seat") "none")))
(assert (and (= (bay.one "building") shelter.id)
             (shelter.allowed? "manage" anwar.id)))
(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")
             (in mae.id (anwar.targets "neighbor"))))
(assert (and (= (road.attribute "access") "open")
             (in fold.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("lime-fold-shelter-trestle-bay"
                     "orchard-bank" "lime-fold-shelter"
                     "anwar-hess" "mae-cole" "lime-fold"))

(defn paper-place [w]
  (at-item w paper))

(defn band-place [w]
  (at-item w band))

(defn paper-shape [w]
  (cond
    (in "roll-paper" w.story)
      (if (in "band-paper" w.story)
        "The paper is rolled, with the band around it."
        "The paper is rolled; the band is not around it yet.")
    (in "press-fold" w.story)
      "The paper is folded. The first, crooked line is still visible."
    (in "bad-fold" w.story)
      "The paper is open, with a crooked line from Mae's first try."
    True "The paper is open and has not been folded."))

(defn paper-plan [w]
  (cond
    (in "hand-mae" w.story) "Mae has the folded paper."
    (in "hand-anwar" w.story) "Anwar has the rolled paper."
    (in "choose-fold" w.story)
      "Mae chose a fold so she can carry the paper herself."
    (in "choose-roll" w.story)
      "Mae chose a roll for Anwar to carry."
    (in "compare" w.story)
      "Mae and Anwar have offered two ways to carry the paper; neither is chosen."
    True "There is no carrying plan yet."))

(defn mistake-state [w]
  (if (in "bad-fold" w.story)
    "Mae tried to fold the paper over the edge. It slipped to the tile and left a crooked line."
    "Mae has not yet tried the fold at the counter."))

(defn bay-use [w]
  (cond
    (in "lay-paper" w.story)
      "They used the public counter as a work surface for Mae's paper."
    (in "find-surface" w.story)
      "Anwar has pointed out the public counter as a work surface."
    (in "suggest-bay" w.story)
      "Mae and Anwar have gone to Trestle Bay to find a surface."
    True
      "Trestle Bay is a place to wait; Mae has not yet tried it for her paper."))

(setv story-type
  (connected-story
    "Mae's Paper on the Waiting Counter"
    road.id
    "Crack! A broad sheet of paper jumps out of Mae's arms on Orchard Bank. She catches one corner against her coat, but the other is bending toward the pavement. Anwar reaches out and stops short. ‘Where do you want it?’ he asks. Mae's hands are full of paper and she can't get an answer out quickly enough."
    "Help Mae get her sign into a shape someone can carry."
    {"hand-mae" #("folded-for-mae"
                   "Mae has the folded sign. Anwar offers to hold the door when she is ready.")
     "hand-anwar" #("rolled-for-anwar"
                     "Anwar has the rolled sign. Mae's hands are free.")}
    #(
      (Beat "steady" "steady-paper" mae.id
        "You catch the loose edge before it touches the pavement. Mae lets out a breath. ‘Down there, please. Just for a moment.’ Together you lower the sheet onto a clear patch, with its written side up. The paper gives a dry little sound as it settles. Anwar keeps his boots back from the edge; now Mae can free her hands."
        "The visitor and Mae set the paper on the pavement."
        :reveal #(#(paper patch))
        :pattern "steady the paper with ?thing")

      (Beat "lift-street" "lift-street-paper" patch
        "Mae points to the two corners nearest you. You lift the paper with both hands, keeping the writing turned toward you. It is much wider than it first looked. ‘That says OPEN,’ Mae says, with a smile at your careful grip. ‘It's a sign for a window. I thought I could fold it while I walked, but it has other ideas.’"
        "The visitor picked up Mae's paper."
        :after #("steady")
        :reveal #(#(paper "pack"))
        :pattern "lift the paper from ?thing")

      (Beat "suggest-bay" "suggest-waiting-bay" mae.id
        "You suggest the waiting bay at the shelter. Mae looks across at it, then at the paper in your hands. ‘A place to wait can be a place to work for a minute,’ she says. Anwar likes the idea too. They go ahead to Trestle Bay while you follow with the sheet, taking care not to bend its corners."
        "Mae and Anwar went ahead to Trestle Bay."
        :after #("lift-street")
        :reveal #(#(mae.id bay.id) #(anwar.id bay.id))
        :pattern "suggest the bay to ?thing")

      (Beat "find-surface" "find-bay-surface" anwar.id
        "Anwar points to the public counter. Soft light falls across it, and the tile floor below is dry. ‘There's no seat here,’ he says. ‘But there's room to lay that out.’ Mae tests the edge with her fingertips. The counter is not as wide as the sheet, so one end will need attention when they begin to fold it."
        "Anwar found a public surface for the paper."
        :after #("suggest-bay")
        :pattern "find a work surface with ?thing")

      (Beat "lay-paper" "lay-sign-paper" counter
        "You lower the paper onto the counter, written side up. Mae takes the far corners and helps it settle without catching. The long end reaches beyond the edge. Anwar puts a hand beneath it for a moment, then asks Mae where she wants the first fold. The sign is visible across the counter; nobody has folded it yet."
        "The visitor placed the paper on the counter."
        :after #("find-surface")
        :carry #(paper)
        :reveal #(#(paper counter))
        :pattern "lay the paper on ?thing")

      (Beat "bad-fold" "try-long-fold" mae.id
        "‘I'll bring this end over,’ Mae says. She lifts the long edge before Anwar can support the middle. The paper bends, slides off the counter and lands on the tile with a soft thump. A crooked line runs across one corner. Mae looks at it, then laughs once. ‘That wasn't the fold I had in mind. The words are still clear, though.’"
        "Mae's unsupported fold sent the paper onto the tile."
        :after #("lay-paper")
        :reveal #(#(paper floor))
        :pattern "try the long fold with ?thing")

      (Beat "recover" "recover-sign-paper" floor
        "You pick the paper up from the dry tile. Mae holds the other end as you return it to the counter, this time with the part that hangs over the counter toward her. Anwar follows the crooked line with his finger without pressing it. ‘We can work around that,’ he says. Mae asks you not to make another fold until they have a plan."
        "The visitor and Mae returned the paper to the counter."
        :after #("bad-fold")
        :reveal #(#(paper counter))
        :pattern "recover the paper from ?thing")

      (Beat "compare" "compare-carrying-ways" anwar.id
        "Anwar offers two ideas. You and Mae could make a short fold together, leaving her a flat sign to carry. Or you could roll the paper and use the band on the counter; he would carry the roll for her. Mae likes keeping her sign close, but she also wants both hands free. She asks you to help her decide."
        "Mae has a choice between carrying a fold and lending Anwar a roll."
        :after #("recover")
        :pattern "compare the ways with ?thing")

      (Beat "choose-fold" "choose-folded-sign" mae.id
        "Mae touches the edge of the paper. ‘Let's fold it. I want to carry it myself and open it at the window.’ Anwar moves to the other end of the counter so he can hold the sheet level. Your choice has not moved the paper: it remains open on the counter, with the crooked line near one corner."
        "Mae chose to carry a folded sign."
        :after #("compare")
        :group "sign-choice"
        :pattern "choose the fold with ?thing")

      (Beat "press-fold" "press-sign-fold" counter
        "You bring the near end across while Mae keeps the corners together. Anwar supports the middle until it lies flat. You press along the new fold with the side of your hand; the paper makes a crisp sound. The crooked line from Mae's earlier attempt is still there, but the word OPEN is inside and the folded sheet fits on the counter."
        "The visitor folded the paper with Mae and Anwar."
        :after #("choose-fold")
        :pattern "press the fold on ?thing")

      (Beat "lift-fold" "lift-folded-sign" counter
        "Mae slides her fingers out from beneath the fold. You lift the folded sign from the counter and hold it by both short edges. It no longer bends across your arms. Anwar looks at the empty space on the counter and gives a small nod. Mae holds out her hands, ready to take the sign when you are ready to pass it."
        "The visitor picked up the folded sign."
        :after #("press-fold")
        :reveal #(#(paper "pack"))
        :pattern "lift the folded paper from ?thing")

      (Beat "hand-mae" "hand-fold-to-mae" mae.id
        "You pass the folded paper to Mae. She closes both hands around its edges and holds it against her coat, with the fold at the top. ‘I can carry this,’ she says. ‘And I know which side to open.’ Anwar offers to hold the shelter door when she is ready. Mae smiles at him; the band remains on the counter."
        "Mae received the folded sign from the visitor."
        :after #("lift-fold")
        :carry #(paper)
        :reveal #(#(paper mae.id))
        :pattern "hand the paper to ?thing")

      (Beat "choose-roll" "choose-rolled-sign" anwar.id
        "Mae looks from her hands to Anwar. ‘A roll, please. I'd like my hands free, and you offered.’ Anwar agrees to carry it beside her. He points out the band on the counter, but leaves it where it is. The paper is still open on the counter; choosing a roll has not made one yet."
        "Mae chose a roll for Anwar to carry."
        :after #("compare")
        :group "sign-choice"
        :pattern "choose the roll with ?thing")

      (Beat "roll-paper" "roll-sign-paper" counter
        "You curl the short edge of the paper inward. Mae guides the other end while Anwar holds the middle down, so the sheet rolls evenly instead of sliding away. The crooked line disappears inside the roll along with the writing. When Anwar lifts his hand, you keep yours on the paper; without the band it begins to open again."
        "The visitor rolled the sign on the counter."
        :after #("choose-roll")
        :pattern "roll the paper on ?thing")

      (Beat "band-paper" "band-rolled-sign" anwar.id
        "Anwar stretches the band while you keep the roll together. Mae slides the paper through, and he eases the band around its middle. It holds without crushing the ends. ‘There,’ he says softly. You let go for a moment and the roll stays closed on the counter. Mae smiles at the clear space it leaves beside it."
        "Anwar and Mae secured the roll with the band."
        :after #("roll-paper")
        :reveal #(#(band paper))
        :pattern "secure the roll with ?thing")

      (Beat "lift-roll" "lift-rolled-sign" counter
        "You lift the roll with the band around it from the counter. It is light, though long enough that you turn it sideways to leave room for Mae. The band stays around the middle. Anwar offers an open hand rather than reaching across you. Mae watches the ends and says the paper should be easy to open again at the window."
        "The visitor picked up the roll with the band around it."
        :after #("band-paper")
        :reveal #(#(paper "pack"))
        :pattern "lift the rolled paper from ?thing")

      (Beat "hand-anwar" "hand-roll-to-anwar" anwar.id
        "You pass the roll to Anwar. He takes it near the band and holds it upright, clear of the floor. Mae opens and closes her empty hands with a smile. ‘That's better. I'll take it back when we reach the window.’ Anwar waits beside her, carrying the same sheet that gave her so much trouble on the pavement."
        "Anwar received the sign with the band around it from the visitor."
        :after #("lift-roll")
        :carry #(paper)
        :reveal #(#(paper anwar.id))
        :pattern "pass the roll to ?thing")

      (Beat "sign-story" "ask-sign-story" mae.id
        "‘I made the letters big so they can be read from the street,’ Mae says. ‘Then I found out how big the paper was when I tried to carry it.’ She shows you the width with her hands and laughs. She wants the word to stay clear when the sign is opened at the window; the paper itself does not have to stay perfectly smooth."
        "Mae explained what matters to her about the sign."
        :after #("steady")
        :pattern "ask ?thing about the sign")

      (Beat "counter-story" "ask-counter-story" anwar.id
        "Anwar says he usually thinks of the bay as somewhere to wait. ‘I hadn't thought of using the counter for a sign until you suggested coming here. It gives us a surface, though the long end still needs a hand.’ He speaks quietly, with a quick smile. ‘I like a plan better once I've seen where the paper has to go.’"
        "Anwar described his new idea for the bay."
        :after #("find-surface")
        :pattern "ask ?thing about the counter")

      (Beat "line-story" "ask-line-story" mae.id
        "Mae remembers the paper slipping from the counter. ‘I thought one end would follow the other. Instead the middle went down first.’ She draws a crooked line in the air with one finger. ‘The mark doesn't cover the word. I was more surprised by the sound than anything else.’ She gives the tile a glance and smiles."
        "Mae described her first folding attempt."
        :after #("bad-fold")
        :pattern "ask ?thing about the crooked line")

      (Beat "offer-story" "ask-carrying-offer" anwar.id
        "Anwar says he offered to carry a roll because Mae wanted her hands free. ‘A fold would be easier for her to hold close. A roll would be easy for me to keep upright.’ He holds his hands apart to show the difference. ‘I don't mind either way. It's her sign, and she knows what she wants to do with it.’"
        "Anwar explained his carrying offer."
        :after #("compare")
        :pattern "ask ?thing about his offer")
    )
    :rooms [road.id shelter.id bay.id]
    :cast {mae.id road.id anwar.id road.id}
    :props {paper mae.id patch road.id counter bay.id floor bay.id band counter}
    :local {
      paper (Entity "item" "Mae's paper" #("paper" "sign")
                    "A broad sheet with the word OPEN written on it.")
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of pavement beside the path.")
      counter (Entity "feature" "the public counter" #("counter")
                      "A mid-height public counter in Trestle Bay.")
      floor (Entity "feature" "the tile floor" #("floor" "tile")
                    "The dry tile floor below the counter.")
      band (Entity "item" "the paper band" #("band")
                   "A band wide enough to go around a roll of paper.")}
    :fixtures [paper patch counter floor band]
    :open-holders {patch "on" counter "on" floor "on" paper "on"}
    :aliases {mae.id #("mae") anwar.id #("anwar")}
    :answers {"where is the paper" paper-place
              "where is the band" band-place
              "what shape is the paper" paper-shape
              "what is the plan for the paper" paper-plan
              "what happened to maes first fold" mistake-state
              "how are they using the bay" bay-use}
    :village v))

(setv common #("steady the paper with mae"
               "lift the paper from patch"
               "suggest the bay to mae"
               "go to lime fold shelter"
               "go to trestle bay"
               "find a work surface with anwar"
               "lay the paper on counter"
               "try the long fold with mae"
               "recover the paper from floor"
               "compare the ways with anwar"))

(setv fold-route #("choose the fold with mae"
                   "press the fold on counter"
                   "lift the folded paper from counter"
                   "hand the paper to mae")
      roll-route #("choose the roll with anwar"
                   "roll the paper on counter"
                   "secure the roll with anwar"
                   "lift the rolled paper from counter"
                   "pass the roll to anwar")
      extra-talk #("ask mae about the sign"
                   "ask anwar about the counter"
                   "ask mae about the crooked line"
                   "ask anwar about his offer"))

(setv walkthroughs
  {"hand-mae" (+ common fold-route)
   "hand-anwar" (+ common roll-route)})

(setv optional-walkthroughs
  {"hand-mae" (+ common extra-talk fold-route)
   "hand-anwar" (+ common extra-talk roll-route)})
