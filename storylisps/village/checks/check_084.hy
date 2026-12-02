"The Promise at the Door. Tom puts a real time on his promise to Ewan."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      keys (village.fact "mara-gill-key-ring")
      satchel (village.fact "mara-gill-satchel")
      mara-pencil (village.fact "mara-gill-pencil")
      chalk (village.fact "tom-gill-chalk-box")
      gloves (village.fact "tom-gill-gloves")
      pencil (village.fact "tom-gill-pencil")
      hat (village.fact "tom-gill-rain-hat")
      wool (village.fact "fernwick-wool")
      bowl (village.fact "fernwick-wool-hay-bowl")
      mat (village.fact "fernwick-27-bracken-hill-doormat")
      mara (village.one keys.id "owner")
      tom (village.one chalk.id "owner")
      beth (village.one bowl.id "owner")
      ewan (village.one beth.id "child")
      origin (village.one mara.id "home")
      home (village.one beth.id "home")
      brae (village.one origin.id "street")
      hill (village.one home.id "street")
      gill-hooks "gill-hall-hooks"
      gill-desk "gill-hall-desk"
      airing "knox-bowl-airing-shelf"
      feeding "knox-wool-mat"
      hutch "knox-wool-hay-corner"
      knox-table "knox-porch-table"
      slate "knox-side-slate"
      promise "tom-visit-card"
      parcel "beth-clean-cloth"
      court "four-corners-chalk-court")

