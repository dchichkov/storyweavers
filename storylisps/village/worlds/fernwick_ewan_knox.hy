"An outdoor surprise on Bracken Hill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ewan (v.fact "ewan-knox")
      beth (v.fact "beth-knox")
      tom (v.fact "tom-gill")
      home (v.fact "fernwick-27-bracken-hill")
      road (v.fact "bracken-hill")
      patch "knox-fold-patch"
      tray "knox-fold-tray"
      pebble "knox-fold-pebble"
      cloth "knox-fold-cloth"
      paper "knox-fold-paper")

(assert (< (get tom.fields "age") (get ewan.fields "age")))
(assert (and (= (get ewan.fields "pronouns") "he")
             (= (get beth.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")))
(assert (in beth.id (ewan.targets "parent")))
(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("ewan-knox" "beth-knox" "tom-gill"
                     "fernwick-27-bracken-hill" "bracken-hill"))

(defn paper-place [w]
  (cond
    (in "cover-paper" w.story)
      "The folded paper is under the cloth on the tray. You can't see it through the cloth."
    True (at-item w paper)))

(defn pebble-place [w] (at-item w pebble))

(defn beth-knowledge [w]
  (if (in "beth-waits" w.story)
    "Beth knows Ewan has a surprise and wants her to face the street. He hasn't told her what it is."
    "Ewan hasn't asked Beth to turn away or told her about the surprise."))

(defn tom-knowledge [w]
  (if (in "share-size" w.story)
    "Tom knows the fold is light and small enough for the tray. Ewan hasn't shown him the surprise inside."
    "Tom knows the pebble can roll, but Ewan hasn't yet told him the size or weight of the fold."))

(defn tray-story [w]
  (cond
    (in "rolling-test" w.story)
      "Ewan tipped the tray to test the pebble. It rolled off; Tom saw why the round side mattered."
    True
      "The pebble is on the tray. Ewan hasn't tested it yet."))

(defn chosen-plan [w]
  (cond
    (in "choose-hand" w.story)
      "Ewan and Tom chose Tom's hands. The choice alone didn't move the paper."
    (in "choose-cover" w.story)
      "Ewan and Tom chose the tray and cloth. The choice alone didn't move the paper."
    True "They haven't chosen where to keep the fold."))

(setv story-type
  (connected-story
    "The Fold That Would Not Wait"
    road.id
    "A round pebble rattles on a tray as Ewan catches a folded piece of paper against his chest. ‘Don't turn it over,’ he says, too quickly. Beth stops beside him; Tom looks from the tray to the pebble. A breeze lifts the edge of a cloth on the paving. Ewan wants to keep something from Beth for a little longer, but his hands are full."
    "Help Ewan keep his surprise while giving Tom and Beth enough to help."
    {"hand-end" #("fold-with-tom"
                  "Tom keeps the folded paper in his hands. Beth can turn around when Ewan is ready.")
     "cover-end" #("fold-under-cloth"
                   "The folded paper stays on the tray under the weighted cloth. Beth can turn around when Ewan is ready.")}
    #(
      (Beat "hear-secret" "hear-secret" ewan.id
        "Ewan leans close enough for you to hear his soft voice. ‘It's a paper bird for Beth. I want her to open it later, when I can show her how the wings move.’ He holds the fold against his shirt, away from her. ‘I didn't expect the breeze. Can you help without telling her what it is?’ His quick smile disappears as the tray rattles again."
        "Ewan asked the visitor to help keep his paper bird a surprise."
        :pattern "hear the secret from ?thing")

      (Beat "notice-round" "notice-round" tom.id
        "Tom crouches beside the tray, keeping his hands clear. ‘That stone is round underneath,’ he says. ‘It moved when the tray moved.’ Ewan glances down. He thinks there is a flat side that will hold it. Tom points to the curved edge, then looks up at Ewan. ‘Maybe, but I can't see the bottom from here. Could we try it before the paper goes there?’"
        "Tom noticed the pebble might roll and suggested a test."
        :after #("hear-secret")
        :pattern "hear the warning from ?thing")

      (Beat "rolling-test" "rolling-test" ewan.id
        "At your suggestion, Ewan tips the tray a little, keeping the fold against his chest. The pebble turns once, picks up speed and clatters onto the clear patch. ‘Oh,’ he says. ‘I thought that side was flat.’ Tom catches the tray before it follows the stone. The fold never leaves Ewan's hand, but the pebble is no longer where he expected it to stay."
        "Ewan tested the pebble; it rolled from the tray onto the patch."
        :after #("notice-round")
        :reveal #(#(pebble patch))
        :pattern "test the pebble with ?thing")

      (Beat "tom-corrects" "tom-corrects" tom.id
        "Tom points at the pebble on the patch. ‘It has one flat bit, but you set it on the round bit. I saw it turn.’ Ewan bends to look and then laughs at himself. ‘You were right. I was so busy hiding this that I didn't check.’ Tom smiles. ‘You can tell me what needs holding without telling me what the surprise is.’"
        "Tom corrected Ewan's mistake about the pebble's shape."
        :after #("rolling-test")
        :pattern "hear the correction from ?thing")

      (Beat "beth-waits" "beth-waits" beth.id
        "You ask Beth to face the street for a moment. Ewan adds, ‘It's a surprise. Please don't look yet.’ Beth turns, her boots making a soft sound on the paving. ‘All right,’ she says in a warm voice. ‘But tell me what help you need. I can't be useful if I don't know whether you want a hand or just a little space.’ She keeps her eyes on the road."
        "Beth agreed to face away and asked how she can help."
        :after #("tom-corrects")
        :pattern "ask ?thing to face the street")

      (Beat "share-size" "share-size" tom.id
        "Ewan tells you the fold is light and small enough to fit on the tray. You pass that on to Tom without naming the bird. Tom holds his hands a short distance apart. ‘That much is useful,’ he says. ‘I can hold it closed, or we can cover it on the tray. I don't need to see inside.’ Beth hears that they need a little space and stays facing the street."
        "Tom learned the size and weight without seeing inside the fold."
        :after #("beth-waits")
        :pattern "tell ?thing the size")

      (Beat "compare-plans" "compare-plans" tom.id
        "Tom holds out his empty hands, then points to the tray. ‘I could keep it between my hands until Ewan is ready. Or the cloth could cover it on the tray, with the pebble on top of the cloth.’ Ewan considers both. The fold is still against his shirt. ‘You choose with me,’ he tells you. ‘I want Beth to have a real surprise, not a glimpse.’"
        "Tom offered his hands or the covered tray as places for the fold."
        :after #("share-size")
        :pattern "weigh the two plans with ?thing")

      (Beat "choose-hand" "choose-hand" tom.id
        "You suggest Tom's hands, and Ewan nods. Tom cups his palms without reaching for the fold. ‘I'll keep the closed side toward me,’ he says. ‘Ewan can tell me when he wants it back.’ Beth waits with her back turned. Ewan is still holding the paper; choosing Tom's hands has not passed it to him. The tray and cloth remain where they were."
        "Ewan and Tom chose Tom's hands; Ewan still holds the fold."
        :after #("compare-plans")
        :group "fold-plan"
        :pattern "choose the hand plan with ?thing")

      (Beat "pass-fold" "pass-fold" ewan.id
        "You hold the edge of the cloth up as a screen while Ewan places the folded paper between Tom's hands. Tom closes his fingers gently around it. The fold is out of Ewan's hand now, and its inside is hidden from an ordinary look. ‘I've got it,’ Tom says. Ewan lets out a breath. Beth hears the voices but keeps looking along the street."
        "Ewan passed the folded paper into Tom's hands."
        :after #("choose-hand")
        :reveal #(#(paper tom.id))
        :pattern "screen the handoff for ?thing")

      (Beat "steady-hands" "steady-hands" tom.id
        "Tom turns his hands so the folded edge rests across both palms. ‘I can feel where it bends,’ he says, ‘but I won't pull it open.’ Ewan watches the movement and asks him to keep the corners together. Tom does. The breeze moves the loose cloth on the paving, but the paper stays in his hands, hidden from Beth and from you."
        "Tom steadied the fold between his hands."
        :after #("pass-fold")
        :pattern "steady the fold with ?thing")

      (Beat "park-pebble" "park-pebble" pebble
        "You pick the pebble up from the patch and set it in the middle of the empty tray, this time on its flat bit. It stays there when you let go. Tom watches over his closed hands. ‘That's the side I meant,’ he says. Ewan gives the tray a small nod but doesn't tip it again. The cloth remains on the patch, away from the paper."
        "The visitor placed the pebble flat on the empty tray."
        :after #("steady-hands")
        :reveal #(#(pebble tray))
        :pattern "settle ?thing on the empty tray")

      (Beat "hand-end" "hand-end" beth.id
        "You tell Beth she can wait just a little longer. ‘I can do that,’ she says, and she stays facing the road. Tom keeps his hands together while Ewan comes to stand beside him. ‘I'll ask for it back when I'm ready,’ Ewan says. Tom answers, ‘No looking from me.’ The pebble rests on the empty tray; the surprise is with Tom."
        "Tom holds the fold while Beth waits for Ewan."
        :after #("park-pebble")
        :pattern "finish the hand plan with ?thing")

      (Beat "choose-cover" "choose-cover" tom.id
        "You suggest the tray and cloth. Ewan agrees, and Tom spreads his hands to show where the fold can go. ‘The cloth first needs to be clear of the tray,’ he says. It is already on the patch. Beth stays facing the street, listening for Ewan. The choice has not moved the fold: Ewan still has it against his shirt."
        "Ewan and Tom chose the covered tray; Ewan still holds the fold."
        :after #("compare-plans")
        :group "fold-plan"
        :pattern "choose the cover plan with ?thing")

      (Beat "lay-fold" "lay-fold" ewan.id
        "You stand between Beth and the tray while Ewan places the folded paper in its middle. Its closed side is on top, so the paper bird inside is not on show. Tom holds the tray level and keeps his fingers away from the fold. ‘Now the cloth,’ Ewan says. Beth can hear him, but her eyes remain on the street. The paper is visible on the tray for now."
        "Ewan placed the folded paper on the tray."
        :after #("choose-cover")
        :reveal #(#(paper tray))
        :pattern "screen the tray for ?thing")

      (Beat "cover-paper" "cover-paper" tom.id
        "Tom lifts the cloth from the patch. You hold one corner while he draws the other across the tray, until the fold is completely covered. A little air gathers under the cloth and escapes with a soft sound. ‘It's still there,’ Tom says, touching the tray beside it rather than pressing the paper. Beth stays turned away. The cloth now hides the fold from sight."
        "Tom and the visitor covered the fold on the tray."
        :after #("lay-fold")
        :reveal #(#(cloth tray))
        :pattern "draw the cloth with ?thing")

      (Beat "weight-cloth" "weight-cloth" pebble
        "You turn the pebble to find the flat bit Tom showed Ewan. Carefully, you set it on a corner of the cloth, away from the fold underneath. This time it stays where you place it. Tom gives the free corner a gentle lift; the weighted corner remains down. ‘Much better,’ Ewan says. The pebble is visible on the cloth, and the paper is hidden below."
        "The visitor weighted the cloth with the pebble."
        :after #("cover-paper")
        :reveal #(#(pebble cloth))
        :pattern "set ?thing on the cloth")

      (Beat "cover-end" "cover-end" beth.id
        "You tell Beth she can wait just a little longer. ‘I can do that,’ she says, still facing the road. Ewan checks the covered tray from his side and smiles at Tom. ‘I'll lift the cloth when I'm ready,’ he says. Tom answers, ‘And I'll leave the pebble where it is.’ The fold stays on the tray, hidden under the cloth."
        "The fold remains on the tray under the weighted cloth."
        :after #("weight-cloth")
        :pattern "finish the cover plan with ?thing")

      (Beat "why-beth" "why-beth" ewan.id
        "Ewan speaks quietly so Beth won't catch the words. ‘She notices tiny things. Once she found one of a bird's feathers caught in my cuff before I did.’ He smiles at the memory. ‘I wanted to make something she could open herself. It's hard to keep a secret from someone who sees so much, though.’ He asks you not to give her a hint about the shape."
        "Ewan explained why he wants to surprise Beth."
        :after #("hear-secret")
        :pattern "ask ?thing why the surprise matters")

      (Beat "beth-space" "beth-space" beth.id
        "Beth keeps her voice warm. ‘I don't need to know everything. I just like to know whether I'm helping by waiting or whether somebody needs my hands.’ She looks along the paving rather than turning toward Ewan. ‘There's room here. Tell me when you want me to move.’ She laughs. ‘And if I hear paper, I won't try to guess what it is.’"
        "Beth explained what she needs to know in order to help."
        :after #("beth-waits")
        :pattern "ask ?thing about waiting")

      (Beat "tom-memory" "tom-memory" tom.id
        "‘I saw the pebble turn before it fell,’ Tom says. ‘Ewan was looking at the tray from above, so he couldn't see the round bit as well as I could.’ He holds a finger in the air and turns it to show you. ‘It didn't need a big push. A little tilt was enough.’ He seems pleased that Ewan listened when he explained."
        "Tom described what he saw during the earlier test."
        :after #("tom-corrects")
        :pattern "ask ?thing about the rolling test")

      (Beat "ewan-folding" "ewan-folding" ewan.id
        "Ewan tells you how he made the folds without naming the surprise aloud. ‘I tried a big piece first. It was too stiff, and the corners wouldn't meet. This one took three tries.’ He rubs a thumb against his sleeve. ‘Beth showed me how to make a clean edge once. I wanted to see if I could use what she taught me for her.’"
        "Ewan described making the fold for Beth."
        :after #("hear-secret")
        :pattern "ask ?thing about making the fold")

      (Beat "tom-help" "tom-help" tom.id
        "Tom says, ‘If somebody asks me to help with a secret, I still need to know what my hands are supposed to do.’ He counts on his fingers. ‘Is it heavy? Does it bend? Should I keep it closed?’ Then he grins at Ewan. ‘I don't have to know the answer to the surprise. I just don't want to flatten it by mistake.’"
        "Tom explained which details let him help without seeing the surprise."
        :after #("share-size")
        :pattern "ask ?thing about helping")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ewan.id road.id beth.id road.id tom.id road.id}
    :props {patch road.id tray patch pebble tray cloth patch paper ewan.id}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the path.")
      tray (Entity "feature" "the small tray" #("tray")
                   "A shallow tray with a flat middle and low sides.")
      pebble (Entity "feature" "the round pebble" #("pebble" "stone")
                     "A small pebble with a round side and a flat bit.")
      cloth (Entity "feature" "the light cloth" #("cloth")
                    "A light cloth large enough to cover the tray.")
      paper (Entity "feature" "the folded paper" #("paper" "fold")
                    "A small piece of folded paper.")
    }
    :fixtures [patch tray pebble cloth paper]
    :open-holders {patch "on" tray "on" cloth "on"}
    :holder-covers {tray cloth}
    :aliases {ewan.id #("ewan") beth.id #("beth") tom.id #("tom")}
    :answers {
      "where is the folded paper" paper-place
      "where is the pebble" pebble-place
      "what has beth been told" beth-knowledge
      "what does tom know" tom-knowledge
      "what happened at the tray" tray-story
      "which plan did they choose" chosen-plan
    }
    :village v))

(setv common
  #("hear the secret from ewan"
    "hear the warning from tom"
    "where is the pebble"
    "test the pebble with ewan"
    "where is the pebble"
    "hear the correction from tom"
    "what has beth been told"
    "ask beth to face the street"
    "what has beth been told"
    "what does tom know"
    "tell tom the size"
    "what does tom know"
    "weigh the two plans with tom"))

(setv hand-route
  #("where is the folded paper"
    "choose the hand plan with tom"
    "where is the folded paper"
    "screen the handoff for ewan"
    "where is the folded paper"
    "steady the fold with tom"
    "where is the pebble"
    "settle pebble on the empty tray"
    "where is the pebble"
    "finish the hand plan with beth"))

(setv cover-route
  #("where is the folded paper"
    "choose the cover plan with tom"
    "where is the folded paper"
    "screen the tray for ewan"
    "where is the folded paper"
    "draw the cloth with tom"
    "where is the folded paper"
    "where is the pebble"
    "set pebble on the cloth"
    "where is the pebble"
    "finish the cover plan with beth"))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "cover-end" (+ common cover-route)})

(setv optional-walkthroughs
  {"hand-end"
    (+ common #("ask ewan why the surprise matters"
                "ask beth about waiting"
                "ask tom about the rolling test"
                "ask ewan about making the fold"
                "ask tom about helping")
       hand-route)
   "cover-end"
    (+ common #("ask ewan why the surprise matters"
                "ask beth about waiting"
                "ask tom about the rolling test"
                "ask ewan about making the fold"
                "ask tom about helping")
       cover-route)})
