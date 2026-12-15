"An answer to a call on Northmere Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "celia-cruz-satchel")
      celia (v.fact "celia-cruz")
      pavel (v.fact "pavel-cruz")
      bea (v.fact "bea-cruz")
      home (v.fact "northmere-21-northmere-lane")
      lane (v.fact "northmere-lane")
      turn (v.fact "mirror-turn"))

(assert (and (= (satchel.one "owner") celia.id)
             (satchel.allowed? "shift" celia.id)))
(assert (= (satchel.attribute "base") "cloth"))
(assert (= #((get celia.fields "pronouns")
             (get pavel.fields "pronouns")
             (get bea.fields "pronouns"))
           #("she" "he" "she")))
(assert (= (get home.fields "access") "family"))
(assert (in turn.id (lane.targets "joins")))

(setv entry-room lane.id
      anchor-facts #("celia-cruz-satchel" "celia-cruz" "pavel-cruz"
                     "bea-cruz" "northmere-21-northmere-lane"
                     "northmere-lane" "mirror-turn")
      patch "wings-patch"
      tray "wings-tray"
      line "wings-line"
      packet "wings-packet"
      seeds "wings-seeds"
      card "wings-card"
      corner "wings-corner")

(defn seed-place [w]
  (cond
    (in "fill-packet" w.story)
      "The seeds are back in the packet Pavel holds."
    (in "gather-seeds" w.story)
      "The seeds are on the shallow tray."
    (in "spill-seeds" w.story)
      "The seeds are on the clear patch of paving."
    True
      "The seeds are still in the packet Pavel holds."))

(defn card-place [w]
  (at-item w card))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn return-plan [w]
  (cond
    (in "choose-high" w.story)
      "Pavel chose the line for his return trick."
    (in "choose-low" w.story)
      "Pavel chose to hide his card under Celia's satchel."
    (in "make-plan" w.story)
      "Pavel has two ideas, but he hasn't chosen between them."
    True
      "Pavel hasn't made a return plan yet."))

(defn bea-knows [w]
  (cond
    (in "show-high" w.story)
      "Bea has read the card on the line and seen its torn corner."
    (in "show-low" w.story)
      "Bea has found and read the card under the satchel."
    (in "ready-bea" w.story)
      "Bea agreed to look away; she doesn't know which trick Pavel chose."
    True
      "Bea hasn't agreed to look away for Pavel's trick yet."))

(defn corner-place [w]
  (if (in "hang-card" w.story)
    (at-item w corner)
    "There isn't a torn corner on the paving."))

