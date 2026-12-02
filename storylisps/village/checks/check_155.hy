"The Wall Between Games, a small toy ferry on the quiet side of Dock Leaf."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      nell (village.fact "nell-lake")
      bryn (village.one nell.id "parent")
      home (village.one nell.id "home")
      boat (village.fact "nell-lake-toy-boat")
      tin (village.fact "nell-lake-pocket-tin")
      bag (village.fact "nell-lake-cloth-bag")
      water (village.fact "nell-lake-water-bottle")
      nipkin (village.fact "northmere-nipkin")
      scoop (village.fact "northmere-nipkin-feed-scoop")
      rabbit (village.fact "northmere-step")
      basket (village.fact "northmere-step-hay-basket")
      mat (village.fact "northmere-25-dock-leaf-doormat")
      ruler (village.fact "orla-finn-pocket-ruler")
      orla (village.one nipkin.id "owner")
      finn-home (village.one nipkin.id "home")
      asha (village.one orla.id "child")
      mirror (village.one home.id "street")
      dock (village.one finn-home.id "street")
      hen-run "finn-covered-hen-run"
      hay-spot "finn-rabbit-hay-spot"
      far-ledge "finn-far-wall-ledge"
      near-ledge "finn-near-wall-ledge"
      bench "finn-outer-bench"
      basin "finn-boat-basin"
      ticket "nell-paper-ferry-ticket")

