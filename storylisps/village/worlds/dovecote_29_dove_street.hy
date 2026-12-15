"An interrupted chalk game outside Tari's home."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "dovecote-29-dove-street")
      street (v.fact "dove-street")
      tari (v.fact "tari-okoro")
      tim (v.fact "tim-dean")
      billy (v.fact "billy-dean")
      board "chalk-turn-board"
      marker "chalk-turn-red-marker"
      counter "chalk-turn-blue-counter"
      crate "chalk-turn-crate"
      patch "chalk-turn-patch"
      mat "chalk-turn-mat")

(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get tim.fields "pronouns") "he")))
(assert (in billy.id (tim.targets "parent")))
(assert (in billy.id (tari.targets "neighbor")))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("dovecote-29-dove-street" "dove-street"
                     "tari-okoro" "tim-dean" "billy-dean"))

(defn marker-place [w]
  (at-item w marker))

(defn board-place [w]
  (at-item w board))

(defn turn-state [w]
  (cond
    (or (in "finish-board" w.story) (in "finish-mat" w.story))
      "Tari finished the move that was interrupted."
    (in "compare-counters" w.story)
      "Tari's turn was interrupted. Tim had finished his move before she began hers."
    (in "trace-line" w.story)
      "The unfinished chalk line suggests that Tari had begun a move. Tim has not yet compared it with his own move."
    True
      "Tari and Tim have not yet worked out whose turn was interrupted."))

(defn mistake-state [w]
  (if (in "steady-board" w.story)
    "Tari tapped the board, and the red marker slid off it. The tap did not show whose turn it was."
    "Tari has not tapped the board. The red marker is at its edge."))

(defn plan-state [w]
  (cond
    (in "finish-board" w.story)
      "Tim chose to bring the marker back. Tari has finished her move on the board."
    (in "finish-mat" w.story)
      "Tim chose to bring the board near the marker. Tari has finished her move beside the board."
    (in "choose-marker" w.story)
      "Tim chose to bring the marker back to the board."
    (in "choose-board" w.story)
      "Tim chose to bring the board near the marker."
    (in "invite-plan" w.story)
      "Tim has two ways to resume in mind, but has not chosen one."
    True
      "Tim has not yet been asked how to resume."))

(defn reach-state [w]
  (cond
    (in "shift-board" w.story)
      "The crate is still between the board's old place and the patch. The board has been moved to the mat."
    (in "lift-marker" w.story)
      "The crate is still beside the board. The marker came back by the clear edge."
    (in "test-reach" w.story)
      "From the board's old place, the crate blocks a direct reach to the patch. There is a clear way around it."
    True
      "The low crate stands between the board and the patch."))

