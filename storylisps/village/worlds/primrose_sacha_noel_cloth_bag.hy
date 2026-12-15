"An afternoon's two errands meet a red cloth bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "sacha-noel-cloth-bag")
      sacha (v.fact "sacha-noel")
      arno (v.fact "arno-noel")
      farah (v.fact "farah-bakr")
      road (v.fact "primrose-road")
      home (v.fact "primrose-21-primrose-road")
      shop (v.fact "primrose-cake-shop"))

(assert (= (bag.one "owner") sacha.id))
(assert (and (= (bag.attribute "base") "cloth")
             (bag.allowed? "shift" sacha.id)))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get arno.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (shop.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("sacha-noel-cloth-bag" "sacha-noel" "arno-noel"
                     "farah-bakr" "primrose-road" "primrose-21-primrose-road"
                     "primrose-cake-shop")
      fish "bag-bell-paper-fish"
      parcel "bag-bell-cake-parcel"
      bottle "bag-bell-milk-bottle"
      tray "bag-bell-cake-tray"
      crate "bag-bell-milk-crate")

(defn bag-place [w]
  (at-item w bag.id))

(defn parcel-place [w]
  (at-item w parcel))

(defn bottle-place [w]
  (at-item w bottle))

(defn fish-place [w]
  (at-item w fish))

(defn waiting [w]
  (cond
    (in "cake-bell" w.story)
      "The milk bottle missed the noon handoff. It waits on the crate, with Arno's paper fish beside it."
    (in "milk-bell" w.story)
      "The cake parcel missed the noon handoff. It waits on the tray, with Arno's paper fish beside it."
    (in "choose-cake" w.story)
      "You chose the cake parcel for the bag. The milk will have to wait when noon comes."
    (in "choose-milk" w.story)
      "You chose the milk bottle for the bag. The cake will have to wait when noon comes."
    (in "fit-test" w.story)
      "The cake parcel and milk bottle are both outside the bag. You haven't chosen which goes first."
    True
      "No choice has been made. Sacha has the cake parcel and Farah has the milk bottle."))

(defn fit-result [w]
  (if (in "fit-test" w.story)
    "Sacha tried both together. The bottle tipped and the parcel's paper folded; Farah caught the bottle. They set the two things apart."
    "Sacha hasn't tried the two things together yet."))

(defn noon-state [w]
  (if (or (in "cake-bell" w.story) (in "milk-bell" w.story))
    "The noon bell has sounded. The thing left outside the bag missed this handoff."
    "The noon bell hasn't sounded yet."))

