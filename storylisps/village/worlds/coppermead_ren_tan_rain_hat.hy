"A rain hat gives Mika a turn to teach."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "ren-tan-rain-hat")
      ren (v.fact "ren-tan")
      mika (v.fact "mika-north")
      home (v.fact "coppermead-29-copper-way")
      road (v.fact "copper-way")
      tray "rain-lesson-tray"
      patch "rain-lesson-patch"
      cloth "rain-lesson-cloth")

(assert (and (= (hat.one "owner") ren.id) (hat.allowed? "lend" ren.id)))
(assert (and (= (hat.attribute "base") "nylon") (= (hat.attribute "trim") "gray")))
(assert (and (= (get mika.fields "pronouns") "they") (= (mika.attribute "voice") "quiet")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open") (in "bell-green" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("ren-tan-rain-hat" "ren-tan" "mika-north"
                     "coppermead-29-copper-way" "copper-way" "bell-green"))

(defn hat-place [w]
  (at-item w hat.id))

(defn first-try [w]
  (cond
    (in "try-shake" w.story)
      "Ren tried a shake. The cap slipped from his hand onto the damp patch."
    (in "try-seam" w.story)
      "Ren tried pressing the seam. The cap creased in his hand."
    (in "invite-teacher" w.story)
      "Mika is ready to teach. Ren has not tried either way yet."
    True
      "Ren has not begun the lesson yet."))

(defn teaching [w]
  (cond
    (in "shake-lesson" w.story)
      "After the shake, Mika suggested a flat cloth and a gentle lift."
    (in "seam-lesson" w.story)
      "After the press, Mika suggested tracing the seam without pressing it flat."
    (in "invite-teacher" w.story)
      "Mika wants to see Ren's first try before choosing what to show him."
    True
      "Mika has not been asked to teach yet."))

(defn cloth-place [w]
  (at-item w cloth))

(defn loan-state [w]
  (cond
    (in "shake-end" w.story)
      "Ren lent the hat to Mika; Mika has it."
    (in "seam-end" w.story)
      "Ren lent the hat to you; you have it."
    (in "offer-loan" w.story)
      "Ren offered to lend you the hat, but he has not handed it over yet."
    True
      "The hat is Ren's. He has not made a loan in this lesson yet."))

(defn tray-state [w]
  (cond
    (= (.get w.positions hat.id) tray)
      "Ren's rain hat is on the tray."
    (= (.get w.positions cloth) tray)
      (if (= (.get w.positions hat.id) cloth)
        "The cloth is on the tray, with Ren's rain hat on the cloth."
        "The cloth is on the tray. The hat is not on the cloth.")
    True
      "The tray is clear of the hat and the lesson cloth."))

