"The Echo at Dock End. Rami makes a greeting easy for Mo to answer."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      rami (village.fact "rami-saab")
      aster-home (village.fact "kingfisher-23-leat-road")
      liv (village.fact "liv-aster")
      mo (village.fact "mo-aster")
      crow-home (village.fact "kingfisher-25-willow-run")
      vik (village.fact "vik-crow")
      tara (village.fact "tara-crow")
      fay-home (village.fact "kingfisher-27-dock-end")
      zora (village.fact "zora-fay")
      eli (village.fact "eli-fay")
      home (village.one rami.id "home")
      king (village.one home.id "street")
      leat (village.one aster-home.id "street")
      willow (village.one crow-home.id "street")
      dock (village.one fay-home.id "street")
      period "spring-afternoon"
      willow-wall "willow-run-low-wall"
      quiet-door "quiet-dock-end-doorway"
      turn-board "dock-end-turn-board"
      reply-card "two-word-reply"
      tab "blue-turn-tab"
      tab-raised "raised-tab-slot"
      tab-lowered "covered-tab-slot"
      board-notes "notes-for-the-turn-board")

(assert (= (mo.one "parent") liv.id))
(assert (= (tara.one "parent") vik.id))
(assert (= (eli.one "parent") zora.id))
(assert (< (get mo.fields "age") (get tara.fields "age") (get rami.fields "age")))
(for [[person address] [[liv aster-home] [mo aster-home] [vik crow-home]
                        [tara crow-home] [zora fay-home] [eli fay-home]]]
  (assert (= (person.one "home") address.id))
  (assert (in person.id (address.targets "residents"))))
(for [[street next-street] [[king leat] [leat willow] [willow dock]]]
  (assert (in next-street.id (street.targets "joins"))))

(defn signal-answer [world]
  (cond
    (and (= (.get world.positions reply-card) mo.id) (in "hear-mos-reply" world.story))
      "Mo answered Eli from the doorway. Eli asked Pocket? once and Mo said Full."
    (and (= (.get world.positions tab) tab-raised)
         (= (.get world.positions board-notes) turn-board)
         (in "test-the-public-tab" world.story))
      "Eli showed the blue tab for Mo's turn. Tara copied him so the whole group could use it."
    True "You haven't tried the new signal yet."))

(defn echo-answer [world]
  (if (in "try-taras-call" world.story)
    "The call sounded like an answer by the Willow Run wall. Tara was still at her gate."
    "You haven't tried the call by the Willow Run wall yet."))

