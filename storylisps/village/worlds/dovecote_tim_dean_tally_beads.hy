"Tim and the Hidden Eighth Bead."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      beads (v.fact "tim-dean-tally-beads")
      tim (v.fact "tim-dean")
      billy (v.fact "billy-dean")
      anna (v.fact "anna-yu")
      home (v.fact "dovecote-27-stone-arch")
      street (v.fact "stone-arch")
      board "eighth-board"
      screen "eighth-screen"
      card "eighth-view-card"
      near "eighth-near-place"
      side "eighth-side-place"
      back "eighth-back-stand"
      open-stand "eighth-open-stand"
      low-stand "eighth-low-stand")

(assert (and (= (get tim.fields "pronouns") "he")
             (= (get billy.fields "pronouns") "he")
             (= (get anna.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (beads.one "owner") tim.id)
             (beads.allowed? "shift" tim.id)))
(assert (and (= (get beads.fields "count") 8)
             (= (beads.attribute "base") "wood")))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("tim-dean-tally-beads" "tim-dean" "billy-dean"
                     "anna-yu" "dovecote-27-stone-arch" "stone-arch"))

(defn bead-place [w]
  (at-item w beads.id))

(defn screen-place [w]
  (at-item w screen))

(defn card-place [w]
  (at-item w card))

(defn billy-count [w]
  (cond
    (in "side-count" w.story)
      "Billy first said seven. From the side, Tim counted eight; Billy saw the eighth bead too."
    (in "guess" w.story)
      "Billy said seven when two beads were close together in Tim's hand. That count has not been checked from the side yet."
    True
      "Billy has not given his count yet."))

(defn view-state [w]
  (cond
    (not (in "set-beads" w.story))
      "Tim has the beads. The board is empty, so there is no board view to count yet."
    (in "lower-screen" w.story)
      "The low screen covers one bead from the near place. The side view is open, and the screen shades more of the board."
    (in "swing-screen" w.story)
      "The screen is out at the open stand. Both places have a clear line to the beads, but more of the board is exposed."
    (in "slide-card" w.story)
      "At the side place the screen no longer hides the end of the row. From the near place it still hides one bead."
    True
      "From the near place the screen hides the end of the row. The side place has not been checked yet."))

(defn plan-state [w]
  (cond
    (in "lower-screen" w.story)
      "The screen is low over the board. It gives the beads more shade, though the near count is harder."
    (in "swing-screen" w.story)
      "The screen is out to one side. The near count is clear, though the board has less shade."
    (in "choose-shade" w.story)
      "Tim chose the low screen, but it has not been moved yet."
    (in "choose-open" w.story)
      "Tim chose the open view, but the screen has not been moved yet."
    (in "compare-plans" w.story)
      "Tim is thinking about a clear near view and a more shaded board."
    True
      "Tim has not chosen a screen position."))