(setv story-type
  (connected-story
    "Arno's Fish and the Noon Bag"
    road.id
    "A paper fish jumps out of Sacha's red cloth bag. Sacha gives a little shout; Arno is holding the fish by its tail and trying not to laugh. Farah stands beside them with a milk bottle, while Sacha has a cake parcel under one arm. The shop clock is close to noon. Two errands need the one bag, and neither Farah nor Sacha wants to be late."
    "Help Sacha and Farah decide which errand gets the bag before noon."
    {"cake-end" #("cake-first" "The cake parcel is ready in the bag. The bottle waits on the crate for a later walk.")
     "milk-end" #("milk-first" "The milk bottle is ready in the bag. The cake parcel waits on the tray for a later walk.")}
    #(
      (Beat "fish-joke" "answer-fish" arno.id
        "Arno makes the paper fish bow. ‘It was having a swim in the bag,’ he says, and at last he laughs. Sacha presses a hand to their chest, then smiles too. ‘You could have told me before it looked at me.’ Arno keeps hold of the tail. Farah watches the shop clock and says, ‘A very good fish. We have a very short time.’"
        "Arno showed who was holding the paper fish."
        :pattern "answer the fish with ?thing")

      (Beat "deadline" "hear-deadline" farah.id
        "Farah sets her fingers around the neck of the bottle. ‘This milk needs to go to the kiosk. Sacha's parcel needs to go to the cake shop. We said we'd have a bag ready for the noon handoff.’ She looks from one to the other. ‘There's time to pack one before the bell. The other can go on a later walk, but it won't be there at noon.’"
        "Farah explained the two errands and the noon handoff."
        :after #("fish-joke")
        :pattern "hear the deadline from ?thing")

      (Beat "fit-test" "test-together" sacha.id
        "‘Maybe both will fit,’ Sacha says. They try the bottle beside the parcel in their bag. The bottle tips, and the paper folds against its side. Farah catches the bottle before it falls. Sacha sets the creased parcel on the tray; Farah sets the bottle in the crate. ‘I was wrong,’ Sacha says. ‘Not together, not like that.’"
        "The trial folded the parcel and left the two things on separate supports."
        :after #("deadline")
        :reveal #(#(parcel tray) #(bottle crate))
        :pattern "test both things with ?thing")

      (Beat "bag-agreement" "agree-bag" sacha.id
        "Sacha opens the red bag and shows you its plain cloth sides. ‘It's mine, and I brought it from home for the shop. I'll move it where you choose. Please help me pack it once it's there.’ They hold the bag by its firm grip. Farah nods toward the bottle, but waits for you to hear what Arno has noticed."
        "Sacha agreed to move their bag and let the visitor help pack it."
        :after #("fit-test")
        :pattern "agree how to use the bag with ?thing")

      (Beat "count-time" "count-time" arno.id
        "Arno points at the clock above the shop window. ‘The long hand's nearly there.’ He holds the fish still for once. ‘If you choose the cake, Farah's milk waits. If you choose the milk, Sacha's cake waits.’ Sacha doesn't hurry you with another question. Farah gives the crate a small tap, then takes her hand away."
        "Arno made the choice and its cost clear."
        :after #("bag-agreement")
        :pattern "count the time with ?thing")

      (Beat "choose-cake" "choose-cake" sacha.id
        "‘The cake first,’ you say. Sacha looks at Farah rather than reaching for the parcel. Farah lets out a breath. ‘All right. My bottle can wait here for the later walk, though I wanted it at the kiosk by noon.’ Sacha holds the empty bag ready. The parcel is still on the tray, and the bottle is still in the crate."
        "The visitor chose the cake; nothing has been packed yet."
        :after #("count-time") :group "noon-choice"
        :pattern "choose the cake with ?thing")

      (Beat "park-cake" "set-cake-bag" sacha.id
        "Sacha shifts their bag from their hand onto the cake tray, beside the paper parcel. They spread the mouth open so you can reach inside without catching the folded edge. The red cloth rests against the tray, its gray trim bright in the daylight. Farah moves the milk crate a little farther away with her foot; the bottle stays upright inside it."
        "Sacha placed their bag on the cake tray."
        :after #("choose-cake")
        :reveal #(#(bag.id tray))
        :pattern "set the cake bag with ?thing")

      (Beat "pack-cake" "pack-cake" sacha.id
        "You lift the parcel with both hands while Sacha holds the bag open. The folded corner catches for a moment; you turn the parcel and it slides inside. Sacha lets the cloth fall around it. ‘That's the shop one,’ they say softly. The parcel is visible in the open bag. Farah's bottle remains in the crate, outside it."
        "The visitor packed the cake parcel in Sacha's bag."
        :after #("park-cake")
        :reveal #(#(parcel bag.id))
        :pattern "pack the cake with ?thing")

      (Beat "cake-bell" "mark-milk-wait" farah.id
        "The shop clock sounds noon. Farah listens to the last note and looks at her bottle. ‘There goes my first chance,’ she says. Arno offers his fish, and she sets it beside the bottle in the crate. ‘Then this fish can wait with it.’ The paper tail lifts in the breeze. The packed cake stays in the bag on the tray."
        "Noon passed; Farah marked the waiting milk with Arno's fish."
        :after #("pack-cake")
        :reveal #(#(fish crate))
        :pattern "mark the waiting milk with ?thing")

      (Beat "cake-end" "finish-cake" sacha.id
        "Sacha checks that the cake parcel is resting flat inside the bag. ‘I'll take this in first,’ they say. Farah touches the crate and gives a disappointed smile. ‘And I'll come back for the milk. I did want it there at noon.’ Arno watches his fish lean against the bottle. For this moment, both things remain where everyone can see them."
        "The cake is ready first and the milk waits for a later walk."
        :after #("cake-bell")
        :pattern "finish the cake errand with ?thing")

      (Beat "choose-milk" "choose-milk" farah.id
        "‘The milk first,’ you say. Farah's face lights up, then she looks at Sacha. ‘Your cake will be late.’ Sacha glances at the folded paper and nods. ‘I wanted it in the shop by noon, but it can wait for the later walk.’ They still hold the empty bag. The bottle remains in the crate, and the parcel remains on the tray."
        "The visitor chose the milk; nothing has been packed yet."
        :after #("count-time") :group "noon-choice"
        :pattern "choose the milk with ?thing")

      (Beat "park-milk" "set-milk-bag" sacha.id
        "Sacha shifts their bag from their hand into the milk crate, beside the bottle. They open its mouth and smooth the cloth across the bottom. ‘There's room for the bottle on its own,’ they say. You can reach it without lifting the crate. Farah steadies the crate while Sacha lets go of the bag. The cake parcel stays on the tray."
        "Sacha placed their bag in the milk crate."
        :after #("choose-milk")
        :reveal #(#(bag.id crate))
        :pattern "set the milk bag with ?thing")

      (Beat "pack-milk" "pack-milk" farah.id
        "Farah holds the bag open while you lift the bottle by its middle and set it inside. Its glass makes a small sound against the crate before the cloth settles around it. ‘There,’ Farah says. ‘One bottle, standing up.’ You can still see the neck above the bag. The cake parcel is on the tray, with its folded corner showing."
        "The visitor packed the milk bottle in Sacha's bag."
        :after #("park-milk")
        :reveal #(#(bottle bag.id))
        :pattern "pack the milk with ?thing")

      (Beat "milk-bell" "mark-cake-wait" sacha.id
        "The shop clock sounds noon. Sacha looks at the parcel and waits for the last note. ‘That was when I wanted it inside,’ they say. Arno offers his paper fish. Sacha lays it beside the parcel on the tray, with its nose pointing toward the shop. ‘You can keep the cake company.’ The packed milk stays in the bag in the crate."
        "Noon passed; Sacha marked the waiting cake with Arno's fish."
        :after #("pack-milk")
        :reveal #(#(fish tray))
        :pattern "mark the waiting cake with ?thing")

      (Beat "milk-end" "finish-milk" farah.id
        "Farah checks that the bottle is standing in the bag. ‘I'll take this to the kiosk first,’ she says. Sacha looks at the tray. ‘I'll bring the cake in on the later walk. I wish it had made noon.’ Arno bends close to his fish and asks it to watch the parcel. For this moment, both things remain where everyone can see them."
        "The milk is ready first and the cake waits for a later walk."
        :after #("milk-bell")
        :pattern "finish the milk errand with ?thing")

      (Beat "fish-story" "hear-fish-story" arno.id
        "‘I folded it myself,’ Arno says. He points out the paper eye and the tail, which has one side longer than the other. ‘I wanted Sacha to think something was moving in the bag. I didn't want them to drop it.’ He looks at Sacha's face, then adds, ‘Next time I'll make the fish say hello before it jumps.’"
        "Arno explained the fish and his joke."
        :after #("fish-joke")
        :pattern "hear the fish story from ?thing")

      (Beat "farah-work" "hear-kiosk" farah.id
        "Farah speaks with warmth about the milk kiosk at Rose Bend. ‘I'm taking this bottle that way. I don't want the person waiting for it to keep looking down the road.’ She gives a quick smile. ‘I know Sacha has someone waiting too. That's why I asked you to help us decide, instead of saying my errand must come first.’"
        "Farah explained why she wanted the milk first."
        :after #("deadline")
        :pattern "hear about the kiosk from ?thing")

      (Beat "bag-story" "hear-bag-story" sacha.id
        "‘The bag usually hangs on a hook at home,’ Sacha says. ‘I brought it out myself for the shop. It's light, and I like how its grip sits in my hand.’ They touch the gray trim. ‘Arno found it before I came out. I thought he was only looking at the cloth. I didn't see his fish until it jumped.’"
        "Sacha described their bag and how it came outside."
        :after #("fish-joke")
        :pattern "hear about the cloth bag from ?thing")

      (Beat "arno-clock" "hear-clock" arno.id
        "Arno points toward the shop clock. ‘I can hear it better when everyone stops talking,’ he says. He goes quiet for a moment, then whispers, ‘I like the sound, but I don't like making Farah or Sacha wait.’ He looks at each of them. ‘Could the fish sit with the one that has to wait? Then it wouldn't be waiting alone.’"
        "Arno offered his fish to keep the waiting thing company."
        :after #("deadline")
        :pattern "hear the clock with ?thing")

      (Beat "farah-paper" "hear-paper" farah.id
        "Farah points to the parcel's folded corner. ‘When we tried both, I saw the bottle lean into the paper. I caught the bottle, but Sacha had to pull the parcel free.’ She rubs her thumb against her hand. ‘I thought a light bottle would be easy to squeeze in. I didn't think about what the glass would do to the paper.’"
        "Farah described what she saw during the failed fit."
        :after #("fit-test")
        :pattern "hear about the folded paper from ?thing")

      (Beat "shop-story" "hear-shop-story" sacha.id
        "Sacha looks toward the cake shop window. ‘I help manage the shop, so I wanted to bring the parcel in by noon. There's cake inside, wrapped in paper.’ They smile at Arno. ‘The fish doesn't have to come into the shop too. It has already had a very good morning, even if it did make me jump.’"
        "Sacha explained their connection to the cake shop."
        :after #("deadline")
        :pattern "hear about the shop from ?thing")
    )
    :rooms [road.id home.id shop.id]
    :closed [home.id]
    :cast {sacha.id road.id arno.id road.id farah.id road.id}
    :props {bag.id sacha.id fish arno.id parcel sacha.id bottle farah.id
            tray road.id crate road.id}
    :local {
      fish (Entity "feature" "paper fish" #("fish")
        "A folded paper fish with an eye and an uneven tail.")
      parcel (Entity "feature" "cake parcel" #("parcel")
        "A paper parcel of cake. One corner of the paper is folded.")
      bottle (Entity "feature" "milk bottle" #("bottle")
        "A glass milk bottle with a narrow neck.")
      tray (Entity "feature" "cake tray" #("tray")
        "A tray outside the shop, with room for a parcel and a small bag.")
      crate (Entity "feature" "milk crate" #("crate")
        "A crate on the street, with room for a bottle and a small bag.")}
    :fixtures [bag.id fish parcel bottle tray crate]
    :open-holders {bag.id "in" tray "on" crate "in"}
    :aliases {sacha.id #("sacha") arno.id #("arno") farah.id #("farah")
              bag.id #("bag" "cloth bag")}
    :answers {"where is sachas bag" bag-place
              "where is the cake parcel" parcel-place
              "where is the milk bottle" bottle-place
              "where is the paper fish" fish-place
              "what is waiting" waiting
              "what happened when they tried both" fit-result
              "has noon passed" noon-state}
    :village v))

(setv common
  #("answer the fish with arno"
    "where is sachas bag"
    "hear the deadline from farah"
    "where is sachas bag"
    "test both things with sacha"
    "where is sachas bag"
    "agree how to use the bag with sacha"
    "where is sachas bag"
    "count the time with arno"
    "where is sachas bag"))

