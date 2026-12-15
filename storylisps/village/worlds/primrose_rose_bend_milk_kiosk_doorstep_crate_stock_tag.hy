"A missing chime at Rose Bend."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tag (v.fact "rose-bend-milk-kiosk-doorstep-crate-stock-tag")
      kiosk (v.fact "rose-bend-milk-kiosk")
      crate (v.fact "rose-bend-milk-kiosk-doorstep-crate")
      road (v.fact "rose-bend")
      tari (v.fact "tari-day")
      farah (v.fact "farah-bakr")
      dian (v.fact "dian-webb")
      shelf "chime-shelf"
      hook "chime-hook"
      tray "chime-tray"
      bell "chime-bell"
      cloth "chime-cloth"
      line "chime-line"
      chalk "chime-chalk")

(assert (= (tag.attribute "base") "wood"))
(assert (and (= (tag.one "owner") kiosk.id)
             (= (tag.one "kept-at") crate.id)))
(assert (and (tag.allowed? "shift" tari.id)
             (not (tag.allowed? "take" tari.id))))
(assert (and (= (get tari.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")
             (= (get dian.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (in "primrose-road" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("rose-bend-milk-kiosk-doorstep-crate-stock-tag"
                     "rose-bend-milk-kiosk"
                     "rose-bend-milk-kiosk-doorstep-crate"
                     "rose-bend"
                     "tari-day"
                     "farah-bakr"
                     "dian-webb"))

(defn tag-place [w]
  (at-item w tag.id))

(defn bell-place [w]
  (at-item w bell))

(defn cloth-place [w]
  (if (in "find-cloth" w.story)
    (at-item w cloth)
    "The cloth has not yet been found."))

(defn cue-state [w]
  (cond
    (in "choose-sight" w.story)
      (if (in "set-tag" w.story)
        "They chose a sight cue. The blue tag is on the street tray."
        "They chose a sight cue, but the tag has not yet been set on the street tray.")
    (in "choose-sound" w.story)
      (if (in "hang-bell" w.story)
        "They chose a sound cue. The bell is back on the hook."
        "They chose a sound cue, but the bell has not yet been hung again.")
    True "They have not chosen a cue."))

(defn sound-state [w]
  (cond
    (in "ring-bell" w.story)
      "Dian heard the clear bell when it was tapped after the cloth came out."
    (in "lift-cloth" w.story)
      "The cloth is out of the bell. No one has tested the clear bell yet."
    (in "find-cloth" w.story)
      "Dian found cloth inside the bell. The earlier tap made no chime."
    (in "test-bell" w.story)
      "Tari's tap made no chime and knocked the bell onto the tray."
    True "Farah's first tap made no chime."))

(defn tari-state [w]
  (cond
    (in "set-tag" w.story)
      "Tari fetched the tag and set it on the tray."
    (in "fetch-tag" w.story)
      "Tari fetched the tag and has it in his hand."
    (in "hang-bell" w.story)
      "Tari hung the bell back on the hook after the cloth came out."
    (in "test-bell" w.story)
      "Tari tapped the bell. It fell onto the tray without a chime."
    True "Tari has not yet tested the bell."))

(defn line-state [w]
  (if (in "mark-line" w.story)
    "There is a short chalk line on the paving, where Dian chose a viewing place."
    "Dian has not marked a viewing place."))

(setv story-type
  (connected-story
    "Farah's Bell Forgets Its Voice"
    road.id
    "Farah taps a little bell outside the Rose Bend Milk Kiosk. Nothing answers. She taps it again, then holds up a finger as if the missing sound might still arrive. Tari stops beside the hook, and Dian turns back on the paving. Farah had wanted a small cue to say she was ready to speak; now she needs another way, or a bell that will sound."
    "Find why the bell is quiet, then help the three choose and make a cue."
    {"sight-end" #("blue-tag-cue" "Dian says quietly, ‘The bell can have a little sleep.’")
     "sound-end" #("clear-bell-cue" "Dian says quietly, ‘Now the bell will want a song.’")}
    #(
      (Beat "hear-silence" "hear-silence" farah.id
        "Farah holds her hand beside the bell and waits. ‘I usually tap it when I'm ready to speak to someone waiting out here,’ she says. ‘Today I can't even hear it myself.’ Her warm voice carries farther than the bell did. Tari leans toward the little hook, and Dian asks whether a tap should be enough to make a sound."
        "Farah missed the familiar chime."
        :pattern "hear the silence with ?thing")

      (Beat "test-bell" "test-bell" tari.id
        "‘Perhaps it only needs a better tap,’ Tari says. He gives the bell a quick knock. Instead of ringing, it jumps off the hook and lands in the shallow street tray with a clack. Tari catches his breath. ‘That was a better knock, not a better idea.’ Farah bends to see whether the bell is still whole."
        "Tari's knock moved the silent bell onto the tray."
        :after #("hear-silence")
        :reveal #(#(bell tray))
        :pattern "test the bell with ?thing")

      (Beat "find-cloth" "find-cloth" dian.id
        "Dian crouches beside the tray. ‘There's something tucked inside,’ she says. You lean down with her and see a fold of cloth against the little piece that should strike the bell. Farah's fingers go to her mouth. The bell looks whole, but the cloth is still in place. Dian doesn't pull it out before everyone has had a look."
        "Dian found cloth inside the fallen bell."
        :after #("test-bell")
        :reveal #(#(cloth bell))
        :pattern "find the trouble with ?thing")

      (Beat "compare-cues" "compare-cues" dian.id
        "Dian looks from the bell to the open stretch of paving. ‘I heard the tray when it fell, but not the bell,’ she says. Farah could clear and hang the bell, or Tari could bring the blue stock tag out as a sight cue. Farah likes the familiar chime; Tari likes a mark he can see. Dian asks you to help them decide."
        "Dian compared a clear bell with a visible tag."
        :after #("find-cloth")
        :pattern "compare the cues with ?thing")

      (Beat "choose-sight" "choose-sight" tari.id
        "You point to the tray. Tari's face lights up. ‘The blue tag there, where someone on the paving can see it,’ he says. Farah agrees to try that cue for now: the tag will mean she is ready to speak, not that it describes the milk. The tag is still inside. Tari has not fetched or shifted it yet."
        "They chose the blue tag as a sight cue."
        :after #("compare-cues") :group "cue-choice"
        :pattern "choose the sight cue with ?thing")

      (Beat "fetch-tag" "fetch-tag" tari.id
        "Tari goes inside to the Doorstep Crate and reaches the keeper's high shelf. He brings out the kiosk's stock tag in his hand. Its blue face is plain, with no shine, and the round wooden edge sits neatly against his thumb. ‘I can shift this,’ he says. He keeps hold of it while you point out the tray outside."
        "Tari fetched and holds the stock tag."
        :after #("choose-sight")
        :reveal #(#(tag.id tari.id))
        :pattern "fetch the blue tag with ?thing")

      (Beat "set-tag" "set-tag" tari.id
        "You point to the clear end of the tray, away from the fallen bell. Tari lays the actual blue tag there, face up. He moves his hand aside, and the plain oval shows against the tray. ‘There,’ he says, stepping back. Farah can use its position as the cue they agreed on; no one has written a new mark on it."
        "Tari placed the stock tag face up on the tray."
        :after #("fetch-tag")
        :reveal #(#(tag.id tray))
        :pattern "set the tag with ?thing")

      (Beat "view-tag" "view-tag" dian.id
        "Dian walks a few steps along the paving and turns back. ‘I can see the blue from here,’ she says. You try the same place, then move a little to one side. The tag remains visible beside the bell. Farah likes that she can set it out without making a noise; Tari likes that it doesn't need a new mark."
        "Dian checked the sight cue from the paving."
        :after #("set-tag")
        :pattern "view the blue cue with ?thing")

      (Beat "sight-end" "sight-end" farah.id
        "Farah stands where a waiting visitor could see her and the tray. She raises her hand to show she is ready to speak, then lets the hand fall. The blue tag stays on the tray, and the padded bell stays beside it. ‘That will do for this stop,’ she says. Tari gives the small oval a nod of approval."
        "The blue tag remains out as the chosen cue."
        :after #("view-tag")
        :pattern "finish the sight cue with ?thing")

      (Beat "choose-sound" "choose-sound" farah.id
        "You point to the bell. Farah smiles. ‘I'd like to hear it again,’ she says, ‘if the cloth is all that's stopping it.’ Dian agrees to listen from the paving, and Tari offers to hang it once it is clear. The cloth is still tucked inside and the bell is still on the tray. Nothing has moved yet."
        "They chose to try the bell as a sound cue."
        :after #("compare-cues") :group "cue-choice"
        :pattern "choose the sound cue with ?thing")

      (Beat "lift-cloth" "lift-cloth" farah.id
        "Farah steadies the bell in the tray while you ease out the folded cloth. It comes free without a tear. You lay it on the other end of the tray, where it won't press against the bell. ‘I put that there,’ Farah says. ‘I wrapped the bell so it wouldn't rattle while I carried it, then forgot to unwrap it.’"
        "The visitor lifted the cloth from the bell onto the tray."
        :after #("choose-sound")
        :reveal #(#(cloth tray))
        :pattern "lift the cloth with ?thing")

      (Beat "hang-bell" "hang-bell" tari.id
        "Tari lifts the clear bell from the tray and hangs it on the little hook again. This time he doesn't knock it. He lets go slowly and waits until it is still. Farah watches the cloth at the end of the tray. ‘I thought the bell had changed,’ she says. ‘It was my wrapping all along.’"
        "Tari returned the clear bell to the hook."
        :after #("lift-cloth")
        :reveal #(#(bell hook))
        :pattern "hang the bell with ?thing")

      (Beat "ring-bell" "ring-bell" dian.id
        "Dian stands a few steps away on the paving. At your light tap the bell gives a clear little chime. She lifts one hand. ‘I heard that.’ Farah laughs, not loudly, and asks for just one more tap. The second chime is short too. Tari watches the bell settle on its hook instead of reaching for it."
        "Dian heard the cleared bell when the visitor tapped it."
        :after #("hang-bell")
        :pattern "ring the clear bell with ?thing")

      (Beat "sound-end" "sound-end" farah.id
        "Farah takes her place by the hook. She taps the bell once to say she is ready to speak, and Dian answers from the paving. The cloth remains on the tray, apart from the bell; the stock tag has not been brought out. Tari grins at Farah. ‘A light tap,’ he says, and keeps both hands at his sides."
        "The clear bell remains on the hook as the chosen cue."
        :after #("ring-bell")
        :pattern "finish the sound cue with ?thing")

      (Beat "mark-line" "mark-line" dian.id
        "Dian offers you a piece of chalk from her pocket. Together you choose a place on the paving, a few steps from the tray, and you draw a short line. She takes the chalk back. ‘That's where I stood when I turned around,’ she says. The line gives them a place to try a view without guessing where she meant."
        "The visitor marked Dian's viewing place."
        :after #("find-cloth")
        :reveal #(#(line road.id))
        :pattern "mark the viewing place with ?thing")

      (Beat "try-line" "try-line" tari.id
        "Tari puts the toe of his boot beside the chalk line and looks toward the tray and hook. You stand beside him. ‘I can see both places from here,’ he says, then shifts his broad shoulders so Dian can have a turn. She points out that a person standing nearer the tray might partly block the view."
        "Tari tried the marked viewing place."
        :after #("mark-line")
        :pattern "try the viewing place with ?thing")

      (Beat "bell-history" "bell-history" farah.id
        "Farah rests a hand on the kiosk wall. ‘I started using that little bell when someone waiting outside couldn't see me come to the door,’ she says. ‘A tap meant I was ready to speak, not that they had to hurry.’ She likes the bright sound, though she admits a sound can't show someone what is in the crate."
        "Farah explained the familiar meaning of the bell."
        :after #("hear-silence")
        :pattern "ask ?thing about the little bell")

      (Beat "tag-history" "tag-history" tari.id
        "Tari describes the stock tag from memory: blue wood, a plain face, and an edge round enough to sit comfortably in his hand. ‘It belongs to the kiosk,’ he says. ‘I can shift it, but I wouldn't take it away.’ He likes the idea of using its position for a cue without pretending the unmarked face has words on it."
        "Tari described the kiosk's blue stock tag."
        :after #("find-cloth")
        :pattern "ask ?thing about the blue tag")

      (Beat "street-view" "street-view" dian.id
        "Dian looks along the low curb, then back toward the kiosk. ‘The bend gives me room to turn and look,’ she says. ‘But if I'm facing the other way, a blue thing won't call me back.’ She demonstrates by looking down the street, then turns again with a quick smile. ‘There. Now I can see the tray.’"
        "Dian showed how her direction changes what she can see."
        :after #("find-cloth")
        :pattern "ask ?thing about the view")

      (Beat "wrap-memory" "wrap-memory" farah.id
        "Farah remembers bringing the bell outside with a bit of cloth around the little part that hits it. ‘I didn't want it rattling all the way to the hook,’ she says. She had meant to take the cloth out before trying the bell. She looks at Tari. ‘You weren't wrong to think a tap ought to work. I gave you a quiet bell.’"
        "Farah recalled why she wrapped the bell."
        :after #("find-cloth")
        :pattern "ask ?thing about the wrapping")

      (Beat "cue-meaning" "cue-meaning" tari.id
        "‘A blue tag can mean ready if we tell people what it means,’ Tari says. ‘A bell can mean the same thing if they hear it. Neither one tells them what Farah wants to say.’ Dian nods. Farah calls it a small beginning to a conversation, which Tari says is better than him knocking anything else off its hook."
        "Tari distinguished a cue from the conversation that follows."
        :after #("compare-cues")
        :pattern "ask ?thing what a cue means")
    )
    :rooms [road.id kiosk.id crate.id]
    :cast {tari.id road.id farah.id road.id dian.id road.id}
    :props {tag.id shelf
            shelf crate.id
            hook road.id
            tray road.id
            bell hook
            cloth None
            line None
            chalk dian.id}
    :local {
      shelf (Entity "feature" "high shelf" #("shelf")
              "The keeper's high shelf at the Doorstep Crate.")
      hook (Entity "feature" "little hook" #("hook")
             "A little hook set outside for Farah's bell.")
      tray (Entity "feature" "street tray" #("tray")
             "A shallow tray with room for small things beside the hook.")
      bell (Entity "feature" "little bell" #("bell")
             "Farah's little bell has a piece inside that can strike its side.")
      cloth (Entity "feature" "folded cloth" #("cloth")
              "A soft fold of cloth, small enough to fit inside the bell.")
      line (Entity "feature" "chalk line" #("line")
             "A short line on the paving marks a place to stand.")
      chalk (Entity "feature" "piece of chalk" #("chalk")
              "A small piece of chalk from Dian's pocket.")}
    :details {
      road.id "The paved street bends past the milk kiosk. There is room beside the curb to stand and look back."
      kiosk.id "The milk kiosk has a wide window and green trim."
      crate.id "The Doorstep Crate is inside the milk kiosk. Its keeper's shelf is high."
      tag.id "The wooden stock tag is a plain blue oval with no shine and a round edge."}
    :aliases {tari.id #("tari") farah.id #("farah") dian.id #("dian")
              tag.id #("tag" "blue tag")}
    :fixtures [tag.id shelf hook tray bell cloth line chalk]
    :open-holders {hook "on" tray "on" bell "in"}
    :answers {"where is the tag" tag-place
              "where is the bell" bell-place
              "where is the cloth" cloth-place
              "what cue did they choose" cue-state
              "what happened to the sound" sound-state
              "what did tari do" tari-state
              "where is the viewing line" line-state}
    :village v))

(setv common
  #("hear the silence with farah"
    "where is the bell"
    "test the bell with tari"
    "where is the bell"
    "where is the cloth"
    "find the trouble with dian"
    "where is the cloth"
    "compare the cues with dian"))

(setv walkthroughs
  {"sight-end"
    (+ common
      #("what cue did they choose"
        "choose the sight cue with tari"
        "what cue did they choose"
        "where is the tag"
        "fetch the blue tag with tari"
        "where is the tag"
        "set the tag with tari"
        "where is the tag"
        "view the blue cue with dian"
        "finish the sight cue with farah"))
   "sound-end"
    (+ common
      #("what cue did they choose"
        "choose the sound cue with farah"
        "what cue did they choose"
        "where is the cloth"
        "lift the cloth with farah"
        "where is the cloth"
        "where is the bell"
        "hang the bell with tari"
        "where is the bell"
        "ring the clear bell with dian"
        "finish the sound cue with farah"))})

(setv optional-walkthroughs
  {"sight-end"
    (+ common
      #("ask farah about the little bell"
        "ask tari about the blue tag"
        "ask dian about the view"
        "ask farah about the wrapping"
        "ask tari what a cue means"
        "where is the viewing line"
        "mark the viewing place with dian"
        "where is the viewing line"
        "try the viewing place with tari"
        "what cue did they choose"
        "choose the sight cue with tari"
        "what cue did they choose"
        "where is the tag"
        "fetch the blue tag with tari"
        "where is the tag"
        "set the tag with tari"
        "where is the tag"
        "view the blue cue with dian"
        "finish the sight cue with farah"))
   "sound-end"
    (+ common
      #("ask farah about the little bell"
        "ask tari about the blue tag"
        "ask dian about the view"
        "ask farah about the wrapping"
        "ask tari what a cue means"
        "where is the viewing line"
        "mark the viewing place with dian"
        "where is the viewing line"
        "try the viewing place with tari"
        "what cue did they choose"
        "choose the sound cue with farah"
        "what cue did they choose"
        "where is the cloth"
        "lift the cloth with farah"
        "where is the cloth"
        "where is the bell"
        "hang the bell with tari"
        "where is the bell"
        "ring the clear bell with dian"
        "finish the sound cue with farah"))})