(setv story-type
  (connected-story
    "Tim and the Hidden Eighth Bead"
    street.id
    "On Stone Arch, Billy stops in the middle of a count. Tim has brought his tally beads outside, and Billy is peering at them in Tim's hand. ‘That can't be right,’ Billy says. A small board and a cloth screen wait beside them. Anna comes over at the sound; she wants to see what has gone wrong."
    "Help Tim check the count from another place, then choose where the screen should stand."
    {"open-end" #("clear-near-view"
                   "The beads remain on the board with the screen at the open stand.")
     "shade-end" #("shaded-board"
                    "The beads remain on the board with the screen at the low stand.")}
    #(
      (Beat "guess" "try-count" billy.id
        "Billy bends toward Tim's hand. ‘Seven,’ he says, then looks up. Tim's quick smile goes away. ‘I thought there were eight.’ Billy tries once more without changing his place and gets seven again. Two pale beads are close together against Tim's palm. Anna says, ‘Let him set them down. Your eyes may not be seeing the whole row.’"
        "Billy's first count failed to find all eight beads."
        :pattern "try a count with ?thing")

      (Beat "set-beads" "set-beads" tim.id
        "Tim carries the beads to the small board and lays the string across it himself. The wood makes a light sound against the board. He leaves a little space between the beads where he can. ‘There,’ he says. ‘Please don't move them for me. I want to see where the count goes wrong.’ Billy stands at the near end, ready to try."
        "Tim placed his own beads on the board."
        :after #("guess")
        :reveal #(#(beads.id board))
        :pattern "set the beads with ?thing")

      (Beat "near-count" "check-near" billy.id
        "Billy follows the row with a finger held above the board. ‘One, two, three ... seven. Still seven!’ At the far end, the edge of the cloth screen crosses his line of sight. Tim can see that Billy is not touching the beads, but cannot tell from this end what is behind the cloth. Anna points toward the open side of the board."
        "Billy's near view stopped at seven."
        :after #("set-beads")
        :pattern "check the near count with ?thing")

      (Beat "slide-card" "slide-view-card" card
        "You slide the little viewing card from the near place to the side place and walk around the board with it. The cloth edge seems to move across the row as your eye moves, although the screen stays on its stand. From here there is a pale shape beyond the end Billy counted. Tim comes beside you, careful not to touch the string."
        "The visitor changed the viewing place; the card now marks the side."
        :after #("near-count")
        :reveal #(#(card side))
        :pattern "slide ?thing to the side")

      (Beat "side-count" "count-side" tim.id
        "Tim points above each bead in turn. ‘One, two, three, four, five, six, seven, eight.’ The last bead was behind the cloth edge from Billy's place. Billy comes around and sees it too. ‘I was so sure of seven,’ he says quietly. Tim grins. ‘You were sure of what you could see. I wanted to know about the one you couldn't.’"
        "Tim and Billy found all eight from the side."
        :after #("slide-card")
        :pattern "count from the side with ?thing")

      (Beat "compare-plans" "compare-screen" anna.id
        "Anna holds a hand above the board without touching it. ‘We could swing the screen out, so Billy can count from the near end. Or lower it over the board for more shade.’ Billy likes the clear count. Tim looks at the pale wood and then at the sky. ‘I like the shade too. Can I choose before anyone moves it?’"
        "Anna offered two screen positions; Tim will choose."
        :after #("side-count")
        :pattern "compare the screen plans with ?thing")

      (Beat "choose-open" "choose-open" tim.id
        "Tim looks from the near place to the side place. ‘Let's have the open view,’ he says. ‘Billy can count from his first spot, and I can see the whole row from here.’ Anna nods toward the open stand. The screen has not moved; its cloth edge still cuts across the near view. Tim asks you to swing it out."
        "Tim chose the open view without moving the screen."
        :after #("compare-plans") :group "screen-choice"
        :pattern "choose the open view with ?thing")

      (Beat "swing-screen" "swing-screen" screen
        "You lift the light screen from the back stand and set it on the open stand at the side of the board. Its cloth gives a soft swish. The end bead is no longer behind it from Billy's place. More of the board is open to the sky now. Tim keeps his hands beside the board; the beads stay where he placed them."
        "The visitor moved the screen to the open stand."
        :after #("choose-open")
        :reveal #(#(screen open-stand))
        :pattern "swing ?thing outward")

      (Beat "open-check" "check-open" billy.id
        "Billy goes back to the near place and counts slowly, while you and Tim watch from the side. ‘Eight. I can see the end now.’ Anna holds her hand over the newly open part of the board. ‘And this bit has less shade,’ she says. Tim nods. He wanted Billy to have that clear view and can see what it cost."
        "Billy counted eight from the near place with the screen open."
        :after #("swing-screen")
        :pattern "check the open view with ?thing")

      (Beat "open-end" "finish-open" tim.id
        "Tim invites Billy to count once more without pointing. Billy gets to eight and gives a little bow. ‘I won't add one more just because I like this answer,’ he says. Tim laughs and leaves the beads on the board for him to see. Anna stands by the open screen, looking at the space it has made at the end of the row."
        "Tim leaves the beads visible from the near place."
        :after #("open-check")
        :pattern "finish the open view with ?thing")

      (Beat "choose-shade" "choose-shade" tim.id
        "Tim studies the strip of shade on the board. ‘Let's lower the screen,’ he says. ‘I can come to the side to count, and more of the board will be covered.’ Billy looks doubtful about losing his clear view, but agrees to try it. The screen is still on the back stand. Tim asks you to move it to the low one."
        "Tim chose more shade without moving the screen."
        :after #("compare-plans") :group "screen-choice"
        :pattern "choose the shaded board with ?thing")

      (Beat "lower-screen" "lower-screen" screen
        "You lift the screen from the back stand and settle it on the low stand over the board. Cloth rustles, and a wider patch of shade falls across the wood. From the near place the screen now covers the end bead. There is still an open line along the side. Tim's beads have not moved; he watches the cloth rather than reaching under it."
        "The visitor moved the screen to the low stand."
        :after #("choose-shade")
        :reveal #(#(screen low-stand))
        :pattern "lower ?thing over the board")

      (Beat "shade-check" "check-shade" anna.id
        "Billy counts seven from the near place and gives Tim a worried look. Anna joins you at the side. ‘Come and try here,’ she says. Billy moves across and finds the eighth bead. He reaches over the board, then stops. The low screen shades more wood than before. ‘A worse view from my place,’ he says, ‘but a better bit of cover.’"
        "Billy found the eighth bead from the side under the low screen."
        :after #("lower-screen")
        :pattern "check the shaded view with ?thing")

      (Beat "shade-end" "finish-shade" tim.id
        "Tim leaves the beads on the board under the low screen. He points out the side place to Billy, who gives the row another careful count from there. ‘Eight, even when I can't see eight from the end,’ Billy says. Anna smiles at the broad patch of shade. Tim moves the edge of his hand into it, then draws back without disturbing the beads."
        "Tim leaves the beads on the shaded board."
        :after #("shade-check")
        :pattern "finish the shaded view with ?thing")

      (Beat "bead-owner" "ask-owner" tim.id
        "Tim runs a finger along the edge of the board, away from the string. ‘They're mine,’ he says. ‘I use them when I want to count things. I brought them out from home myself.’ He likes being able to shift the beads along their string, but today he wants the row to stay as it is while everyone compares the views."
        "Tim explained how he uses his own beads."
        :after #("set-beads")
        :pattern "ask ?thing about his beads")

      (Beat "wood-detail" "ask-wood" tim.id
        "‘They're wood,’ Tim says. ‘Feel the board instead, if you like. The beads are much smaller and rounder.’ You touch the board's edge. Tim points out the soft cream color of the beads and their plain faces. ‘They don't shine much. I like that I can count them without a bright flash getting in my eyes.’"
        "Tim described the small wooden beads."
        :after #("set-beads")
        :pattern "ask ?thing about the wood")

      (Beat "first-mistake" "recall-mistake" billy.id
        "Billy holds up a finger and thumb with only a small gap between them. ‘In Tim's hand, two were close together. I called what I saw seven and didn't leave room for a bead I couldn't see.’ He looks at Tim. ‘You were right to ask for another look.’ Tim says, ‘I wasn't sure until we counted from the side.’"
        "Billy recalled why his first count was wrong."
        :after #("side-count")
        :pattern "ask ?thing about his first count")

      (Beat "cloth-detail" "ask-cloth" anna.id
        "Anna touches the edge of the cloth on the screen. ‘A small edge can hide a small thing,’ she says. She brings a finger close to her eye, then holds it farther away. ‘See how much more it covers when it's near me? The cloth hasn't changed size. Where I look from makes a difference.’ She lowers her hand and lets you try."
        "Anna showed how a view changes with position."
        :after #("side-count")
        :pattern "ask ?thing about the cloth edge")

      (Beat "side-marker" "read-side-card" card
        "The little card marks the side place, not a bead or a number. You stand beside it and follow the length of the board with your eyes. Tim says he likes having a place he can return to for another count. ‘A card won't count for me,’ he says, ‘but it can help me remember where I stood.’"
        "The card marks a repeatable side viewing place."
        :after #("slide-card")
        :pattern "read ?thing at the side")

      (Beat "shade-detail" "ask-shade" anna.id
        "Anna holds her palm flat, then tips it above her other hand. The patch underneath changes shape. ‘The low stand can cover more of the board,’ she says. ‘The open stand leaves more of it out. Neither one moves Tim's beads.’ Billy tries the hand trick too, but puts his hands so close together that he can't see the lower one."
        "Anna showed how the screen positions give different cover."
        :after #("compare-plans")
        :pattern "ask ?thing about the shade")

      (Beat "quiet-count" "ask-counting" billy.id
        "Billy counts on his fingers without looking at the board. He pauses after seven, then lifts his last finger. ‘It's easy to stop when I think I'm at the end,’ he says. Tim answers, ‘And easy for me to think you must be right because you sound sure.’ Billy smiles. ‘Then you can ask me to count again.’"
        "Billy and Tim discussed checking a count they were sure of."
        :after #("side-count")
        :pattern "ask ?thing about counting")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tim.id street.id billy.id street.id anna.id street.id}
    :props {beads.id tim.id
            board street.id
            near street.id
            side street.id
            back street.id
            open-stand street.id
            low-stand street.id
            screen back
            card near}
    :local {
      board (Entity "feature" "the small board" #("board")
              "A small board with room for Tim's string of beads.")
      screen (Entity "feature" "the cloth screen" #("screen")
               "A light cloth screen that can rest on any of the three stands.")
      card (Entity "feature" "the viewing card" #("card" "viewing card")
             "A small card for marking a place to look from.")
      near (Entity "feature" "the near place" #("near place")
             "A place at one end of the board.")
      side (Entity "feature" "the side place" #("side place")
             "A place beside the long edge of the board.")
      back (Entity "feature" "the back stand" #("back stand")
             "A stand behind the board, where a screen can cross the near view.")
      open-stand (Entity "feature" "the open stand" #("open stand")
                   "A stand to one side, clear of the near view.")
      low-stand (Entity "feature" "the low stand" #("low stand")
                  "A low stand that holds the screen over part of the board.")}
    :fixtures [beads.id board screen card near side back open-stand low-stand]
    :open-holders {board "on" near "on" side "on" back "on"
                   open-stand "on" low-stand "on"}
    :aliases {tim.id #("tim") billy.id #("billy") anna.id #("anna")
              beads.id #("beads" "tally beads")}
    :answers {"where are tims beads" bead-place
              "where is the screen" screen-place
              "where is the viewing card" card-place
              "what did billy count" billy-count
              "what can be seen" view-state
              "what is tims plan" plan-state}
    :village v))

