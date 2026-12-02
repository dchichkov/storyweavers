"The Longer Turn. Ray asks for long enough to finish a line."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      soto (village.fact "maplefold-21-maple-drive")
      tom (village.fact "tom-soto")
      mina (village.fact "mina-soto")
      ray (village.fact "ray-soto")
      dan (village.fact "maplefold-23-red-sill")
      moss (village.fact "moss-dan")
      rin (village.fact "rin-dan")
      ami (village.fact "ami-dan")
      clay (village.fact "maplefold-25-acorn-row")
      lise (village.fact "lise-clay")
      maple (village.one soto.id "street")
      red (village.one dan.id "street")
      acorn (village.one clay.id "street")
      kitchen "soto-kitchen-table"
      dan-table "dan-work-table"
      cutting-table "lise-wide-table"
      card-rack "lise-small-drying-rack"
      cloth "vine-banner"
      first-line "ray-long-vine"
      leaves "rin-leaf-pattern"
      dot-card "ami-first-dot-card"
      dot-flag "ami-hanging-flag"
      string "joined-flag-line"
      note "mina-banner-plan")

(assert (= (tom.one "home") (mina.one "home") (ray.one "home") soto.id))
(assert (= (set (ray.targets "parent")) #{tom.id mina.id}))
(assert (= (moss.one "home") (rin.one "home") (ami.one "home") dan.id))
(assert (= (rin.one "parent") (ami.one "parent") moss.id))
(assert (= (rin.one "sibling") ami.id))
(assert (= (lise.one "home") clay.id))
(assert (= (get ray.fields "age") 9))
(assert (= (get rin.fields "age") 5))
(assert (= (get ami.fields "age") 2))
(assert (= (get lise.fields "role") "turner"))
(assert (in moss.id (tom.targets "neighbor")))
(assert (in lise.id (moss.targets "neighbor")))
(assert (in red.id (maple.targets "joins")))
(assert (in acorn.id (red.targets "joins")))

(defn banner-answer [world]
  (cond
    (and (= (.get world.positions first-line) (.get world.positions leaves) cloth)
         (= (.get world.positions dot-card) mina.id)
         (= (.get world.positions cloth) cutting-table))
      "Ray finished one long vine, then Rin put the leaves along it. Ami made a separate dot card with Moss."
    (and (= (.get world.positions first-line) (.get world.positions leaves) (.get world.positions dot-flag) string)
         (= (.get world.positions string) card-rack))
      "Three finished flags hang together. Ray drew the vine, Rin printed leaves on a flag, and Ami put dots on one with Moss."
    True "Ray hasn't had a full turn on the vine yet."))

(defn setup-answer [world]
  (if (and (= (.get world.positions note) kitchen)
           (in "fit-the-work-to-the-table" world.story))
    "Mina has her kitchen table clear at number 21. Lise is using her table at number 25 for the banner."
    "The families are still finding room to do the work."))

(setv LongerTurn
  (connected-story
    "The Longer Turn" soto.id
    "You're Ray Soto. You're making a cloth banner for the shared lunch. You want to paint one vine from the left corner all the way to the right. The last time people took turns, you had to hand the brush over in the middle. Now Tom is holding the cloth flat and Mina has a bowl of dough waiting for this table."
    "Give Ray long enough to finish his vine and make something the younger children can help finish."
    {"finish-the-long-vine" #("the-line-all-the-way-round" "Rin leaves one bright leaf pointing straight down. You reach to turn it, then see where the next leaf could go. The vine has room for a direction you didn't put there.")
     "join-the-three-flags" #("one-string-three-turns" "Ami says “Mine” when the dotted flag goes up. Rin says it about the leaves. The two flags pull tight against your vine when Lise lifts the string, and both children say it again.")}
    #((Beat "ask-tom-for-a-whole-turn" "mark-the-vines-length" tom.id
        "Tom lays a loose thread over the whole length of the cloth. “That's where your turn needs to go?” You lift it at the wiggle near the end. “All the way to that corner.” He rolls the cloth up with the thread inside so you can show Mina without using her table again."
        "Tom helped Ray mark the length of one complete turn."
        :reveal #(#(cloth "pack")) :pattern "show ?thing how long the vine is")
      (Beat "clear-minas-table" "ask-where-the-work-can-go" mina.id
        "Mina sets the dough bowl down. “I'd like your vine along the front of the lunch. I just need this table now.” She writes FRONT OF THE LUNCH on a scrap and puts it beside her bowl. “Ask Moss and the children what they want to make. Lise said we could use the wide table at her house if we need it.”"
        "Mina freed her kitchen table and recorded where the decoration would eventually go."
        :after #("ask-tom-for-a-whole-turn")
        :reveal #(#(note kitchen)) :pattern "ask ?thing where to finish the banner")
      (Beat "hear-the-dan-children" "ask-what-each-child-wants" moss.id
        "At number 23, Moss spreads an old sheet over a small table. Rin brings a broad leaf print they've already tried on paper. “Don't make me just hold it,” they say. Ami pats the clean edge and says, “Dot.” Moss turns it so she can press one with a wide sponge while they hold the handle. You show them where your line has to finish."
        "Rin asked to make leaves, Ami tried a dot, and Moss offered to help both children."
        :after #("clear-minas-table") :carry #(cloth)
        :reveal #(#(leaves "pack") #(dot-card dan-table)) :pattern "ask ?thing what the children want to make")
      (Beat "fit-the-work-to-the-table" "choose-a-drying-plan" lise.id
        "At 25 Acorn Row Lise clears the table all the way to the wall. As a turner she is used to leaving a workpiece alone between two passes. “Paint the long line first if you want one cloth,” she says. “The next hand can come after. Or three little flags can dry on my rack while everyone has a space to finish.” Moss brings Rin and Ami in to choose."
        "Lise offered one uninterrupted line on a shared banner or three independently worked flags."
        :after #("hear-the-dan-children") :carry #(cloth)
        :reveal #(#(cloth cutting-table) #(moss.id clay.id) #(rin.id clay.id) #(ami.id clay.id))
        :pattern "ask ?thing how the pieces could dry")
      (Beat "save-the-long-cloth" "set-a-full-turn" rin.id
        "“Wait until I've got right round,” you say. “Then put your own leaves wherever they fit.” Rin takes the leaf and walks along the table to see where they'll reach. Moss offers Ami the stiff dot card on the rack shelf, where she can finish a few dots of her own while your cloth stays clear."
        "Ray got an uninterrupted first turn and Rin planned a separate turn on the same cloth."
        :after #("fit-the-work-to-the-table") :group "banner-choice"
        :reveal #(#(dot-card card-rack) #(leaves rin.id)) :pattern "offer ?thing the second turn")
      (Beat "finish-the-long-vine" "paint-the-full-length" lise.id
        "You paint the vine the whole way to the last corner. When you lift the brush, Rin lays their leaves where your line made spaces for them. Moss holds the dot card while Ami presses the sponge twice. Mina comes to see what's ready and takes the dot card for the lunch table."
        "Ray and Rin finished one continuous banner, and Ami's separate card went to Mina."
        :after #("save-the-long-cloth")
        :reveal #(#(first-line cloth) #(leaves cloth) #(dot-card mina.id) #(mina.id clay.id))
        :pattern "finish the long vine with ?thing")
      (Beat "make-separate-flags" "ask-for-three-pieces" lise.id
        "“Could the whole turn fit on its own flag?” Lise folds the cloth to show three widths. Tom comes in and helps her separate the pieces. You take the long narrow one for the vine. Rin chooses the one that will fit the leaf twice. Moss lays the widest by Ami so her dot can land anywhere on it."
        "Ray, Rin and Ami got their own pieces, with the materials apportioned for their work."
        :after #("fit-the-work-to-the-table") :group "banner-choice"
        :reveal #(#(cloth lise.id) #(tom.id clay.id) #(first-line cutting-table) #(leaves rin.id) #(dot-flag moss.id))
        :pattern "ask ?thing for three separate flags")
      (Beat "join-the-three-flags" "make-one-line-of-flags" lise.id
        "You draw the vine until it's long enough for you, and Rin stamps their second leaf before you lift your brush. Ami gets one dot in the middle and Moss helps her keep the sheet still for two more. Lise lays the three dry edges along a cord so you can tie them on. Everyone gets to choose which part of their own piece hangs first."
        "The children finished independently and hung three flags together on a string."
        :after #("make-separate-flags")
        :reveal #(#(first-line string) #(leaves string) #(dot-flag string) #(string card-rack))
        :pattern "join the finished flags with ?thing"))
    :rooms [soto.id maple.id red.id dan.id acorn.id clay.id]
    :cast {tom.id soto.id mina.id soto.id moss.id dan.id rin.id dan.id ami.id dan.id lise.id clay.id}
    :props {kitchen soto.id dan-table dan.id cutting-table clay.id card-rack clay.id
            cloth kitchen first-line None leaves dan-table dot-card dan-table dot-flag None string None note None}
    :local {kitchen (Entity "feature" "Mina's kitchen table" #("table") "There is room for the bowl of dough.")
            dan-table (Entity "feature" "the Dan work table" #("table") "Moss keeps a clean spare sheet here.")
            cutting-table (Entity "feature" "Lise's wide table" #("table") "A long cloth will lie flat here.")
            card-rack (Entity "feature" "the small drying rack" #("rack") "Cards and flags can dry away from the kitchen.")
            cloth (Entity "item" "the long banner cloth" #("cloth") "Ray has room for a line that turns once at each end.")
            first-line (Entity "item" "Ray's vine" #("vine") "One line runs all the way to the last corner.")
            leaves (Entity "item" "Rin's leaf prints" #("leaves") "Rin chose where their own leaves would go.")
            dot-card (Entity "item" "Ami's dot card" #("card") "The dots have room to spread.")
            dot-flag (Entity "item" "Ami's dotted flag" #("flag") "A few sponge dots sit close to its middle.")
            string (Entity "feature" "the flag cord" #("cord") "Three pieces can hang as one row.")
            note (Entity "item" "Mina's lunch plan" #("plan") "The banner goes along the front of lunch.")}
    :open-holders {kitchen "on" dan-table "on" cutting-table "on" card-rack "on" cloth "on" string "on"}
    :fixtures [cloth first-line leaves dot-card dot-flag note]
    :details {soto.id "At 21 Maple Drive, Mina is clearing the table for dough."
              dan.id "At 23 Red Sill, Moss has put a sheet over the work table."
              clay.id "Lise has invited you into 25 Acorn Row to work at her wide table."}
    :answers {"what did each child make" banner-answer
              "is mina's kitchen table free" setup-answer
              "where is rin's leaf work" (fn [world] (at-item world leaves :plural True))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LongerTurn
    {"finish-the-long-vine" [["What did each child make?" "Ami made a separate dot card"]
                             ["Is Mina's kitchen table free?" "Mina has her kitchen table clear"]
                             ["Where is Rin's leaf work?" "on the long banner cloth"]]
     "join-the-three-flags" [["What did each child make?" "Three finished flags hang together"]
                             ["Is Mina's kitchen table free?" "Lise is using her table at number 25"]
                             ["Where is Rin's leaf work?" "on the flag cord"]]}))