(assert (= 4 (get nell.fields "age")))
(assert (= orla.id (rabbit.one "owner")))
(assert (= finn-home.id (orla.one "home") (asha.one "home") (rabbit.one "home")))
(assert (= nipkin.id (scoop.one "used-with")))
(assert (= rabbit.id (basket.one "used-with")))
(assert (= "rattle" (nipkin.attribute "cue" "baseline")))
(assert (= "hide" (rabbit.attribute "risk" "baseline")))
(assert (= (village.initial-placement mat.id) #(finn-home.id "floor")))
(assert (not (mat.allowed? "shift" orla.id)))
(assert (in dock.id (mirror.targets "joins")))
(for [[thing owner place slot] [[boat nell home "shelf"] [tin nell home "shelf"] [bag nell home "hook"]
                                [water nell home "shelf"] [scoop orla finn-home "shelf"]
                                [basket orla finn-home "shelf"] [ruler orla finn-home "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(place.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn game-answer [world]
  (cond
    (in "finish-float" world.story)
      "Nell pushed the boat across the little basin and used the ticket at the far end."
    (in "finish-handoff" world.story)
      "Nell carried the dry boat to the near ledge. Asha took it to the other end and kept the ticket."
    True "Nell hasn't finished a trip in the ferry game."))

(setv WallBetweenGames
  (connected-story
    "The Wall Between Games" home.id
    "You are Nell Lake. Your boat is small enough to take round to Asha's house. You want one place to start and one place to arrive. Bryn says you'll have to see where Orla has room. Nipkin gets fed behind the wall, and Step has its own quiet part of the house."
    "Find a little space where the boat can make a trip. Choose whether to float it yourself or share a dry ferry with Asha."
    {"finish-float" #("one-small-trip-afloat" "You tell Bryn that the boat got there before your hand did. The ticket is still dry on the rim.")
     "finish-handoff" #("a-boat-for-two-hands" "Asha holds the boat still until you say it's her turn. You tell her the ticket can travel with it next time.")}
    #((Beat "packed-the-boat" "pack-small-ferry" boat.id
         "You put the boat in your cloth bag. You put a paper ticket in your pocket tin and close it with both thumbs. Your water bottle stands in the bag beside the boat. “I can do the boat myself,” you tell Bryn. Bryn says they'll walk to Dock Leaf with you."
         "Nell packed the toy boat, a dry paper ticket, her tin and her own water."
         :reveal #(#(bag.id "pack") #(boat.id bag.id) #(tin.id bag.id) #(ticket tin.id) #(water.id bag.id))
         :pattern "pack ?thing for the little ferry")
      (Beat "watched-hen-feed" "ask-about-run" orla.id
         "At 25 Dock Leaf, Orla wipes her feet on the mat before she goes in for the scoop. She rattles the grain from inside the run and Nipkin follows the sound. Orla puts the scoop back when she's done. “Take your game to the other side of the little wall. This side's for Nipkin's feed.”"
         "Orla fed Nipkin in the covered run. The mat and the bird's side of the wall stayed clear."
         :after #("packed-the-boat")
         :reveal #(#(nipkin.id hen-run) #(scoop.id finn-home.id) #(bryn.id dock.id))
         :pattern "ask ?thing where nipkin eats")
      (Beat "watched-rabbit-feed" "ask-quiet-side" orla.id
         "Orla takes Step's hay basket from its shelf and fills the hay spot away from the door. Step comes for a strand after she sets the basket back. “Stay outside the mat so I can get in again without a big thump,” she says to you. You point to the two low ledges on your side of the wall."
         "Orla fed Step in a quiet spot inside. The boat has to stay clear of the doormat and the feed area."
         :after #("watched-hen-feed")
         :reveal #(#(rabbit.id hay-spot) #(basket.id finn-home.id))
         :pattern "ask ?thing how to keep step quiet")
      (Beat "measured-basin" "ask-about-room" orla.id
         "Orla takes her pocket ruler out and checks the bottom of a little basin against the bench. The whole basin fits on the outer bench away from both doors. “You can watch one short float here with me. Or make two dry docks on the wall ledges if Asha wants to carry half the journey.”"
         "The basin fits on the outer bench. The two low ledges can give the dry game two stops."
         :after #("watched-rabbit-feed")
         :reveal #(#(ruler.id bench) #(basin bench)) :pattern "ask ?thing where the basin would fit")
      (Beat "agreed-both-games" "ask-asha-part" asha.id
         "Asha turns her bag sideways to show you how much room is left at the wall. “Can I be the one who brings the boat round the end, if we play dry?” You take a drink from your bottle and close it. “I can do the first bit,” you say. Asha says she can also watch you float the boat all the way yourself."
         "Nell wants the first part. Asha can take the second dry leg or watch Nell float the boat."
         :after #("measured-basin") :pattern "ask ?thing which bit she wants")
      (Beat "set-water-game" "choose-float-game" orla.id
         "You ask Orla to set up the short float. She brings a little water for the basin and steadies it on the bench. You set your boat in one end. Then you take the ticket out of the tin and leave it on the board by the far rim where it won't get wet."
         "Orla set up the basin off the path. Nell set the boat afloat and put the ticket at the landing."
         :after #("agreed-both-games") :group "kind-of-ferry"
         :reveal #(#(boat.id basin) #(ticket far-ledge) #(ruler.id finn-home.id))
         :pattern "ask ?thing for the little float")
      (Beat "finish-float" "float-one-crossing" basin
         "You push the boat with one finger. It goes slow enough for you to say 'nearly' twice. Orla holds the basin still. When the boat reaches the far end you touch the ticket with your dry hand, then lift the boat onto the end of the bench to drip."
         "Nell made one complete float. The empty boat is on the bench and the ticket stayed at the far ledge."
         :after #("set-water-game") :reveal #(#(boat.id bench)) :pattern "float the boat across ?thing")
      (Beat "set-dry-game" "choose-shared-ferry" asha.id
         "You ask Asha to do the far end. You take the boat to the first dry ledge and open the tin. “This is my turn,” you say, and give her the ticket. Orla leaves the basin empty at the bench. Asha waits on your side of the wall until you put the boat down."
         "Nell set the first dry dock and gave Asha the ticket for the second leg."
         :after #("agreed-both-games") :group "kind-of-ferry"
         :reveal #(#(boat.id near-ledge) #(ticket asha.id) #(ruler.id finn-home.id))
         :pattern "ask ?thing to share the dry ferry")
      (Beat "finish-handoff" "pass-dry-boat" near-ledge
         "You carry the boat along the first ledge and let it come to a stop. “Now you,” you say. Asha takes it by the flat end and walks round the corner, on your side of the wall. She puts it at the far ledge and holds your ticket up so you know it arrived."
         "Both children took one leg. The dry boat is at the far ledge and Asha has the ticket."
         :after #("set-dry-game") :reveal #(#(boat.id far-ledge)) :pattern "send the dry ferry from ?thing"))
    :rooms [home.id mirror.id dock.id finn-home.id]
    :cast {bryn.id home.id orla.id dock.id asha.id dock.id}
    :props {boat.id None tin.id None bag.id None water.id None nipkin.id finn-home.id scoop.id None rabbit.id finn-home.id
            basket.id None mat.id None ruler.id None hen-run finn-home.id hay-spot finn-home.id
            near-ledge dock.id far-ledge dock.id bench dock.id basin None ticket None}
    :local {hen-run (Entity "feature" "the covered hen run" #("run") "Nipkin can eat on its own side of the wall.")
            hay-spot (Entity "feature" "Step's hay spot" #("hay spot") "A quiet place inside where Orla can put hay.")
            near-ledge (Entity "feature" "the near dry ledge" #("near ledge") "Nell can put the little boat down here.")
            far-ledge (Entity "feature" "the far end of the ledge" #("far end") "The far end of the toy crossing.")
            bench (Entity "feature" "the outer bench" #("bench") "A short bench on the quiet side of the wall.")
            basin (Entity "feature" "the little basin" #("basin") "Orla can steady it on the bench.")
            ticket (Entity "item" "the paper ferry ticket" #("ticket") "A little slip Nell can show when the boat arrives.")}
    :aliases {orla.id #("orla") asha.id #("asha") bryn.id #("bryn")}
    :fixtures [boat.id tin.id bag.id water.id scoop.id basket.id mat.id ruler.id ticket]
    :closed [finn-home.id]
    :open-holders {hen-run "in" near-ledge "on" far-ledge "on" bench "on" basin "in" bag.id "in" tin.id "in"}
    :answers {"how did the ferry get there" game-answer
              "where is the boat" (fn [world] (at-item world boat.id))
              "where is the ticket" (fn [world] (at-item world ticket))
              "where is nipkin" (fn [world] (at-item world nipkin.id))
              "where is step" (fn [world]
                (if (= (.get world.positions rabbit.id) hay-spot)
                  "Step is by the hay inside."
                  (at-item world rabbit.id)))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check WallBetweenGames
    {"finish-float" [["How did the ferry get there?" "Nell pushed the boat across"]
                     ["Where is the boat?" "on the outer bench"]
                     ["Where is the ticket?" "on the far end of the ledge"]
                     ["Where is Nipkin?" "in the covered hen run"]
                     ["Where is Step?" "by the hay inside"]]
     "finish-handoff" [["How did the ferry get there?" "Asha took it to the other end"]
                       ["Where is the boat?" "on the far end of the ledge"]
                       ["Where is the ticket?" "Asha Finn has"]
                       ["Where is Nipkin?" "in the covered hen run"]
                       ["Where is Step?" "by the hay inside"]]}))