(setv story-type
  (connected-story
    "Pavel's Borrowed Wings"
    lane.id
    "‘Your bag has wings!’ Bea calls. Pavel looks straight up. Celia, who was meant to hear the call, is standing beside him with her gray satchel. Pavel's seed packet tips against his sleeve. Bea presses her lips together; Celia's quick smile comes before the seeds have even reached the paving."
    "Help Pavel deal with the seeds, then help him make a return trick for Bea."
    {"low-end" #("card-under-satchel"
                 "The card rests on the tray, and Celia has her satchel again.")
     "high-end" #("card-on-line"
                  "The card hangs on the line, with its torn corner on the paving.")}
    #((Beat "hear-bea" "hear-bea" "bea-cruz"
       "Bea points at Celia, then at Pavel. ‘I said it for Mum. I thought she'd look up, and I'd say the wings were her arms.’ Pavel is still looking at the sky. ‘I heard bag and wings,’ he says. ‘I didn't stop to ask whose.’ Celia laughs softly. The open packet tilts a little farther in Pavel's hand."
       "Bea meant the call for Celia, but Pavel answered it."
       :pattern "hear the call from ?thing")
      (Beat "spill-seeds" "spill-seeds" "pavel-cruz"
       "You point to Pavel's hand. He brings his head down too quickly, and the packet slips against his cuff. Seeds scatter over a clear patch of paving with a dry patter. ‘Oh,’ he says as he crouches. ‘I thought I had the top closed.’ Bea's smile disappears. Pavel holds the packet open and asks for the shallow tray beside them."
       "Pavel's open packet spilled seeds onto the paving."
       :after #("hear-bea")
       :reveal #(#(seeds patch))
       :pattern "point out the packet to ?thing")
      (Beat "gather-seeds" "gather-seeds" "wings-seeds"
       "You kneel and sweep the seeds together with the edge of your hand. Pavel holds the shallow tray against the paving while you guide them onto it. A few roll away from the first little pile, but Bea spots them and points. The last seed clicks against the tray. Pavel keeps the packet open rather than trying to catch seeds in it."
       "The visitor gathered the seeds onto the tray."
       :after #("spill-seeds")
       :reveal #(#(seeds tray))
       :pattern "sweep ?thing into the tray")
      (Beat "fill-packet" "fill-packet" "pavel-cruz"
       "Pavel folds one edge of the tray into a narrow point with his fingers and tips the seeds back into his packet. He shakes the tray gently, then lets you see that it is empty. ‘There. My wings have landed.’ Bea laughs again, though she watches the packet until Pavel folds its top. The tray is free for another use."
       "Pavel returned the seeds to his packet."
       :after #("gather-seeds")
       :reveal #(#(seeds packet))
       :pattern "return the seeds with ?thing")
      (Beat "make-plan" "make-plan" "pavel-cruz"
       "Pavel slips the packet into his pocket and grins at Bea. ‘I think I get a turn.’ He has a small card in another pocket. He could hide it under Celia's satchel on the tray, or hang it on the line where Bea will have to lift her eyes. ‘Help me choose,’ he says. ‘I want her to laugh, not search all afternoon.’"
       "Pavel proposed two places for his return card."
       :after #("fill-packet")
       :pattern "make a return plan with ?thing")
      (Beat "ask-celia" "ask-celia" "celia-cruz"
       "Celia touches the firm handle of her satchel. ‘You may use it for the low trick,’ she says, ‘but I'll move it myself.’ The gray cloth has a plain face, with no tag to give anything away. She holds the bag close while Pavel considers his card. If the line wins, she says, she can simply keep it with her."
       "Celia agreed to move her own satchel for the low trick."
       :after #("make-plan")
       :pattern "discuss the satchel with ?thing")
      (Beat "ready-bea" "ready-bea" "bea-cruz"
       "You ask Bea whether she wants Pavel's turn. She pushes her glasses up and gives him a careful look. ‘All right. One trick. I'll shut my eyes until you tell me to open them.’ She turns her face toward the lane and covers her eyes with both hands. Pavel waits for you to help him choose; nothing has been placed yet."
       "Bea agreed to look away while Pavel prepares one trick."
       :after #("ask-celia")
       :pattern "invite ?thing to play again")
      (Beat "choose-low" "choose-low" "pavel-cruz"
       "You suggest the low trick. Pavel nods toward the tray. ‘A card under a bag with no wings. She'll have to ask where the wings went.’ Celia says she can cover the card once it is on the tray. Pavel keeps his card in his pocket for now; Celia still holds the satchel. Bea waits with her eyes covered."
       "Pavel chose the low trick; the card and satchel have not moved."
       :after #("ready-bea") :group "return-choice"
       :pattern "choose the low trick with ?thing")
      (Beat "lay-card" "lay-card" "pavel-cruz"
       "Pavel brings out his card and writes a few words on it. You take it from him and lay it flat in the empty tray, writing side up. ‘Don't read it to her yet,’ he whispers. The card is quite visible from above. Celia holds the satchel by its handle, waiting for your sign before she sets it down."
       "The visitor laid Pavel's card on the tray."
       :after #("choose-low")
       :reveal #(#(card tray))
       :pattern "lay the card with ?thing")
      (Beat "cover-card" "cover-card" "celia-cruz"
       "At your nod, Celia lowers her satchel onto the tray. The soft gray cloth spreads over the card and hides the writing. She keeps one hand on the handle for a moment, then lets go. ‘It looks like an ordinary bag,’ she says. Pavel smiles. Bea can hear the small sound of the tray, but she has not opened her eyes."
       "Celia covered the card with her satchel."
       :after #("lay-card")
       :reveal #(#(satchel.id tray))
       :pattern "signal ?thing to cover the card")
      (Beat "show-low" "show-low" "bea-cruz"
       "‘Open your eyes,’ you say. Bea sees the satchel and asks where its wings are. Celia lifts her bag from the tray, showing Pavel's card underneath: ‘They went for a walk without it.’ Bea reads it twice, then folds her arms against her sides. ‘They can't have got far,’ she says, and gives her elbows two small flaps."
       "Bea found Pavel's card when Celia lifted her satchel."
       :after #("cover-card")
       :reveal #(#(satchel.id celia.id))
       :pattern "show the low surprise to ?thing")
      (Beat "low-end" "low-end" "pavel-cruz"
       "Pavel tries Bea's little elbow flap and nearly loses his balance. Bea catches his arm and laughs. ‘Those are not good wings,’ she says. ‘They got the card as far as the tray,’ he answers. Celia holds her satchel by its firm handle. The card stays on the tray, its words open to the light, while Bea tries a better flap."
       "Pavel's low return trick left the card visible on the tray."
       :after #("show-low")
       :pattern "finish the low trick with ?thing")
      (Beat "choose-high" "choose-high" "pavel-cruz"
       "You suggest the line. Pavel looks from it to Bea's covered eyes. ‘She made me look up. I can ask her to do the same.’ He will write on his card and give it to you to hang. Celia keeps hold of her satchel. The card is still in Pavel's pocket; the line is empty and Bea is waiting."
       "Pavel chose the line; the card has not moved."
       :after #("ready-bea") :group "return-choice"
       :pattern "choose the high trick with ?thing")
      (Beat "accept-card" "accept-card" "pavel-cruz"
       "Pavel writes on his card with a pencil from his pocket. He folds the top edge once and hands the card to you. ‘The fold can go over the line,’ he says. ‘Leave the words facing Bea.’ You hold it by the corners so the pencil stays clear. Celia watches the line while Bea keeps both hands over her eyes."
       "Pavel gave the visitor his folded return card."
       :after #("choose-high")
       :reveal #(#(card "pack"))
       :pattern "accept the card from ?thing")
      (Beat "hang-card" "hang-card" "wings-line"
       "You slip the fold over the line and pull the card snug. The line catches one corner. With a little tear, the corner comes away and drops onto the paving. Pavel's face tightens. The words are still readable, but the card is no longer whole. ‘I should have made that fold wider,’ he says. The card hangs on the line."
       "The visitor hung the card, tearing off its corner."
       :after #("accept-card") :carry #("wings-card")
       :reveal #(#(card line) #(corner patch))
       :pattern "slip the card onto ?thing")
      (Beat "show-high" "show-high" "bea-cruz"
       "You ask Bea to open her eyes and look up. On the line she reads, ‘Your arms have wings!’ She lifts both arms, then sees the torn corner below. ‘Did the wings do that?’ she asks. Pavel admits that his fold caught when you hung the card. Bea laughs, but bends to look at the small piece before trying another flap."
       "Bea read the high card and noticed its torn corner."
       :after #("hang-card")
       :pattern "show the high surprise to ?thing")
      (Beat "high-end" "high-end" "pavel-cruz"
       "Pavel holds his arms out like Bea's and gives a slow flap. ‘Mine need a better fold,’ he says. Bea points at the card, still hanging with a corner missing. She thinks the words look as if they are flying away. Celia smiles and keeps her satchel in her hand. The little torn piece stays visible on the paving."
       "Pavel's high return trick left the card on the line and its corner below."
       :after #("show-high")
       :pattern "finish the high trick with ?thing")
      (Beat "bea-call" "bea-call" "bea-cruz"
       "Bea says she had practiced the call in a low voice, so Celia would have to listen. ‘I forgot Pavel was right beside her.’ She can make the word wings last a long time, and she does it now, just once. Pavel puts a hand over his eyes and says he remembers hearing it clearly enough the first time."
       "Bea explained whom she meant to surprise."
       :after #("hear-bea")
       :pattern "ask ?thing about her call")
      (Beat "pavel-sky" "pavel-sky" "pavel-cruz"
       "‘I saw a bit of cloud and the roof,’ Pavel says. ‘No wings at all.’ He had looked up before he understood that Bea was speaking to Celia. ‘I was so ready to see something that I forgot the packet in my hand.’ He shakes his head at himself, then asks whether you saw his face when he looked up."
       "Pavel described what he saw when he looked up."
       :after #("spill-seeds")
       :pattern "ask ?thing about the sky")
      (Beat "celia-cloth" "celia-cloth" "celia-cruz"
       "Celia rubs a thumb along the seam of her gray cloth satchel. ‘It's light, and the handle fits my hand,’ she says. Its plain sides give nothing away about what she carries. ‘I wipe it when it needs it. Today I was thinking about where to go, not about wings.’ Her soft laugh makes Bea glance at her."
       "Celia described her plain cloth satchel."
       :after #("hear-bea")
       :pattern "ask ?thing about the cloth")
      (Beat "pavel-packet" "pavel-packet" "pavel-cruz"
       "Pavel pats the pocket where he put the folded packet. ‘They made a fine sound on the paving, didn't they? I like them better in here.’ He thanks you for using the tray, and Bea for finding the seeds that rolled away. ‘Next time I look at the sky, I'll know which hand has the open packet.’"
       "Pavel gave the others thanks for helping with his seeds."
       :after #("fill-packet")
       :pattern "ask ?thing about the packet"))
    :rooms [lane.id turn.id home.id]
    :closed [home.id]
    :cast {celia.id lane.id pavel.id lane.id bea.id lane.id}
    :props {satchel.id celia.id
            patch lane.id tray lane.id line lane.id
            packet pavel.id seeds None card None corner None}
    :local
      {patch (Entity "feature" "the clear patch" #("patch")
               "A clear patch of paving beside the path.")
       tray (Entity "feature" "the shallow tray" #("tray")
              "A shallow tray with an edge that bends.")
       line (Entity "feature" "the low line" #("line")
              "A short line between two posts beside the path.")
       packet (Entity "feature" "the seed packet" #("packet")
                "Pavel's small seed packet has a fold at the top.")
       seeds (Entity "feature" "the seeds" #("seeds")
               "Small seeds that make a dry sound when they move.")
       card (Entity "feature" "the return card" #("card")
              "Pavel's small card has pencil writing on one side.")
       corner (Entity "feature" "the torn corner" #("corner")
                "A small corner of Pavel's card.")}
    :fixtures [satchel.id patch tray line packet seeds card corner]
    :open-holders {patch "on" tray "on" line "on"}
    :holder-covers {tray satchel.id}
    :aliases {celia.id #("celia") pavel.id #("pavel") bea.id #("bea")
              satchel.id #("satchel")}
    :answers {"where are the seeds" seed-place
              "where is the return card" card-place
              "where is celias satchel" satchel-place
              "what is pavels plan" return-plan
              "what does bea know" bea-knows
              "where is the torn corner" corner-place}
    :village v))

