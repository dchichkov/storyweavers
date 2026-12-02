"Before the Bell. Dovecote makes room for both kinds of arrival."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "autumn-afternoon"
      tari (village.fact "tari-okoro")
      home (village.fact "dovecote-29-dove-street")
      emmett (village.fact "emmett-reed")
      emmett-home (village.fact "dovecote-31-church-spinney")
      hall (village.fact "dove-parish-hall")
      tea (village.fact "dove-parish-hall-tea-nook")
      tea-marker (village.fact "dove-parish-hall-tea-nook-location-marker")
      vestibule (village.fact "dove-parish-hall-side-vestibule")
      vestibule-marker (village.fact "dove-parish-hall-side-vestibule-location-marker")
      rope (village.fact "dove-parish-hall-bell-rope")
      nell (village.one hall.id "stewards")
      dove (village.one home.id "street")
      spinney (village.one emmett-home.id "street")
      kit "tari-mending-roll"
      welcome "welcome-card"
      stand "vestibule-card-stand"
      peg "bell-count-peg")

(assert (= (tari.one "home") home.id))
(assert (= (emmett.one "home") emmett-home.id))
(assert (in emmett.id (tari.targets "neighbor")))
(assert (in spinney.id (dove.targets "joins")))
(assert (hall.allowed? "manage" nell.id))
(for [room [tea vestibule rope]]
  (assert (= (room.one "building") hall.id))
  (assert (= (get room.fields "access") "public")))