(setv cake-route
  #("choose the cake with sacha"
    "where is sachas bag"
    "set the cake bag with sacha"
    "where is sachas bag"
    "pack the cake with sacha"
    "where is sachas bag"
    "mark the waiting milk with farah"
    "where is sachas bag"
    "finish the cake errand with sacha"))

(setv milk-route
  #("choose the milk with farah"
    "where is sachas bag"
    "set the milk bag with sacha"
    "where is sachas bag"
    "pack the milk with farah"
    "where is sachas bag"
    "mark the waiting cake with sacha"
    "where is sachas bag"
    "finish the milk errand with farah"))

(setv walkthroughs
  {"cake-end" (+ common cake-route)
   "milk-end" (+ common milk-route)})

(setv optional-walkthroughs
  {"cake-end"
    (+ common
       #("hear the fish story from arno"
         "hear about the kiosk from farah"
         "hear about the cloth bag from sacha"
         "hear the clock with arno"
         "hear about the folded paper from farah"
         "hear about the shop from sacha")
       cake-route)
   "milk-end"
    (+ common
       #("hear the clock with arno"
         "hear about the cloth bag from sacha"
         "hear about the shop from sacha"
         "hear about the kiosk from farah"
         "hear the fish story from arno"
         "hear about the folded paper from farah")
       milk-route)})
