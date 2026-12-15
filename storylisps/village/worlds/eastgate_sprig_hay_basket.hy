"A rabbit with paper ears and two errands on Gravel Cross."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "eastgate-sprig-hay-basket")
      bina (v.fact "bina-gray")
      nia (v.fact "nia-gray")
      meg (v.fact "meg-gray")
      sprig (v.fact "eastgate-sprig")
      home (v.fact "eastgate-27-gravel-cross")
      street (v.fact "gravel-cross")
      stand "sprig-bell-stand"
      rack "sprig-bell-rack"
      notice "sprig-bell-notice"
      cloth "sprig-bell-cloth"
      paint "sprig-bell-paint")

(assert (= (basket.one "owner") bina.id))
(assert (= (basket.one "used-with") sprig.id))
(assert (and (= (basket.attribute "base") "reed")
             (= (get basket.fields "state") "ready")
             (get basket.fields "portable")))
(assert (and (basket.allowed? "take" bina.id)
             (basket.allowed? "shift" bina.id)
             (basket.allowed? "lend" bina.id)))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)
             (= (get bina.fields "pronouns") "she")
             (= (get nia.fields "pronouns") "she")
             (= (get meg.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("eastgate-sprig-hay-basket" "bina-gray" "nia-gray"
                     "meg-gray" "eastgate-sprig" "eastgate-27-gravel-cross"
                     "gravel-cross"))

(defn basket-place [w]
  (at-item w basket.id))

(defn notice-place [w]
  (at-item w notice))

(defn paint-state [w]
  (cond
    (in "wipe-edge" w.story)
      "You wiped the paint from the basket's edge with Meg's cloth."
    (in "show-paint" w.story)
      "A little paint is on the basket's edge. Bina has asked you to wipe it."
    (in "hear-joke" w.story)
      "Bina hasn't pressed the painted side of the notice against the basket."
    True
      "The folded notice is in the basket. Bina hasn't touched its painted side."))

(defn choice-state [w]
  (cond
    (in "choose-hay" w.story)
      "You chose to help Bina get the hay home before the bell."
    (in "choose-notice" w.story)
      "You chose to hang Meg's notice before the bell."
    (in "compare-errands" w.story)
      "Bina and Meg are waiting for your choice; neither errand has moved yet."
    True
      "You haven't chosen which errand should go first."))

(defn bell-state [w]
  (cond
    (in "carry-hay" w.story)
      "The bell sounded as Bina came back outside. The notice was still on the stand."
    (in "hang-notice" w.story)
      "The bell sounded as you finished hanging the notice. The basket was still on the stand."
    True
      "The bell has not sounded during this visit."))

(defn rabbit-state [w]
  (if (in "carry-hay" w.story)
      "Bina went inside with the basket. She says she saw Sprig start to eat."
      "Sprig is inside at home. Bina has not taken the basket in during this visit."))

(defn joke-state [w]
  (if (in "hear-joke" w.story)
      "Nia folded the notice into rabbit ears and set it in the basket. She has since unfolded it onto the stand."
      "Two paper ears are sticking out of the hay basket; Nia is trying not to laugh."))

(setv story-type
  (connected-story
    "Sprig's Ears Before the Bell"
    street.id
    "A pair of white rabbit ears rises out of Bina's blue hay basket. ‘Sprig!’ she cries, and takes a quick step toward it. Nia's face goes red as she tries not to laugh. Meg has a cloth over one arm and is looking toward a small notice rack. The basket rests on a stand outside 27 Gravel Cross; Sprig is indoors."
    "Find out what is in the basket, then decide which of two errands can be done before the bell."
    {"hay-end" #("hay-home" "The basket is indoors with Sprig. The notice waits on the stand for Meg.")
     "notice-end" #("notice-hung" "The notice is on the rack. Bina's basket waits on the stand outside.")}
    #(
      (Beat "hear-joke" "hear-joke" nia.id
        "Nia gives up and laughs. ‘It isn't Sprig. It's ears for the basket!’ She unfolds the paper and sets it on the stand beside the basket. Bina puts a hand over her eyes, then laughs too. The paper has a painted side underneath. Meg reaches for it, stops, and asks Nia whether she used the notice meant for the rack."
        "Nia unfolded the joke and put the notice on the stand."
        :reveal #(#(notice stand))
        :pattern "hear the joke from ?thing")

      (Beat "show-paint" "show-paint" bina.id
        "Bina thinks the side against the stand is dry. To show you the lettering, she lifts the notice and rests its painted edge against the basket. A blue mark comes away on the reed. ‘Oh. That was the wrong side,’ she says. She puts the notice back on the stand and asks you to wipe the basket with Meg's cloth before it goes home."
        "Bina's mistake left paint on the basket's edge."
        :after #("hear-joke")
        :reveal #(#(paint basket.id))
        :pattern "show the paint to ?thing")

      (Beat "wipe-edge" "wipe-edge" basket.id
        "You take the cloth Meg offers and wipe along the round edge. The blue mark comes away on the cloth; the reed beneath it is dry. Meg takes the cloth back and folds the marked part inward. Bina turns the basket a little to see the edge. ‘That'll do,’ she says. The hay and the basket stay on the stand."
        "You wiped the paint from the basket."
        :after #("show-paint")
        :reveal #(#(paint None))
        :pattern "wipe the edge of ?thing")

      (Beat "hear-bell-plan" "hear-bell-plan" meg.id
        "Meg points down the street. ‘People are coming for the flowers at the bell. This notice tells them where to wait.’ She wants it on the rack before they arrive, not folded among the hay. Bina has a reason to be listening for the same bell: she meant to have Sprig's hay indoors by then. Meg's voice is soft, but her finger stays on the rack."
        "Meg explained when the flower notice is needed."
        :after #("hear-joke")
        :pattern "ask ?thing about the bell")

      (Beat "compare-errands" "compare-errands" bina.id
        "Bina looks from the clean basket to the notice. ‘I can take the hay in now, but I'll hear the bell on my way back. Or you can hang the notice now, and I'll take the hay in afterward.’ The notice needs its corners tied to the rack; that takes time too. Nia says, ‘My ears made both jobs later. You choose what goes first.’"
        "Bina offered two orders for the errands."
        :after #("wipe-edge" "hear-bell-plan")
        :pattern "compare the errands with ?thing")

      (Beat "choose-hay" "choose-hay" bina.id
        "You choose the hay first. Bina nods and puts her hand near the basket without lifting it. ‘I'll go straight in and come back to tell you what Sprig does.’ Meg looks at the notice, then leaves it where Nia set it. She can hang it after the bell, though the first people may have to ask her where to wait."
        "You chose the hay first; the basket and notice have not moved."
        :after #("compare-errands")
        :group "errand-order"
        :pattern "choose hay first with ?thing")

      (Beat "carry-hay" "carry-hay" bina.id
        "At your signal, Bina picks up her basket and carries it through the door. You stay on Gravel Cross with Meg and Nia. After a little while Bina comes back out, leaving the basket inside beside Sprig. The bell sounds as the door closes behind her. The notice is still on the stand, its painted side up in the light."
        "Bina took the basket indoors before the bell."
        :after #("choose-hay")
        :reveal #(#(basket.id home.id))
        :pattern "send the hay home with ?thing")

      (Beat "hear-rabbit" "hear-rabbit" bina.id
        "‘Sprig came over when I set the basket down,’ Bina says. ‘It took a bite and went on eating.’ She smiles, rubbing a little hay from her sleeve. You could not see that from the street; she is telling you what she saw inside. Nia asks whether Sprig had paper ears too. ‘Only its own,’ Bina says, and Nia laughs."
        "Bina reported seeing Sprig begin to eat."
        :after #("carry-hay")
        :pattern "hear about sprig from ?thing")

      (Beat "notice-waits" "notice-waits" meg.id
        "A passerby slows near the rack, finds no notice there, and asks Meg where the flowers will be. Meg points the way. ‘I can tell people for now,’ she says. She touches one corner of the paper on the stand but does not take it yet. ‘I'll hang this when I have a moment. The first person had to ask instead of reading it.’"
        "Meg gave directions while her notice waited."
        :after #("carry-hay")
        :pattern "meet the late notice with ?thing")

      (Beat "hay-end" "hay-end" nia.id
        "Nia peers at the empty place on the stand where the basket was. ‘Real ears next time,’ she says, then considers it. ‘No. Maybe a paper hat for me instead.’ Bina tells her she can fold one from another sheet. Meg stays beside the waiting notice, ready to point the next person toward the flowers until she can hang it."
        "Nia saw the clear place where the basket had been."
        :after #("hear-rabbit" "notice-waits")
        :pattern "finish the hay errand with ?thing")

      (Beat "choose-notice" "choose-notice" bina.id
        "You choose the notice first. Bina looks toward her door, then nods. ‘Sprig can wait a little. I'll take the basket in after the bell.’ She leaves her hand beside the basket rather than picking it up. Meg holds out the loose ends of the cord on the rack, and Nia offers to keep the paper from folding back into ears."
        "You chose the notice first; the basket and notice have not moved."
        :after #("compare-errands")
        :group "errand-order"
        :pattern "choose the notice first with ?thing")

      (Beat "hang-notice" "hang-notice" rack
        "You lift the notice from the stand. Nia holds its lower corners while you tie the upper corners to the rack. The paper opens flat, with Meg's painted words facing the street. As you pull the second knot tight, the bell sounds. Bina's blue basket is still on the stand; she has not yet carried the hay through her door."
        "You hung the notice before the bell."
        :after #("choose-notice")
        :reveal #(#(notice rack))
        :pattern "hang the notice on ?thing")

      (Beat "read-notice" "read-notice" meg.id
        "A passerby stops at the rack, reads the notice, and goes toward the flowers without asking Meg the way. Meg watches until the person has turned the corner. ‘That is just what I wanted it to do,’ she says. One corner of the paper lifts in the breeze, then settles against the rack. Nia checks the knot you tied."
        "A passerby read Meg's notice."
        :after #("hang-notice")
        :pattern "watch the reader with ?thing")

      (Beat "hay-waits" "hay-waits" bina.id
        "Bina rests her fingers on the basket's firm grip. ‘I wanted the hay inside by the bell. It isn't there yet.’ She glances at the door and then at the notice. She has not been inside to see what Sprig is doing now. ‘I'll take the basket in next,’ she says. For the moment it remains on the stand beside you."
        "Bina's basket is still outside after the bell."
        :after #("hang-notice")
        :pattern "hear about the waiting hay from ?thing")

      (Beat "notice-end" "notice-end" nia.id
        "Nia stands back to read the notice from the street. ‘The ears were better for a joke,’ she says, ‘but the words are better this way up.’ Meg smiles and holds the lower edge while Nia gives the knot another gentle tug. Bina is ready to carry her basket inside; she leaves it on the stand while Nia steps clear."
        "The notice remains on the rack; the basket remains on the stand."
        :after #("read-notice" "hay-waits")
        :pattern "finish the notice errand with ?thing")

      (Beat "basket-story" "basket-story" bina.id
        "Bina traces an oval in the air with one finger. ‘The basket is mine. I brought it out from the shelf at home with the hay ready for Sprig.’ The blue reed has a plain face and a round edge. ‘It's light, but the grip is good,’ she adds. ‘I can carry it myself when it's time to go in.’"
        "Bina described her basket and where she had kept it."
        :after #("hear-joke")
        :pattern "ask ?thing about her basket")

      (Beat "ears-story" "ears-story" nia.id
        "‘I only meant Bina to see the ears for a moment,’ Nia says. She shows you the folds she made in the air, pressing her hands together and opening them like a rabbit's ears. ‘I thought she'd know it was paper straight away.’ Bina says the shape made her think the ears were real. Nia grins, then admits that Meg's notice was a bad choice for the joke."
        "Nia explained how she folded the ears."
        :after #("hear-joke")
        :pattern "ask ?thing how she made the ears")

      (Beat "flower-story" "flower-story" meg.id
        "Meg describes the flowers with her hands: long stems in one arm, a low bunch in the other. ‘I want people to come to the right place without having to search up and down the street.’ The notice gives them that direction. She likes making the flower arrangements more than answering the same question over and over, though she can do either."
        "Meg explained why the notice matters to her."
        :after #("hear-bell-plan")
        :pattern "ask ?thing about the flowers")

      (Beat "sprig-story" "sprig-story" bina.id
        "‘Sprig is shy,’ Bina says. ‘It knows me, and I like to give it time to come close.’ She holds two fingers apart to show the length of its ears, then makes them a little longer when Nia objects. Neither can see Sprig from the street. Bina is describing the rabbit she knows, not claiming to see what it is doing indoors now."
        "Bina described Sprig without claiming to see indoors."
        :after #("hear-joke")
        :pattern "ask ?thing about sprig")

      (Beat "paint-story" "paint-story" nia.id
        "Nia points to the edge where the paint came off the notice earlier. ‘I thought the painted side was dry too. I folded it with the words on the inside so the ears would be white.’ She rubs her thumb and finger together. ‘Next time I'll ask for a sheet nobody needs.’ Meg says a sheet from her bag would have been fine."
        "Nia explained what she had thought about the paint."
        :after #("show-paint")
        :pattern "ask ?thing about the paint")

      (Beat "test-rack" "test-rack" rack
        "You tap the wooden rail. The rack gives a little rattle but stays upright. Meg shows you the two pieces of cord at its upper corners; a sheet tied there can face the street without covering either knot. Nia taps the other end and gets a lower sound. She tries to make a tune, but Meg catches her eye and she stops."
        "You tested the rack and found the strings."
        :after #("hear-bell-plan")
        :pattern "test the rail of ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {bina.id street.id nia.id street.id meg.id street.id}
    :props {basket.id stand
            stand street.id
            rack street.id
            notice basket.id
            cloth stand
            paint None}
    :local {
      stand (Entity "feature" "the small stand" #("stand")
              "A small stand outside 27 Gravel Cross, with room for a basket and a sheet of paper.")
      rack (Entity "feature" "the notice rack" #("rack" "notice rack")
             "A wooden rack beside the public street, with a cord at each upper corner.")
      notice (Entity "feature" "the flower notice" #("notice" "flower notice")
               "Meg's paper notice has painted words on one side.")
      cloth (Entity "feature" "Meg's cloth" #("cloth")
              "A soft cloth Meg brought outside.")
      paint (Entity "feature" "the blue paint mark" #("paint mark")
              "A little blue paint from the notice.")
    }
    :fixtures [basket.id stand rack notice cloth paint]
    :open-holders {stand "on" rack "on" basket.id "in"}
    :aliases {bina.id #("bina") nia.id #("nia") meg.id #("meg")
              basket.id #("hay basket" "basket")}
    :answers {
      "where is the hay basket" basket-place
      "where is the notice" notice-place
      "what happened to the paint" paint-state
      "which errand comes first" choice-state
      "has the bell sounded" bell-state
      "what is sprig doing" rabbit-state
      "what was nias joke" joke-state}
    :village v))

(setv common
  #("hear the joke from nia"
    "show the paint to bina"
    "wipe the edge of hay basket"
    "ask meg about the bell"
    "compare the errands with bina"))

(setv hay-route
  #("choose hay first with bina"
    "send the hay home with bina"
    "hear about sprig from bina"
    "meet the late notice with meg"
    "finish the hay errand with nia"))

(setv notice-route
  #("choose the notice first with bina"
    "hang the notice on notice rack"
    "watch the reader with meg"
    "hear about the waiting hay from bina"
    "finish the notice errand with nia"))

(setv walkthroughs
  {"hay-end" (+ common hay-route)
   "notice-end" (+ common notice-route)})

(setv optional-walkthroughs
  {"hay-end"
   (+ common
      #("ask bina about her basket"
        "ask nia how she made the ears"
        "ask meg about the flowers"
        "ask bina about sprig"
        "ask nia about the paint"
        "test the rail of notice rack")
      hay-route)})