(for [[marker room] [[tea-marker tea] [vestibule-marker vestibule]]]
  (assert (= (village.initial-placement marker.id) #(room.id "shelf")))
  (assert (= (marker.one "owner") hall.id))
  (assert (not (marker.allowed? "take" tari.id))))

(defn signal-answer [world]
  (setv position (.get world.positions welcome))
  (cond
    (= position peg) "You rang once. The welcome card is on the peg beside the rope as a count of one."
    (= position stand) "The bell stayed quiet. The Side Vestibule has a written welcome."
    True "The mending session has no signal yet."))

(defn arrival-answer [world]
  (if (= (.get world.positions emmett.id) vestibule.id)
    "Emmett is at the Side Vestibule, ready to greet people who heard the bell."
    (if (= (.get world.positions emmett.id) tea.id)
      "Emmett is in the Tea Nook with a place free beside him."
      "Emmett is still at his front path.")))

(setv BeforeTheBell
  (connected-story
    "Before the Bell" home.id
    (+ "You are " tari.name ", on your front path at " (get home.fields "address")
       ". At the kiln, a cracked pot usually means sweeping the table before you start another one. "
       "At today's first mending hour you want people to bring the things they still use. "
       "You've tied up spare cloth and thimbles in one roll. You promised to ask Emmett how people would know to come in.")
    "Help Nell open the first mending hour. Decide how the people outside will know it has begun."
    {"rang-once" #("one-bell-and-a-greeter"
                   "Two people turn at the sound. Emmett is already where they expect to find a person.")
     "posted-quiet-welcome" #("a-quiet-door"
                              "A first visitor reads the sign, follows the cups, and sits down without waiting to be called.")}
    #((Beat "made-kit-ready" "ready-the-roll" home.id
        "You check the mending roll where you folded it on the front step. The thimbles have fallen to one end. You put them in a scrap pouch so the roll will sit flat, and tuck it under your arm."
        "Tari brought a small community mending kit from her own front step."
        :reveal #(#(kit "pack")) :pattern "ready the mending roll at ?thing")
      (Beat "asked-emmett" "ask-about-opening" emmett.id
        (+ "“If there's a bell, am I supposed to walk straight in?” you ask at " (get emmett-home.fields "address")
           ". Emmett closes his door softly. “Once means the door's open. Three times makes me think someone's trying to find me.” "
           "He rubs rain off the brim of his hat. “Let's set out the cups first. Some people will be halfway up the path when we decide.” "
           "He takes the short way to the hall and leaves you room to catch up.")
        "Emmett offered to explain a single opening bell and went ahead to set up tea."
        :after #("made-kit-ready") :carry #(kit) :reveal #(#(emmett.id tea.id))
        :pattern "ask ?thing about opening")
      (Beat "laid-out-kit" "lay-out-kit" tea-marker.id
        (+ "The little " (tea-marker.attribute "hue" period) " marker says Tea Nook. You leave it on its keeper shelf. "
           "Emmett slides a cup to the far end of the table so your roll can lie flat. “There. Now we can say there's something happening.” "
           "He keeps the seat beside his clear for whoever arrives first.")
        "The mending roll is ready at the Tea Nook, beside Emmett's spare place."
        :after #("asked-emmett") :carry #(kit) :reveal #(#(kit tea.id))
        :pattern "set out the roll by ?thing")
      (Beat "got-a-card" "ask-about-opening" nell.id
        "You tell Nell the table is ready. “I can hear people wondering from out there,” she says. “One ring if we're greeting at the side door. Or put this card on the stand and let people come straight to the cups. It has both doors on it. My bit is keeping them clear.”"
        "Nell, the hall steward, offered one audible opening or a written one."
        :after #("laid-out-kit") :reveal #(#(welcome "pack"))
        :pattern "ask ?thing about opening")
      (Beat "rang-once" "ring-once" rope.id
        "You pull the rope once. In the pause you can hear a spoon touch a saucer. You put the welcome card on the little count peg beside the rope so no one pulls again. Emmett comes out of the Tea Nook, sees the two faces at the side window, and goes to meet them."
        "One ring announced that the side door was open, and Emmett went there to welcome people."
        :after #("got-a-card") :carry #(welcome) :group "opening-signal"
        :reveal #(#(welcome peg) #(emmett.id vestibule.id))
        :pattern "ring once at ?thing")
      (Beat "posted-quiet-welcome" "post-quiet-welcome" vestibule-marker.id
        (+ "The " (vestibule-marker.attribute "hue" period)
           " marker says Side Vestibule. You turn the foot of the welcome stand away from the walking line and clip the card at eye level. "
           "On your way past the Tea Nook, you tell Emmett he can stay with the cups. He turns the handle of the spare one so it faces the next chair.")
        "The written welcome guides people to the Tea Nook without an opening bell."
        :after #("got-a-card") :carry #(welcome) :group "opening-signal"
        :reveal #(#(welcome stand))
        :pattern "post the quiet welcome by ?thing"))
    :rooms [home.id dove.id spinney.id emmett-home.id hall.id tea.id vestibule.id rope.id]
    :cast {emmett.id emmett-home.id nell.id hall.id}
    :props {tea-marker.id None vestibule-marker.id None kit None welcome None stand vestibule.id peg rope.id}
    :local {kit (Entity "item" "the mending roll" #("roll") "A cloth roll with a pouch of spare thimbles.")
            welcome (Entity "item" "the welcome card" #("card") "Come in. Mending at the Tea Nook.")
            stand (Entity "feature" "the welcome stand" #("stand") "A light card stand, just outside the way through.")
            peg (Entity "feature" "the bell-count peg" #("count peg") "An empty peg beside the rope. One card means one ring.")}
    :open-holders {stand "on" peg "on"}
    :fixtures [tea-marker.id vestibule-marker.id]
    :aliases {nell.id #("nell") emmett.id #("emmett") tea-marker.id #("tea marker")
              vestibule-marker.id #("vestibule marker") rope.id #("rope")}
    :details {home.id "The mending roll is on your front step. Damp leaves cling to the edge of the paving."
              emmett-home.id "Emmett's front path is clear. He is drawing his door to behind him."
              hall.id "Tea Nook, Side Vestibule, and Bell Rope are just off the hall's central room."
              tea.id "Two cups sit far enough apart for the mending roll to lie open between them."
              vestibule.id "There is room to stand beside the marker without blocking the way in."
              rope.id "The bell rope hangs straight. There is a small, empty count peg beside it."
              tea-marker.id "The hall's Tea Nook marker is still on the keeper shelf."
              vestibule-marker.id "The hall's Side Vestibule marker names this entrance."}
    :answers {"how did the hall open" signal-answer
              "where is emmett" arrival-answer
              "where is the mending roll" (fn [world] (at-item world kit))}
    :village village))

(setv questions
  {"rang-once" [["How did the hall open?" "rang once"] ["Where is Emmett?" "Side Vestibule"]
                ["Where is the mending roll?" "Tea Nook"]]
   "posted-quiet-welcome" [["How did the hall open?" "bell stayed quiet"] ["Where is Emmett?" "Tea Nook"]
                          ["Where is the mending roll?" "Tea Nook"]]})

(when (= __name__ "__main__") (run-story-check BeforeTheBell questions))
