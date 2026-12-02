"The Count on Milk Row, an afternoon practice count around two pets' routines."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      mel (village.fact "mel-kent")
      lia (village.one mel.id "parent")
      home (village.one lia.id "home")
      milk (village.one home.id "street")
      cob (village.fact "eastgate-cob")
      lead (village.fact "eastgate-cob-lead")
      flake (village.fact "eastgate-flake")
      bowl (village.fact "eastgate-flake-hay-bowl")
      mat (village.fact "eastgate-25-milk-row-doormat")
      watch (village.fact "lia-kent-watch")
      tin (village.fact "lia-kent-pocket-tin")
      keys (village.fact "lia-kent-key-ring")
      bottle (village.fact "lia-kent-water-bottle")
      beads (village.fact "mel-kent-tally-beads")
      hutch "quiet-hutch"
      tunnel "flake-tunnel"
      feeding-mat "flake-feeding-mat"
      dog-mat "cob-resting-mat"
      verge "milk-row-counting-verge"
      chair "kent-window-chair"
      note "mel-count-sheet")

(assert (= home.id (cob.one "home") (flake.one "home")))
(assert (= lia.id (cob.one "owner") (flake.one "owner")))
(assert (= cob.id (lead.one "used-with")))
(assert (= flake.id (bowl.one "used-with")))
(assert (= "wait" (cob.attribute "trick" "baseline")))
(assert (= "hide" (flake.attribute "play" "baseline")))
(assert (= 4 (get beads.fields "count")))
(assert (= home.id (mat.one "owner")))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))
(for [[owner thing slot] [[lia lead "hook"] [lia bowl "feeding-mat"] [lia watch "hook"]
                         [lia tin "shelf"] [lia keys "hook"] [lia bottle "shelf"] [mel beads "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn count-answer [world]
  (cond
    (in "record-walk" world.story)
      "Mel counted four route marks with Lia and Cob. The elapsed time includes a stop to sniff."
    (in "record-quiet" world.story)
      "Mel counted four quiet checks at home. Flake came to the hay at the fourth check."
    True "Mel hasn't finished a count yet."))

(setv MilkRowCount
  (connected-story
    "The Count on Milk Row" home.id
    "You are Mel Kent at 25 Milk Row. Your teacher wants a four-part count of something ordinary and a note about anything that changed while you were counting. You have four tally beads and half an hour before Lia leaves for work. Cob is looking at the lead. Somewhere behind you, Flake goes quiet at the sound of the front door moving."
    "Try the count around Cob and Flake. Decide whether to record a walk or sit quietly and count how Flake comes out."
    {"record-walk" #("four-marks-with-cob" "Cob stays put until Lia says the word to go. You put a clean line under the pause on your sheet because that's the part you had to notice yourself.")
     "record-quiet" #("four-quiet-checks" "The fourth bead makes a little tick against the other three. You hear the hay move again, which is enough. You write that down too.")}
    #((Beat "laid-count-out" "ask-for-time" lia.id
         "Lia takes her watch from the hook and checks that the second hand is moving. You take down the tally beads and slide all four to one end. She fishes a folded paper out of her pocket tin for your record. “Four ticks is easy,” she says. “What are you going to count that won't happen just because you tell it to?”"
         "Lia produced a watch and a sheet. Mel set all four tally beads to the starting side."
         :reveal #(#(beads.id "pack") #(watch.id lia.id) #(tin.id chair) #(note "pack"))
         :pattern "ask ?thing to help with the count")
      (Beat "watched-cob" "try-doorway" mat.id
         "Lia grips Cob's lead and says wait. Cob stops on the mat with one paw slightly forward. You slide a bead and start to say the next number. “That one was my word,” says Lia. “Once we're out, Cob might smell something more interesting than the number you wanted.”"
         "Lia can cue Cob to wait by the front mat. Pauses outside might be Cob's choice."
         :after #("laid-count-out") :carry #(beads.id)
         :reveal #(#(lead.id lia.id) #(cob.id mat.id)) :pattern "try a practice count at ?thing")
      (Beat "watched-flake" "check-hay" hutch
         "The footsteps by the door send Flake into the tunnel. Lia puts fresh hay in the bowl and sets it on its own feeding mat beside the tunnel. She keeps the hutch door closed. “If you sit back by the chair, the bowl tells you whether Flake chose to come out. It doesn't take someone tapping the tunnel.”"
         "Lia refreshed the hay. Flake is in the tunnel and can come out undisturbed."
         :after #("watched-cob")
         :reveal #(#(flake.id tunnel) #(bowl.id feeding-mat)) :pattern "check the hay by ?thing")
      (Beat "reset-beads" "pick-count" lia.id
         "You slide that first bead back. Lia takes her keys from the hall hook and fills her water bottle. “Four marks along the level bit of Milk Row will give you time to notice the stops. Or you can stay here for four checks a minute apart while I give Cob a shorter turn. I'll let you use the watch if you stay.”"
         "Mel reset the beads. Lia was ready for a walk and offered two timed counts."
         :after #("watched-flake") :reveal #(#(keys.id lia.id) #(bottle.id lia.id))
         :pattern "choose a kind of count with ?thing")

      (Beat "planned-walk" "take-longer-turn" lia.id
         "You choose the walk. Lia says she'll keep the time so you have both hands for the beads and the paper. She locks up once you are all outside. At the beginning of the level pavement, she holds up the watch until you nod."
         "Lia took Cob and the watch out on Milk Row. Mel is carrying the count sheet."
         :after #("reset-beads") :group "kind-of-count"
         :reveal #(#(lia.id milk.id) #(cob.id lia.id)) :pattern "ask ?thing for the four mark walk")
      (Beat "cob-paused" "mark-first-stops" verge
         "The first two marks are a drain and the end of the grass. You move a bead for each. Before the next mark, Cob puts its nose into the leaves and stays there. You hold the third bead halfway. Lia lowers the lead and checks the watch. “We'll count the time we actually take.”"
         "Mel counted two route marks and waited through a stop that belongs in the elapsed time."
         :after #("planned-walk") :carry #(beads.id) :pattern "count the first two marks at ?thing")
      (Beat "record-walk" "write-walk-count" lia.id
         "Cob moves off without being called. You pass the low wall and the second drain, then slide the last two beads. Lia tells you what her watch says. A little over four minutes. You write four marks, with one stop to smell the leaves. Lia lets Cob wait with its nose toward the next house while you finish the last word."
         "Mel recorded four route marks and the pause. Lia and Cob stayed out on Milk Row."
         :after #("cob-paused") :carry #(note beads.id) :pattern "write the walking count with ?thing")

      (Beat "planned-quiet" "take-quiet-turn" lia.id
         "Lia leaves the watch where you can read it from the window chair and takes Cob out on the lead. You keep the beads in your lap. From here you can see the hay bowl without moving closer to the hutch."
         "Lia lent the watch for an undisturbed count and took Cob out for a shorter walk."
         :after #("reset-beads") :group "kind-of-count"
         :reveal #(#(watch.id chair) #(lia.id milk.id) #(cob.id lia.id))
         :pattern "ask ?thing for a quiet count at home")
      (Beat "first-quiet-checks" "watch-for-flake" chair
         "At the first minute you can see hay and no Flake. At the second, you can see half a nose. It disappears while you move the bead. You write each detail small enough that there's room for a surprise next time."
         "Mel completed two timed checks from the chair, with Flake still in the tunnel."
         :after #("planned-quiet") :carry #(beads.id note) :pattern "make the first two checks from ?thing")
      (Beat "record-quiet" "write-quiet-count" chair
         "At the third minute the hay sits as you left it. At the fourth it jerks toward the tunnel as Flake pulls a stem. Lia comes back and hangs the lead and her keys up by the door. Cob lies on its mat while you show Lia the difference between the third check and the fourth. She leaves the watch until you've written it down."
         "Mel recorded four quiet checks. Flake came to the hay, and Lia returned with Cob and rehung the lead."
         :after #("first-quiet-checks") :carry #(beads.id note)
         :reveal #(#(flake.id feeding-mat) #(note chair) #(beads.id chair) #(lia.id home.id)
                   #(keys.id home.id) #(cob.id dog-mat) #(lead.id home.id) #(bottle.id home.id))
         :pattern "write the quiet count from ?thing"))
    :rooms [home.id milk.id]
    :cast {lia.id home.id}
    :props {cob.id home.id lead.id None flake.id hutch bowl.id None mat.id None watch.id None tin.id None
            keys.id None bottle.id None beads.id None hutch home.id tunnel hutch feeding-mat hutch
            dog-mat home.id verge milk.id chair home.id note None}
    :local {hutch (Entity "feature" "Flake's hutch" #("hutch") "The bowl and tunnel are visible through the front.")
            tunnel (Entity "feature" "the small tunnel" #("tunnel") "Flake can sit inside it while the room goes quiet.")
            feeding-mat (Entity "feature" "Flake's feeding mat" #("feeding mat") "The hay bowl sits close to the tunnel here.")
            dog-mat (Entity "feature" "Cob's resting mat" #("dog mat") "The place Cob lies after the lead comes off.")
            verge (Entity "feature" "the level Milk Row verge" #("verge") "Four easy-to-see landmarks stand along the paved path.")
            chair (Entity "feature" "the window chair" #("chair") "From here you can see the hay without nearing the hutch.")
            note (Entity "item" "the count sheet" #("sheet") "There is room to write four marks and an observation.")}
    :aliases {lia.id #("lia") mat.id #("doormat")}
    :fixtures [lead.id bowl.id mat.id watch.id tin.id keys.id bottle.id beads.id]
    :open-holders {chair "on" mat.id "on" tunnel "in" feeding-mat "on" dog-mat "on"}
    :answers {"what did mel count" count-answer
              "where is the count sheet" (fn [world] (at-item world note))
              "where is cob" (fn [world]
                (if (= (.get world.positions cob.id) lia.id)
                  "Cob is out with Lia Kent on Milk Row."
                  (at-item world cob.id)))
              "where is flake" (fn [world] (at-item world flake.id))
              "where is the lead" (fn [world] (at-item world lead.id))
              "where is the watch" (fn [world] (at-item world watch.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check MilkRowCount
    {"record-walk" [["What did Mel count?" "four route marks"]
                    ["Where is the count sheet?" "You're carrying"]
                    ["Where is Cob?" "out with Lia Kent"]
                    ["Where is Flake?" "in the small tunnel"]
                    ["Where is the lead?" "Lia Kent has"]
                    ["Where is the watch?" "Lia Kent has"]]
     "record-quiet" [["What did Mel count?" "four quiet checks"]
                     ["Where is the count sheet?" "on the window chair"]
                     ["Where is Cob?" "on Cob's resting mat"]
                     ["Where is Flake?" "on Flake's feeding mat"]
                     ["Where is the lead?" "at 25 Milk Row"]
                     ["Where is the watch?" "on the window chair"]]}))
