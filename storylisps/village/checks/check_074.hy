"The Quiet Rehearsal. Tom changes a rehearsal so Lake can have a cue of their own."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      lake (village.fact "lake-flint")
      gill (village.fact "fernwick-25-school-brae")
      mara (village.fact "mara-gill")
      tom (village.fact "tom-gill")
      knox (village.fact "fernwick-27-bracken-hill")
      beth (village.fact "beth-knox")
      miles (village.fact "miles-knox")
      ewan (village.fact "ewan-knox")
      watt (village.fact "fernwick-29-fern-road")
      ava (village.fact "ava-watt")
      brae (village.one gill.id "street")
      hill (village.one knox.id "street")
      fern (village.one watt.id "street")
      bench "watt-porch-bench"
      rest "miles-back-room"
      folded "beth-folded-cloth"
      gill-table "gill-picture-table"
      tray "tin-thunder-tray"
      scene "cloud-script"
      window-cue "lightning-picture")

(assert (= (mara.one "home") (tom.one "home") gill.id))
(assert (= (tom.one "parent") mara.id))
(assert (= (beth.one "home") (miles.one "home") (ewan.one "home") knox.id))
(assert (= (set (ewan.targets "parent")) #{beth.id miles.id}))
(assert (= (ava.one "home") watt.id))
(assert (= (get lake.fields "age") 6))
(assert (= (get tom.fields "age") 12))
(assert (= (get ewan.fields "age") 15))
(assert (= (get miles.fields "role") "baker"))
(assert (= (get beth.fields "role") "designer"))
(assert (= (get ava.fields "role") "courier"))
(assert (in ava.id (beth.targets "neighbor")))
(assert (in mara.id (beth.targets "neighbor")))
(assert (in hill.id (brae.targets "joins")))
(assert (in fern.id (hill.targets "joins")))

(defn cue-answer [world]
  (cond
    (and (= (.get world.positions tray) bench) (= (.get world.positions lake.id) watt.id))
      "Lake makes thunder on Ava's porch. Ewan is listening for Lake's cue before he speaks."
    (and (= (.get world.positions window-cue) lake.id) (= (.get world.positions tray) folded))
      "Lake raises the lightning picture at 25 School Brae. The noisy tray is still on the cloth at number 27."
    True "Lake hasn't got a cue they can give on their own yet."))

(defn quiet-answer [world]
  (if (and (= (.get world.positions miles.id) rest)
           (in "ask-about-sleep" world.story)
           (or (= (.get world.positions tray) bench)
               (= (.get world.positions tray) folded)))
    "Miles is resting in the back room. The tray is clear of the hard table."
    "The rehearsal hasn't been settled around Miles's rest yet."))

(setv QuietRehearsal
  (connected-story
    "The Quiet Rehearsal" gill.id
    "You're Tom Gill. Ewan has written a scene in which a cloud gets caught on a washing line. You're supposed to ask the cloud what it's doing up there. Lake is supposed to make the first thunder. Ewan keeps saying both lines and making the noise himself because the start is always a little late."
    "Give Lake a cue that belongs to them and keep the rehearsal quiet enough for Miles to sleep."
    {"give-the-thunder" #("lake-makes-the-weather" "The tin answers with one small crackle. Lake counts to two on their knuckles. Ewan waits for the second finger. He gets it right this time.")
     "show-the-lightning" #("the-wordless-storm" "The cloud stays on the line twice as long as it did before. Nobody has made a sound. At last Lake flips the picture and Ewan has to hurry to catch up.")}
    #((Beat "hear-lake-out" "ask-about-the-thunder" lake.id
        "“I know where it goes,” Lake says. “He starts it before my hands get there.” They spread their fingers over the tin tray on the kitchen table. Mara holds the edge the way she holds a window when it sticks. “Try it with a little pause. Then go ask Miles whether you can use their big table round the corner.”"
        "Lake wants control of the first sound. Mara suggested trying an actual pause and checking on the next room."
        :reveal #(#(tray "pack") #(scene "pack"))
        :pattern "ask ?thing how the cue should go")
      (Beat "ask-about-sleep" "ask-for-the-big-table" miles.id
        "Miles has flour in the groove of his watch strap. “I've been up since before the street lamps went off. I'd like half an hour flat before I make the next lot of dough.” He lifts a corner of the tray to lay a folded cloth under it. “It rings twice as loud on bare wood.” He leaves the cloth on the table and takes the back room."
        "Miles asked for a quiet half hour and put a cloth down to soften the tin."
        :after #("hear-lake-out") :carry #(tray)
        :reveal #(#(tray folded) #(miles.id rest) #(lake.id knox.id))
        :pattern "ask ?thing about the big table")
      (Beat "try-a-different-cue" "ask-to-change-the-storm" ewan.id
        "Ewan starts to explain where he was going to strike the tin. Lake rests two fingers on it. “Look at those instead.” Beth pulls a piece of card toward her and bends it so a streak of white appears as she turns it. “A storm can tell you when to look and when to listen. Ask Ava if she can hear the tin from her porch.” Ewan puts a new mark beside his first line."
        "Beth and Lake devised a visible cue, and Ewan agreed to wait for Lake."
        :after #("ask-about-sleep") :reveal #(#(window-cue folded))
        :pattern "ask ?thing to change the opening cue")
      (Beat "ask-about-the-porch" "test-the-thin-tin" ava.id
        "Ava lets you stand on her porch at 29 Fern Road. She sets her courier bag inside so there is room for two children on the bench. You describe the noise. “A short sound out here is fine. You won't all fit round it, though. A player and a listener.” She taps the free end with two fingers, quite separately."
        "Ava offered a bench for a small outdoor listening rehearsal."
        :after #("try-a-different-cue") :pattern "ask ?thing about using the porch")
      (Beat "take-the-tray-out" "borrow-the-thunder-tray" lake.id
        "You ask Lake whether they want their sound back. “Just the first bit,” they say. You pick up the tin. They tell Ewan where to sit, and Beth stays with the picture in case it rains. Miles doesn't have to put his head round the door."
        "Tom took the tin and Lake brought Ewan to Ava's porch for an outdoor cue."
        :after #("ask-about-the-porch") :group "rehearsal-choice"
        :reveal #(#(tray "pack") #(lake.id watt.id) #(ewan.id watt.id))
        :pattern "ask ?thing to try the thunder outside")
      (Beat "give-the-thunder" "set-the-tin-down" bench
        "You lay the tray across Lake's knees on Ava's bench. Ewan sits where he can see their hand. This time you say your line once and Ewan doesn't fill the gap. Lake puts two fingers down, spreads them, and lifts them into the first roll of thunder."
        "Lake gave the audible cue away from Miles's window."
        :after #("take-the-tray-out") :carry #(tray)
        :reveal #(#(tray bench)) :pattern "start the thunder at ?thing")
      (Beat "carry-the-lightning" "borrow-the-lightning" beth.id
        "“The cloud could flash before it speaks.” Beth gives you the folded picture. Lake turns it once, then takes it along to show Mara. Ewan follows, reading the first page to himself without the drumbeat. Beth leaves the tin on the folded cloth."
        "Beth sent the picture to 25 School Brae and kept the tin at 27 Bracken Hill."
        :after #("ask-about-the-porch") :group "rehearsal-choice"
        :reveal #(#(window-cue "pack") #(lake.id gill.id) #(ewan.id gill.id))
        :pattern "ask ?thing to lend the lightning picture")
      (Beat "show-the-lightning" "give-lake-the-picture" lake.id
        "At the kitchen table you fit the folded picture into Lake's hands. Mara moves a chair so Ewan can see it while he watches the page. Lake holds the white streak down until you reach the question. Then they turn it up with a little snap of both wrists."
        "Lake gave the visual cue at 25 School Brae without using the tray."
        :after #("carry-the-lightning") :carry #(window-cue)
        :reveal #(#(window-cue lake.id)) :pattern "give ?thing the lightning cue"))
    :rooms [gill.id brae.id hill.id knox.id fern.id watt.id]
    :cast {lake.id gill.id mara.id gill.id miles.id knox.id beth.id knox.id ewan.id knox.id ava.id watt.id}
    :props {bench watt.id rest knox.id folded knox.id gill-table gill.id
            tray gill-table scene gill-table window-cue None}
    :local {bench (Entity "feature" "Ava's porch bench" #("bench") "There's room for a player and one listener side by side.")
            rest (Entity "feature" "the back room" #("room") "Miles pulled the door shut to get some rest.")
            folded (Entity "feature" "the folded cloth" #("cloth") "Beth folded it again so the tray won't knock on the table.")
            gill-table (Entity "feature" "the Gill kitchen table" #("table") "There is room to open a script all the way.")
            tray (Entity "item" "the thunder tray" #("tin" "tray") "A light tin tray that gives a little roll if you press the bottom.")
            scene (Entity "item" "the cloud scene" #("script") "First a question. Then the weather. Then Ewan's line.")
            window-cue (Entity "item" "the lightning picture" #("picture") "A fold hides the white streak until it is turned.")}
    :open-holders {bench "on" folded "on" gill-table "on" rest "in"}
    :fixtures [tray scene window-cue]
    :details {gill.id "Mara is letting the children use the kitchen table at 25 School Brae."
              knox.id "Beth has let you in at 27 Bracken Hill. The back room is set aside for quiet."
              watt.id "Ava said to try the cue on the porch at number 29."}
    :answers {"who makes the weather cue" cue-answer
              "can miles sleep" quiet-answer
              "where is the tray" (fn [world] (at-item world tray))
              "where is the lightning picture" (fn [world] (at-item world window-cue))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check QuietRehearsal
    {"give-the-thunder" [["Who makes the weather cue?" "Lake makes thunder on Ava's porch"]
                         ["Can Miles sleep?" "Miles is resting in the back room"]
                         ["Where is the tray?" "on Ava's porch bench"]]
     "show-the-lightning" [["Who makes the weather cue?" "Lake raises the lightning picture at 25 School Brae"]
                           ["Can Miles sleep?" "The tray is clear of the hard table"]
                           ["Where is the lightning picture?" "Lake Flint has the lightning picture"]]}))
