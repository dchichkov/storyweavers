"The Lime Fold Entrance, a Birchfield story about making a little more room."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.checks.replay [run-story-check])
(import storylisps.village.connected [at-item connected-story])

(setv village (Village)
      period "autumn-afternoon"
      erin (village.fact "erin-cole")
      erin-home (village.one erin.id "home")
      rise (village.one erin-home.id "street")
      gloves (village.fact "erin-cole-gloves")
      bag (village.fact "erin-cole-cloth-bag")
      mottle (village.fact "birchfield-mottle")
      scoop (village.fact "birchfield-mottle-feed-scoop")
      lily (village.fact "birchfield-lily")
      lead (village.fact "birchfield-lily-lead")
      home (village.one lily.id "home")
      fold (village.one home.id "street")
      anwar (village.one lily.id "owner")
      mat (village.fact "birchfield-25-lime-fold-doormat")
      ruler (village.fact "anwar-hess-pocket-ruler")
      notebook (village.fact "anwar-hess-notebook")
      anwar-gloves (village.fact "anwar-hess-gloves")
      front-hook "entrance-front-hook"
      keeper-hook "entrance-keeper-hook"
      side-hook "entrance-side-hook"
      feed-shelf "entrance-feed-shelf"
      side-shelf "entrance-side-shelf"
      desk "entrance-desk"
      ledge "entrance-window-ledge"
      yard "entrance-side-yard")

(assert (= (mottle.one "owner") anwar.id))
(assert (= (mottle.one "home") home.id))
(for [[animal kit use] [[mottle scoop "feed"] [lily lead "walk"]]]
  (assert (= (animal.one "equipment") kit.id))
  (assert (= (kit.one "used-with") animal.id))
  (assert (= (get kit.fields "use") use)))