(setv common
  #("hear the call from bea"
    "where are the seeds"
    "point out the packet to pavel"
    "where are the seeds"
    "sweep seeds into the tray"
    "where are the seeds"
    "return the seeds with pavel"
    "where are the seeds"
    "make a return plan with pavel"
    "discuss the satchel with celia"
    "invite bea to play again"
    "what is pavels plan"
    "where is the return card"
    "where is celias satchel"
    "what does bea know"))

(setv low-route
  #("choose the low trick with pavel"
    "what is pavels plan"
    "where is the return card"
    "lay the card with pavel"
    "where is the return card"
    "where is celias satchel"
    "signal celia to cover the card"
    "where is the return card"
    "where is celias satchel"
    "show the low surprise to bea"
    "where is the return card"
    "where is celias satchel"
    "what does bea know"
    "finish the low trick with pavel"))

(setv high-route
  #("choose the high trick with pavel"
    "what is pavels plan"
    "where is the return card"
    "accept the card from pavel"
    "where is the return card"
    "where is the torn corner"
    "slip the card onto line"
    "where is the return card"
    "where is the torn corner"
    "show the high surprise to bea"
    "what does bea know"
    "finish the high trick with pavel"))

(setv walkthroughs
  {"low-end" (+ common low-route)
   "high-end" (+ common high-route)})

(setv optional-walkthroughs
  {"low-end"
   (+ common #("ask bea about her call"
               "ask pavel about the sky"
               "ask celia about the cloth"
               "ask pavel about the packet")
      low-route)
   "high-end"
   (+ common #("ask bea about her call"
               "ask pavel about the sky"
               "ask celia about the cloth"
               "ask pavel about the packet")
      high-route)})
