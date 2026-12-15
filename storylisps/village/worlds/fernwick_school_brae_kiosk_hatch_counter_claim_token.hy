"An attempt to make a claim token give a signal."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      token (v.fact "school-brae-kiosk-hatch-counter-claim-token")
      kiosk (v.fact "school-brae-kiosk")
      counter (v.fact "school-brae-kiosk-hatch-counter")
      road (v.fact "cress-lane")
      ava (v.fact "ava-watt")
      joan (v.fact "joan-fox"))

(assert (= (token.one "owner") kiosk.id))
(assert (= (token.one "kept-at") counter.id))
(assert (and (= (token.attribute "base") "wood")
             (= (token.attribute "sound") "none")))
(assert (and (token.allowed? "shift" ava.id)
             (= (get ava.fields "pronouns") "she")
             (= (get joan.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (in joan.id (ava.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("school-brae-kiosk-hatch-counter-claim-token"
                     "school-brae-kiosk" "school-brae-kiosk-hatch-counter"
                     "cress-lane" "ava-watt" "joan-fox")
      shelf "cue-keeper-shelf"
      tray "cue-cloth-tray"
      stand "cue-display-stand"
      hook "cue-bell-hook"
      board "cue-sound-board"
      bell "cue-small-bell")

(defn token-place [w] (at-item w token.id))
(defn bell-place [w] (at-item w bell))
(defn chosen-cue [w]
  (cond
    (in "choose-sight" w.story)
      "Joan chose a sight cue: the green token on the stand. The choice itself did not move it."
    (in "choose-sound" w.story)
      "Joan chose a sound cue: two rings from the bell. The choice itself did not move the bell."
    (in "compare" w.story)
      "Joan has heard both ideas but has not chosen one."
    True "Joan has not yet compared the two cues."))

(defn cloth-result [w]
  (if (in "cloth-test" w.story)
    "Ava expected a click when she tapped the token on the cloth. Joan heard no click; the cloth stayed quiet."
    "Ava has not yet tried tapping the token on the cloth."))

(defn bell-result [w]
  (cond
    (in "sound-test" w.story)
      "At the later test Joan heard two rings. On the first test she heard steps and missed the bell."
    (in "bell-test" w.story)
      "On the first test Joan heard steps and missed the bell."
    True "The visitor has not yet tried the bell for Joan."))

(defn sight-result [w]
  (cond
    (in "sight-test" w.story)
      "Joan saw the green token when the visitor pointed to it on the stand."
    (in "shift-token" w.story)
      "Ava has placed the token on the stand, but Joan has not yet tested the cue."
    (in "choose-sight" w.story)
      "Joan chose the sight cue. The token has not yet been placed on the stand."
    True "Joan has not tested the sight cue."))

(setv story-type
  (connected-story
    "The Bell on the Board" road.id
    "A bell gives a small ring outside the kiosk. Joan turns toward a run of steps instead. ‘Was that you, Ava?’ she asks. Ava has already lowered her hand. On the paving between them sit a cloth tray, a little stand and a bell hook. Joan wants a cue she can notice when her claim is ready."
    "Help Joan and Ava try a cue, choose sight or sound, and test the choice."
    {"sight-end" #("sight-cue" "The green token stays on the stand, where Joan can see the cue.")
     "sound-end" #("sound-cue" "The bell stays on the board, ready for the two-ring cue.")}
    #(
      (Beat "ask-joan" "hear-joan" joan.id
        "Joan cups a hand by her ear, then lets it fall. ‘I know that little ring. I heard it yesterday, but just now all I heard was someone coming up the lane.’ She wants to know when to come to the hatch, not to stand watching Ava every moment. ‘Could we try something I can notice?’"
        "Joan missed the familiar ring and wants a cue."
        :pattern "ask ?thing about the sound")
      (Beat "ask-ava" "hear-ava" ava.id
        "Ava speaks softly. ‘I use the claim token to show that a claim is ready. I was trying the bell as well.’ She points through the kiosk window toward the Hatch Counter. The small wooden token is kept on its high shelf. ‘I can shift it. Let's see what Joan actually notices before we settle on anything.’"
        "Ava offered to shift the kiosk token for a test."
        :after #("ask-joan") :pattern "ask ?thing about the token")
      (Beat "bring-token" "bring-token" ava.id
        "Ava goes inside to the Hatch Counter and brings the green token out from the high keeper shelf. She lays it flat on the cloth tray beside you. Its plain matte face catches very little light. Joan leans closer. ‘That green is easy to pick out here,’ she says, ‘though I wasn't looking here a moment ago.’"
        "Ava moved the token from the shelf to the tray."
        :after #("ask-ava") :reveal #(#(token.id tray))
        :pattern "ask ?thing to bring the token")
      (Beat "cloth-test" "tap-cloth" ava.id
        "‘Perhaps a little click will do,’ Ava says. She taps the token against the cloth in the tray. Her hand stops; there is no click for Joan to hear. Ava had expected the tray to give a sound, but the cloth is soft. Joan smiles. ‘I saw your hand move. I didn't hear the token.’"
        "Ava's expected click did not sound through the cloth."
        :after #("bring-token") :pattern "ask ?thing to try the cloth")
      (Beat "bell-test" "ring-first" bell
        "You ring the little bell on its hook while Joan looks toward the lane. Boots pass on the paving just then, and she turns to the steps. ‘I missed it again,’ she says. Ava frowns at the bell, then at the lane. The sound may be useful, but this first try has not told Joan when to come."
        "Joan missed the bell during the passing steps."
        :after #("cloth-test") :pattern "ring ?thing for joan")
      (Beat "compare" "compare-cues" joan.id
        "Joan studies the tray and the bell. ‘I could look for the green token on that stand,’ she says. ‘Or we could set the bell on the board and agree on two rings, so I know what to listen for.’ Ava likes the stand; Joan isn't sure yet. You can help her choose either trial."
        "Joan compared a sight cue and a two-ring cue."
        :after #("bell-test") :pattern "compare the cues with ?thing")

      (Beat "choose-sight" "choose-sight" joan.id
        "‘Let's try the green first,’ Joan says. She points to the little stand, then glances at Ava. ‘I can look over without standing at the hatch.’ Ava says she can place the token there for the test. The token is still on the cloth tray; choosing the sight cue has not shifted it."
        "Joan chose the sight trial."
        :after #("compare") :group "cue-choice"
        :pattern "choose the sight cue with ?thing")
      (Beat "shift-token" "raise-token" ava.id
        "At your request, Ava lifts the token from the tray and sets it on the stand. The green face is plain against the pale wood. She steps aside rather than holding it in front of Joan. ‘There,’ she says. ‘Try looking from where you were waiting. Don't tell me it works until you've seen it yourself.’"
        "Ava moved the token onto the stand."
        :after #("choose-sight") :reveal #(#(token.id stand))
        :pattern "show the token on the stand with ?thing")
      (Beat "sight-test" "signal-sight" token.id
        "You point to the token without lifting it. Joan turns from the lane and looks at the stand. ‘Green, there,’ she says at once, and points back. A person passes behind her; she looks away, then finds the token again. Ava's smile is quick. The token remains on the stand throughout the test."
        "Joan saw the token on the stand."
        :after #("shift-token") :pattern "signal joan with ?thing")
      (Beat "sight-end" "finish-sight" joan.id
        "Joan takes a step toward the hatch, then stops and looks back at the stand. ‘I like being able to check for myself,’ she says. Ava leaves the token in place for this claim. The cloth tray is empty, and the bell still hangs on its hook. Joan has a visible cue without needing another ring."
        "Joan accepted the visible cue for this claim."
        :after #("sight-test") :pattern "finish the sight trial with ?thing")

      (Beat "choose-sound" "choose-sound" joan.id
        "Joan shakes her head at the stand. ‘I don't want to keep turning around to look. Let's try two rings instead.’ Ava nods and points to the board beside the tray. They agree that Joan will listen after the steps pass. The bell is still on its hook; nobody has moved it yet."
        "Joan chose the two-ring trial."
        :after #("compare") :group "cue-choice"
        :pattern "choose the sound cue with ?thing")
      (Beat "shift-bell" "place-bell" bell
        "You lift the bell from its hook and set it on the little board, close enough for Ava to reach. It gives a faint clink as it settles. Joan notices your movement but says she wants to test the agreed rings, not that clink. The token stays flat on the cloth tray."
        "The visitor moved the bell from the hook to the board."
        :after #("choose-sound") :reveal #(#(bell board))
        :pattern "set ?thing on the board")
      (Beat "sound-test" "ring-twice" bell
        "When the steps have passed, you ring the bell twice on the board, leaving a little space between the rings. Joan raises two fingers. ‘That time I heard both,’ she says. Ava repeats the movement with her empty hand, keeping the same pause. The bell rests on the board; the green token remains on the tray."
        "Joan heard the two-ring test."
        :after #("shift-bell") :pattern "ring ?thing twice")
      (Beat "sound-end" "finish-sound" joan.id
        "Joan lowers her hand and takes a step toward the hatch. ‘Two rings, and a pause between them. That's the one I want today.’ Ava leaves the bell on the board where she can reach it. The token stays on the cloth tray, and the hook is empty. Joan smiles at the quiet lane."
        "Joan accepted the two-ring cue for this claim."
        :after #("sound-test") :pattern "finish the sound trial with ?thing")

      (Beat "shelf-detail" "discuss-shelf" ava.id
        "Ava points through the window. ‘At the start the token was on the high shelf at the Hatch Counter. It belongs to the kiosk, not to me, but I can shift it.’ She holds her hand up to show the height, then lowers it. ‘It's light. The green face is plain on both sides.’"
        "Ava described the token and its starting shelf."
        :after #("ask-ava") :pattern "ask ?thing about the shelf")
      (Beat "first-detail" "recall-first" joan.id
        "Joan turns toward the lane. ‘On that first try I heard the boots, not your bell. I thought the steps might have been Ava coming out.’ She gives a little laugh. ‘I didn't know I'd missed anything until you told me you'd rung it. That's why I wanted to try a cue rather than guess.’"
        "Joan recalled missing the visitor's first bell test."
        :after #("bell-test") :pattern "ask ?thing about the first try")
      (Beat "tray-detail" "study-tray" ava.id
        "Ava touches the edge of the tray. The cloth has been folded to fit inside, with a soft corner at each end. ‘I thought the wood would make a click against it,’ she says. ‘I was listening for the wrong thing.’ She taps the cloth with a finger; it makes no sharp sound."
        "Ava explained her mistake about the cloth."
        :after #("cloth-test") :pattern "study the tray with ?thing")
      (Beat "wait-detail" "discuss-waiting" joan.id
        "‘I don't mind waiting,’ Joan says. ‘I mind wondering whether I've missed my turn.’ She looks from the lane toward the hatch. A breeze lifts the edge of her sleeve. ‘A cue only helps me if I know what I'm looking or listening for. I'd rather try it once than have us both guess.’"
        "Joan explained what she wants from the cue."
        :after #("compare") :pattern "ask ?thing about waiting")
     )
    :rooms [road.id kiosk.id counter.id]
    :cast {ava.id road.id joan.id road.id}
    :props {token.id shelf
            shelf counter.id
            tray road.id
            stand road.id
            hook road.id
            board road.id
            bell hook}
    :local {shelf (Entity "feature" "the keeper shelf" #("shelf")
                    "The high shelf at the Hatch Counter is for the keeper.")
            tray (Entity "feature" "the cloth tray" #("tray")
                   "A small tray lined with folded cloth.")
            stand (Entity "feature" "the display stand" #("stand")
                    "A pale wooden stand beside the tray.")
            hook (Entity "feature" "the bell hook" #("hook")
                   "A small hook beside the tray.")
            board (Entity "feature" "the sound board" #("board")
                    "A little board beside the tray.")
            bell (Entity "feature" "the small bell" #("bell")
                   "A small brass bell with a handle.")}
    :fixtures [token.id shelf tray stand hook board bell]
    :open-holders {tray "on" stand "on" hook "on" board "on"}
    :aliases {ava.id #("ava") joan.id #("joan")
              token.id #("token" "claim token")}
    :answers {"where is the token" token-place
              "where is the bell" bell-place
              "which cue did joan choose" chosen-cue
              "what happened on the cloth" cloth-result
              "what did joan hear" bell-result
              "did joan see the token" sight-result}
    :village v))

(setv common #("ask joan about the sound"
               "ask ava about the token"
               "ask ava to bring the token"
               "ask ava to try the cloth"
               "ring bell for joan"
               "compare the cues with joan")
      sight-path #("choose the sight cue with joan"
                   "show the token on the stand with ava"
                   "signal joan with token"
                   "finish the sight trial with joan")
      sound-path #("choose the sound cue with joan"
                   "set bell on the board"
                   "ring bell twice"
                   "finish the sound trial with joan"))

(setv walkthroughs
  {"sight-end" (+ common sight-path)
   "sound-end" (+ common sound-path)})

(setv optional-walkthroughs
  {"sight-end" (+ common
                  #("ask ava about the shelf"
                    "ask joan about the first try"
                    "study the tray with ava"
                    "ask joan about waiting")
                  sight-path)})