(setv story-type
  (connected-story
    "Mika and the Skipping Rain Hat"
    road.id
    "A gust catches Ren's green rain hat as he holds it over a wooden tray on Copper Way. The cap skips against his fingers, close to a damp patch by the curb. Mika is beside him, watching. Ren wants to learn a more gentle way to handle the cap; Mika has an idea but has not yet had a turn to show him."
    "Give Mika a turn to teach, and help Ren decide what to do with his hat."
    {"shake-end" #("hat-with-mika" "Mika has Ren's hat on loan.")
     "seam-end" #("hat-with-visitor" "You have Ren's hat on loan.")}
    #(
      (Beat "catch-cap" "catch-cap" ren.id
        "Ren makes a grab as the cap skips. You get a hand under the tray before it can tip, and he lets the hat settle on the wood. Its gray trim gives a little shake. ‘I was going to shake it out,’ he says, ‘but I nearly sent it into the wet.’ Mika watches the round edge sway, then become still."
        "Ren set his hat on the tray after the gust."
        :reveal #(#(hat.id tray))
        :pattern "catch the cap with ?thing")

      (Beat "steady-tray" "steady-tray" tray
        "You hold the wooden tray level while Ren frees his fingers from its edge. A little water gleams on the paving below, but the hat stays dry on the tray. ‘There,’ Ren says. ‘I can see the whole cap now.’ Mika leans closer. They have been trying to find a moment to speak over the wind."
        "You steadied the tray for Ren."
        :after #("catch-cap")
        :pattern "steady ?thing for ren")

      (Beat "invite-teacher" "invite-teacher" mika.id
        "You ask Mika to show Ren what they had in mind. They look pleased and a little surprised. ‘Let me see what he'd do first,’ they say. ‘Then I'll know where to start.’ Ren smiles. ‘A shake, or a press along the seam? I thought both might make it sit neatly.’ Mika waits for him to choose."
        "Mika agreed to teach after seeing Ren's first try."
        :after #("steady-tray")
        :pattern "invite ?thing to teach")

      (Beat "try-shake" "try-shake" ren.id
        "At your suggestion Ren lifts the cap and gives it a quick shake. The light nylon twists; his fingers miss the edge, and the cap lands on the damp patch by the curb. ‘Oh! I meant to clear it, not send it away.’ A dark line appears along the trim. Mika does not laugh. They crouch to see where it landed."
        "Ren shook the hat and dropped it on the damp patch."
        :after #("invite-teacher")
        :group "first-try"
        :reveal #(#(hat.id patch))
        :pattern "try a shake with ?thing")

      (Beat "try-seam" "try-seam" ren.id
        "At your suggestion Ren lifts the cap and presses hard along its seam. The soft crown folds under his thumb, leaving a sharp crease. ‘I thought that would make it neat,’ he says. ‘Now it looks as if it has two tops.’ He keeps the cap in his hand. Mika comes closer, studying the fold without taking it from him."
        "Ren pressed the seam and creased the hat."
        :after #("invite-teacher")
        :group "first-try"
        :reveal #(#(hat.id ren.id))
        :pattern "try the seam with ?thing")

      (Beat "shake-lesson" "shake-lesson" mika.id
        "‘The shake took it farther than you wanted,’ Mika says. ‘Let's give it somewhere flat to land before you lift it again.’ They hold out their hands as if carrying a shallow bowl. ‘Support the round edge, not just one bit of it.’ Ren copies the shape and grins. ‘That would have helped about a moment ago.’"
        "Mika taught Ren to support the edge after his shake."
        :after #("try-shake")
        :pattern "hear ?thing on the shake")

      (Beat "spread-cloth" "spread-cloth" mika.id
        "Mika brings out a clean cloth and gives you one corner. Together you spread it flat on the tray, smoothing the folded edge with your palms. ‘A dry place for the wet trim,’ they say. Ren keeps his hands in the bowl shape Mika showed him. The hat is still on the patch; the cloth has not touched it yet."
        "You and Mika spread a cloth on the tray."
        :after #("shake-lesson")
        :reveal #(#(cloth tray))
        :pattern "spread the cloth with ?thing")

      (Beat "lift-to-cloth" "lift-to-cloth" ren.id
        "You point out the near edge, and Ren slides both hands under the cap. This time he lifts it without a shake and sets it on Mika's cloth. The damp line shows against the pale fabric. ‘I can see it now,’ he says. Mika suggests leaving the edge open to the air rather than folding the wet part inside."
        "Ren lifted his hat from the patch onto Mika's cloth."
        :after #("spread-cloth")
        :reveal #(#(hat.id cloth))
        :pattern "guide the lift with ?thing")

      (Beat "shake-end" "lend-to-mika" ren.id
        "You ask whether Mika might hold the cap to show the lift once more. Ren agrees, picks it up from the cloth, and passes it to them. Mika supports the round edge in both hands. ‘Like this?’ they ask. ‘Just like that,’ Ren says. The cloth stays on the tray, and Mika keeps the hat on loan."
        "Ren lent the hat to Mika."
        :after #("lift-to-cloth")
        :reveal #(#(hat.id mika.id))
        :pattern "lend the hat to mika with ?thing")

      (Beat "seam-lesson" "seam-lesson" mika.id
        "Mika studies the crease Ren made. ‘You don't need to press the seam flat,’ they say. ‘Try finding it with one finger, then let the crown keep its round shape.’ They curve a finger in the air instead of taking the cap. Ren eases his thumb away. ‘I was trying so hard to make it neat that I made a new fold.’"
        "Mika taught Ren to find the seam without pressing it flat."
        :after #("try-seam")
        :pattern "hear ?thing on the seam")

      (Beat "trace-seam" "trace-seam" ren.id
        "Ren holds the cap steady and invites you to trace the seam with a fingertip. You follow it around the soft crown without pushing. ‘I can feel where it goes,’ you say. Ren tries the same light touch with his free hand. The sharp fold eases a little. Mika nods, pleased that Ren has felt the difference for himself."
        "You followed the seam while Ren held his hat."
        :after #("seam-lesson")
        :pattern "trace the seam with ?thing")

      (Beat "offer-loan" "offer-loan" ren.id
        "Ren turns the cap in his hands. ‘Would you like to try holding it yourself? I'll lend it to you for a while.’ Mika suggests supporting the edge as well as the crown. You hold out your hands to show where they would go. Ren smiles at your careful shape, but he keeps the cap while he waits for your answer."
        "Ren offered to lend you his hat."
        :after #("trace-seam")
        :pattern "hear the loan offer from ?thing")

      (Beat "seam-end" "accept-hat" ren.id
        "You accept Ren's offer. He lays the cap in your hands, with the gray edge resting across your palms. The nylon is light enough that you can feel the shape without squeezing it. Mika watches you turn it gently. ‘That's the touch I meant,’ they say. Ren steps back, leaving his hat with you on loan."
        "Ren lent the hat to you."
        :after #("offer-loan")
        :reveal #(#(hat.id "pack"))
        :pattern "accept the hat from ?thing")

      (Beat "about-teaching" "about-teaching" mika.id
        "‘I like showing people the bit they can feel,’ Mika says. Their voice is quiet, but they wait until you have heard them. ‘Words can help, and then a hand can find out more.’ They curl a finger as if following a seam. ‘Ren is quick to try things. That's useful; it gives us something real to work with.’"
        "Mika explained what they like about teaching."
        :after #("invite-teacher")
        :pattern "ask ?thing about teaching")

      (Beat "about-cap" "about-cap" ren.id
        "‘It's nylon,’ Ren says. ‘Light enough that I sometimes forget I'm carrying it.’ He describes the plain green crown and the gray trim with a quick turn of his hand. ‘I like that it doesn't take up much room. I don't want to make a sharp fold in it just because I am in a hurry, though.’"
        "Ren described his light nylon cap."
        :after #("catch-cap")
        :pattern "ask ?thing about the cap")

      (Beat "about-voice" "about-voice" mika.id
        "Mika smiles. ‘People sometimes answer before I've finished. I can wait, but I do have things to say.’ They tap one finger against the other, keeping an easy rhythm. ‘I don't need everyone to be silent. I just like a little space to get to the end of a thought.’ Ren gives them a nod, listening carefully."
        "Mika described how they wanted time to finish a thought."
        :after #("invite-teacher")
        :pattern "ask ?thing about a soft voice")

      (Beat "about-rain" "about-rain" ren.id
        "Ren looks up at the pale sky. ‘I brought the hat in case the rain comes back. It was dry when I came out.’ He holds out a palm for a moment, then laughs at himself. ‘I can wait and see. I'd rather learn how to handle it than spend the whole time guessing at the weather.’"
        "Ren explained why he brought his hat."
        :after #("catch-cap")
        :pattern "ask ?thing about the rain")

      (Beat "about-edge" "about-edge" mika.id
        "Mika makes a small oval with their hands. ‘An edge goes all the way around. If you hold only one point, the rest is free to swing.’ They open their hands and let the imagined shape tilt. ‘That doesn't mean you must grip hard. A little support in more than one place can be enough.’"
        "Mika described supporting a round edge."
        :after #("invite-teacher")
        :pattern "ask ?thing about the edge")

      (Beat "about-work" "about-work" ren.id
        "‘I carry things for people,’ Ren says. ‘A parcel tells you a lot when you lift it: which way it leans, whether it wants two hands, whether something inside moves.’ He smiles at Mika. ‘A cap is much lighter, but I can still pay attention before I give it a great big shake or squeeze.’"
        "Ren connected the lesson to carrying things as a courier."
        :after #("catch-cap")
        :pattern "ask ?thing about his work")

      (Beat "about-mistakes" "about-mistakes" mika.id
        "‘A first try is useful even when it goes wrong,’ Mika says. ‘You can see what needs a different touch.’ They hold a hand out flat, then turn it over. ‘I don't have to give Ren every answer at once. I can watch what he does and choose one thing to show him next.’"
        "Mika explained how a first try can guide a lesson."
        :after #("invite-teacher")
        :pattern "ask ?thing about mistakes")

      (Beat "about-lending" "about-lending" ren.id
        "‘The hat is mine,’ Ren says. ‘If someone wants to borrow it, they can ask me.’ He gives you a quick smile. ‘I don't mind sharing it. I do want to know whose hands it is in, particularly when I might need it for the walk home.’ Mika says that sounds fair to them."
        "Ren explained that someone who wants to borrow his hat should ask him."
        :after #("catch-cap")
        :pattern "ask ?thing about lending")
    )
    :rooms [road.id "bell-green" home.id]
    :closed [home.id]
    :cast {ren.id road.id mika.id road.id}
    :props {hat.id ren.id tray road.id patch road.id cloth None}
    :local {
      tray (Entity "feature" "the wooden tray" #("tray")
        "A shallow wooden tray with room for a small cap.")
      patch (Entity "feature" "the damp patch" #("patch")
        "A damp patch on the paving beside the curb.")
      cloth (Entity "feature" "Mika's cloth" #("cloth")
        "A pale cloth, spread flat when it is needed.")
    }
    :details {
      hat.id "Ren's small green nylon cap has gray trim and a round edge."
      road.id "Copper Way bends past the houses. A curb runs along the paved walk."
    }
    :aliases {
      ren.id #("ren")
      mika.id #("mika")
      hat.id #("hat" "cap")
    }
    :fixtures [hat.id tray patch cloth]
    :open-holders {tray "on" patch "on" cloth "on"}
    :answers {
      "where is rens rain hat" hat-place
      "what did ren try" first-try
      "what is mika teaching" teaching
      "where is the cloth" cloth-place
      "who has the loan" loan-state
      "what is on the tray" tray-state
    }
    :village v))

