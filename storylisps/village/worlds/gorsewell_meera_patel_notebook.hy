"Meera and Kiran make a game on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "meera-patel-notebook")
      meera (v.fact "meera-patel")
      kiran (v.fact "kiran-patel")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      road (v.fact "haw-lane")
      patch "wheel-game-patch"
      mat "wheel-game-mat"
      ledge "wheel-game-ledge"
      wheel "wheel-game-wheel"
      ramp "wheel-game-ramp"
      lane "wheel-game-lane"
      start-line "wheel-game-start-line"
      star "wheel-game-star")

(assert (and (= (notebook.one "owner") meera.id)
             (notebook.allowed? "shift" meera.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (= (get notebook.fields "state") "ready")))
(assert (and (= (get meera.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")
             (in meera.id (kiran.targets "sibling"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("meera-patel-notebook" "meera-patel" "kiran-patel"
                     "gorsewell-23-well-steps" "well-steps" "haw-lane"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn wheel-place [w]
  (at-item w wheel))

(defn track-choice [w]
  (cond
    (in "choose-ramp" w.story) "Kiran chose the ramp. The choice itself didn't move the wheel."
    (in "choose-lane" w.story) "Kiran chose the flat lane. The choice itself didn't move the wheel."
    (in "compare" w.story) "Kiran has two ideas: a low ramp or a flat lane. They haven't chosen yet."
    True "Kiran hasn't compared the two paths yet."))

(defn kiran-at-play [w]
  (cond
    (in "ramp-test" w.story) "Kiran sent the wheel up the ramp twice, without anyone holding it for them."
    (in "lane-test" w.story) "Kiran sent the wheel along the flat lane twice, without anyone holding it for them."
    (in "ramp-run" w.story) "Kiran sent the wheel up the ramp once, without anyone holding it for them."
    (in "lane-run" w.story) "Kiran sent the wheel along the flat lane once, without anyone holding it for them."
    (in "reset" w.story) "After the slip, Kiran picked up the wheel and set it on the mat themselves."
    (in "slip" w.story) "Meera tried to hold the wheel for Kiran. It slipped out of her hand."
    (in "catch" w.story) "You caught the wheel; Kiran wants to try again without a hand on it."
    True "Kiran is trying to send the paper wheel along by themselves."))

(defn notebook-record [w]
  (cond
    (in "ramp-test" w.story) "Meera wrote that the wheel reached the ramp twice. She saw both tries."
    (in "lane-test" w.story) "Meera wrote that the wheel stayed on the lane twice. She saw both tries."
    (in "set-notebook" w.story) "Meera set her notebook on the ledge. She hasn't written the result of a track test yet."
    (in "notebook-talk" w.story) "Meera wants to record what she sees. She hasn't set her notebook on the ledge yet."
    True "Meera has her notebook, but hasn't said what she wants to write."))

(defn slip-memory [w]
  (cond
    (in "slip" w.story) "Meera held the wheel to help; it slipped from her fingers. Kiran saw it fall."
    (in "catch" w.story) "You caught the wheel before that slip. Meera hasn't tried holding it for Kiran yet."
    True "Kiran's first try is still in progress."))

(setv story-type
  (connected-story
    "Kiran's Wheel on Well Steps"
    street.id
    "A paper wheel moves quickly across the paving toward the kerb. Kiran is still low to the ground with one finger out. ‘I nearly had it!’ they say. Meera, holding her small blue notebook, reaches after the wheel too. A play mat, a strip of card and a low ramp are close by. Kiran wants to make the wheel travel without someone holding it for them."
    "Catch the wheel, then help Kiran make and try a track of their own choosing."
    {"ramp-end" #("wheel-on-ramp" "The paper wheel rests on the low ramp, ready for another try.")
     "lane-end" #("wheel-on-lane" "The paper wheel rests on the flat lane, ready for another try.")}
    #(
      (Beat "catch" "catch-wheel" kiran.id
        "You catch the paper wheel just before it reaches the kerb and set it on the play mat. It gives a dry little crackle against your palm. Kiran lets out a breath. ‘I wanted to send it along the paving, not under a boot.’ They crouch beside the mat, keeping their hands back for a moment."
        "You caught the wheel and set it on the mat."
        :reveal #(#(wheel mat))
        :pattern "catch the wheel with ?thing")

      (Beat "notebook-talk" "hear-notebook" meera.id
        "Meera lifts her blue notebook a little. ‘I brought it to write down what I actually see, not what I think should happen.’ She owns the small book and keeps a pencil with it. Kiran says a game doesn't need a report. ‘It can have one if I enjoy writing it,’ Meera answers, with a smile over the top."
        "Meera wants to record what she sees."
        :after #("catch")
        :pattern "ask ?thing about her notebook")

      (Beat "mark-start" "mark-start" kiran.id
        "Kiran points to the near edge of the mat. You draw a short chalk line there, and they tap the mat just behind it. ‘That's where I start. The wheel has to go past the line without a hand pushing it all the way.’ Meera watches the small white mark appear, but doesn't write anything yet."
        "You marked a starting line on the mat."
        :after #("notebook-talk")
        :reveal #(#(start-line mat))
        :pattern "mark the start with ?thing")

      (Beat "slip" "watch-slip" meera.id
        "Meera pinches the wheel upright for Kiran. ‘There, now you can push it.’ Kiran starts to object, but the paper bends under her fingers and slips onto the paving patch. Meera looks at her empty hand. ‘Oh. I thought holding it would help.’ Kiran looks at the wheel rather than at her. The start line is still clear."
        "Meera tried to hold the wheel; it slipped onto the paving."
        :after #("mark-start")
        :reveal #(#(wheel patch))
        :pattern "watch ?thing try a grip")

      (Beat "reset" "invite-reset" kiran.id
        "‘Can I set it up?’ Kiran asks. At your nod, they pick up the wheel and stand it on the mat again, just behind the line. It wobbles, but stays up long enough for them to take their hand away. Meera starts to reach out, then folds her arm back. Kiran gives the wheel a pleased, quick look."
        "Kiran reset the wheel on the mat without Meera holding it."
        :after #("slip")
        :reveal #(#(wheel mat))
        :pattern "invite ?thing to reset")

      (Beat "set-notebook" "settle-notebook" meera.id
        "Meera sets her own notebook on the stone ledge, with her pencil beside it. The blue cover is plain and a little gray at the trim. ‘I can see from here,’ she says. She doesn't give the book to anyone. Kiran tries standing a finger's width away from the wheel and finds they can see the line too."
        "Meera moved her notebook to the ledge."
        :after #("reset")
        :reveal #(#(notebook.id ledge))
        :pattern "ask ?thing to set her notebook aside")

      (Beat "compare" "compare-tracks" kiran.id
        "Kiran holds up the low ramp, then points at the flat strip of card. ‘I could make it climb, or see how straight it goes on this.’ Meera thinks the flat strip may be easier; Kiran likes the look of the slope. They ask you to help set up whichever track they choose. The wheel remains behind the line."
        "Kiran compared a ramp and a flat lane."
        :after #("set-notebook")
        :pattern "compare the tracks with ?thing")

      (Beat "choose-ramp" "choose-ramp" kiran.id
        "‘The ramp,’ Kiran says, with a smile. ‘I want to see if it can get up there before it falls over.’ Meera opens her eyes wider but doesn't reach for the wheel. Kiran points to a place beyond the chalk line where you could set the ramp. For now, both ramp and wheel remain where they were."
        "Kiran chose the ramp without moving it or the wheel."
        :after #("compare")
        :group "track-choice"
        :pattern "choose the ramp with ?thing")

      (Beat "set-ramp" "set-ramp" kiran.id
        "You set the low ramp on the mat, with its lower end facing the start line. Kiran peers along the little slope and asks you to turn it a little; you do. Their finger fits between the line and the ramp. ‘That's enough room,’ they say. The wheel is still behind the line, waiting for their first push."
        "You set the ramp on the mat."
        :after #("choose-ramp")
        :reveal #(#(ramp mat))
        :pattern "set the ramp with ?thing")

      (Beat "ramp-run" "send-up" kiran.id
        "Kiran holds the wheel upright, draws back one finger and gives it a quick push. It passes the chalk line, climbs the low ramp and tips gently onto its side near the top. ‘It got up!’ Kiran says. No one held the wheel for them. Meera leans forward to see where it stopped, then reaches for her pencil."
        "Kiran sent the wheel onto the ramp."
        :after #("set-ramp")
        :reveal #(#(wheel ramp))
        :pattern "send the wheel up with ?thing")

      (Beat "ramp-test" "test-ramp" kiran.id
        "Kiran brings the wheel back to the line and tries once more. This time it leans first, then climbs and falls onto the ramp again. Meera writes in her notebook: two tries reached the ramp. ‘Not the same way both times,’ Kiran says. ‘Write that too.’ She adds a few words while the wheel rests on the slope."
        "Kiran repeated the ramp run; Meera recorded what she saw."
        :after #("ramp-run")
        :reveal #(#(wheel ramp))
        :pattern "test the ramp again with ?thing")

      (Beat "ramp-end" "finish-ramp" kiran.id
        "Kiran looks from the wheel on the ramp to Meera's notebook. ‘Next time I'll see if it can stay standing at the top.’ Meera offers them the pencil, but Kiran shakes their head. They want another turn before they write anything. You leave the little slope in place, and Kiran puts a finger behind the line."
        "Kiran has a ramp game ready for another turn."
        :after #("ramp-test")
        :pattern "finish the ramp game with ?thing")

      (Beat "choose-lane" "choose-lane" kiran.id
        "Kiran points to the flat strip. ‘I want it to go straight enough that I can follow it with one finger.’ Meera says she had been looking at the same strip, but Kiran has their own reason for choosing it. They show you where they want the lane. Neither the strip nor the wheel has moved yet."
        "Kiran chose the flat lane without moving it or the wheel."
        :after #("compare")
        :group "track-choice"
        :pattern "choose the lane with ?thing")

      (Beat "lay-lane" "lay-lane" kiran.id
        "You lay the strip of card on the mat, leading away from the chalk line. Kiran presses down a curled corner and looks along the edge. ‘A little to the left, please.’ You shift the strip where they point. The corner stays flat when they lift their hand. The wheel remains behind the line."
        "You laid the flat lane on the mat."
        :after #("choose-lane")
        :reveal #(#(lane mat))
        :pattern "lay the lane with ?thing")

      (Beat "lane-run" "send-along" kiran.id
        "Kiran stands the wheel behind the line and flicks it with one finger. It rolls along the card, turns a little and falls flat before the far end. Kiran follows it with a finger above the lane, not touching. ‘It stayed on!’ they say. Meera bends to see the wheel against the pale card."
        "Kiran sent the wheel onto the flat lane."
        :after #("lay-lane")
        :reveal #(#(wheel lane))
        :pattern "send the wheel along with ?thing")

      (Beat "lane-test" "test-lane" kiran.id
        "Kiran returns the wheel to the line for a second try. It travels farther this time, though it still falls flat on the card. Meera writes in her notebook that it stayed on the lane twice. ‘The second one went farther,’ Kiran says, showing her the two stopping places. She adds that, while the wheel rests near the far end."
        "Kiran repeated the lane run; Meera recorded what she saw."
        :after #("lane-run")
        :reveal #(#(wheel lane))
        :pattern "test the lane again with ?thing")

      (Beat "lane-end" "finish-lane" kiran.id
        "Kiran holds one finger above the wheel and traces its last route back toward the line. ‘I want to see if I can make it reach the end next time.’ Meera offers them the pencil, but they shake their head. They would rather have another turn. The flat strip stays on the mat, with the wheel near its far end."
        "Kiran has a flat lane game ready for another turn."
        :after #("lane-test")
        :pattern "finish the lane game with ?thing")

      (Beat "game-wish" "hear-game-wish" kiran.id
        "‘It's my turn to find out what I can do,’ Kiran says. They show you the quick finger movement they like to use, moving their finger in the air rather than touching anything. ‘You can help me make a place to play. I want to send the wheel myself.’ Their voice is warm, but they make the last word quite clear."
        "Kiran explained what they want to do themselves."
        :after #("catch")
        :pattern "ask ?thing about the game")

      (Beat "writing-wish" "hear-writing-wish" meera.id
        "Meera taps the side of her pencil. ‘I like having a record I can read later. I don't have to write a big story; a few true words will do.’ She glances toward Kiran. ‘And I can ask what they noticed too. My eyes aren't the only ones here.’ She turns the pencil between her fingers."
        "Meera explained why she likes to write down observations."
        :after #("notebook-talk")
        :pattern "ask ?thing about writing")

      (Beat "draw-star" "draw-star" kiran.id
        "You draw a small chalk star at the side of the mat. Kiran adds one short line to give it another point. ‘That's the game star,’ they say. ‘It doesn't mean anyone has won.’ The white mark sits away from the starting line, where they can see it without placing a hand in the way of the wheel."
        "You and Kiran drew a star beside the track."
        :after #("mark-start")
        :reveal #(#(star mat))
        :pattern "draw a star with ?thing")

      (Beat "slip-talk" "hear-slip" kiran.id
        "Kiran remembers the moment Meera held the wheel. ‘She was trying to help, but I couldn't see if I could stand it up myself while she had it.’ They rub a little chalk from one fingertip. ‘I saw it bend before it slipped. I don't think she meant to bend it.’ Meera gives them a small nod."
        "Kiran described what they saw when the wheel slipped."
        :after #("slip")
        :pattern "ask ?thing about the first slip")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {meera.id street.id kiran.id street.id}
    :props {notebook.id meera.id patch street.id mat street.id ledge street.id
            wheel patch ramp street.id lane street.id start-line None star None}
    :local {
      patch (Entity "feature" "the paving patch" #("patch")
              "A clear patch of paving beside the play mat.")
      mat (Entity "feature" "the play mat" #("mat")
            "A small mat with room for a paper wheel and a track.")
      ledge (Entity "feature" "the stone ledge" #("ledge")
              "A low stone ledge beside the public path.")
      wheel (Entity "feature" "the paper wheel" #("wheel")
              "A light paper wheel, made to roll when given a quick push.")
      ramp (Entity "feature" "the low ramp" #("ramp")
             "A small ramp with a gentle slope.")
      lane (Entity "feature" "the flat lane" #("lane" "strip")
             "A flat strip of card, wide enough for the paper wheel.")
      start-line (Entity "feature" "the start line" #("start line" "line")
                   "A short white chalk line.")
      star (Entity "feature" "the chalk star" #("star")
             "A little chalk star with an extra point.")}
    :fixtures [notebook.id patch mat ledge wheel ramp lane start-line star]
    :open-holders {patch "on" mat "on" ledge "on" ramp "on" lane "on"}
    :aliases {meera.id #("meera") kiran.id #("kiran") notebook.id #("notebook")}
    :answers {
      "where is the notebook" notebook-place
      "where is the wheel" wheel-place
      "which track did kiran choose" track-choice
      "what can kiran do" kiran-at-play
      "what did meera write" notebook-record
      "what happened when meera held the wheel" slip-memory}
    :village v))

(setv common
  #("catch the wheel with kiran"
    "ask meera about her notebook"
    "mark the start with kiran"
    "watch meera try a grip"
    "invite kiran to reset"
    "ask meera to set her notebook aside"
    "compare the tracks with kiran"))

(setv ramp-route
  #("choose the ramp with kiran"
    "set the ramp with kiran"
    "send the wheel up with kiran"
    "test the ramp again with kiran"
    "finish the ramp game with kiran"))

(setv lane-route
  #("choose the lane with kiran"
    "lay the lane with kiran"
    "send the wheel along with kiran"
    "test the lane again with kiran"
    "finish the lane game with kiran"))

(setv walkthroughs
  {"ramp-end" (+ common ramp-route)
   "lane-end" (+ common lane-route)})

(setv optional-walkthroughs
  {"ramp-end"
   (+ common
      #("ask kiran about the game"
        "ask meera about writing"
        "draw a star with kiran"
        "ask kiran about the first slip"
        "go to haw lane"
        "go to well steps")
      ramp-route)})
