"The Sound on Cress Lane. Ivy learns what a knock can tell her."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      tin (village.fact "ivy-amin-pocket-tin")
      cat (village.fact "fernwick-cress")
      brush (village.fact "fernwick-cress-brush")
      finch (village.fact "fernwick-toot")
      scoop (village.fact "fernwick-toot-seed-scoop")
      mat (village.fact "fernwick-23-cress-lane-doormat")
      spanner (village.fact "sam-flint-pedal-spanner")
      hat (village.fact "sam-flint-rain-hat")
      bag (village.fact "sam-flint-cloth-bag")
      notebook (village.fact "sam-flint-notebook")
      ivy (village.one tin.id "owner")
      hal (village.one ivy.id "parent")
      sam (village.one spanner.id "owner")
      lake (village.one sam.id "child")
      origin (village.one ivy.id "home")
      home (village.one sam.id "home")
      fern (village.one origin.id "street")
      lane (village.one home.id "street")
      shelf "flint-feeding-shelf"
      hooks "flint-hall-hooks"
      desk "flint-notebook-desk"
      perch "toot-high-perch"
      basket "cress-wicker-basket"
      stand "flint-bike-stand"
      window "flint-front-window"
      button "ivy-milk-button"
      message "lake-visit-card")

(assert (= (cat.one "home") (finch.one "home") (lake.one "home") home.id))
(assert (= (cat.one "owner") (finch.one "owner") (lake.one "parent") sam.id))
(assert (= (get cat.fields "species") "cat"))
(assert (= (get finch.fields "species") "finch"))
(assert (= (brush.one "used-with") cat.id))
(assert (= (scoop.one "used-with") finch.id))
(assert (= (get sam.fields "role") "mechanic"))
(assert (= (get ivy.fields "age") 4))
(assert (= (get lake.fields "age") 6))
(assert (in lane.id (fern.targets "joins")))
(for [[item owner place slot use] [[tin ivy origin "shelf" "keep"]
                                   [brush sam home "hook" "groom"] [scoop sam home "shelf" "feed"]
                                   [mat home home "floor" "wipe"] [spanner sam home "hook" "turn"]
                                   [hat sam home "hook" "wear"] [bag sam home "hook" "shop"]
                                   [notebook sam home "desk" "record"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use)))

(defn sound-answer [world]
  (if (in "test-the-knocks" world.story)
    "Sam turned the pedal at the stand. Lake saw the spanner touch it. The little second tick came from Ivy's button in the tin."
    "Ivy has only heard the two sounds from outside so far."))

(defn signal-answer [world]
  (cond
    (and (= (.get world.positions message) window)
         (= (.get world.positions notebook.id) desk))
      "Lake left their picture in the window. When they turn up the hand, they're ready for Ivy to knock."
    (and (= (.get world.positions message) lake.id)
         (= (.get world.positions lake.id) origin.id))
      "Lake brought Ivy the invitation in person. They'll come to 21 Fern Road again when it's time."
    True "Lake hasn't arranged how to let Ivy know yet."))

(defn care-answer [world]
  (if (and (= (.get world.positions cat.id) basket)
           (= (.get world.positions finch.id) perch)
           (= (.get world.positions brush.id) hooks)
           (= (.get world.positions scoop.id) shelf))
    "Cress has the basket and Toot has the high perch. Sam put their brush and scoop back in separate places."
    "Sam hasn't finished getting the animals settled."))

(setv SoundOnCressLane
  (connected-story
    "The Sound on Cress Lane" origin.id
    "You're Ivy Amin. You and Lake play a game where you knock twice and wait for two knocks back. This morning on Cress Lane you called through the gate. You heard a clack, then a tick so close behind it you thought it was the second knock. Lake didn't come out. You've put your tin on the shelf a little too hard twice since then."
    "Find out what made the two noises and arrange a signal that really comes from Lake."
    {"leave-the-hand-up" #("a-hand-in-the-window" "Lake turns the empty side out first. You don't knock. Then the hand comes up. You tap twice and watch Lake's fingers answer on the glass.")
     "bring-the-invitation" #("knock-and-say-ivy" "You hear two knocks while Hal is taking off his coat. Then you hear “Ivy,” with the end of your name held out like a bit of string. You know whose hand is there even before you look.")}
    #((Beat "bring-the-tin" "show-hal-the-tin" hal.id
        "“I heard it go two,” you tell Hal. He lifts down your pocket tin and lets you put it in your coat. There is a shirt button you found on the path inside it. “Let's find out if both knocks came from the same place.” He walks around the corner with you."
        "Ivy took her tin with Hal and went to ask at 23 Cress Lane."
        :reveal #(#(tin.id "pack") #(hal.id home.id)) :pattern "ask ?thing to go to the flints")
      (Beat "ask-lake-to-listen" "explain-the-two-knocks" lake.id
        "You wipe your feet on the mat and tell Lake you waited a long time. “I didn't hear you,” they say. You open your mouth to say THEY DID, but Cress noses the mat at your toes. Sam gives the cat two strokes with its brush and it goes to the basket. Then Sam fills Toot's dish with the seed scoop. The finch makes a high, short sound from the perch. It doesn't have the hard end you remember."
        "Ivy compared Toot's call with the noise she recalled while Sam cared for both pets."
        :after #("bring-the-tin") :carry #(tin.id)
        :reveal #(#(cat.id basket) #(finch.id perch) #(brush.id hooks) #(scoop.id shelf))
        :pattern "tell ?thing about the two knocks")
      (Beat "ask-about-the-pedal" "check-sams-work" sam.id
        "Sam shows you the line in their notebook where they wrote LEFT PEDAL. “I had one hand on the spanner,” they say. Lake remembers it slipping far enough to strike the stand. Sam lifts their cloth shopping bag off the work stool so you can get close enough to see the little mark. They put on their rain hat and duck out to fetch the spanner."
        "Sam showed their work record, and Lake placed the first noise at the bike stand."
        :after #("ask-lake-to-listen")
        :reveal #(#(bag.id hooks) #(hat.id sam.id) #(spanner.id stand))
        :pattern "ask ?thing what made the first knock")
      (Beat "test-the-knocks" "compare-both-noises" lake.id
        "Sam touches the spanner to the stand once, while you can see their hands. Clack. Lake asks you to reach for your pocket. You stop with the tin tilted and hear the button hit the lid. Tick. “I did that at the gate. I was going to get the button out for you.” You do it again without looking at Sam. This time you can tell which sound was yours."
        "Ivy reproduced the two different sounds and checked that Lake hadn't answered the call."
        :after #("ask-about-the-pedal") :carry #(tin.id)
        :reveal #(#(spanner.id hooks) #(notebook.id desk) #(hat.id hooks))
        :pattern "compare the two knocks with ?thing")
      (Beat "choose-a-picture" "ask-for-a-hand-sign" lake.id
        "“I want to know before I knock,” you say. On a piece of plain card, Lake draws around your hand with one finger left out because you used it to hold the paper. Sam copies the meaning into their notebook. Hand up means ready. Lake draws nothing on the other side."
        "Lake made a window card for a signal Ivy could see."
        :after #("test-the-knocks") :group "clear-signal"
        :reveal #(#(message "pack"))
        :pattern "ask ?thing to make a window sign")
      (Beat "leave-the-hand-up" "put-the-hand-in-the-window" window
        "You set the card in the front window while Lake takes two steps back. It is still big enough to see from the path. You turn it to the blank side and let them have the first go at changing it."
        "Ivy put the card where it could serve as an unambiguous two-way signal."
        :after #("choose-a-picture") :carry #(message)
        :reveal #(#(message window)) :pattern "put the hand sign in ?thing")
      (Beat "choose-a-visit" "ask-for-a-real-visit" lake.id
        "“Come and tell me when,” you say. “Say my name, too.” On a card Lake draws a tin with two curved lines above it. Sam writes 21 FERN ROAD under the tin. “I'll come along for this one,” they say, slipping on their rain hat. “Next time Lake can ask me again.” Hal takes you home ahead of them."
        "Lake made a personal invitation and went to Ivy's home with Sam."
        :after #("test-the-knocks") :group "clear-signal"
        :reveal #(#(message lake.id) #(lake.id origin.id) #(hal.id origin.id)
                   #(sam.id origin.id) #(hat.id sam.id))
        :pattern "ask ?thing to come to fern road")
      (Beat "bring-the-invitation" "answer-lake-by-name" lake.id
        "You open the door while Hal stands beside you. You say “Lake” back, so they know you were the one listening. They hold up the card, then tuck it away. “I'll bring this again. But I'll say it first.”"
        "Ivy and Lake agreed on a personal greeting instead of counting knocks."
        :after #("choose-a-visit")
        :pattern "answer ?thing by name"))
    :rooms [origin.id fern.id lane.id home.id]
    :cast {hal.id origin.id lake.id home.id sam.id home.id cat.id home.id finch.id perch}
    :props {tin.id None brush.id hooks scoop.id shelf mat.id None spanner.id hooks hat.id hooks bag.id stand notebook.id desk
            shelf home.id hooks home.id desk home.id perch home.id basket home.id stand home.id window home.id
            button tin.id message None}
    :local {shelf (Entity "feature" "the seed shelf" #("shelf") "Sam keeps the scoop beside the seed jar.")
            hooks (Entity "feature" "the hall hooks" #("hooks") "The cat brush and bike tools hang apart.")
            desk (Entity "feature" "Sam's desk" #("desk") "There is room for an open notebook.")
            perch (Entity "feature" "Toot's high perch" #("perch") "The finch can see out from here.")
            basket (Entity "feature" "Cress's basket" #("basket") "Cress can climb in without stepping onto the wet mat.")
            stand (Entity "feature" "the bicycle stand" #("stand") "A mark shows where something hard struck.")
            window (Entity "feature" "the front window" #("window") "A card here would show from the path.")
            button (Entity "item" "the shirt button" #("button") "Small enough to tick against the tin lid.")
            message (Entity "item" "Lake's message card" #("card") "Lake drew on it with Ivy in mind.")}
    :open-holders {shelf "on" hooks "on" desk "on" perch "on" basket "in" stand "on" window "in" tin.id "in"}
    :fixtures [tin.id brush.id scoop.id mat.id spanner.id hat.id bag.id notebook.id button message]
    :details {home.id "Hal is with you while you visit Sam and Lake at 23 Cress Lane."}
    :answers {"what made the two knocks" sound-answer
              "how will lake say it's time" signal-answer
              "where are the animals" care-answer
              "where is sam's rain hat" (fn [world] (at-item world hat.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SoundOnCressLane
    {"leave-the-hand-up" [["What made the two knocks?" "The little second tick came from Ivy's button"]
                          ["How will Lake say it's time?" "their picture in the window"]
                          ["Where are the animals?" "Sam put their brush and scoop back"]
                          ["Where is Sam's rain hat?" "on the hall hooks"]]
     "bring-the-invitation" [["What made the two knocks?" "Lake saw the spanner touch it"]
                             ["How will Lake say it's time?" "the invitation in person"]
                             ["Where are the animals?" "Toot has the high perch"]
                             ["Where is Sam's rain hat?" "Sam Flint has Sam's rain hat"]]}))