(assert (= (get wool.fields "species") "guinea"))
(assert (= (wool.one "home") (ewan.one "home") home.id))
(assert (= (wool.one "owner") beth.id))
(assert (= (bowl.one "used-with") wool.id))
(assert (= (tom.one "parent") mara.id))
(assert (= (get tom.fields "age") 12))
(assert (= (get ewan.fields "age") 15))
(assert (in beth.id (mara.targets "neighbor")))
(assert (in hill.id (brae.targets "joins")))
(for [[item owner place slot use] [[keys mara origin "hook" "unlock"] [satchel mara origin "hook" "carry"]
                                   [mara-pencil mara origin "desk" "write"] [chalk tom origin "shelf" "draw"]
                                   [gloves tom origin "hook" "warm"] [pencil tom origin "desk" "write"]
                                   [hat tom origin "hook" "wear"] [bowl beth home "feeding-mat" "feed"]
                                   [mat home home "floor" "wipe"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use)))

(defn promise-answer [world]
  (cond
    (and (= (.get world.positions court) slate)
         (= (.get world.positions promise) knox-table))
      "Tom and Ewan agreed to one round today. They set up the chalk court by the side slate while Wool eats."
    (and (= (.get world.positions promise) ewan.id)
         (= (.get world.positions chalk.id) ewan.id))
      "Ewan has Tom's note for half past three tomorrow, at the side gate. He has the chalk to choose the first court."
    True "Tom hasn't made a new promise to Ewan yet."))

(defn wool-answer [world]
  (if (and (= (.get world.positions bowl.id) feeding)
           (= (.get world.positions wool.id) hutch)
           (= (.get world.positions mat.id) home.id))
    "Beth set the hay bowl back on the feeding mat. Wool has its hay corner and the front step is clear."
    "Beth is still getting Wool's bowl ready."))

(setv PromiseAtTheDoor
  (connected-story
    "The Promise at the Door" origin.id
    "You're Tom Gill. You told Ewan you'd come at four and show him your chalk game. At four you were still changing the rule about the fourth corner. Now Mara has a clean piece of cloth to take to Beth, and the rain is just light enough to walk through it. She calls out the time as she puts on her shoes. It's quarter past."
    "Tell Ewan when you can really play and keep the visit out of Wool's feeding routine."
    {"lay-the-side-court" #("one-round-before-supper" "You each have time for one turn. Ewan puts the cap down crooked on purpose before he flicks it. You want to ask him why. Then you notice where it comes to rest.")
     "book-tomorrow" #("a-time-on-the-card" "Ewan leaves the chalk box shut. “You'd better come at half past,” he says. “I'll make one of the corners too small for you to get out of.” This time you can picture where you'll be when he says it.")}
    #((Beat "pack-the-corners" "pack-the-chalk-game" chalk.id
        "You put your hat and gloves on and take down the chalk box. Before you close your own little card, you use your pencil to draw four boxes. Mara watches you start to add a fifth. “You can work out the rest with Ewan. Didn't you tell him four?” You tuck the pencil beside the card."
        "Tom prepared his chalk, rain gear and a four-corner drawing."
        :reveal #(#(chalk.id "pack") #(gloves.id "pack") #(hat.id "pack")
                   #(pencil.id "pack") #(promise "pack"))
        :pattern "pack ?thing for bracken hill")
      (Beat "carry-the-cloth" "ask-about-the-delivery" mara.id
        "Mara takes her key ring from the hall hook and unlocks the cupboard for the clean cloth. With her pencil she writes BETH on the paper around it, folds the end under, and slips the parcel into her satchel. “I said I'd bring this before supper. If we go together, I can keep that promise and you can see what Ewan can still do.”"
        "Mara unlocked the cupboard and prepared Beth's parcel in her satchel."
        :after #("pack-the-corners") :carry #(hat.id gloves.id)
        :reveal #(#(keys.id mara.id) #(parcel satchel.id) #(satchel.id mara.id) #(mara.id home.id))
        :pattern "ask ?thing whether you can go together")
      (Beat "admit-you-are-late" "check-what-time-is-left" ewan.id
        "At 27 Bracken Hill you wipe your shoes on the mat. “I changed the rules again,” you say. Ewan tilts his head. “I stood right here for ten minutes.” Behind you Mara gives Beth the cloth from her satchel. Beth points to the front step. “I carry Wool's bowl right through here. If you play, find a dry place away from the mat.”"
        "Tom acknowledged the wait and found that the doorway has to stay clear when Beth brings the hay."
        :after #("carry-the-cloth") :carry #(chalk.id)
        :reveal #(#(parcel beth.id)) :pattern "tell ?thing why you were late")
      (Beat "watch-the-feeding" "find-the-hay-time" beth.id
        "Beth picks up Wool's bowl from the airing shelf and brings fresh hay. The guinea pig puts a nose out into the corner where the bowl goes. You stop rolling the chalk box from hand to hand. “Do you have to do that now?” “Same time every day with the fresh hay,” Beth says, setting the bowl down on its own mat. “That's the part you can count on.”"
        "Beth fed Wool at the usual time. Tom saw which step and which feeding space needed to be kept clear."
        :after #("admit-you-are-late")
        :reveal #(#(bowl.id feeding) #(wool.id hutch)) :pattern "ask ?thing when wool gets its hay")
      (Beat "agree-to-one-round" "offer-the-quick-round" ewan.id
        "“One round today at the side slate? We can start now and stop when your supper's ready.” Ewan sticks out one finger. “One each. And I get to choose which corner counts.” You take your pencil and write ONE EACH on the card. You put it on the porch table where he can see your promise again."
        "Tom and Ewan made an immediate agreement with one complete turn each."
        :after #("watch-the-feeding") :carry #(pencil.id) :group "time-choice"
        :reveal #(#(promise knox-table)) :pattern "offer ?thing one round now")
      (Beat "lay-the-side-court" "chalk-the-side-court" slate
        "You pull a glove off to hold the chalk. At the side slate, Ewan points to the small corner, the one you were going to change. You draw just four. He puts a bottle cap on the slate and moves one hand out of the way so you can go first."
        "Tom put the side court into play and kept the doorstep and feeding corner clear."
        :after #("agree-to-one-round") :carry #(chalk.id)
        :reveal #(#(chalk.id slate) #(court slate)) :pattern "draw four corners on ?thing")
      (Beat "book-tomorrow" "set-a-time-tomorrow" ewan.id
        "“Tomorrow at half past three,” you say. “You won't have to stand here if I'm late. Meet me at the side gate. If I've missed you, I'll go home and ask before I set another time.” Ewan says he'll be free then. You write it on the back of your card and hand it over with the chalk box. “You get to draw the first court.”"
        "Tom and Ewan set a time and place for tomorrow, and Tom lent his chalk to Ewan."
        :after #("watch-the-feeding") :carry #(pencil.id chalk.id) :group "time-choice"
        :reveal #(#(promise ewan.id) #(chalk.id ewan.id))
        :pattern "make a time for tomorrow with ?thing"))
    :rooms [origin.id brae.id hill.id home.id]
    :cast {mara.id origin.id beth.id home.id ewan.id home.id wool.id home.id}
    :props {keys.id gill-hooks satchel.id gill-hooks mara-pencil.id gill-desk chalk.id None gloves.id gill-hooks
            pencil.id gill-desk hat.id gill-hooks bowl.id airing mat.id None gill-hooks origin.id gill-desk origin.id
            airing home.id feeding home.id hutch home.id knox-table home.id slate home.id
            promise None parcel None court None}
    :local {gill-hooks (Entity "feature" "the Gill hall hooks" #("hooks") "There is a hook for the cupboard key ring.")
            gill-desk (Entity "feature" "the Gill hall desk" #("desk") "Two pencils lie apart.")
            airing (Entity "feature" "the bowl shelf" #("shelf") "Beth set the clean bowl here before filling it.")
            feeding (Entity "feature" "Wool's feeding mat" #("feeding mat") "The hay bowl fits on its little square.")
            hutch (Entity "feature" "Wool's hay corner" #("corner") "The guinea pig can stay near the hay or retreat to its shelter.")
            knox-table (Entity "feature" "the porch table" #("table") "A note won't get stepped on here.")
            slate (Entity "feature" "the side slate" #("slate") "It sits beside the side gate, away from the step.")
            promise (Entity "item" "Tom's visit card" #("card") "One side has four pencilled corners.")
            parcel (Entity "item" "Beth's parcel of cloth" #("parcel") "Mara folded the label around it.")
            court (Entity "feature" "the chalk court" #("court") "Four corners, one of them very small.")}
    :open-holders {gill-hooks "on" gill-desk "on" airing "on" feeding "on" hutch "in" knox-table "on"
                   slate "on" satchel.id "in"}
    :fixtures [keys.id satchel.id mara-pencil.id chalk.id gloves.id pencil.id hat.id bowl.id mat.id promise parcel]
    :details {home.id "At 27 Bracken Hill the front step runs past Wool's feeding space. The side slate is out of that way."}
    :answers {"when are tom and ewan playing" promise-answer
              "has wool got its hay" wool-answer
              "where is the chalk box" (fn [world] (at-item world chalk.id))
              "where is mara's satchel" (fn [world] (at-item world satchel.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PromiseAtTheDoor
    {"lay-the-side-court" [["When are Tom and Ewan playing?" "one round today"]
                           ["Has Wool got its hay?" "hay bowl back on the feeding mat"]
                           ["Where is the chalk box?" "on the side slate"]
                           ["Where is Mara's satchel?" "Mara Gill has Mara's satchel"]]
     "book-tomorrow" [["When are Tom and Ewan playing?" "half past three tomorrow, at the side gate"]
                      ["Has Wool got its hay?" "front step is clear"]
                      ["Where is the chalk box?" "Ewan Knox has Tom's chalk box"]
                      ["Where is Mara's satchel?" "Mara Gill has Mara's satchel"]]}))