(for [[item person address use slot] [[gloves erin erin-home "warm" "hook"] [bag erin erin-home "shop" "hook"]
                                       [scoop anwar home "feed" "shelf"] [lead anwar home "walk" "hook"]
                                       [ruler anwar home "measure" "hook"] [notebook anwar home "record" "desk"]
                                       [anwar-gloves anwar home "warm" "hook"]]]
  (assert (= (item.one "owner") person.id))
  (assert (= (village.initial-placement item.id) #(address.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (item.allowed? "shift" person.id)))
(assert (ruler.allowed? "lend" anwar.id))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))
(assert (not (get mat.fields "portable")))
(assert (= (gloves.attribute "hue" period) (anwar-gloves.attribute "hue" period)))

(defn trolley-answer [world]
  (cond
    (and (= (get world.positions scoop.id) side-shelf) (= (get world.positions lead.id) side-hook))
      "The entrance is clear along the mat. Someone with a trolley can come straight to the door."
    (= (get world.positions notebook.id) ledge)
      "The notebook asks trolley visitors to wait at the low wall until Anwar has brought Lily in."
    (in "measured-mat" world.story) "There's room along the mat with the lead out of the way, but nobody has agreed what to do yet."
    True "Ask Anwar what needs room at the entrance."))

(setv LimeFoldEntrance
  (connected-story
    "The Lime Fold Entrance" erin-home.id
    (+ "You are Erin Cole. A run of rain has left the step at " erin-home.name " dark at the edges. "
       "Your " (bag.attribute "hue" period) " cloth bag and your " (gloves.attribute "base" period)
       " gloves are on the hook, where Mum put them to dry. Anwar Hess called before lunch. "
       "A neighbour wants to bring a folding trolley up to his door tomorrow, and the trolley is wider than his shopping basket. "
       "He asked you to bring your bag and gloves. \"They're about the size of the things I need to get out of the way,\" he said.")
    (+ "Try the entrance at " home.name " with Anwar. Make room for the trolley or agree on a place to wait.")
    {"hung-bag" #("clear-entrance"
      "You go down to the gate and look back with your elbows held out like a trolley. The whole width of the mat is still there. Anwar points to his gloves at the far end of the hook, then to yours in the bag.")
     "posted-waiting-note" #("take-turns"
      "From the gate you can see the words WAIT AT THE LOW WALL through the glass. Lily stops with its nose exactly level with the mat. Anwar looks at the dog, then at you. “That'll do. I can remember one thing at a time.”")}
    #(
      (Beat "packed-for-visit" "pack-for-visit" bag.id
        "You tuck the handles inside each other so the bag stays flat over your wrist. Your gloves fit in your coat pocket. You leave them off for now. It's easier to get hold of the bag with bare fingers."
        "You packed your own bag and gloves for the test at Lime Fold."
        :carry #(bag.id gloves.id) :pattern "pack ?thing for the visit")
      (Beat "heard-doorway" "hear-doorway" anwar.id
        (+ "\"Which part do you need to keep free?\" you ask. Anwar picks up the " (anwar-gloves.attribute "hue" period)
           " gloves by one cuff and shows you an empty screw hole behind them. "
           "\"That was the old hook. The one I use now sticks into the doorway. When I take Lily's lead down, its clip knocks the "
           (scoop.attribute "base" period) " scoop and Mottle sets up a row from the side yard. "
           "I can get a shopping basket past if I turn sideways. The person with the trolley would have to let go of it.\"")
        "Anwar showed how his usual equipment and the visitor's trolley need the same space."
        :after #("packed-for-visit") :reveal #(#(anwar-gloves.id anwar.id)) :pattern "ask ?thing what needs room")
      (Beat "borrowed-ruler" "borrow-ruler" anwar.id
        (+ "You hold up the bag and your gloves. Anwar looks from his pair to yours. \"Same colour. "
           "I couldn't tell whose were whose if you left them both on one hook.\" He takes the pocket ruler off the hook just inside. "
           "The " (ruler.attribute "base" period) " is worn smooth where his thumb goes. "
           "\"Hold the bag by the top, then fold it. Let's see which way it stays out of the walk.\"")
        "Anwar lent you the pocket ruler to compare the two arrangements with your own things."
        :after #("heard-doorway") :carry #(bag.id gloves.id) :reveal #(#(ruler.id "pack"))
        :pattern "ask ?thing for the pocket ruler")
      (Beat "measured-mat" "measure-entrance" mat.id
        (+ "You put one end of the ruler against the trim and hold the bag at the height of the low hook. Its bottom sticks out "
           "over the " (mat.attribute "base" period) " mat. When you fold it once and hold it against the side wall, "
           "it clears the edge. Anwar puts his boot by the corner. \"Good. The mat stays. That's the first place people put a wet foot.\" "
           "Lily stretches its neck to sniff the bag. From the yard Mottle makes one soft cluck.")
        "The folded bag fits beside the doorway without narrowing the walk over the installed mat."
        :after #("borrowed-ruler") :carry #(ruler.id bag.id) :pattern "measure ?thing")
      (Beat "chose-side-hook" "plan-side-hook" anwar.id
        (+ "\"Could we put the things you reach for beside the door instead of across it?\" you ask. "
           "Anwar looks through the doorway, then back to the short wall under the roof. "
           "\"Try that high side hook. I'll take Lily around by the yard gate and hang the lead there when I come back. "
           "The scoop can sit down on that side shelf, a little way below the clip.\"")
        "Anwar agreed to move both animal tools and bring Lily in by the yard gate."
        :after #("measured-mat") :group "entrance-plan" :pattern "ask ?thing about the side hook")
      (Beat "hung-bag" "fit-clearance" side-hook
        (+ "You fold the bag and hang it flat to the wall. Your gloves go inside. "
           "\"You can leave them there till after tomorrow's walk,\" Anwar says. "
           "He puts his own gloves and the " (lead.attribute "base" period)
           " lead on the far end of the hook. He sets the tin scoop lower down on the shelf. "
           "Lily is still in the side yard when he comes back to take the ruler. A low fence separates Lily from the hens. "
           "Mottle has stopped fussing along the fence.")
        "You kept the walk over the mat clear and left the gear under cover beside the entrance."
        :after #("chose-side-hook") :carry #(bag.id gloves.id ruler.id)
        :reveal #(#(bag.id side-hook) #(gloves.id bag.id) #(anwar-gloves.id side-hook)
                  #(ruler.id anwar.id) #(lead.id side-hook) #(scoop.id side-shelf) #(lily.id yard))
        :pattern "hang the cloth bag on ?thing")
      (Beat "chose-waiting-point" "plan-waiting" anwar.id
        (+ "\"You could leave the hook where it is if people waited out by the low wall until you had Lily in,\" you say. "
           "Anwar nods. \"The wall has a flat place for a trolley wheel. They won't have to hold it on the slope. "
           "Put that in my notebook for us, will you? Big letters. Then I can keep Mottle's scoop where it is and remember which gloves are mine.\"")
        "Anwar agreed to keep the usual hooks and bring Lily in before each trolley comes up to the mat."
        :after #("measured-mat") :group "entrance-plan"
        :reveal #(#(notebook.id "pack") #(anwar-gloves.id front-hook))
        :pattern "ask ?thing about taking turns")
      (Beat "posted-waiting-note" "post-waiting" ledge
        (+ "You write WAIT AT THE LOW WALL, then add WAIT FOR ANWAR'S WAVE below it. Anwar holds the door steady while you use the flat edge of his ruler to press the notebook open in the window. "
           "You hand the ruler back. \"I put the place first,\" you tell him. \"The bit about the wave comes second.\" "
           "He reads both lines from the path. \"Good. I'll bring Lily in and wave when the mat is free. "
           "You take your gloves and bag with you, so I only have one pair to remember.\"")
        "The note tells visitors where to wait while Anwar clears the regular entrance for each turn."
        :after #("chose-waiting-point") :carry #(notebook.id ruler.id bag.id gloves.id)
        :reveal #(#(notebook.id ledge) #(ruler.id anwar.id)) :pattern "set the notebook on ?thing"))
    :rooms [erin-home.id rise.id fold.id home.id]
    :cast {anwar.id home.id}
    :props {bag.id None gloves.id None mottle.id yard scoop.id feed-shelf lily.id home.id lead.id front-hook
            mat.id None ruler.id keeper-hook notebook.id desk anwar-gloves.id front-hook
            front-hook home.id keeper-hook home.id side-hook home.id feed-shelf home.id side-shelf home.id
            desk home.id ledge home.id yard home.id}
    :local {front-hook (Entity "feature" "the usual front hook" #("front hook" "usual hook")
                          "The low front hook sticks out above the edge of the mat.")
            keeper-hook (Entity "feature" "the hall hook" #("keeper's hook")
                            "This hook is just inside Anwar's hall, out of the visitor's reach.")
            side-hook (Entity "feature" "the side hook" #("high side hook")
                          "This hook sits under the roof on the short wall beside the entrance.")
            feed-shelf (Entity "feature" "the feeder shelf" #("usual shelf")
                          "Mottle's tin scoop rests here, a finger's width from Lily's hanging clip.")
            side-shelf (Entity "feature" "the side shelf" #()
                          "A short shelf below the high hook keeps the scoop clear of the swinging clip.")
            desk (Entity "feature" "the hall desk" #("desk")
                      "Just inside the door, a little desk holds Anwar's notebook.")
            ledge (Entity "feature" "the window ledge" #("ledge")
                      "You can read a note propped in the window from the path.")
            yard (Entity "feature" "the side yard" #("yard")
                     "A little gate leads from the path into the side yard. Mottle is by the fence.")}
    :details {erin-home.id "You are at your own door. The bag hangs low enough to take it without standing on your toes."
              rise.id "The edges of the pavement on Kite Rise are still wet. The middle has dried to a narrow strip."
              fold.id (+ "The houses on " fold.name " sit behind low walls. At number 25 the path ends at a sheltered mat.")
              home.id "You are on the covered front path at 25 Lime Fold. Anwar stands where he can hold the door without blocking the mat."
              bag.id (+ "Your " (bag.attribute "hue" period) " cloth bag folds flat when you tuck the handles in.")
              gloves.id (+ "Your " (gloves.attribute "hue" period) " gloves have dried on the hook.")
              anwar-gloves.id (+ "Anwar's " (anwar-gloves.attribute "hue" period) " gloves look like yours from a distance.")
              mottle.id (+ "Mottle is a hen with a " (mottle.attribute "back" period) " back.")
              lily.id (+ "Lily's " (lily.attribute "back" period) " back is just high enough to push against a hand.")
              scoop.id (+ "Mottle's " (scoop.attribute "base" period) " scoop rings a little when the lead clip hits it.")
              lead.id (+ "Lily's " (lead.attribute "hue" period) " walking lead has a clip at one end.")
              mat.id (+ "The " (mat.attribute "base" period) " mat is laid into the entrance floor.")
              ruler.id (+ "Anwar writes pencil marks on the back of the " (ruler.attribute "base" period) " ruler.")
              notebook.id (+ "Anwar's " (notebook.attribute "hue" period) " notebook opens flat against the window.")
              anwar.id "Anwar holds the door with his heel. He has made room for you on the dry bit."}
    :aliases {anwar.id #("anwar") bag.id #("cloth bag" "my bag")
              gloves.id #("my gloves") ruler.id #("pocket ruler" "ruler")
              mat.id #("mat" "doormat") notebook.id #("notebook")}
    :fixtures [mat.id anwar-gloves.id scoop.id lead.id]
    :open-holders {front-hook "on" side-hook "on" feed-shelf "on" side-shelf "on"
                   ledge "on" yard "in" bag.id "in"}
    :answers {"where is my bag" (fn [world] (at-item world bag.id))
              "where are my gloves" (fn [world] (at-item world gloves.id :plural True))
              "where is lily's lead" (fn [world] (at-item world lead.id))
              "where is mottle's scoop" (fn [world] (at-item world scoop.id))
              "where is the notebook" (fn [world] (at-item world notebook.id))
              "where is the ruler" (fn [world] (at-item world ruler.id))
              "where should the trolley wait" trolley-answer}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LimeFoldEntrance
    {"hung-bag" [["Where is my bag?" "on the side hook"]
                       ["Where are my gloves?" "are in"]
                 ["Where is Lily's lead?" "on the side hook"]
                 ["Where is Mottle's scoop?" "on the side shelf"]
                 ["Where is the ruler?" "Anwar Hess has"]
                 ["Where should the trolley wait?" "come straight to the door"]]
     "posted-waiting-note" [["Where is my bag?" "You're carrying"]
                            ["Where are my gloves?" "You're carrying"]
                            ["Where is Lily's lead?" "on the usual front hook"]
                            ["Where is the notebook?" "on the window ledge"]
                            ["Where is the ruler?" "Anwar Hess has"]
                            ["Where should the trolley wait?" "wait at the low wall"]]}))
