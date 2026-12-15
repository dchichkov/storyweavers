"An echo game at the Haw Lane Lunch Room."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "haw-lane-lunch-room-chair-bay-location-marker")
      lunch (v.fact "haw-lane-lunch-room")
      bay (v.fact "haw-lane-lunch-room-chair-bay")
      street (v.fact "well-steps")
      usha (v.fact "usha-patel")
      kiran (v.fact "kiran-patel")
      shelf "haw-echo-high-shelf"
      counter "haw-echo-counter"
      tray "haw-echo-tray"
      screen "haw-echo-screen"
      stand "haw-echo-stand")

(assert (= (marker.one "owner") lunch.id))
(assert (and (marker.allowed? "shift" usha.id)
             (marker.allowed? "lend" usha.id)
             (= (marker.attribute "base") "wood")))
(assert (and (= (get (get bay.slots "shelf") "access") "keeper")
             (= (get bay.fields "access") "public")))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (bay.one "building") lunch.id)
             (= (lunch.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("haw-lane-lunch-room-chair-bay-location-marker"
                     "haw-lane-lunch-room"
                     "haw-lane-lunch-room-chair-bay"
                     "well-steps"
                     "usha-patel"
                     "kiran-patel"))

(defn marker-place [w]
  (if (= (.get w.positions marker.id) shelf)
    "The Chair Bay location marker is on the high keeper shelf, behind its raised edge."
    (at-item w marker.id)))

(defn listener [w]
  (cond
    (in "change-roles" w.story)
    "Kiran is the caller. You listen from behind the screen until Kiran asks you to come round."
    (in "begin-round" w.story)
    "Kiran is outside, listening through the doorway while you and Usha are inside."
    True
    "Kiran wants to listen from outside. The round hasn't begun."))

(defn sound-story [w]
  (cond
    (in "correct-guess" w.story)
    "Kiran heard your tap on the screen and thought the marker had come down. Usha said it was still on the shelf."
    (in "guess-sound" w.story)
    "Kiran heard a tap and guessed that the marker had come down. They haven't heard Usha's answer yet."
    (in "tap-screen" w.story)
    "You tapped the screen. Kiran hasn't given their guess yet."
    True
    "There was a clack from inside before the round. Kiran doesn't know what made it."))

(defn screen-place [w]
  (if (= (.get w.positions screen) stand)
    "The screen is across the stand. It gives the listener a place behind it."
    "The screen stands beside the doorway, clear of the stand."))

(defn plan-state [w]
  (cond
    (in "counter-end" w.story) "Kiran chose the counter, and the marker is there."
    (in "tray-end" w.story) "Kiran chose the tray, and the marker is there."
    (in "lower-counter" w.story) "Kiran chose the counter, and Usha has set the marker on it."
    (in "lower-tray" w.story) "Kiran chose the tray, and Usha has set the marker in it."
    (in "choose-counter" w.story) "Kiran chose the counter. Usha hasn't moved the marker yet."
    (in "choose-tray" w.story) "Kiran chose the tray. Usha hasn't moved the marker yet."
    (in "offer-places" w.story) "Kiran has offered the counter or the tray. Neither has been chosen."
    True "Kiran hasn't offered a place for the marker yet."))

(defn reach-story [w]
  (if (in "try-reach" w.story)
    "Kiran reached from the street but couldn't reach the high shelf. The attempt didn't move the marker."
    "Kiran hasn't tried to reach the shelf from the street."))

(setv story-type
  (connected-story
    "Kiran and the Two Wooden Sounds"
    street.id
    "A sharp clack comes from the open lunch room door. Kiran stops on Well Steps and holds up a hand. ‘Was that the little red marker?’ Usha, beside them, smiles but doesn't answer. Kiran wants a round in which one player hears without looking. The high shelf is inside; the sound has traveled farther than a hand can reach."
    "Play Kiran's listening round, change roles, and help place the Chair Bay marker."
    {"counter-end" #("marker-on-counter" "The red marker rests on the counter, where Kiran can point it out.")
     "tray-end" #("marker-in-tray" "The red marker rests in the tray, where its edge can make another sound.")}
    #(
      (Beat "hear-clack" "hear-clack" kiran.id
        "Kiran cups an ear toward the doorway. ‘I heard one clack. I didn't see a thing.’ Their first guess is the red marker, but they don't know. Usha says there are other wooden things inside. Kiran gives you a quick smile. ‘Let's make a round of it. I get to guess, and you must not tell me by pointing.’"
        "Kiran proposed a round based on sound."
        :pattern "listen to the clack with ?thing")

      (Beat "try-reach" "try-reach" kiran.id
        "Kiran stretches an arm toward the open door, then laughs at the distance. The high shelf is well inside, beyond their fingers. ‘I can't bring it down from here, even if I know which sound it made.’ Usha stays beside them on the street. Nothing has come off the shelf; Kiran will have to listen instead of reaching."
        "Kiran couldn't reach the shelf from the street."
        :after #("hear-clack")
        :pattern "try the reach with ?thing")

      (Beat "begin-round" "begin-round" usha.id
        "Usha steps into the lunch room, her boots quiet on the tile. ‘Kiran, stay where you can hear the door. I'll be inside with our visitor.’ Kiran turns their back to the opening. Usha points out the high keeper shelf and the raised edge that hides the small marker. A wooden screen stands near the door, close enough to tap."
        "Usha went inside while Kiran stayed to listen."
        :after #("try-reach")
        :reveal #(#(usha.id lunch.id))
        :pattern "begin the listening round with ?thing")

      (Beat "tap-screen" "tap-screen" screen
        "You tap the wooden screen once with a knuckle. It gives a short, dry clack. From outside comes Kiran's voice: ‘Oh! I know that one.’ Usha lifts a finger to her lips and smiles, then leaves the marker where it is. The sound has gone through the doorway, but Kiran has not seen your hand or the thing it touched."
        "You tapped the screen; the marker stayed on the shelf."
        :after #("begin-round")
        :pattern "tap ?thing once")

      (Beat "guess-sound" "guess-sound" kiran.id
        "‘You brought the marker down,’ Kiran calls. ‘I heard it touch the counter.’ They turn toward you with a pleased smile but stay outside. When you ask how they know, they pause. ‘Well, it sounded like wood on wood. I thought that was enough.’ They want Usha to say whether their guess is right before they take another turn."
        "Kiran thought the screen tap was the marker landing."
        :after #("tap-screen")
        :pattern "hear the guess from ?thing")

      (Beat "correct-guess" "correct-guess" usha.id
        "Usha calls through the doorway, ‘That was the screen. The marker is still behind the edge of the shelf.’ Kiran's ‘Oh!’ carries back to her. She taps the screen softly again, then points up at the shelf for you. ‘A sound can give you something to ask about,’ she says. Kiran asks for a turn at making the sounds instead."
        "Usha corrected Kiran's guess without moving the marker."
        :after #("guess-sound")
        :pattern "check the guess with ?thing")

      (Beat "change-roles" "change-roles" kiran.id
        "Kiran comes inside and walks past the screen. ‘My turn to call. You listen, and I'll say what I see.’ Their voice is bright again. Usha offers to handle the marker when Kiran asks, since she can shift it from its keeper shelf. Kiran points to the stand. ‘Put the screen across there, and you won't see my hands.’"
        "Kiran came inside and became the caller."
        :after #("correct-guess")
        :reveal #(#(kiran.id lunch.id))
        :pattern "invite ?thing to call")

      (Beat "slide-screen" "slide-screen" screen
        "You slide the screen across the stand. Its wooden edge gives a low scrape, quite different from your earlier tap. From behind it you can hear Kiran and Usha, but the screen blocks your view of their hands. ‘That's better,’ Kiran says. Usha waits by the shelf. The marker is still there; moving the screen hasn't brought it down."
        "You moved the screen across the stand."
        :after #("change-roles")
        :reveal #(#(screen stand))
        :pattern "slide ?thing across")

      (Beat "offer-places" "offer-places" kiran.id
        "Kiran speaks from the other side. ‘We could ask Usha to set the marker on the counter. Or she could set it in the tray, so its edge touches the side.’ Usha says she can do either. Kiran wants you to pick a sound to listen for. Neither of them reaches up yet; the red oval remains on its shelf."
        "Kiran offered two places for the marker."
        :after #("slide-screen")
        :pattern "hear the two places from ?thing")

      (Beat "choose-counter" "choose-counter" kiran.id
        "‘The counter, then,’ Kiran says. ‘Listen for one flat tap. I won't tell you it has landed until Usha says she's ready.’ Usha answers that she can reach the shelf. You hear the soft shift of her boots, but she hasn't taken the marker down. Kiran waits for you to ask her to make the move."
        "Kiran chose the counter; the marker hasn't moved."
        :after #("offer-places")
        :group "marker-place-choice"
        :pattern "choose the counter with ?thing")

      (Beat "lower-counter" "lower-counter" usha.id
        "Usha reaches over the high edge and lifts the small red oval. You hear one firm tap as she sets it flat on the counter. ‘Down,’ she says. Kiran nearly speaks at the same moment, then laughs and lets her finish. Usha leaves the marker on the counter rather than handing it to anyone. The shelf is empty where it had rested."
        "Usha moved the marker from the shelf onto the counter."
        :after #("choose-counter")
        :reveal #(#(marker.id counter))
        :pattern "set the marker on the counter with ?thing")

      (Beat "counter-listen" "counter-listen" screen
        "You stay behind the screen for a moment. The tap has stopped, and you can hear Kiran's sleeve brush the counter. ‘I saw it land flat,’ they say. ‘That sound really was the marker, but I know because I watched this time.’ They ask you to come round the screen and see whether their words match the place."
        "Kiran described the counter landing while you listened."
        :after #("lower-counter")
        :pattern "listen behind ?thing for the counter")

      (Beat "counter-see" "counter-see" kiran.id
        "You come round the screen. Kiran points to the red oval lying flat on the counter, its gray trim clear in the soft light. ‘One tap, and it stayed there,’ they say. They don't touch it. Usha stands near the shelf, watching Kiran rather than the door. Kiran asks whether you want to leave the marker where it can be seen."
        "You saw the marker on the counter."
        :after #("counter-listen")
        :pattern "follow the pointing hand of ?thing")

      (Beat "counter-end" "counter-end" usha.id
        "‘Let's leave it there for now,’ Usha says. Kiran steps back, then tries to make the flat tap with a finger on the counter. It is much smaller than the sound of the marker landing. ‘I can tell you which one I saw,’ they say, ‘but I'd have to ask about the other one.’ Usha's quick smile returns."
        "Usha left the marker on the counter."
        :after #("counter-see")
        :pattern "leave the counter place with ?thing")

      (Beat "choose-tray" "choose-tray" kiran.id
        "‘The tray,’ Kiran says. ‘I want to hear whether the side makes a second sound.’ Usha agrees to lower the marker into it. Kiran tells you to stay behind the screen and listen for more than the first tap. The tray is still empty, and the marker is still on the high shelf. Usha waits for your signal."
        "Kiran chose the tray; the marker hasn't moved."
        :after #("offer-places")
        :group "marker-place-choice"
        :pattern "choose the tray with ?thing")

      (Beat "lower-tray" "lower-tray" usha.id
        "Usha lifts the red oval from the keeper shelf and lowers it into the tray. There is a tap, then a lighter clack as its rounded edge touches the side. Kiran lets out a happy ‘Two!’ Usha leaves the marker in the tray. From behind the screen you heard both sounds, although you couldn't see which part made either one."
        "Usha moved the marker from the shelf into the tray."
        :after #("choose-tray")
        :reveal #(#(marker.id tray))
        :pattern "set the marker in the tray with ?thing")

      (Beat "tray-listen" "tray-listen" screen
        "‘The first was the bottom,’ Kiran says from the other side of the screen. ‘Then the edge touched the tray. I saw it tip a little.’ You listen for another sound, but the marker is still. Usha asks Kiran not to shake the tray yet. Kiran invites you to come round and feel the tray's raised side for yourself."
        "Kiran described the two sounds while you listened."
        :after #("lower-tray")
        :pattern "listen behind ?thing for the tray")

      (Beat "tray-feel" "tray-feel" tray
        "You come round the screen and run a finger along the tray's raised side. The red marker lies inside, close to the edge Kiran pointed to. They point to the narrow gap where it tipped. ‘I thought it would make one sound,’ they admit. Usha gives the tray a light tap with a finger; that makes a different, thinner sound."
        "You felt the tray side and saw the marker inside."
        :after #("tray-listen")
        :pattern "feel the side of ?thing")

      (Beat "tray-end" "tray-end" usha.id
        "Usha leaves the marker in the tray. Kiran bends close without lifting it. ‘Next time I'll ask for the tray again,’ they say. ‘I want to hear that second clack.’ Usha offers them the screen to tap instead, and Kiran makes one careful knock. The marker stays still in its new place, red against the plain tray."
        "Usha left the marker in the tray."
        :after #("tray-feel")
        :pattern "leave the tray place with ?thing")

      (Beat "ask-earlier" "ask-earlier" kiran.id
        "Kiran remembers the first guess with a little shake of their head. ‘I heard a clack and filled in the rest. I even said it had landed on the counter.’ They make the sound again with their tongue, not quite like the screen. ‘I didn't see the shelf then. I was out on the street, and you were inside.’"
        "Kiran recalled the guess they made from outside."
        :after #("guess-sound")
        :pattern "ask ?thing about the first guess")

      (Beat "ask-shelf" "ask-shelf" usha.id
        "Usha points toward the high keeper shelf. ‘That raised edge keeps a small thing from sliding straight off. It also makes it hard to see what's behind it from below.’ She describes the marker as a light wooden oval with a red face and gray trim. ‘If it needs shifting, ask me. I can reach it and handle it.’"
        "Usha described the shelf and the marker."
        :after #("begin-round")
        :pattern "ask ?thing about the high shelf")

      (Beat "ask-caller" "ask-caller" kiran.id
        "Kiran tries out the voice of a caller, low and slow: ‘One tap. Now wait.’ Then they smile. ‘It's harder not to give away the answer before you've had a chance to listen.’ They remember how certain they felt outside. ‘I can say what I see when it's my turn to watch. You can tell me what you hear.’"
        "Kiran described the part of the caller."
        :after #("change-roles")
        :pattern "ask ?thing about calling")
      )
    :rooms [street.id lunch.id]
    :cast {usha.id street.id kiran.id street.id}
    :props {marker.id shelf
            shelf lunch.id
            counter lunch.id
            tray lunch.id
            screen lunch.id
            stand lunch.id}
    :local {shelf (Entity "feature" "the high keeper shelf" #("shelf")
                    "A high shelf with a raised wooden edge.")
            counter (Entity "feature" "the public counter" #("counter")
                      "A clear, flat part of the public counter.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a raised side.")
            screen (Entity "feature" "the wooden screen" #("screen")
                     "A wooden screen, broad enough to hide a player's hands.")
            stand (Entity "feature" "the screen stand" #("stand")
                    "A low stand for the wooden screen.")}
    :details {street.id "Well Steps is a paved public street. The lunch room door opens onto it."
              lunch.id "The lunch room has a tiled floor and soft light. A high shelf stands beyond a wooden screen."}
    :aliases {usha.id #("usha")
              kiran.id #("kiran")
              marker.id #("marker" "chair bay marker")
              lunch.id #("lunch room")}
    :fixtures [marker.id shelf counter tray screen stand]
    :open-holders {counter "on" tray "in" stand "on"}
    :answers {"where is the marker" marker-place
              "who is listening" listener
              "what did kiran hear" sound-story
              "where is the screen" screen-place
              "what place was chosen" plan-state
              "could kiran reach the shelf" reach-story}
    :village v))

(setv common
  #("listen to the clack with kiran"
    "try the reach with kiran"
    "could kiran reach the shelf"
    "begin the listening round with usha"
    "go to haw lane lunch room"
    "where is the marker"
    "tap screen once"
    "where is the marker"
    "go to well steps"
    "hear the guess from kiran"
    "what did kiran hear"
    "go to haw lane lunch room"
    "check the guess with usha"
    "what did kiran hear"
    "go to well steps"
    "invite kiran to call"
    "who is listening"
    "go to haw lane lunch room"
    "where is the screen"
    "slide screen across"
    "where is the screen"
    "hear the two places from kiran"))

(setv walkthroughs
  {"counter-end"
   (+ common
      #("what place was chosen"
        "choose the counter with kiran"
        "what place was chosen"
        "where is the marker"
        "set the marker on the counter with usha"
        "where is the marker"
        "listen behind screen for the counter"
        "follow the pointing hand of kiran"
        "leave the counter place with usha"))
   "tray-end"
   (+ common
      #("what place was chosen"
        "choose the tray with kiran"
        "what place was chosen"
        "where is the marker"
        "set the marker in the tray with usha"
        "where is the marker"
        "listen behind screen for the tray"
        "feel the side of tray"
        "leave the tray place with usha"))})

(setv optional-walkthroughs
  {"tray-end"
   (+ common
      #("ask kiran about the first guess"
        "ask usha about the high shelf"
        "ask kiran about calling"
        "choose the tray with kiran"
        "where is the marker"
        "set the marker in the tray with usha"
        "where is the marker"
        "what place was chosen"
        "listen behind screen for the tray"
        "feel the side of tray"
        "leave the tray place with usha"))})
