"The Story That Folds. Santi learns what happens when the last picture can come first."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      paddock (village.fact "long-paddock")
      cross (village.fact "cross-piece")
      vega (village.fact "hazelcross-21-hazel-crescent")
      inez (village.fact "inez-vega")
      lena (village.fact "lena-vega")
      santi (village.fact "santi-vega")
      lang (village.fact "hazelcross-23-clock-lane")
      huw (village.fact "huw-lang")
      ruth (village.fact "ruth-lang")
      kish (village.fact "hazelcross-25-long-paddock")
      crescent (village.one vega.id "street")
      clock-lane (village.one lang.id "street")
      vega-table "vega-folding-table"
      lang-table "lang-flat-table"
      reading-table "paddock-front-table"
      wallet "three-pocket-picture-wallet"
      strip "folded-snail-story"
      boot "snail-story-boot-picture"
      rain "snail-story-rain-picture"
      snail "snail-story-last-picture")

(assert (= (get inez.fields "age") 68))
(assert (= (get santi.fields "age") 3))
(assert (= (get ruth.fields "age") 7))
(assert (= (get huw.fields "role") "bookbinder"))
(assert (= (santi.one "parent") lena.id))
(assert (= (lena.one "parent") (santi.one "grandparent") inez.id))
(assert (= (inez.one "home") (lena.one "home") (santi.one "home") vega.id))
(assert (= (huw.one "home") (ruth.one "home") lang.id))
(assert (= (ruth.one "parent") huw.id))
(assert (in huw.id (inez.targets "neighbor")))
(assert (= (kish.one "street") paddock.id))
(assert (= crescent.district clock-lane.district paddock.district cross.district "hazelcross"))
(for [[left right] [[crescent clock-lane] [clock-lane paddock] [paddock cross] [cross crescent]]]
  (assert (in right.id (left.targets "joins")))
  (assert (in left.id (right.targets "joins"))))

(defn story-answer [world]
  (cond
    (and (= (.get world.positions strip) reading-table)
         (= (.get world.positions boot) (.get world.positions rain) (.get world.positions snail) strip))
      "Huw joined the pictures on a folded strip. Inez tells her story from boot to rain to snail, with the last picture hidden until the end."
    (and (= (.get world.positions wallet) ruth.id)
         (= (.get world.positions boot) (.get world.positions rain) (.get world.positions snail) wallet))
      "Ruth has three loose pictures in the wallet. The listener can pick one to start a new telling."
    True "Santi and Inez are still working out how the pictures go together."))

(defn place-answer [world]
  (if (in "test-the-paper-at-cross-piece" world.story)
    "They tried the loose pictures at Cross Piece. Cross Piece joins Long Paddock, where the reading table is at number 25."
    "They haven't tried the pictures outside yet."))

