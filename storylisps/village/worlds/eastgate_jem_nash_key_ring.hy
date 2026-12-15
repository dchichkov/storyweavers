"Jem's ring and Ned's return."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "jem-nash-key-ring")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray")
      ned (v.fact "ned-lloyd")
      home (v.fact "eastgate-29-east-avenue")
      street (v.fact "east-avenue")
      road (v.fact "market-walk")
      peg "jem-return-peg"
      paper "jem-return-paper-loop"
      tray "jem-return-tray"
      chalk "jem-return-chalk")

(assert (= (ring.attribute "base") "steel"))
(assert (and (= (ring.one "owner") jem.id)
             (ring.allowed? "shift" jem.id)))
(assert (and (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")
             (= (get ned.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("jem-nash-key-ring" "jem-nash" "bina-gray"
                     "ned-lloyd" "eastgate-29-east-avenue"
                     "east-avenue" "market-walk"))

(defn paper-place [w] (at-item w paper))
(defn ring-place [w] (at-item w ring.id))

(defn ned-plan [w]
  (cond
    (in "choose-drawing" w.story)
    "Ned chose a hidden drawing. The paper moves only when someone carries out his plan."
    (in "choose-peg" w.story)
    "Ned chose the peg trick. The paper moves only when someone carries out his plan."
    (in "make-plans" w.story)
    "Ned has offered a peg trick and a hidden drawing, but hasn't chosen between them."
    (in "hear-bina" w.story)
    "Bina is willing to be surprised. Ned hasn't offered his plans yet."
    True "Ned hasn't made a return plan yet."))

(defn ned-saw [w]
  (cond
    (in "call-ned" w.story)
    "Ned first thought the gray loop might be his key ring. It caught on the peg, and he saw the paper edge."
    True
    "Ned has seen a gray loop on the peg and is reaching for it."))

(defn bina-knows [w]
  (cond
    (in "test-drawing" w.story)
    "Bina has opened the paper and seen the boat drawn inside."
    (in "test-peg" w.story)
    "Bina has seen Jem's steel ring and then the paper loop on the peg."
    (in "hear-bina" w.story)
    "Bina knows Ned wants to surprise her, but she hasn't seen his return trick."
    (in "call-ned" w.story)
    "Bina knows Ned took her paper loop for a key ring."
    True
    "Bina expects Jem to notice her paper loop. She hasn't yet heard what Ned thinks."))

(defn paper-shape [w]
  (cond
    (in "test-drawing" w.story)
    "The paper is open on the tray, with a chalk boat inside."
    (in "draw-boat" w.story)
    "The paper is folded on the tray, with a chalk boat hidden inside."
    (in "fold-paper" w.story)
    "The paper is folded on the tray. Its inside is still blank."
    (in "hang-paper" w.story)
    "The gray paper is a loop on the peg."
    (in "show-ned" w.story)
    "Ned has the gray paper loop."
    (in "ease-paper" w.story)
    "You have the gray paper loop."
    True "The gray paper loop is caught on the peg."))

(setv story-type
  (connected-story
    "Ned's Paper Ring"
    street.id
    "A gray ring hangs from a little peg on East Avenue. Bina stands back, trying not to laugh: she has made it from paper to play a trick on Jem. But Ned sees it first. ‘My keys!’ he says, reaching for the loop. Jem, who has brought their own steel key ring outside, looks up as Ned's fingers close around the paper."
    "Help Ned find out what he caught, then help him return Bina's surprise."
    {"peg-end" #("paper-on-peg" "The paper loop hangs on the peg, and Jem keeps their ring.")
     "drawing-end" #("boat-on-tray" "The open paper and Jem's ring rest on the tray.")}
    #(
      (Beat "call-ned" "call-ned" ned.id
        "‘Wait, Ned!’ you call. He tugs at the gray loop, but a folded edge has caught behind the peg; it won't come away. The tug opens a narrow white seam. ‘Paper?’ he says, bringing his glasses closer. Bina's hand flies to her mouth. Jem opens their fingers just enough to show Ned their own steel ring, then closes them again."
        "Ned's attempt failed, and he saw the paper edge."
        :pattern "call ?thing to the peg")

      (Beat "ease-paper" "ease-paper" paper
        "You press the folded edge back and ease the loop off the peg. It comes away in one piece, light as a leaf. Ned lets out a breath. ‘I was going to spend the afternoon looking for my keys,’ he says. Bina looks at him, then at Jem. You hold the loop where both can see the white edge."
        "You freed and took the paper loop."
        :after #("call-ned")
        :reveal #(#(paper "pack"))
        :pattern "ease ?thing off the peg")

      (Beat "show-ned" "show-ned" ned.id
        "You give the paper loop to Ned. He turns it over in his palm, careful not to tear the fold. ‘From the street it looked like mine,’ he says. ‘Up close it doesn't even sound like steel.’ He taps it against his thumb. It makes a soft rustle, and Jem's quick smile returns. Ned keeps the loop for the moment."
        "Ned took the loop and noticed its sound."
        :after #("ease-paper") :carry #(paper)
        :reveal #(#(paper ned.id))
        :pattern "show the loop to ?thing")

      (Beat "hear-bina" "hear-bina" bina.id
        "Bina gives a small laugh, but she isn't happy. ‘I meant Jem to see a ring on the peg and wonder how it got there. I didn't think of yours, Ned. I'm sorry.’ Ned studies her face, then the paper. ‘I've found my mistake. Now I'd like to make you wonder about something.’ Bina smiles again. ‘All right. I won't watch you plan it.’"
        "Bina said sorry and agreed to a return surprise."
        :after #("show-ned")
        :pattern "hear ?thing explain the trick")

      (Beat "make-plans" "make-plans" ned.id
        "Ned holds the loop low while Bina turns toward the hedge. ‘We could hang this up again,’ he says quietly, ‘and let Jem show their real ring as if the paper had changed.’ He grins. ‘Or we could fold the paper and draw a boat inside. Bina will expect her loop, not a boat. Which would you like to help me make?’"
        "Ned offered two different ways to play a trick in return."
        :after #("hear-bina")
        :pattern "invite ?thing to plan a return")

      (Beat "tell-jem" "tell-jem" jem.id
        "You tell Jem about Ned's two ideas. They glance at Bina, still facing the hedge. ‘I'll play along,’ they say in a low voice. ‘For the peg, I can show my ring. For the drawing, I can set it beside the paper so Bina has something else to notice first.’ Their hand stays closed around the steel ring while Ned waits for your choice."
        "Jem agreed to help with either plan."
        :after #("make-plans")
        :pattern "tell ?thing about the return")

      (Beat "choose-peg" "choose-peg" ned.id
        "‘The peg,’ you whisper. Ned nods. ‘Good. Bina knows what she made, so she may believe her eyes for only a moment. That's long enough.’ He holds the paper loop up to the light, finding the fold that caught before. Jem keeps their ring in hand. Ned has chosen where the paper will go, but hasn't hung it there yet."
        "Ned chose the peg trick."
        :after #("tell-jem") :group "return-choice"
        :pattern "choose the peg with ?thing")

      (Beat "hang-paper" "hang-paper" ned.id
        "Ned slips the loop back over the peg, this time leaving the folded edge clear. It hangs with its gray side toward the street. ‘There,’ he whispers. ‘No tug needed to get it off again.’ You stand beside him and look from the loop to Jem's closed hand. Bina is still looking at the hedge, where a few leaves sway."
        "Ned hung the paper loop on the peg."
        :after #("choose-peg")
        :reveal #(#(paper peg))
        :pattern "hang the loop with ?thing")

      (Beat "ready-flash" "ready-flash" jem.id
        "Jem opens their hand for you and Ned. The oval steel ring looks much heavier than the paper, though it is light in their palm. ‘I'll show her this first,’ they whisper. ‘Then point to the peg.’ Ned tries a straight face and loses it at once. Jem closes their fingers again; the ring remains with them."
        "Jem prepared to show their own ring."
        :after #("hang-paper")
        :pattern "ready the steel with ?thing")

      (Beat "test-peg" "test-peg" bina.id
        "You invite Bina to turn. Jem opens their hand. ‘Look what your paper made,’ they say. Bina blinks at the steel ring. ‘But I only used—’ Then Ned points to the gray loop on the peg. She looks from one ring to the other and laughs. ‘You had me for a whole breath.’ Jem keeps their ring; the loop stays on the peg."
        "Bina saw the steel ring and found the paper on the peg."
        :after #("ready-flash")
        :pattern "test the peg trick with ?thing")

      (Beat "peg-end" "peg-end" ned.id
        "Ned gives the loop a careful little bow. ‘A very useful peg,’ he says. Bina answers, ‘I'll have to ask it how it does that.’ Jem offers their open hand for another look at the steel, and Ned shakes his head. He can tell the difference now. The paper hangs where he placed it, with its edge clear of the peg."
        "Ned completed his peg trick."
        :after #("test-peg")
        :pattern "finish the peg trick with ?thing")

      (Beat "choose-drawing" "choose-drawing" ned.id
        "‘The boat,’ you whisper. Ned's eyes light up. ‘Bina will think she's getting her loop back. Let's give her something inside it as well.’ He loosens the fold in his hand, but doesn't put the paper down yet. Jem keeps their own ring. Bina hums to herself by the hedge, making it clear that she isn't listening to the plan."
        "Ned chose the hidden drawing."
        :after #("tell-jem") :group "return-choice"
        :pattern "choose the drawing with ?thing")

      (Beat "fold-paper" "fold-paper" ned.id
        "Ned opens the loop and folds the strip in half. He sets it on the little tray with the gray side up. ‘The inside is yours,’ he says, pointing to a piece of chalk beside the tray. ‘Draw where she won't see it until she opens the fold.’ The paper no longer looks much like a ring, but Bina hasn't turned around."
        "Ned folded the paper and placed it on the tray."
        :after #("choose-drawing")
        :reveal #(#(paper tray))
        :pattern "fold the paper with ?thing")

      (Beat "draw-boat" "draw-boat" paper
        "You open the fold and draw a small boat inside, with a high bow and one square sail. The chalk leaves a little white dust on your fingers. Ned leans close. ‘A boat for a ring,’ he says. You fold the paper again, hiding the drawing, and leave the chalk beside the tray. The gray outside gives nothing away."
        "You drew a boat inside the folded paper."
        :after #("fold-paper")
        :pattern "draw a boat inside ?thing")

      (Beat "place-steel" "place-steel" jem.id
        "Jem opens their hand and sets their steel ring beside the folded paper on the tray. It makes a small, clear sound. ‘She'll look at that first,’ they say. ‘Then we can ask her to open the paper.’ Ned shifts his feet to give Bina a clear view when she turns. Jem remains beside the tray and their ring."
        "Jem placed their ring beside the paper."
        :after #("draw-boat")
        :reveal #(#(ring.id tray))
        :pattern "set the steel beside the paper with ?thing")

      (Beat "test-drawing" "test-drawing" bina.id
        "You ask Bina to turn. She sees Jem's ring on the tray and reaches toward it, then stops. ‘That's real, isn't it?’ Jem nods and points to the folded paper. Bina opens it and finds your chalk boat inside. ‘Oh! I expected my loop back.’ Ned laughs. ‘You did get it back. We gave it a sail first.’"
        "Bina opened the paper and found the drawing."
        :after #("place-steel")
        :pattern "test the hidden boat with ?thing")

      (Beat "drawing-end" "drawing-end" ned.id
        "Ned traces the boat's outline in the air, not touching the chalk. ‘I nearly made the bow too small,’ you say. ‘Then it would have been a very short trip,’ Bina replies. Jem smiles and stays beside the tray. Their steel ring rests next to the open paper, while Bina bends closer to see the little square sail."
        "Ned completed his hidden drawing trick."
        :after #("test-drawing")
        :pattern "finish the boat trick with ?thing")

      (Beat "bina-gray" "bina-gray" bina.id
        "‘Why gray?’ Bina repeats. ‘Because a white paper ring would have given itself away at once. I wanted Jem to see the shape before the edge.’ She rubs a gray mark from her fingertip. ‘I know, I know. Ned saw the shape first instead.’ Her smile is smaller than before, but she doesn't turn away from him."
        "Bina explained why she made the loop gray."
        :after #("call-ned")
        :pattern "ask ?thing about the gray")

      (Beat "ned-mistake" "ned-mistake" ned.id
        "Ned touches his glasses. ‘I saw the oval and thought of my own keys. I didn't stop to look for a white edge until the paper caught.’ He gives you a quick smile. ‘I can laugh at that now. At the time I was already thinking of all the places I'd have to search.’ He doesn't claim he saw Jem's ring first."
        "Ned described his mistaken first look."
        :after #("call-ned")
        :pattern "ask ?thing about his first look")

      (Beat "jem-hook" "jem-hook" jem.id
        "‘My ring usually lives on a hook at home,’ Jem says. ‘I brought it out with me today.’ They turn toward the little peg beside you. ‘That isn't my hook. Bina was counting on a ring in an unexpected place catching my eye.’ Jem smiles at her. ‘She was right about the catching part, anyway.’"
        "Jem distinguished their home hook from the street peg."
        :after #("call-ned")
        :pattern "ask ?thing about the hook")

      (Beat "ned-surprise" "ned-surprise" ned.id
        "‘A return trick needs a little turn in it,’ Ned says. ‘Not just the same thing handed back.’ He holds a finger up as if following the edge of a ring. ‘I want Bina to see one thing, then find another. And I want her to be able to laugh with us when she finds it.’ His low voice is almost lost under Bina's humming."
        "Ned explained what he wanted from the return."
        :after #("make-plans")
        :pattern "ask ?thing about a surprise")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {jem.id street.id bina.id street.id ned.id street.id}
    :props {ring.id jem.id peg street.id paper peg tray street.id chalk street.id}
    :local {peg (Entity "feature" "little peg" #("peg")
                        "A little peg beside the public path.")
            paper (Entity "item" "paper loop" #("paper" "loop")
                          "A strip of paper with a gray side and a white side.")
            tray (Entity "feature" "little tray" #("tray")
                         "A shallow tray beside the peg.")
            chalk (Entity "feature" "piece of chalk" #("chalk")
                          "A short piece of white chalk beside the tray.")}
    :fixtures [ring.id peg paper tray chalk]
    :open-holders {peg "on" tray "on"}
    :aliases {jem.id #("jem") bina.id #("bina") ned.id #("ned")
              ring.id #("key ring" "steel ring")}
    :answers {"where is the paper loop" paper-place
              "where is jems key ring" ring-place
              "what is neds plan" ned-plan
              "what did ned see" ned-saw
              "what does bina know" bina-knows
              "what shape is the paper" paper-shape}
    :village v))

(setv common
  #("call ned to the peg"
    "where is the paper loop?"
    "ease paper loop off the peg"
    "where is the paper loop?"
    "show the loop to ned"
    "where is the paper loop?"
    "hear bina explain the trick"
    "invite ned to plan a return"
    "tell jem about the return"
    "what is neds plan?"))

(setv walkthroughs
  {"peg-end"
   (+ common
      #("choose the peg with ned"
        "what is neds plan?"
        "where is the paper loop?"
        "hang the loop with ned"
        "where is the paper loop?"
        "ready the steel with jem"
        "test the peg trick with bina"
        "finish the peg trick with ned"))
   "drawing-end"
   (+ common
      #("choose the drawing with ned"
        "what is neds plan?"
        "where is the paper loop?"
        "fold the paper with ned"
        "where is the paper loop?"
        "draw a boat inside paper loop"
        "where is jems key ring?"
        "set the steel beside the paper with jem"
        "where is jems key ring?"
        "test the hidden boat with bina"
        "finish the boat trick with ned"))})

(setv optional-walkthroughs
  {"drawing-end"
   (+ common
      #("ask bina about the gray"
        "ask ned about his first look"
        "ask jem about the hook"
        "ask ned about a surprise"
        "go to market walk"
        "go to east avenue"
        "choose the drawing with ned"
        "fold the paper with ned"
        "draw a boat inside paper loop"
        "set the steel beside the paper with jem"
        "test the hidden boat with bina"
        "finish the boat trick with ned"))})
