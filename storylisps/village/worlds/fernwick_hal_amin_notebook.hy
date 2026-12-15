"A folded strip and a page shown for a moment."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "hal-amin-notebook")
      hal (v.fact "hal-amin")
      sam (v.fact "sam-flint")
      lena (v.fact "lena-amin")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road")
      strip "hal-surprise-paper-strip"
      patch "hal-surprise-clear-patch"
      tray "hal-surprise-small-tray"
      clue "hal-surprise-page-corner")

(assert (and (= (notebook.one "owner") hal.id)
             (= (notebook.one "kept-at") home.id)))
(assert (and (notebook.allowed? "shift" hal.id)
             (= (notebook.attribute "base") "paper")
             (get notebook.fields "portable")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (get hal.fields "pronouns") "he")
             (= (get sam.fields "pronouns") "they")
             (= (get lena.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (in sam.id (hal.targets "neighbor"))
             (in lena.id (hal.targets "child"))))

(setv entry-room road.id
      anchor-facts #("hal-amin-notebook" "hal-amin" "sam-flint"
                     "lena-amin" "fernwick-21-fern-road" "fern-road"))

(defn strip-place [w] (at-item w strip))
(defn notebook-place [w] (at-item w notebook.id))

(defn page-state [w]
  (cond
    (in "read-corner" w.story)
      "You saw two ends, a middle mark and the words use the whole length. Hal has closed the notebook; the page is no longer visible."
    (in "open-notebook" w.story)
      "The corner is visible now: two ends, a middle mark and the words use the whole length. The rest of the page is covered by Hal's hand."
    True
      "Hal has not shown you the page. He says it has a clue to the length Sam needs."))

(defn strip-state [w]
  (cond
    (in "mark-middle" w.story)
      "The strip is on the tray, with its middle crease marked for Sam to see."
    (in "test-span" w.story)
      "Sam has the strip. They tested its full length between their hands."
    (in "set-on-tray" w.story)
      "The strip is on the tray. Its middle crease is still visible."
    (in "lift-to-sam" w.story)
      "Sam has the strip. They have not yet tested its full length."
    (in "choose-tray" w.story)
      "Hal chose the tray plan. The strip is still on the clear patch."
    (in "choose-hand" w.story)
      "Sam chose the hand plan. The strip is still on the clear patch."
    (in "try-fold" w.story)
      "Sam folded the strip too soon. It fell onto the clear patch, and a crease now marks its middle."
    (in "catch-strip" w.story)
      "You caught the strip and set it on the tray. Sam has not folded it."
    True
      "The loose strip is on the clear patch, where the breeze has carried it."))

(defn sam-needs [w]
  (cond
    (in "share-length" w.story)
      "Sam knows to use the whole strip and keep the crease as a middle mark. They do not need to see Hal's surprise."
    (in "read-corner" w.story)
      "You have seen the clue, but have not yet told Sam what length to use."
    (in "try-fold" w.story)
      "Sam knows the half-length fold was a guess. They still need to know what length to use."
    True
      "Sam needs a length to work with. They do not want to guess where to cut or fold the strip."))

(defn plan-state [w]
  (cond
    (in "choose-hand" w.story)
      "Sam chose to hold the strip and test its length in their hands."
    (in "choose-tray" w.story)
      "Hal chose to leave the strip on the tray so Sam can see the middle mark."
    (in "make-plan" w.story)
      "Both plans are open: Sam can hold the strip, or it can stay on the tray."
    True
      "They have not settled on a way for Sam to use the strip."))

