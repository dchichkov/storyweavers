"The Different Lengths. Nia measures two ways to bring flowers to Jem."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      gauge (village.fact "meg-gray-stem-gauge")
      book (village.fact "meg-gray-notebook")
      pencil (village.fact "meg-gray-pencil")
      keys (village.fact "meg-gray-key-ring")
      boat (village.fact "nia-gray-toy-boat")
      satchel (village.fact "nia-gray-satchel")
      tin (village.fact "nia-gray-pocket-tin")
      hat (village.fact "nia-gray-rain-hat")
      finch (village.fact "eastgate-titch")
      scoop (village.fact "eastgate-titch-seed-scoop")
      meg (village.one gauge.id "owner")
      nia (village.one boat.id "owner")
      jem (village.one finch.id "owner")
      home (village.one nia.id "home")
      jem-home (village.one jem.id "home")
      cross (village.one home.id "street")
      avenue (village.one jem-home.id "street")
      period "spring-dusk"
      hook "gray-flower-room-hook"
      desk "meg-flower-desk"
      toy-shelf "nia-toy-shelf"
      seed-shelf "jem-seed-shelf"
      perch "jem-finch-perch"
      ledge "jem-low-ledge"
      window "jem-wide-window"
      stems "meg-cut-stems"
      slip "nia-flower-plan"
      vase "jem-tall-jug")

