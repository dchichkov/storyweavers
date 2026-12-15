"An instruction beside Shale's lead."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "northmere-shale-lead")
      pavel (v.fact "pavel-cruz")
      bea (v.fact "bea-cruz")
      shale (v.fact "northmere-shale")
      home (v.fact "northmere-21-northmere-lane")
      lane (v.fact "northmere-lane")
      drawing "shale-word-drawing"
      patch "shale-word-patch"
      tray "shale-word-tray"
      stone "shale-word-stone")

(assert (= (lead.one "owner") pavel.id))
(assert (and (= (lead.attribute "base") "nylon")
             (lead.allowed? "shift" pavel.id)))
(assert (and (= (get pavel.fields "pronouns") "he")
             (= (get bea.fields "pronouns") "she")
             (= (get shale.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (= (lane.attribute "access") "open"))

(setv entry-room lane.id
      anchor-facts #("northmere-shale-lead" "pavel-cruz" "bea-cruz"
                     "northmere-shale" "northmere-21-northmere-lane"
                     "northmere-lane"))

(defn drawing-place [w]
  (at-item w drawing))

(defn lead-place [w]
  (at-item w lead.id))

(defn drawing-face [w]
  (cond
    (in "hand-place" w.story)
    "Pavel has the drawing against his coat. Bea cannot see its face."
    (in "tray-place" w.story)
    "The drawing is face up on the tray, where Bea can see it."
    (in "reset-drawing" w.story)
    "The drawing is face up on the patch, ready for a new choice."
    (in "loop-test" w.story)
    "The drawing is face up on the tray beneath the slack part of the lead."
    (in "hand-test" w.story)
    "Pavel has the drawing against his coat. Bea cannot see its face."
    (in "try-show" w.story)
    "The wind turned the drawing face down on the patch."
    True
    "The drawing has landed face up on the patch."))

(defn prediction [w]
  (cond
    (in "hand-test" w.story)
    "You predicted that Bea could see the drawing in Pavel's hand. Against his coat, its face was hidden."
    (in "predict-hand" w.story)
    "You predicted that Bea would be able to see the drawing in Pavel's hand. You have not tested that yet."
    True
    "You have not made a prediction about Pavel's hand yet."))

(defn instruction [w]
  (cond
    (in "hand-choice" w.story)
    "Bea chose the words 'Pavel, hold the drawing against your coat.'"
    (in "tray-choice" w.story)
    "Bea chose the words 'Leave the drawing face up on the tray.'"
    (in "compare-readings" w.story)
    "They have compared the two readings, but have not chosen the words for what happens next."
    (in "ask-meaning" w.story)
    "Pavel said 'put it by the lead.' Bea can hear more than one place in those words."
    True
    "Pavel said 'put it by the lead.' Nobody has settled what place he meant."))

(defn test-result [w]
  (cond
    (in "loop-test" w.story)
    "In the first test Pavel held the drawing against his coat, hiding its face. In the second it lay face up on the tray and Bea could see it."
    (in "hand-test" w.story)
    "In the first test Pavel held the drawing against his coat, hiding its face. The other reading has not been tested yet."
    True
    "Neither reading has been tested yet."))

(defn stone-place [w]
  (at-item w stone))

(setv story-type
 (connected-story
  "The Lead Has Two Sides"
  lane.id
  "A gust turns Bea's drawing across the paving on Northmere Lane. Pavel catches Shale's cream lead, and the small dog stops beside him. 'Put it by the lead,' he says. Bea points at the drawing, then at the long strap. 'Which part?' A shallow tray and a smooth stone are on the ground nearby. The drawing has landed face up on a clear patch."
  "Test the two ways to understand Pavel, then help Bea choose clear words and a place for her drawing."
  {"hand-end" #("drawing-in-hand"
                 "Pavel keeps the drawing against his coat while Bea walks beside him.")
   "tray-end" #("drawing-on-tray"
                 "Bea's drawing stays face up on the tray, with the stone at one corner.")}

  #((Beat "try-show" "try-show" bea.id
     "You point to the drawing and try to show Bea the picture from where you stand. Before she can make it out, a gust flips the paper face down. 'I can't see it now,' she says. Pavel puts a boot beside the patch, not on the paper. Shale watches the moving corner. Your first attempt has not shown Bea the picture."
     "The first attempt failed when the drawing turned face down."
     :pattern "try showing the drawing to ?thing")

    (Beat "ask-meaning" "ask-meaning" bea.id
     "'Dad said to put it by the lead,' Bea says, 'but the lead goes from his hand nearly to Shale.' She points first to Pavel's hand and then to a slack curve of cream strap above the tray. 'I thought he meant the tray. He might mean his hand.' Pavel looks down at the two places. 'I didn't say which,' he admits."
     "Bea identified two places the instruction could mean."
     :after #("try-show")
     :pattern "ask ?thing which part")

    (Beat "predict-hand" "predict-hand" bea.id
     "Bea asks you to make a guess before anyone moves the paper. You say you think she will be able to see the picture if Pavel holds it by his lead hand. 'Even with this wind?' she asks. You think so. Pavel keeps the lead in his own hand and offers his other hand for the test. The drawing is still face down."
     "You predicted Bea could see the drawing in Pavel's hand."
     :after #("ask-meaning")
     :pattern "predict the hand reading to ?thing")

    (Beat "hand-test" "hand-test" pavel.id
     "You lift the drawing and turn its pencil side up. Pavel takes it in his free hand, close to the hand holding Shale's lead. A gust catches one corner. He quickly holds the drawing against his coat to stop it blowing away. 'There,' he says, then notices Bea leaning sideways. The picture is against his coat, and she cannot see it."
     "Pavel held the drawing against his coat in the first test."
     :after #("predict-hand")
     :reveal #(#(drawing pavel.id))
     :pattern "test the hand reading with ?thing")

    (Beat "notice-result" "notice-result" bea.id
     "Bea bends to one side and then the other. 'No picture,' she says. You admit your guess was wrong: Pavel can keep hold of the drawing, but she cannot see its face where he has put it. Pavel's quick smile fades into a thoughtful look. 'I was thinking about the wind. You were thinking about looking at it.'"
     "Bea could not see the picture in the first test."
     :after #("hand-test")
     :pattern "notice the hidden picture with ?thing")

    (Beat "loop-test" "loop-test" pavel.id
     "Pavel passes you the drawing with his free hand. You lay it face up on the shallow tray, beneath the slack curve of lead. He still holds the lead; Shale stands close by, its ears moving at Bea's voice. 'That's what I thought you meant,' Bea says. From the side of the tray she can see her pencil marks without taking the paper."
     "The drawing lay face up on the tray in the second test."
     :after #("notice-result")
     :reveal #(#(drawing tray))
     :pattern "test the curve reading with ?thing")

    (Beat "compare-readings" "compare-readings" bea.id
     "'Both were by the lead,' Bea says. 'One was by Dad's hand, and one was under the bend.' Pavel nods. He had meant the hand because he wanted to keep the paper from blowing away. Bea had wanted to show him her picture. They decide to say the place, not just 'by the lead,' when they make their next choice."
     "Pavel and Bea compared the two readings."
     :after #("loop-test")
     :pattern "compare the two readings with ?thing")

    (Beat "reset-drawing" "reset-drawing" bea.id
     "Bea lifts the drawing off the tray and sets it face up on the clear patch again. She keeps one finger on a corner until the air is still. 'Now we can choose what happens next,' she says. Pavel holds Shale's lead and waits. The stone remains beside the patch; neither the hand nor the tray has been chosen yet."
     "Bea returned the drawing to the patch before the choice."
     :after #("compare-readings")
     :reveal #(#(drawing patch))
     :pattern "reset the drawing with ?thing")

    (Beat "hand-choice" "hand-choice" bea.id
     "You suggest that Pavel hold the drawing against his coat until Bea is ready to show it somewhere else. Bea considers the moving air, then nods. 'Pavel, hold the drawing against your coat,' she says. Pavel repeats the words. Nobody has moved the paper yet; Bea still has a finger on its corner. She knows this choice will hide the picture for now."
     "Bea chose the clear instruction for Pavel to hold the drawing."
     :after #("reset-drawing") :group "drawing-choice"
     :pattern "choose the coat words with ?thing")

    (Beat "hand-place" "hand-place" pavel.id
     "You lift the drawing from the patch and pass it to Pavel. With his free hand he holds its face against his coat, just as Bea asked. His other hand keeps Shale's lead. The corner stops moving in the breeze. 'That will do until we stop again,' Bea says. The drawing is no longer on the patch, and its pencil side is hidden."
     "Pavel took the drawing and held it against his coat."
     :after #("hand-choice")
     :reveal #(#(drawing pavel.id))
     :pattern "pass the drawing to ?thing")

    (Beat "hand-adjust" "hand-adjust" pavel.id
     "Pavel shifts his free hand along the edge of the paper so the corner will not fold. He does not let go of the lead. 'I can carry it like this,' he says. Bea checks that no part of her picture is caught under a button. She cannot see the drawing itself, but Pavel says he will turn it around when she asks at their next stop."
     "Pavel adjusted his hold without folding the drawing."
     :after #("hand-place")
     :pattern "check the coat corner with ?thing")

    (Beat "hand-end" "hand-end" bea.id
     "Bea picks up the empty tray. 'Next time I'll say if I want to see it now,' she says. Pavel gives a small laugh and keeps the drawing against his coat. Shale takes a step beside him, then waits while Bea comes level with them. You have helped them settle on a place that keeps the paper in Pavel's hand."
     "The drawing remains with Pavel for their walk."
     :after #("hand-adjust")
     :pattern "finish the coat plan with ?thing")

    (Beat "tray-choice" "tray-choice" bea.id
     "You suggest leaving the drawing where Bea can show it now, with the stone to stop one corner lifting. Bea smiles. 'Leave the drawing face up on the tray,' she says. Pavel repeats the words and looks at the clear tray. The paper is still on the patch. Bea knows they will need to pick it up again before they walk away."
     "Bea chose the clear instruction for the drawing to go on the tray."
     :after #("reset-drawing") :group "drawing-choice"
     :pattern "choose the tray words with ?thing")

    (Beat "tray-place" "tray-place" bea.id
     "You lift the drawing from the patch and lay it face up on the shallow tray. Bea points to a pencil line near one edge. 'That's the path I wanted to show you,' she tells Pavel. He bends to see it while keeping Shale's lead in his hand. The paper is no longer on the patch, though one corner is beginning to rise."
     "You placed the drawing face up on the tray."
     :after #("tray-choice")
     :reveal #(#(drawing tray))
     :pattern "set the picture beside ?thing")

    (Beat "tray-weight" "tray-weight" bea.id
     "You take the smooth stone from beside the patch and set it on a blank corner of the drawing. It holds that corner on the tray without covering Bea's pencil path. She follows the line with a finger held just above the paper. Pavel can see the picture too. Shale sniffs the air; the cream strap still runs from Pavel's hand to the dog."
     "The stone holds a blank corner of the drawing on the tray."
     :after #("tray-place")
     :reveal #(#(stone tray))
     :pattern "weight the blank corner with ?thing")

    (Beat "tray-end" "tray-end" pavel.id
     "Pavel crouches beside Bea and follows her pencil path across the drawing. 'I thought that line was a stream,' he says. 'It's the way to the greenhouse,' she replies, pleased that he asked. The drawing stays face up on the tray under the stone. Pavel keeps the lead in his hand, and Shale waits beside his boot while they look."
     "The drawing remains visible on the tray for Pavel and Bea."
     :after #("tray-weight")
     :pattern "finish the tray plan with ?thing")

    (Beat "lead-detail" "lead-detail" pavel.id
     "Pavel shows you the cream nylon strap in his hand. 'It's Shale's lead, and it's mine to handle,' he says. The gray trim catches the soft light when he turns his wrist. He keeps hold of it rather than passing it over. Shale stands beside his boot, its blue collar visible above its short coat. Pavel gives the dog a little room."
     "Pavel described the lead he owns and holds."
     :pattern "ask ?thing about the strap")

    (Beat "picture-detail" "picture-detail" bea.id
     "'I drew a path,' Bea says. 'Dad knows the place, but I want him to see the way I drew it.' She makes a line in the air with one finger, then adds a little turn at the end. 'If I just tell him where it goes, he won't see that bit.' Pavel watches her finger and asks where the turn is."
     "Bea wants Pavel to see the path in her drawing."
     :pattern "ask ?thing about the picture")

    (Beat "word-detail" "word-detail" pavel.id
     "Pavel says, 'I meant my hand when I said by the lead. I thought that was clear because I was holding it.' He glances at the length of cream strap. 'But the rest of it is here too.' Bea says she heard the same words and thought of the curve over the tray. Pavel asks her to tell him when his words leave a choice he did not mean."
     "Pavel explained that he first meant his hand."
     :after #("ask-meaning")
     :pattern "ask ?thing what he meant")

    (Beat "wind-detail" "wind-detail" bea.id
     "Bea remembers the first gust lifting the paper before she could see the picture. 'It turned over so quickly,' she says. 'I thought you were about to show me, and then all I saw was the back.' She holds her hands apart to show how the corner rose. Pavel says the air felt still a moment before that gust."
     "Bea described the gust that made the first attempt fail."
     :after #("try-show")
     :pattern "ask ?thing about the gust")

    (Beat "witness-detail" "witness-detail" pavel.id
     "Pavel remembers the first test. 'I pressed the picture to my coat as soon as the corner lifted,' he says. 'I didn't see Bea trying to look until afterward.' He had wanted to stop the paper from flying away, not to hide her drawing. Bea says she could see his hand and the back of the sheet, but not the pencil marks against his coat."
     "Pavel described what happened during the first test."
     :after #("notice-result")
     :pattern "ask ?thing about the first test")

    (Beat "clear-detail" "clear-detail" bea.id
     "Bea tries two sentences aloud. 'Hold it against your coat. Leave it face up on the tray.' She smiles at the difference. 'Each one tells us a place, and each one tells us what to do there.' Pavel says either could be useful, depending on whether they want to carry the picture or look at it. Bea asks you which they should do next."
     "Bea made two distinct instructions for the two places."
     :after #("compare-readings")
     :pattern "practice the clear words with ?thing"))

  :rooms [lane.id home.id]
  :closed [home.id]
  :cast {pavel.id lane.id bea.id lane.id shale.id lane.id}
  :props {lead.id pavel.id drawing patch patch lane.id tray lane.id stone patch}
  :local {drawing (Entity "feature" "the drawing" #("drawing" "picture")
                          "Bea's drawing is a sheet of paper with a pencil path on one side.")
          patch (Entity "feature" "the clear patch" #("patch")
                        "A clear patch of paving beside the tray.")
          tray (Entity "feature" "the shallow tray" #("tray")
                       "A shallow tray with a flat bottom.")
          stone (Entity "feature" "the smooth stone" #("stone")
                        "A small, smooth stone.")}
  :fixtures [lead.id drawing patch tray stone]
  :open-holders {patch "on" tray "on"}
  :aliases {pavel.id #("pavel") bea.id #("bea") shale.id #("shale")
            lead.id #("lead")}
  :answers {"where is the drawing" drawing-place
            "where is shales lead" lead-place
            "what can bea see of the drawing" drawing-face
            "what did i predict" prediction
            "what instruction did they choose" instruction
            "what happened in the tests" test-result
            "where is the stone" stone-place}
  :village v))

(setv common
 #("try showing the drawing to bea"
   "ask bea which part"
   "predict the hand reading to bea"
   "test the hand reading with pavel"
   "notice the hidden picture with bea"
   "test the curve reading with pavel"
   "compare the two readings with bea"
   "reset the drawing with bea")
 hand-route
 #("choose the coat words with bea"
   "pass the drawing to pavel"
   "check the coat corner with pavel"
   "finish the coat plan with bea")
 tray-route
 #("choose the tray words with bea"
   "set the picture beside bea"
   "weight the blank corner with bea"
   "finish the tray plan with pavel")
 optional-common
 (+ common
    #("ask pavel about the strap"
      "ask bea about the picture"
      "ask pavel what he meant"
      "ask bea about the gust"
      "ask pavel about the first test"
      "practice the clear words with bea")))

(setv walkthroughs
 {"hand-end" (+ common hand-route)
  "tray-end" (+ common tray-route)}
 optional-walkthroughs
 {"hand-end" (+ optional-common hand-route)
  "tray-end" (+ optional-common tray-route)})