(setv StoryThatFolds
  (connected-story
    "The Story That Folds" vega.id
    "You're Santi Vega. Inez told you how she tipped over a boot after the rain and found a snail tucked up inside. There are three little drawings on the table. You put the snail first. Inez puts the boot first. When you reach for the snail again, Lena asks you what you saw when you picked it up."
    "Find a way to bring the three pictures to the reading at 25 Long Paddock and decide who gets to choose the first one."
    {"keep-the-folded-story" #("wait-for-the-last-fold" "You turn over the last fold when Inez tips the boot in her story. This time somebody else says “Snail!” before you. You hold up the picture so they can see where it was hiding.")
     "share-the-loose-pictures" #("choose-what-comes-first" "Ruth puts a picture face down for you. When you open your hand it's raining already. Inez puts her chin on her knuckles and waits to find out where you'll put the boot.")}
    #((Beat "tell-lena-the-first-part" "say-which-picture-is-first" lena.id
        "“Snail was in there already,” you say. Lena pushes the picture nearer. “That can be when the snail's story starts. Inez starts when she saw the boot.” She hands you the three pictures together, with the edges straight. “Hold them this way when you walk. Inez can go with you to ask Huw how they could stay together.”"
        "Lena helped Santi distinguish the two points of view and let him bring the pictures with Inez."
        :reveal #(#(boot "pack") #(rain "pack") #(snail "pack") #(inez.id lang.id) #(lena.id kish.id))
        :pattern "tell ?thing which picture you saw first")
      (Beat "choose-what-a-fold-does" "ask-about-folding" huw.id
        "Huw welcomes you into number 23. He folds a long blank strip back and forth over his work table without bringing the ends together. “See how the next fold can stay shut?” Ruth holds down the last one. “If you want me to surprise you, put the snail under my hand. If we want to start with the snail, don't stick it there.” Huw lays down a little three-pocket wallet beside the strip."
        "Huw used his binding experience to show a hidden sequence and a wallet of independent pictures."
        :after #("tell-lena-the-first-part") :carry #(boot rain snail)
        :reveal #(#(strip lang-table) #(wallet lang-table))
        :pattern "ask ?thing how the story can fold")
      (Beat "ask-ruth-for-a-trial" "bring-both-ways" ruth.id
        "Ruth makes a rabbit mouth with one fold of the strip. You try to pull another fold apart and she holds the bottom steady. “Let's take both to Cross Piece. If we can keep every picture there, we can carry them to the reading.” Huw walks with Ruth. Inez holds your hand when you go after them."
        "Ruth and Santi brought both trials, accompanied by Inez and Huw."
        :after #("choose-what-a-fold-does")
        :reveal #(#(strip "pack") #(wallet "pack") #(inez.id cross.id) #(huw.id cross.id) #(ruth.id cross.id))
        :pattern "ask ?thing to try both ways")
      (Beat "test-the-paper-at-cross-piece" "try-the-pictures-outside" inez.id
        "At Cross Piece the wind lifts the rain picture by its corner. Inez catches it and smooths it against her knee. You lay it on the folded strip and cover it with the next fold. Ruth tries it loose in the wallet and slides it out from the side. “Both work if you keep one hand on it.” She points down Long Paddock. “Lena said she'd meet us at number 25.”"
        "They checked how to keep the pictures together before the reading at Long Paddock."
        :after #("ask-ruth-for-a-trial") :carry #(strip wallet)
        :reveal #(#(inez.id kish.id) #(huw.id kish.id) #(ruth.id kish.id))
        :pattern "try the folded paper with ?thing")
      (Beat "ask-for-inezs-order" "join-the-three-pictures" huw.id
        "“Hide the snail till I say,” you tell Inez. At the front table Huw fastens the three pictures inside successive folds. You put the boot nearest the edge. Inez starts the story and stops with both hands on the table. She is waiting for you to decide when to open the next part."
        "Huw attached the pictures in Inez's order and let Santi control when each fold opens."
        :after #("test-the-paper-at-cross-piece") :carry #(strip boot rain snail) :group "story-shape"
        :reveal #(#(boot strip) #(rain strip) #(snail strip) #(strip reading-table))
        :pattern "ask ?thing to join the pictures in order")
      (Beat "keep-the-folded-story" "read-one-fold-at-a-time" inez.id
        "You lift the boot fold and stop. Lena asks what's in there. “Wait for the water,” you say. Inez keeps her hands on the table until you open the rain fold. When she makes the sound of the boot tipping, you put both thumbs under the last fold."
        "Santi controlled the pace of Inez's telling from the fixed folded strip."
        :after #("ask-for-inezs-order") :pattern "tell the folded story with ?thing")
      (Beat "share-the-loose-pictures" "sort-the-chooseable-pictures" ruth.id
        "“I want to start with what's already there,” you say. Ruth slides the three loose pictures into separate pockets. You give her the wallet to hold for anyone who wants to choose. Lena draws one while Inez waits. It's the snail. “All right,” Inez says. “Tell me what it can see.” You crouch until you can just see the rim of the table."
        "Ruth took the wallet of loose pictures so readers could choose their own opening."
        :after #("test-the-paper-at-cross-piece") :carry #(wallet boot rain snail) :group "story-shape"
        :reveal #(#(boot wallet) #(rain wallet) #(snail wallet) #(wallet ruth.id) #(strip reading-table))
        :pattern "give ?thing the loose pictures"))
    :rooms [vega.id crescent.id clock-lane.id lang.id cross.id paddock.id kish.id]
    :cast {inez.id vega.id lena.id vega.id huw.id lang.id ruth.id lang.id}
    :props {vega-table vega.id lang-table lang.id reading-table kish.id
            strip None wallet None boot vega-table rain vega-table snail vega-table}
    :local {vega-table (Entity "feature" "the Vega table" #("table") "Inez set out three pictures here.")
            lang-table (Entity "feature" "Huw's work table" #("table") "The long strip can fold flat here.")
            reading-table (Entity "feature" "the front reading table" #("table") "There is room for a visitor to see each fold.")
            strip (Entity "item" "the folded story strip" #("strip") "Its last fold stays closed until you open it.")
            wallet (Entity "item" "the picture wallet" #("wallet") "Three pockets keep three loose cards apart.")
            boot (Entity "item" "the boot picture" #("boot") "A boot on its side.")
            rain (Entity "item" "the rain picture" #("rain") "Drops darken the top of the boot.")
            snail (Entity "item" "the snail picture" #("snail") "Two eyes, just clear of the rim.")}
    :open-holders {vega-table "on" lang-table "on" reading-table "on" strip "in" wallet "in"}
    :fixtures [strip wallet boot rain snail]
    :details {vega.id "Inez and Lena are looking at the three pictures at 21 Hazel Crescent."
              lang.id "Huw has invited you in to try his folding paper at 23 Clock Lane."
              cross.id "Cross Piece is where you can see which way the paper corners lift."
              paddock.id "Long Paddock leads past number 25 from the Cross Piece turn."
              kish.id "The residents have set out a reading table at number 25 for the afternoon."}
    :answers {"how does the snail story start" story-answer
              "where did you try the pictures" place-answer
              "where is the snail picture" (fn [world] (at-item world snail))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check StoryThatFolds
    {"keep-the-folded-story" [["How does the snail story start?" "from boot to rain to snail"]
                             ["Where did you try the pictures?" "Cross Piece joins Long Paddock"]
                             ["Where is the snail picture?" "in the folded story strip"]]
     "share-the-loose-pictures" [["How does the snail story start?" "pick one to start a new telling"]
                                ["Where did you try the pictures?" "the reading table is at number 25"]
                                ["Where is the snail picture?" "in the picture wallet"]]}))