(assert (in meg.id (nia.targets "parent")))
(assert (= (get meg.fields "role") "florist"))
(assert (= (finch.one "home") jem-home.id))
(assert (= (get finch.fields "species") "finch"))
(assert (= (scoop.one "used-with") finch.id))
(assert (in avenue.id (cross.targets "joins")))
(for [[item owner place slot] [[gauge meg home "hook"] [book meg home "desk"]
                               [pencil meg home "desk"] [keys meg home "hook"]
                               [boat nia home "shelf"] [satchel nia home "hook"]
                               [tin nia home "shelf"] [hat nia home "hook"] [scoop jem jem-home "shelf"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (item.allowed? "lend" owner.id))
  (when (!= owner.id nia.id)
    (assert (not (item.allowed? "take" nia.id)))))

(defn height-answer [world]
  (setv place (.get world.positions stems)
        container (.get world.positions place))
  (cond
    (and (= place tin.id) (= container ledge))
      "Jem and Nia cut the stems short enough to stand up in the pocket tin."
    (and (= place vase) (= container window))
      "Jem kept the stems long and spread them out in the tall jug by the window."
    True "The stems are still long enough for either arrangement."))

(setv DifferentLengths
  (connected-story
    "The Different Lengths" home.id
    "You're Nia Gray. Meg has cut the last three stems off the tall plant before the rain beats them down. She says you can take them across to Jem. You were thinking of a small vase you could bring with the flowers. She had pictured them long enough to stand in a jug. Neither of you has found a polite way to tell the other why their idea won't fit."
    "Give Jem the three stems and work out how they should sit in the room."
    {"set-the-short-stems" #("three-stems-in-a-tin" "Jem sets the tin by the note to remind them where to put it next time. You can see Titch above it, one leg tucked up. From here the tall flowers did look different. You ask Jem to tell you when they change again.")
     "spread-the-long-stems" #("the-window-can-still-be-seen" "You count the gaps with Jem. Through one you can see a house number. Through the top gap you can see a bird on the gutter. Jem says they'll leave those two spaces just as they are.")}
    #((Beat "lend-the-boat" "use-a-weight-on-the-paper" meg.id
        (+ "Meg opens her " (book.attribute "hue" period) " notebook at a page where the old sums have rubbed off. "
           "It wants to close. You lend her the wooden boat from your shelf if she keeps it off the wet ends. "
           "She puts it broadside on the corner. “A boat on a dry page,” you say. “That's backwards and you know it.”")
        "Nia lent Meg the toy boat to hold open the measuring page."
        :reveal #(#(boat.id book.id)) :pattern "lend the toy boat to ?thing")
      (Beat "measure-the-stems" "borrow-the-stem-gauge" meg.id
        (+ "Meg lends you her " (gauge.attribute "base" period) " stem gauge and puts her pencil beside your thumb. "
           "You line up one stem with the mark she uses for a high jug. Then you make a thumbprint in the notebook at the length that would suit your pocket tin. "
           "Meg sends the pencil along with both marks on a little slip. “Keep the gauge, too. Jem can tell you what their own table looks like.”")
        "Nia measured long and short options and borrowed Meg's gauge and pencil."
        :after #("lend-the-boat") :reveal #(#(gauge.id "pack") #(pencil.id "pack") #(slip "pack"))
        :pattern "ask ?thing to show both stem lengths")
      (Beat "pack-the-two-options" "take-both-vases-in-mind" meg.id
        (+ "You take the boat off Meg's notebook and put it back. You wrap the cut ends in a piece of wet paper and leave the tops just outside the flap of the "
           (satchel.attribute "hue" period) " satchel. Your empty pocket tin fits beside the stems. Meg uses her keys to let you both out. "
           "“Mind the drop at the gate,” she says, pulling down the brim of your rain hat for you. She hangs up her keys again and waits beside the door.")
        "Nia returned her boat to its shelf and packed the stems and tin before going out."
        :after #("measure-the-stems") :reveal #(#(boat.id toy-shelf) #(hat.id "pack") #(satchel.id "pack")
                                              #(tin.id satchel.id) #(stems satchel.id) #(keys.id hook))
        :pattern "pack the stems with ?thing")
      (Beat "let-jem-finish" "wait-for-titch" jem.id
        (+ "Jem raises a finger at the door. They have their "
           (scoop.attribute "base" period) " scoop level and Titch is listening. "
           "Jem tips the scoop into the feed dish and returns it to its shelf. When the finch goes back up onto the perch, they nod you in. "
           "“Let me see how long they are before you unfold the wet bit.”")
        "Jem fed Titch with the seed scoop and put the scoop back before Nia showed them the stems."
        :after #("pack-the-two-options") :carry #(satchel.id) :reveal #(#(scoop.id seed-shelf) #(stems "pack"))
        :pattern "wait for ?thing to feed titch")
      (Beat "check-the-two-spots" "compare-the-views" jem.id
        "You hold the stems beside the low ledge, then over the tall jug. Straight across the jug they fill the view out. If you rest them wide against its rim, there are gaps from Jem's chair. The short stems would fit by their cup where you can see them up close. “Whichever you choose,” Jem says, “leave me a little room to look through.”"
        "Jem and Nia checked the low ledge and the tall jug from Jem's own chair."
        :after #("let-jem-finish") :carry #(gauge.id slip)
        :pattern "check both flower spots with ?thing")
      (Beat "choose-the-tin" "ask-to-cut-the-stems" jem.id
        "You set the pocket tin on the table and use Meg's gauge to show where the stems should end. Jem cuts one. You try it in the tin before they cut the next two. With a little water in it, the tin is heavy enough to stay up. You ask Jem to keep the tin until the flowers go over."
        "Jem trimmed the stems to the low height and Nia lent them her pocket tin."
        :after #("check-the-two-spots") :group "vase" :carry #(satchel.id stems)
        :reveal #(#(stems tin.id) #(tin.id jem.id)) :pattern "ask ?thing to cut the stems to the short mark")
      (Beat "set-the-short-stems" "place-the-short-vase" ledge
        "Jem sets the tin on the low ledge. On Meg's slip you draw the low ledge and put a little circle where Jem's cup goes. You leave the slip under the tin. You'll bring the gauge and pencil back to Meg so she can see which length you picked."
        "Jem kept the tin on the ledge, and Nia recorded the short arrangement."
        :after #("choose-the-tin") :carry #(gauge.id pencil.id slip)
        :reveal #(#(tin.id ledge) #(slip ledge)) :pattern "place the pocket tin on ?thing")
      (Beat "choose-the-jug" "keep-the-stems-long" jem.id
        "You ask to try the three stems long, and turn the last one so the flower faces the room. Jem sets the tall jug at the window. “Move it half a cup to the left,” they say from the chair. You try that before you slide the stems apart. Your empty pocket tin is still dry in the satchel."
        "Nia and Jem used the full length of the stems and kept the pocket tin empty."
        :after #("check-the-two-spots") :group "vase" :carry #(stems)
        :reveal #(#(stems vase) #(vase window)) :pattern "ask ?thing to keep the stems long")
      (Beat "spread-the-long-stems" "open-the-gaps" window
        "From Jem's chair you ask for one small change to the stem on the left. Jem turns it and waits for your nod. With Meg's pencil you draw the gap on the slip and leave it where Jem can see which stems to turn if they settle."
        "Jem and Nia spread the long stems so there was room to see out of the window."
        :after #("choose-the-jug") :carry #(gauge.id pencil.id slip)
        :reveal #(#(slip window)) :pattern "record the gaps by ?thing"))
    :rooms [home.id cross.id avenue.id jem-home.id]
    :cast {meg.id home.id jem.id jem-home.id finch.id perch}
    :props {gauge.id hook book.id desk pencil.id desk keys.id hook boat.id toy-shelf satchel.id hook
            tin.id toy-shelf hat.id hook scoop.id seed-shelf seed-shelf jem-home.id perch jem-home.id
            hook home.id desk home.id toy-shelf home.id ledge jem-home.id window jem-home.id
            stems desk slip None vase jem-home.id}
    :local {hook (Entity "feature" "the hook by Meg's door" #("hook") "Meg keeps her tools and keys near the door.")
            desk (Entity "feature" "Meg's desk" #("desk") "The light falls across a working notebook.")
            toy-shelf (Entity "feature" "Nia's shelf" #("shelf") "There is a clear spot for the boat beside a tin.")
            seed-shelf (Entity "feature" "Titch's seed shelf" #("seed shelf") "The scoop belongs beside the tin of seed.")
            perch (Entity "feature" "Titch's perch" #("perch") "The finch can see movement at the door from up here.")
            ledge (Entity "feature" "the low ledge" #("ledge") "A flat place just beside Jem's chair.")
            window (Entity "feature" "the wide windowsill" #("window") "A place for a jug if you leave room to look past it.")
            stems (Entity "item" "the three flower stems" #("stems" "flowers") "Three pale flowers cut just before a bout of rain.")
            slip (Entity "item" "the measuring slip" #("plan" "slip") "Meg's two marks leave room for Nia's drawing.")
            vase (Entity "item" "the tall jug" #("jug") "The rim is wide enough to spread the stems out.")}
    :aliases {meg.id #("meg" "mum") jem.id #("jem")}
    :fixtures [gauge.id book.id pencil.id keys.id boat.id satchel.id tin.id hat.id scoop.id stems slip vase]
    :open-holders {hook "on" desk "on" book.id "on" toy-shelf "on" seed-shelf "on" perch "on"
                   ledge "on" window "on" tin.id "in" vase "in" satchel.id "in"}
    :answers {"how long did we cut the stems" height-answer
              "where is my boat" (fn [world] (at-item world boat.id))
              "where is my pocket tin" (fn [world] (at-item world tin.id))
              "where is titch's seed scoop" (fn [world] (at-item world scoop.id))
              "where is meg's stem gauge" (fn [world] (at-item world gauge.id))
              "where is the measuring slip" (fn [world] (at-item world slip))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check DifferentLengths
    {"set-the-short-stems" [["How long did we cut the stems?" "short enough to stand up in the pocket tin"]
                            ["Where is my boat?" "on Nia's shelf"]
                            ["Where is my pocket tin?" "on the low ledge"]
                            ["Where is Titch's seed scoop?" "on Titch's seed shelf"]
                            ["Where is Meg's stem gauge?" "You're carrying"]
                            ["Where is the measuring slip?" "on the low ledge"]]
     "spread-the-long-stems" [["How long did we cut the stems?" "kept the stems long"]
                             ["Where is my boat?" "on Nia's shelf"]
                             ["Where is my pocket tin?" "in Nia's satchel"]
                             ["Where is Titch's seed scoop?" "on Titch's seed shelf"]
                             ["Where is Meg's stem gauge?" "You're carrying"]
                             ["Where is the measuring slip?" "on the wide windowsill"]]}))