(setv common #(
  "catch the cap with ren"
  "where is rens rain hat"
  "steady tray for ren"
  "invite mika to teach"
  "what did ren try"
  "where is rens rain hat"))

(setv walkthroughs {
  "shake-end" (+ common #(
    "try a shake with ren"
    "where is rens rain hat"
    "hear mika on the shake"
    "spread the cloth with mika"
    "guide the lift with ren"
    "where is rens rain hat"
    "lend the hat to mika with ren"))
  "seam-end" (+ common #(
    "try the seam with ren"
    "where is rens rain hat"
    "hear mika on the seam"
    "trace the seam with ren"
    "hear the loan offer from ren"
    "where is rens rain hat"
    "accept the hat from ren"))
})

(setv optional-walkthroughs {
  "shake-end" (+ common #(
    "ask mika about teaching"
    "ask ren about the cap"
    "ask mika about a soft voice"
    "ask ren about the rain"
    "ask mika about the edge"
    "ask ren about his work"
    "ask mika about mistakes"
    "ask ren about lending"
    "try a shake with ren"
    "what did ren try"
    "where is rens rain hat"
    "hear mika on the shake"
    "what is mika teaching"
    "spread the cloth with mika"
    "where is the cloth"
    "guide the lift with ren"
    "what is on the tray"
    "lend the hat to mika with ren"))
  "seam-end" (+ common #(
    "ask mika about teaching"
    "ask ren about the cap"
    "ask mika about a soft voice"
    "ask ren about the rain"
    "ask mika about the edge"
    "ask ren about his work"
    "ask mika about mistakes"
    "ask ren about lending"
    "try the seam with ren"
    "what did ren try"
    "hear mika on the seam"
    "what is mika teaching"
    "trace the seam with ren"
    "hear the loan offer from ren"
    "who has the loan"
    "accept the hat from ren"))
})
