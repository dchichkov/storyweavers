"A lesson across a screen on Rose Bend."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "tari-day-cloth-bag")
      tari (v.fact "tari-day")
      dian (v.fact "dian-webb")
      home (v.fact "primrose-27-rose-bend")
      road (v.fact "rose-bend")
      screen "tari-gap-screen"
      near "tari-gap-near-mat"
      far "tari-gap-far-patch"
      tray "tari-gap-low-tray"
      cord "tari-gap-cord"
      arrow "tari-gap-paper-arrow")

(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.one "owner") tari.id)
             (bag.allowed? "shift" tari.id)))
(assert (= (get tari.fields "pronouns") "he"))
(assert (and (= (get dian.fields "pronouns") "she")
             (= (dian.attribute "voice") "quiet")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("tari-day-cloth-bag" "tari-day" "dian-webb"
                     "primrose-27-rose-bend" "rose-bend"))

(defn tray-place [w]
  (at-item w tray))

(defn bag-place [w]
  (+ (at-item w bag.id)
     (if (= (.get w.positions bag.id) tray)
       (+ " " (tray-place w))
       "")))

(defn arrow-place [w]
  (+ (at-item w arrow)
     (if (= (.get w.positions arrow) tray)
       (+ " " (tray-place w))
       "")))

(defn first-try [w]
  (cond
    (in "flick-arrow" w.story)
      "Tari couldn't reach the bag. Then you sent the paper arrow over the screen instead of marking the gap; it landed on the tray."
    (in "try-reach" w.story)
      "Tari leaned over the screen but couldn't reach the bag. It stayed on the tray."
    True
      "Tari hasn't tried to reach the bag yet."))

(defn lesson-state [w]
  (cond
    (in "adapt-lesson" w.story)
      "Dian changed the lesson: first find a way for both the bag and the arrow to come back, then use the way you choose."
    (in "flick-arrow" w.story)
      "Dian saw the arrow land beyond the screen. She hasn't given the next part of the lesson yet."
    (in "invite-dian" w.story)
      "Dian asked you to use the paper arrow to mark the gap, not to send it over the screen."
    True
      "Dian hasn't started her lesson yet."))

(defn choice-state [w]
  (cond
    (in "choose-cord" w.story)
      "You chose the cord. Tari agreed to leave the bag on the tray while you draw it back."
    (in "choose-round" w.story)
      "You chose the way round. Tari agreed to go round and lift his bag himself."
    (in "compare-ways" w.story)
      "Dian has shown you two ways, but you haven't chosen one."
    True
      "No way has been chosen."))

(defn permission-state [w]
  (if (in "ask-shift" w.story)
    "Tari agreed that you may draw the tray by its cord, with his bag left on it. If he goes round, he will lift the bag himself."
    "Tari owns the bag. He hasn't yet agreed to either way of moving it."))

(setv story-type
  (connected-story
    "Dian's Arrow Across Rose Bend"
    road.id
    "Thump. Tari's blue cloth bag slips from his wrist onto a low tray on the far side of a screen. He has brought the bag out from home for a shop trip. The screen is long enough that he cannot simply step past its end. Dian stands beside him, looking through the slats. A paper arrow and the end of a cord lie on a mat near your feet."
    "Learn from Dian and help Tari get his bag back, either on its tray or in his own hand."
    {"cord-end" #("tray-near" "The tray, with the bag and arrow on it, rests on the near mat.")
     "round-end" #("bag-in-hand" "Tari holds his bag. The arrow is on the near mat, and the tray remains beyond the screen.")}
    #(
      (Beat "try-reach" "test-reach" tari.id
        "Tari leans over the screen, his hair falling forward. His fingers stop well short of the tray. He stretches once more, then drops back onto his heels. ‘That's a long way for a bag so small,’ he says, with a quick laugh. The bag doesn't move. Dian watches the space beneath the screen instead of asking him to stretch again."
        "Tari tried to reach the bag and fell short."
        :pattern "try the bag with ?thing")

      (Beat "invite-dian" "invite-lesson" dian.id
        "Dian speaks so quietly that Tari's laugh stops as he listens to her. ‘Would you be my learner for a minute? Use that paper arrow to show me where the gap is.’ She points to the mat, not to the tray. Tari stands back to give you room. The screen lets light through its slats, but the tray is still too far away to reach."
        "Dian invited the visitor to mark the gap."
        :after #("try-reach")
        :pattern "invite ?thing to teach")

      (Beat "flick-arrow" "flick-marker" screen
        "You flick the paper arrow up, hoping to point out the gap from the other side. It sails over the screen and lands on the tray beside the blue bag. For a moment no one speaks. Then Tari says, ‘Now there are two things over there.’ Dian bends to see through one of the slats. ‘Yes,’ she says. ‘That changes what I'll show you.’"
        "The visitor's first marker try sent the arrow onto the far tray."
        :after #("invite-dian")
        :reveal #(#(arrow tray))
        :pattern "flick the arrow past ?thing")

      (Beat "adapt-lesson" "adapt-lesson" dian.id
        "Dian crouches by the screen. ‘I was going to ask you to mark the gap before we moved anything. Now let's find a way to get your arrow back too.’ Through the slats she shows you the low tray and the cord tied to it. The cord passes under the screen. Its loose end lies on the near mat, within reach."
        "Dian changed her lesson after seeing where the arrow landed."
        :after #("flick-arrow")
        :pattern "hear the new lesson from ?thing")

      (Beat "ask-shift" "ask-bag-shift" tari.id
        "Tari looks at his bag through the slats. ‘It's mine. You may pull the tray by the cord, but please leave the bag on it. Or I can walk round and lift the bag myself.’ He presses a hand to the screen, thinking about its length. ‘I brought it out ready for the shop. I'd rather not leave it over there.’"
        "Tari agreed to a tray pull or to lifting his own bag."
        :after #("adapt-lesson")
        :pattern "ask ?thing about moving his bag")

      (Beat "compare-ways" "compare-ways" dian.id
        "Dian points first to the cord and then along the screen. ‘The tray is low enough to pass under. Pull its cord and the bag and arrow can travel together. Or Tari can walk round the end; then he can lift the bag and bring your arrow back separately.’ She looks at you. ‘Which way will you teach your hands first?’"
        "Dian offered a cord pull and a walk round."
        :after #("ask-shift")
        :pattern "compare the ways with ?thing")

      (Beat "choose-cord" "choose-cord" dian.id
        "‘The cord,’ you say. Dian nods toward its loose end. ‘Good. Before pulling, find where it goes. A cord can lead somewhere other than you expect.’ Tari agrees to leave his bag on the tray for this try. He holds the screen steady with one hand. The tray, the arrow and the bag haven't moved yet."
        "The visitor chose the cord; nothing moved with the choice."
        :after #("compare-ways") :group "way-choice"
        :pattern "choose the cord with ?thing")

      (Beat "trace-cord" "trace-cord" dian.id
        "You follow the cord with your eyes from the mat to the dark line under the screen. Dian asks you to find it again through one of the slats. There it is, tied to the near edge of the tray. ‘Now you know what will move when you pull,’ she says. Tari keeps his fingers away from the cord and waits for you."
        "The visitor followed the cord to the tray."
        :after #("choose-cord")
        :pattern "trace the cord with ?thing")

      (Beat "pull-tray" "draw-tray" screen
        "You take the loose end and draw the cord under the screen. The tray scrapes across the paving, passes through the low gap and comes to rest on the near mat. The soft bag and the paper arrow ride on it. Tari's hand stays on the screen. Dian smiles. ‘You found the other end before you gave it a pull.’"
        "The visitor pulled the tray, bag and arrow to the near mat."
        :after #("trace-cord")
        :reveal #(#(tray near))
        :pattern "draw the cord under ?thing")

      (Beat "read-arrow" "read-arrow" dian.id
        "Dian asks you to crouch beside the tray and read the arrow as it lies. It points across the mat, not through the gap. ‘It turned on the way,’ you say. ‘It could have done,’ she answers. ‘We didn't watch it the whole time.’ Tari laughs. ‘It's a very well traveled piece of paper for something that was meant to stand still.’"
        "The visitor noticed that the arrow's present direction is not proof of its whole journey."
        :after #("pull-tray")
        :pattern "read the arrow with ?thing")

      (Beat "cord-end" "leave-tray" tari.id
        "Tari bends close enough to see his bag on the tray. He leaves it there for the moment, with the arrow beside it, and lets go of the screen. ‘I can lift it when I'm ready to go to the shop,’ he says. Dian gives the cord a little slack so its end lies on the mat. You have room to stand again."
        "Tari left his bag on the tray near the screen."
        :after #("read-arrow")
        :pattern "leave the tray near ?thing")

      (Beat "choose-round" "choose-round" dian.id
        "‘Let's go round,’ you say. Tari looks along the screen and nods. ‘I'll fetch my bag. Tell me which end you mean, though; I don't want to walk the long way for nothing.’ Dian waits for you to show him. The bag and arrow are still on the far tray. Choosing the route hasn't brought either one back."
        "The visitor chose the way round; nothing moved with the choice."
        :after #("compare-ways") :group "way-choice"
        :pattern "choose the way round with ?thing")

      (Beat "point-route" "point-route" dian.id
        "Dian asks you to stand where you can see the end of the screen. You point along the clear side of the paving and around it. ‘Can Tari see your hand from here?’ she asks. He can, and he points the same way. The route takes more steps than a pull on the cord, but it leads to the far side without moving the screen."
        "The visitor showed Tari a route around the screen."
        :after #("choose-round")
        :pattern "point the route with ?thing")

      (Beat "lift-bag" "lift-own-bag" tari.id
        "Tari follows your pointing hand and walks around the end of the screen. His boots sound on the paving beyond it. Through the slats you see him bend and lift his blue bag from the tray. He keeps it in his own hand. The paper arrow stays on the tray. ‘I can get that too,’ he calls, ‘if you still want it.’"
        "Tari walked around the screen and lifted his own bag."
        :after #("point-route")
        :reveal #(#(bag.id tari.id))
        :pattern "ask ?thing to lift his bag")

      (Beat "guide-arrow" "guide-arrow" tari.id
        "You ask Tari to bring the paper arrow back. He picks it off the tray with his free hand, walks around the screen and lays it on the near mat. He still holds his bag; the tray remains on the far side. ‘There,’ he says. ‘Two things back, and no need to ask my arm to grow any longer.’"
        "Tari brought the arrow to the near mat while holding his bag."
        :after #("lift-bag")
        :reveal #(#(arrow near))
        :pattern "guide the arrow back with ?thing")

      (Beat "round-end" "close-round" dian.id
        "Dian picks up the paper arrow by one corner, shows you the gap, and lays it back on the near mat. ‘There was room to go round as well as room under,’ she says. Tari holds his bag against his side. Beyond the screen, the empty tray stays where it was. A little breeze turns the tip of the arrow."
        "Dian finished the lesson with the bag in Tari's hand."
        :after #("guide-arrow")
        :pattern "finish the round lesson with ?thing")

      (Beat "dian-work" "ask-driving" dian.id
        "‘I drive,’ Dian says. ‘Sometimes the way that looks shortest from a seat isn't the way I can use. I like to know where a turn leads before I start it.’ She says it almost under her breath, then looks at you to see whether you heard. Tari grins. ‘You always see the turn before I do.’"
        "Dian described how she thinks about a route."
        :pattern "ask ?thing about driving")

      (Beat "bag-cloth" "ask-cloth" tari.id
        "Tari rubs a finger against his sleeve as he describes the bag. ‘Blue cloth, gray trim, no mark on either side. It's light, and the handle fits my hand.’ He smiles at Dian. ‘I can find it by colour without having my name written all over it.’ The cloth is plain, with a round edge and a seam."
        "Tari described his plain blue cloth bag."
        :pattern "ask ?thing about the cloth")

      (Beat "screen-gap" "feel-gap" screen
        "You run a hand along the near edge of the screen and find the low gap beneath it. The paving is smooth there, though a little grit catches at your fingertips. The screen is too long for a single step around its end. Through one of the slats you can see a narrow part of the other side, but not the whole street at once."
        "The visitor felt the gap and found a limited view through the screen."
        :pattern "feel the gap beneath ?thing")

      (Beat "arrow-witness" "ask-arrow-witness" dian.id
        "Dian holds her hands a little apart. ‘I saw the arrow go over the screen. It landed beside the bag on the tray.’ She pauses. ‘That was what I saw then. If we want to know where it is now, we should look for it rather than guess from the flight.’ Her quiet voice carries clearly when everyone stops to listen."
        "Dian separated what she saw earlier from the arrow's present place."
        :after #("flick-arrow")
        :pattern "ask ?thing what she saw")

      (Beat "home-hook" "ask-home-hook" tari.id
        "‘At home the bag has a hook,’ Tari says. ‘I brought it out with me today because I meant to go to the shop.’ He makes a little hook with one finger, then opens his hand. ‘The handle sits there neatly when I'm not using it. I didn't expect to spend the afternoon looking for a way across a screen.’"
        "Tari described the bag's hook at home."
        :pattern "ask ?thing about the hook")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {tari.id road.id dian.id road.id}
    :props {bag.id tray
            screen road.id near road.id far road.id
            tray far cord near arrow near}
    :local {screen (Entity "feature" "the low screen" #("screen")
                     "A long screen with slats and a low gap beneath it.")
            near (Entity "feature" "the near mat" #("mat" "near mat")
                   "A mat on the near side of the screen.")
            far (Entity "feature" "the far patch" #("far patch" "patch")
                  "A patch of paving beyond the screen.")
            tray (Entity "feature" "the low tray" #("tray")
                   "A low tray with a cord tied to its near edge.")
            cord (Entity "feature" "the cord" #("cord")
                   "A cord runs from the near mat under the screen to the tray.")
            arrow (Entity "feature" "the paper arrow" #("arrow")
                    "A small paper arrow with a pointed end.")}
    :fixtures [bag.id screen near far tray cord arrow]
    :open-holders {near "on" far "on" tray "on"}
    :aliases {tari.id #("tari") dian.id #("dian") bag.id #("bag" "cloth bag")}
    :answers {"where is the bag" bag-place
              "where is the arrow" arrow-place
              "where is the tray" tray-place
              "what did the first try show" first-try
              "what is dian teaching" lesson-state
              "which way is chosen" choice-state
              "who may move the bag" permission-state}
    :village v))

(setv common
  #("try the bag with tari"
    "what did the first try show"
    "invite dian to teach"
    "what is dian teaching"
    "where is the arrow"
    "flick the arrow past screen"
    "where is the arrow"
    "what did the first try show"
    "what is dian teaching"
    "hear the new lesson from dian"
    "what is dian teaching"
    "ask tari about moving his bag"
    "who may move the bag"
    "compare the ways with dian"
    "which way is chosen"))

(setv cord-route
  #("choose the cord with dian"
    "which way is chosen"
    "trace the cord with dian"
    "where is the tray"
    "where is the bag"
    "where is the arrow"
    "draw the cord under screen"
    "where is the tray"
    "where is the bag"
    "where is the arrow"
    "read the arrow with dian"
    "leave the tray near tari"))

(setv round-route
  #("choose the way round with dian"
    "which way is chosen"
    "point the route with dian"
    "where is the bag"
    "where is the arrow"
    "ask tari to lift his bag"
    "where is the bag"
    "where is the arrow"
    "guide the arrow back with tari"
    "where is the arrow"
    "where is the tray"
    "finish the round lesson with dian"))

(setv walkthroughs
  {"cord-end" (+ common cord-route)
   "round-end" (+ common round-route)})

(setv optional-walkthroughs
  {"cord-end"
    (+ common
       #("ask dian about driving"
         "ask tari about the cloth"
         "feel the gap beneath screen"
         "choose the cord with dian"
         "trace the cord with dian"
         "where is the tray"
         "where is the bag"
         "where is the arrow"
         "draw the cord under screen"
         "where is the tray"
         "where is the bag"
         "where is the arrow"
         "ask dian what she saw"
         "ask tari about the hook"
         "read the arrow with dian"
         "leave the tray near tari"))})