(setv story-type
  (connected-story
    "Tari's Line and Tim's Crate"
    street.id
    "A low crate tips against a chalk board outside 29 Dove Street. A red marker wobbles at the board's edge. Tari catches her breath; Tim reaches for the other side. They were playing on the paved street when a sound interrupted them, but they disagree about whose turn it was. The crate now stands between the board and a clear patch beside the curb."
    "Help Tari and Tim work out the interrupted turn, then let Tim decide how they will resume."
    {"marker-end" #("marker-on-board"
                    "The red marker stays on the chalk board. The crate is still beside its old place.")
     "mat-end" #("board-by-marker"
                 "The board and red marker stay together on the mat by the curb.")}
    #(
      (Beat "steady-board" "steady-board" tari.id
        "You hold the near edge while Tari catches the board. ‘I think it was my turn,’ she says softly, and taps the edge to show where she was playing. The tap sends the red marker sliding onto the clear patch beyond the crate. Tim's face tightens. ‘It might have been mine. I can't reach that from here.’ The blue counter stays on the board."
        "Tari's tap sent the red marker to the patch."
        :reveal #(#(marker patch))
        :pattern "steady the board with ?thing")

      (Beat "hear-interruption" "hear-interruption" tim.id
        "Tim rubs a chalk mark on his thumb. ‘There was a clock sound from the house,’ he says. ‘Tari turned her head, and I started to say something. I thought I was asking for my turn.’ He pauses. ‘No, wait. I remember saying your turn. I don't remember whether Tari had moved yet.’ He looks at the board, not the patch."
        "Tim remembered saying your turn, but not the whole move."
        :after #("steady-board")
        :pattern "listen for the interruption with ?thing")

      (Beat "trace-line" "trace-line" tari.id
        "Tari leans over the board without touching it. ‘Here's my chalk line. It stops before the end space.’ A little red dust marks the beginning of the line, where her marker stood. She had been drawing the route for a move, not marking a finished one. ‘I was too sure a moment ago,’ she says. ‘This tells us I started, anyway.’"
        "Tari found the unfinished line for her red marker."
        :after #("steady-board")
        :pattern "trace the chalk line with ?thing")

      (Beat "compare-counters" "compare-counters" tim.id
        "Tim points at the blue counter at the far end of its line. ‘That's where I finished. Then I said your turn.’ He follows Tari's short red line with a finger held above the chalk. ‘You started this, and the clock made you stop.’ Tari nods. The two lines and Tim's words fit: her move was interrupted, not his."
        "Tim's finished move and Tari's line identified her interrupted turn."
        :after #("hear-interruption" "trace-line")
        :pattern "compare the counters with ?thing")

      (Beat "test-reach" "test-reach" tari.id
        "Tari tries the reach from beside the board, then draws her hand back. The crate is too wide to reach over without pushing it against the board again. You walk a little way along the paved edge and see open space around the crate's end. ‘That way would work,’ Tari says. ‘Or we could bring the board closer instead.’ Nothing moves during the test."
        "The crate blocked a direct reach, but not the way around it."
        :after #("steady-board")
        :pattern "test the reach with ?thing")

      (Beat "invite-plan" "invite-plan" tim.id
        "You ask Tim how he would like the game to resume. He studies the crate and the patch. ‘I can still see the line from here,’ he says. ‘We could go around and bring the marker back. Or we could spread the mat by it and bring the board over.’ Tari offers him the choice. He considers both without touching either piece."
        "Tim considered two ways to resume Tari's interrupted move."
        :after #("compare-counters" "test-reach")
        :pattern "invite a plan from ?thing")

      (Beat "choose-marker" "choose-marker" tim.id
        "‘Let's bring the marker back,’ Tim says when you suggest the clear edge. ‘I like the board where it is. I can see both lines from this side.’ Tari agrees to wait while you go around the crate. Tim points out the open way, keeping his hands at his sides. The red marker remains on the patch; the choice alone has not brought it back."
        "Tim chose to return the marker to the board."
        :after #("invite-plan")
        :group "resume-choice"
        :pattern "suggest the marker route to ?thing")

      (Beat "follow-edge" "follow-edge" tim.id
        "You follow Tim's pointing hand around the open end of the crate. From this side the patch is close, and the marker is no longer hidden by the crate's rim. Tim stays beside the board so he can keep the chalk lines in view. ‘There it is,’ he says. ‘The red side is up.’ You have not picked it up yet."
        "You found a clear approach to the red marker."
        :after #("choose-marker")
        :pattern "follow the clear edge with ?thing")

      (Beat "lift-marker" "lift-marker" marker
        "You lift the red marker from the patch and carry it around the crate. Tari points to the beginning of her unfinished line, and you set the marker there on the chalk board. A little grit comes off on your palm. Tim looks from the marker to the end space. ‘Now you can finish what you started,’ he tells Tari."
        "You returned the red marker to the board."
        :after #("follow-edge")
        :reveal #(#(marker board))
        :pattern "lift ?thing to the board")

      (Beat "finish-board" "finish-board" tari.id
        "Tari moves the red marker along her chalk line and into the end space on the board. She gives a small laugh. ‘That's the move I was trying to make before the clock spoke.’ Tim checks the blue counter at the far end of its own line. Neither piece has to cross the other; there is still room for both on the board."
        "Tari finished her interrupted move on the board."
        :after #("lift-marker")
        :pattern "finish the chalk move with ?thing")

      (Beat "marker-end" "marker-end" tim.id
        "Tim bends to see the two counters from Tari's side. ‘My turn next,’ he says, and holds his hand above the blue one without moving it. Tari smiles at the red marker in its end space. The board has stayed where they began, and the patch beyond the crate is clear. You leave them to their happy argument about which line to draw next."
        "Tim is ready for the next turn with the marker on the board."
        :after #("finish-board")
        :pattern "leave the next turn with ?thing")

      (Beat "choose-board" "choose-board" tim.id
        "‘Bring the board to the marker,’ Tim decides when you suggest the mat. ‘We can use the mat for an end space, and I won't have to reach past the crate.’ Tari likes the idea of a larger finish. Tim points to the patch, then to the folded mat. The board and marker have not moved; he has only chosen what to do."
        "Tim chose to bring the board near the marker."
        :after #("invite-plan")
        :group "resume-choice"
        :pattern "suggest the board route to ?thing")

      (Beat "spread-mat" "spread-mat" mat
        "You take the folded cloth mat around the crate and spread it on the clear patch beside the red marker. One corner tries to fold back; you smooth it with your palm. There is enough room for the board and a space beside it. Tim watches from the other side. ‘That's a much bigger end space than the one I drew,’ he says."
        "You spread the mat beside the marker."
        :after #("choose-board")
        :reveal #(#(mat patch))
        :pattern "spread ?thing by the marker")

      (Beat "shift-board" "shift-board" board
        "You lift the chalk board from its clear side and carry it around the crate, keeping it level so the blue counter stays in place. Tari walks beside you, watching the unfinished line. You set the board on the mat, near the red marker but not on top of it. Tim comes around the crate. ‘Now we can both see,’ he says."
        "You moved the board and its blue counter onto the mat."
        :after #("spread-mat")
        :reveal #(#(board mat))
        :pattern "shift ?thing onto the mat")

      (Beat "finish-mat" "finish-mat" tari.id
        "Tari picks up the red marker from beside the mat. She follows the end of her chalk line with it, then sets it on the mat beside the board. ‘Here's my new end space,’ she says. Tim agrees that the edge of the mat can count for this move. The blue counter remains on the board, and Tari's marker is visible beside it."
        "Tari finished her interrupted move on the mat."
        :after #("shift-board")
        :reveal #(#(marker mat))
        :pattern "finish beside the board with ?thing")

      (Beat "mat-end" "mat-end" tim.id
        "Tim crouches by the mat and measures the new end space with his spread fingers. ‘I want a bigger line next time,’ he says. Tari points out that he will need more chalk, and he grins. The board rests on the mat with his blue counter on it. Her red marker rests beside the board, away from the crate that first blocked their reach."
        "Tim is ready for the next turn with the board by the marker."
        :after #("finish-mat")
        :pattern "leave the wider game with ?thing")

      (Beat "remember-sound" "remember-sound" tari.id
        "‘The clock at home made me turn,’ Tari says. ‘I heard Tim speak too, but I didn't catch all the words.’ She taps her own sleeve rather than the board this time. ‘I was thinking about the shape I wanted to draw. That's why I thought it must be my turn, but thinking about it isn't the same as remembering where we stopped.’"
        "Tari separated what she heard from what she guessed."
        :after #("steady-board")
        :pattern "ask ?thing about the clock")

      (Beat "notice-crate" "notice-crate" crate
        "The low crate has a wide rim and a hollow middle. It tipped against the board but did not cover the chalk lines. From the board's old place, the rim hides part of the patch; around its end, the paving is clear. Tim says he set the empty crate there before the game and did not notice how close its edge was."
        "The crate's wide rim made the direct approach awkward."
        :after #("steady-board")
        :pattern "study the rim of ?thing")

      (Beat "ask-blue" "ask-blue" tim.id
        "‘Blue is mine,’ Tim says. ‘I had already brought it to the far end when Tari started her line. I remember because I nearly rubbed the chalk with my sleeve.’ He holds up the sleeve, with a pale streak near the cuff. ‘That streak was there before the clock sound. I can't use it to say where the red marker is now.’"
        "Tim explained what his counter and chalk streak showed earlier."
        :after #("compare-counters")
        :pattern "ask ?thing about the blue counter")

      (Beat "ask-line" "ask-line" tari.id
        "Tari shows you the small break in the red chalk line. ‘I meant to draw right to the end,’ she says. ‘I stopped here when I heard the clock.’ The line is still on the board, though the marker need not be beside it now. She smiles. ‘I like making the lines as much as playing the pieces. Tim likes getting to the end.’"
        "Tari explained the break in her chalk line."
        :after #("trace-line")
        :pattern "ask ?thing about the red line")

      (Beat "ask-next" "ask-next" tim.id
        "Tim holds his hands apart to show how wide he would like the next line. ‘I want to make one with a bend,’ he says. ‘Tari can make the other one straight if she likes.’ He looks pleased at the thought, but doesn't move either counter. ‘First she gets to finish the turn we worked out. Then I'll draw mine.’"
        "Tim described the line he wants to draw next."
        :after #("compare-counters")
        :pattern "ask ?thing about the next line")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tari.id street.id tim.id street.id}
    :props {board street.id marker board counter board crate street.id
            patch street.id mat street.id}
    :local {board (Entity "feature" "the chalk board" #("board")
                    "A small board with two chalk lines and room for counters.")
            marker (Entity "feature" "the red marker" #("red marker" "marker")
                     "A small red marker for Tari's line.")
            counter (Entity "feature" "the blue counter" #("blue counter" "counter")
                      "A blue counter for Tim's line.")
            crate (Entity "feature" "the low crate" #("crate")
                    "An empty crate with a wide rim.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the curb.")
            mat (Entity "feature" "the cloth mat" #("mat")
                  "A cloth mat with room for the board and an end space.")}
    :fixtures [board marker counter crate patch mat]
    :open-holders {board "on" patch "on" mat "on"}
    :aliases {tari.id #("tari") tim.id #("tim")}
    :answers {"where is the red marker" marker-place
              "where is the chalk board" board-place
              "whose turn was interrupted" turn-state
              "what did tari do" mistake-state
              "what did tim choose" plan-state
              "what blocks the reach" reach-state}
    :village v))