(setv story-type
  (connected-story
    "Hal's Half Fold"
    road.id
    "A cream notebook snaps shut in Hal's hands. At his feet, a long paper strip glides across Fern Road and stops beside the curb. Sam has a small tray and an impatient look. ‘I can help,’ they say, ‘but I need to know how much of this to use.’ Hal glances toward home. ‘It's for a surprise for Lena. Please don't make me show the whole page.’"
    "Help Hal give Sam enough of the clue to use the strip without showing the surprise."
    {"hand-end" #("strip-in-hand" "Sam keeps the full strip in their hands, ready to use its length.")
     "tray-end" #("strip-on-tray" "The full strip stays on the tray, its middle marked for Sam.")}
    #(
      (Beat "sam-guess" "hear-guess" sam.id
        "Sam crouches beside the tray, with both hands out of the breeze. ‘I thought I could just fold the strip in half,’ they say. ‘But Hal asked for two ends and didn't say how far apart.’ They look up at him. ‘I'll need more than that, or I'll make you another piece of paper instead of the thing you want.’"
        "Sam explained why they need a length." :pattern "listen to ?thing about the strip")

      (Beat "catch-strip" "catch-strip" hal.id
        "You stop the strip with your hand before the breeze can carry it along the curb. Hal holds the notebook against his coat while you lift the strip onto Sam's tray. Its ends lie flat, though one corner keeps curling up. ‘Thank you,’ Hal says softly. ‘I can tell Sam something useful without telling everyone what Lena is getting.’"
        "You moved the loose strip onto the tray."
        :reveal #(#(strip tray)) :pattern "stop the strip with ?thing")

      (Beat "try-fold" "try-fold" sam.id
        "Sam brings the two ends together. ‘Half as long, perhaps?’ The fold makes a sharp crease, and the strip slips from their fingers onto the clear patch. Hal shakes his head. ‘I meant the two ends of the whole strip.’ Sam looks at the crease. ‘Well, that guess left a mark. Can we find out before I do anything else?’"
        "Sam folded the strip in half and it fell onto the patch."
        :after #("catch-strip") :reveal #(#(strip patch))
        :pattern "try the fold with ?thing")

      (Beat "open-notebook" "open-notebook" hal.id
        "Hal sets his small notebook on the tray and opens it just enough for you to see a corner of a page. His hand covers the rest. There are two ends, a middle mark and a few words in the corner. ‘Take a moment,’ he says. ‘Then I'll close it. Sam can have the length without seeing the surprise.’"
        "Hal opened the notebook to show a corner."
        :after #("try-fold") :reveal #(#(notebook.id tray) #(clue notebook.id))
        :pattern "ask ?thing to open the notebook")

      (Beat "trace-corner" "trace-corner" clue
        "You follow the small line with a finger, stopping at the mark in its middle. The two ends are drawn far apart, not together. Under them are the words ‘use the whole length’. Hal keeps his hand over the rest of the page. ‘That's the part Sam needs,’ he says. The corner remains visible until you finish reading it."
        "You followed the clue while the page was open."
        :after #("open-notebook") :pattern "trace ?thing with a finger")

      (Beat "read-corner" "read-corner" hal.id
        "You read the corner aloud to Hal: two ends, a middle mark, and ‘use the whole length’. He nods, closes the notebook and lifts it from the tray. The page disappears between its cream covers. ‘That's enough,’ he says. ‘The middle mark is useful, but the ends need to stay as far apart as the strip allows.’"
        "You read the clue; Hal closed and took back the notebook."
        :after #("open-notebook")
        :reveal #(#(clue None) #(notebook.id hal.id))
        :pattern "finish reading the corner with ?thing")

      (Beat "share-length" "share-length" sam.id
        "You tell Sam to use the whole length, with the fold as a middle mark. They spread their hands to show what they mean. ‘Like this, not with the ends together?’ Hal smiles and nods. Sam lets out a breath. ‘That I can work with. I don't need to know what goes over it, and Lena doesn't need to hear about it from me.’"
        "You gave Sam the length and middle mark without showing the surprise."
        :after #("read-corner") :pattern "give the length to ?thing")

      (Beat "make-plan" "make-plan" hal.id
        "Hal looks from Sam's hands to the tray. ‘We can give Sam the strip to hold, or leave it flat where the middle is easy to see.’ Sam likes the first idea: ‘I can feel the full length.’ Hal likes the second: ‘The crease won't hide between your fingers.’ They ask you to help settle it. The strip stays where it is."
        "Hal and Sam offered two ways to use the strip."
        :after #("share-length") :pattern "weigh the two plans with ?thing")

      (Beat "choose-hand" "choose-hand" sam.id
        "You back Sam's idea. They hold out both hands, ready to take the strip by its ends. ‘I want to feel how wide it is,’ they say. Hal agrees, though he asks them to keep the middle crease in mind. Nobody lifts the strip yet; it remains on the clear patch while Sam gets a better grip on the plan."
        "Sam chose to hold the strip; it has not moved."
        :after #("make-plan") :group "strip-plan"
        :pattern "choose the hand plan with ?thing")

      (Beat "lift-to-sam" "lift-to-sam" sam.id
        "You lift the strip from the patch and pass one end, then the other, to Sam. They hold it across both hands, with the crease between them. The patch is clear again. ‘It's longer than my first guess,’ Sam says, easing their fingers out toward the ends. Hal keeps his notebook shut and watches the strip rather than opening the page again."
        "You transferred the strip from the patch to Sam."
        :after #("choose-hand") :reveal #(#(strip sam.id))
        :pattern "lift the strip to ?thing")

      (Beat "test-span" "test-span" sam.id
        "Sam slowly spreads their hands until the strip is almost straight. The middle crease makes a little point toward the ground. ‘There,’ they say. ‘The whole length, and the middle is here.’ They bring their hands in just enough to keep the paper from tearing. Hal nods; the strip stays in Sam's hands, not on the tray."
        "Sam tested the full length while holding the strip."
        :after #("lift-to-sam") :pattern "test the span with ?thing")

      (Beat "hand-end" "finish-hand" hal.id
        "Hal touches the closed notebook under his arm. ‘That's just what I needed you to know.’ Sam holds the strip by both ends and gives him a quick smile. ‘I can work from this without another guess.’ A breeze lifts one corner, and Sam steadies it with a thumb. The surprise is still Hal's to give Lena."
        "Sam keeps the strip after testing its length."
        :after #("test-span") :pattern "finish the hand plan with ?thing")

      (Beat "choose-tray" "choose-tray" hal.id
        "You back Hal's idea. He turns the empty tray so its long side faces Sam. ‘The crease can stay where we can see it,’ he says. Sam agrees to work from the flat strip rather than hold it. The strip is still on the clear patch; choosing the tray has not moved it, and the breeze lifts one end."
        "Hal chose the tray; the strip has not moved."
        :after #("make-plan") :group "strip-plan"
        :pattern "choose the tray plan with ?thing")

      (Beat "set-on-tray" "set-on-tray" hal.id
        "You lift the strip from the patch and lay it along the tray. Hal steadies the tray while you spread the ends apart. The crease stands up in the middle like a tiny roof. Sam bends close. ‘I can see both ends at once,’ they say. The patch is clear, and the strip is no longer hidden by anyone's hands."
        "You moved the strip from the patch onto the tray."
        :after #("choose-tray") :reveal #(#(strip tray))
        :pattern "set the strip on the tray with ?thing")

      (Beat "mark-middle" "mark-middle" sam.id
        "Sam presses a small pencil mark beside the crease. ‘There. I can see the middle even if the paper lies flat.’ They lift the pencil away without cutting the strip. Hal looks at both ends, then at the mark. ‘That's the length,’ he says. The paper remains on the tray, open to view, with the new mark beside its fold."
        "Sam marked the crease while the strip lay on the tray."
        :after #("set-on-tray") :pattern "mark the middle with ?thing")

      (Beat "tray-end" "finish-tray" hal.id
        "Hal turns the tray a little toward Sam. The pencil mark sits between the two ends of the strip, easy to see against the pale paper. ‘I can work from that,’ Sam says. Hal keeps his notebook closed under his arm. ‘And Lena can still have her surprise.’ Sam grins. ‘She won't get it from me first.’"
        "The marked strip remains visible on the tray."
        :after #("mark-middle") :pattern "finish the tray plan with ?thing")

      (Beat "notebook-talk" "notebook-talk" hal.id
        "‘It's mine,’ Hal says when you ask about the notebook. ‘I keep it on my desk at home, but I brought it out for this.’ He describes the small cream cover and its rounded edge. ‘I can move it myself. I'd rather not pass it around today; there's more on the page than Sam needs for the job.’"
        "Hal explained why he brought and keeps his notebook."
        :after #("catch-strip") :pattern "ask ?thing about the notebook")

      (Beat "crease-talk" "crease-talk" sam.id
        "Sam rubs a thumb against a finger. ‘When I brought the ends together, I thought half might be right. Then I saw Hal's face, and down it went.’ They give one small, awkward laugh. ‘Still, the fold left a middle. Next time I'll ask what the ends are for before I make a mark for anyone.’"
        "Sam described their earlier mistaken fold."
        :after #("try-fold") :pattern "ask ?thing about the fold")

      (Beat "lena-talk" "lena-talk" hal.id
        "Hal's voice drops. ‘Lena knows I'm making something, but not what it is. She asked me this morning if she could help, and I nearly told her.’ He smiles at the thought. ‘I'd like her to have the surprise first. Sam only needs a way to judge the length; there's no need to send them away without an answer.’"
        "Hal explained what he wants to keep from Lena."
        :after #("catch-strip") :pattern "ask ?thing about lena")

      (Beat "gesture-span" "gesture-span" sam.id
        "Sam holds their hands apart for a moment. ‘The ends go here and here. The middle goes between them, not at either hand.’ They bring their hands together, then apart again. ‘I had that backwards when I made the fold.’ Hal watches the gesture and gives a small nod. Sam has not asked to see the rest of the notebook."
        "Sam showed they understood with a gesture."
        :after #("share-length") :pattern "show the span with ?thing")

      (Beat "breeze-talk" "breeze-talk" hal.id
        "A breeze moves the edge of Hal's coat. He looks down the road and waits for it to pass. ‘That's what sent the strip off in the first place,’ he says. ‘A hand can keep it close, or the tray can give it a flat place. Sam has a good eye for a length; I just needed to give them the right one.’"
        "Hal recalled the breeze and considered both ways to help Sam."
        :after #("share-length") :pattern "talk about the breeze with ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {hal.id road.id sam.id road.id}
    :props {notebook.id hal.id strip patch patch road.id tray road.id clue None}
    :local {
      strip (Entity "feature" "the paper strip" #("strip" "paper strip")
        "A long pale strip of paper with two ends.")
      patch (Entity "feature" "the clear patch" #("patch" "clear patch")
        "A clear patch of paving beside the curb.")
      tray (Entity "feature" "the small tray" #("tray" "small tray")
        "Sam's small tray has a flat space long enough for the strip.")
      clue (Entity "feature" "the page corner" #("corner" "page corner" "clue")
        "Two ends and a middle mark are drawn above the words use the whole length.")}
    :details {
      notebook.id "Hal's small cream notebook has a plain cover and a rounded edge."
      hal.id "Hal has a soft voice and a quick smile."
      sam.id "Sam speaks with warmth and moves quickly."
      road.id "Fern Road is paved, with a low curb and an open view along the street."}
    :aliases {hal.id #("hal") sam.id #("sam") notebook.id #("notebook")}
    :fixtures [notebook.id strip patch tray clue]
    :open-holders {patch "on" tray "on" notebook.id "on"}
    :answers {
      "where is the paper strip" strip-place
      "where is hals notebook" notebook-place
      "what was on the page" page-state
      "what happened to the strip" strip-state
      "what does sam need" sam-needs
      "what is the plan" plan-state}
    :village v))

(setv prefix
  #("listen to sam about the strip"
    "where is the paper strip"
    "stop the strip with hal"
    "where is the paper strip"
    "try the fold with sam"
    "where is the paper strip"
    "ask hal to open the notebook"
    "where is the paper strip"))

(setv middle
  #("finish reading the corner with hal"
    "where is the paper strip"
    "give the length to sam"
    "where is the paper strip"
    "weigh the two plans with hal"
    "where is the paper strip"))

(setv common (+ prefix middle))

(setv hand-route
  #("choose the hand plan with sam"
    "where is the paper strip"
    "lift the strip to sam"
    "where is the paper strip"
    "test the span with sam"
    "where is the paper strip"
    "finish the hand plan with hal"))

(setv tray-route
  #("choose the tray plan with hal"
    "where is the paper strip"
    "set the strip on the tray with hal"
    "where is the paper strip"
    "mark the middle with sam"
    "where is the paper strip"
    "finish the tray plan with hal"))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"tray-end"
   (+ prefix
      #("what was on the page"
        "trace the page corner with a finger"
        "where is the paper strip"
        "ask hal about the notebook"
        "ask hal about lena"
        "ask sam about the fold")
      middle
      #("what was on the page"
        "show the span with sam"
        "talk about the breeze with hal"
        "where is the paper strip")
      tray-route)})