(setv common
  #("try a count with billy"
    "where are tims beads"
    "set the beads with tim"
    "where are tims beads"
    "check the near count with billy"
    "where is the viewing card"
    "slide viewing card to the side"
    "where is the viewing card"
    "count from the side with tim"
    "compare the screen plans with anna"
    "where is the screen"))

(setv walkthroughs
  {"open-end"
    (+ common #("choose the open view with tim"
                "where is the screen"
                "swing screen outward"
                "where is the screen"
                "check the open view with billy"
                "finish the open view with tim"))
   "shade-end"
    (+ common #("choose the shaded board with tim"
                "where is the screen"
                "lower screen over the board"
                "where is the screen"
                "check the shaded view with anna"
                "finish the shaded view with tim"))})

(setv optional-walkthroughs
  {"open-end"
    (+ common #("ask tim about his beads"
                "ask tim about the wood"
                "ask billy about his first count"
                "ask anna about the cloth edge"
                "read viewing card at the side"
                "ask anna about the shade"
                "ask billy about counting"
                "choose the open view with tim"
                "where is the screen"
                "swing screen outward"
                "where is the screen"
                "check the open view with billy"
                "finish the open view with tim"))
   "shade-end"
    (+ common #("ask anna about the cloth edge"
                "ask billy about his first count"
                "choose the shaded board with tim"
                "where is the screen"
                "lower screen over the board"
                "where is the screen"
                "ask tim about his beads"
                "ask tim about the wood"
                "read viewing card at the side"
                "ask anna about the shade"
                "ask billy about counting"
                "check the shaded view with anna"
                "finish the shaded view with tim"))})