(setv common
  #("steady the board with tari"
    "where is the red marker"
    "listen for the interruption with tim"
    "where is the red marker"
    "trace the chalk line with tari"
    "where is the red marker"
    "compare the counters with tim"
    "where is the red marker"
    "test the reach with tari"
    "where is the red marker"
    "invite a plan from tim"
    "where is the red marker"))

(setv walkthroughs
  {"marker-end"
   (+ common
      #("suggest the marker route to tim"
        "where is the red marker"
        "follow the clear edge with tim"
        "where is the red marker"
        "lift the red marker to the board"
        "where is the red marker"
        "finish the chalk move with tari"
        "where is the red marker"
        "leave the next turn with tim"))
   "mat-end"
   (+ common
      #("suggest the board route to tim"
        "where is the red marker"
        "spread the cloth mat by the marker"
        "where is the red marker"
        "shift the chalk board onto the mat"
        "where is the red marker"
        "finish beside the board with tari"
        "where is the red marker"
        "leave the wider game with tim"))})

(setv optional-walkthroughs
  {"marker-end"
   (+ common
      #("ask tari about the clock"
        "study the rim of the low crate"
        "ask tim about the blue counter"
        "ask tari about the red line"
        "ask tim about the next line"
        "suggest the marker route to tim"
        "follow the clear edge with tim"
        "lift the red marker to the board"
        "finish the chalk move with tari"
        "leave the next turn with tim"))
   "mat-end"
   (+ common
      #("ask tari about the clock"
        "study the rim of the low crate"
        "ask tim about the blue counter"
        "ask tari about the red line"
        "ask tim about the next line"
        "suggest the board route to tim"
        "spread the cloth mat by the marker"
        "shift the chalk board onto the mat"
        "finish beside the board with tari"
        "leave the wider game with tim"))})