(setv EchoAtDockEnd
  (connected-story
    "The Echo at Dock End" home.id
    "You're Rami Saab. When Eli wants to find someone for a game, he calls Pocket? and waits for somebody to call Full. Yesterday you tried the call yourself and heard your own Pocket come back before Tara had put her shoes on. Mo says they might play too, but they don't want to have to make their voice go round a corner. You're supposed to meet them on Leat Road and find somewhere to try it."
    "Find out what the call sounds like up close. Choose a signal Mo can answer."
    {"hear-mos-reply" #("a-reply-for-one-person" "Eli waits long enough for you to think he's forgotten his line. Then Mo says Full again, louder, because the first one was enough.")
     "test-the-public-tab" #("blue-means-your-turn" "Eli starts to shout at the next turn, sees Mo's face, and puts his hand back under the tab. Tara waits to see who looks up. It's Mo this time.")}
    #((Beat "try-the-old-words" "practice-the-original-call" home.id
        "From your own doorstep you try Pocket? once, at the volume Eli usually uses. You can hear yourself from the far side of the gate. You try Full without lifting your chin. If that's the answer, somebody at the gate ought to hear it."
        "Rami practiced Eli's two-word call and tried it at different volumes."
        :pattern "practice the greeting at ?thing")
      (Beat "ask-mo-to-try" "invite-mo-to-come" mo.id
        "At 23 Leat Road, Mo comes out beside Liv and asks if saying nothing means being out. Liv waits while you answer. “It means we're still waiting,” you tell them. Mo asks her to come as far as the wall so they can find out what the noise sounds like before they say anything."
        "Mo agreed to listen, with Liv walking along and no pressure to reply."
        :after #("try-the-old-words")
        :reveal #(#(mo.id willow.id) #(liv.id willow.id)) :pattern "invite ?thing to hear the call first")
      (Beat "try-taras-call" "let-the-corner-answer" willow-wall
        (+ "You call from the bit of " (willow.attribute "verge" period)
           " by the bend. There's a second, smaller Pocket from the wall. Tara comes to her gate at 25 Willow Run just as you turn your head. "
           "“That wasn't me,” she says. From where Mo stands, the two sounds had almost the same voice.")
        "Rami and Mo heard the echo at the Willow Run bend before Tara spoke."
        :after #("ask-mo-to-try") :pattern "test the greeting near ?thing")
      (Beat "find-a-quiet-pair" "check-the-person-at-the-gate" tara.id
        "Tara asks her dad to stand where she can see him. She says Full to Vik quietly and he lifts a finger as soon as he hears it. “I only need to know who's answering,” she tells Mo. Vik holds the gate and says everybody can try closer together at Zora's place."
        "Tara and Vik showed the greeting works without a shout if both people can see one another."
        :after #("try-taras-call")
        :reveal #(#(tara.id dock.id) #(mo.id dock.id) #(liv.id dock.id))
        :pattern "ask ?thing for a reply you can hear")
      (Beat "offer-eli-two-signals" "compare-words-and-a-tab" eli.id
        "At 27 Dock End, Eli keeps his mouth open with the first word ready. Zora asks him to show you what he does when nobody answers. He says he calls again, a little bigger. Mo looks down at the threshold. “I'd want to know who can hear first,” they say. Zora finds a bit of blue card the size of his palm."
        "Zora and Eli compared a close-up reply with a small visible signal for multiple players."
        :after #("find-a-quiet-pair") :reveal #(#(tab fay-home.id))
        :pattern "ask ?thing what he does when nobody answers")
      (Beat "try-two-quiet-words" "give-mo-the-first-reply" quiet-door
        "Mo takes the smaller space beside the doorway and asks Eli to stand an arm's length away. Tara holds their place in the game while you make a little card for the two words. Mo puts the card in their hands and says they'll look up when it's time."
        "Mo asked for a one-to-one reply and took a prompt card, with Eli close enough to see."
        :after #("offer-eli-two-signals") :group "greeting-kind"
        :reveal #(#(reply-card mo.id) #(mo.id fay-home.id) #(tara.id fay-home.id))
        :pattern "set up a quiet reply by ?thing")
      (Beat "hear-mos-reply" "leave-room-for-the-answer" eli.id
        "Eli says Pocket? without lifting his head. Then he waits. You can see him ready to take a second breath, but before he does, Mo looks straight at him and says Full. Tara doesn't say anything about how loud it was. She asks if they want to change places."
        "Mo gave the quiet answer and Eli left it time to come."
        :after #("try-two-quiet-words") :pattern "listen for the reply with ?thing")
      (Beat "use-the-blue-tab" "choose-the-signal-everyone-can-see" turn-board
        "You tuck the blue card in the slot Zora shows you. Eli tries sliding it up where the people at the step can see it. Tara suggests making two holes on the down side so you can tell which way to tuck it once it's hidden. Mo tries both ways before handing it back to Eli."
        "The group made a visible turn tab and worked out how to show and hide it."
        :after #("offer-eli-two-signals") :group "greeting-kind"
        :reveal #(#(tab tab-lowered) #(mo.id fay-home.id) #(tara.id fay-home.id))
        :pattern "set out the blue tab at ?thing")
      (Beat "test-the-public-tab" "pass-the-turn-without-a-call" turn-board
        "Eli raises the tab and looks at Mo. Mo taps it down and lifts it again when Tara looks over. You let the next turn pass without anybody saying Pocket. Zora asks if she'll be able to use it while she holds the door. You write blue up means your turn on the space beside the card. The last turn is Mo’s, so Eli leaves the tab raised for them."
        "Mo, Eli and Tara used the shared turn cue, and Rami wrote instructions on the board."
        :after #("use-the-blue-tab")
        :reveal #(#(board-notes turn-board) #(tab tab-raised)) :pattern "start the visible round at ?thing"))
    :rooms [home.id king.id leat.id aster-home.id willow.id crow-home.id dock.id fay-home.id]
    :cast {liv.id aster-home.id mo.id aster-home.id vik.id crow-home.id tara.id crow-home.id
           zora.id fay-home.id eli.id fay-home.id}
    :props {willow-wall willow.id quiet-door fay-home.id turn-board fay-home.id reply-card None tab None board-notes None tab-raised turn-board tab-lowered turn-board}
    :local {willow-wall (Entity "feature" "the Willow Run wall" #("wall") "The bend sends a small sound back toward you.")
            quiet-door (Entity "feature" "the quiet side of Zora's doorway" #("doorway") "Two people can speak here without facing the street.")
            turn-board (Entity "feature" "the wooden turn board" #("board") "Zora put the board by the door, where people at the step can see it.")
            tab-raised (Entity "feature" "the open slot on the turn board" #() "The raised tab shows above the board.")
            tab-lowered (Entity "feature" "the pocket behind the board" #() "A tab can sit here out of sight.")
            reply-card (Entity "item" "the quiet reply card" #("reply card") "Pocket? Full. Leave a wait between.")
            tab (Entity "item" "the blue tab" #("tab") "Lift it when someone else can take their turn.")
            board-notes (Entity "item" "the turn-board instructions" #("instructions") "Blue up means your turn.")}
    :aliases {mo.id #("mo") tara.id #("tara") eli.id #("eli") zora.id #("zora")}
    :details {aster-home.id "Liv and Mo are on the doorstep at 23 Leat Road."
              crow-home.id "The gate at 25 Willow Run is just beyond the wall."
              fay-home.id "Zora and Eli are by the doorstep at 27 Dock End."}
    :fixtures [reply-card tab board-notes]
    :open-holders {turn-board "on" tab-raised "in"}
    :answers {"how did mo know it was their turn" signal-answer
              "where was the echo" echo-answer
              "where is the blue tab" (fn [world] (at-item world tab))
              "where is mo now" (fn [world] (at-item world mo.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check EchoAtDockEnd
    {"hear-mos-reply" [["How did Mo know it was their turn?" "Mo answered Eli from the doorway"]
                       ["Where was the echo?" "by the Willow Run wall"]
                       ["Where is the blue tab?" "at 27 Dock End"]
                       ["Where is Mo now?" "at 27 Dock End"]]
     "test-the-public-tab" [["How did Mo know it was their turn?" "Eli showed the blue tab"]
                            ["Where was the echo?" "by the Willow Run wall"]
                            ["Where is the blue tab?" "in the open slot on the turn board"]
                            ["Where is Mo now?" "at 27 Dock End"]]}))
