"A playable stretch between the park and Lily's house."

(import .runtime [Adventure Beat Entity Gateway rule-instructions])

(defclass Street [Adventure]
  (setv title "The Street" place-name "the street" world-aliases #("street" "road")
        offstage {"with-reed" "Mrs Reed has the library card back in its sleeve."}
        classic-goal "The park gate is at one end of the street. The blue doorstep leads home. Mrs Reed could use a hand on the way."
        classic-finish "You helped Mrs Reed find her library card."
        classic-resolution "helped-mrs-reed"
        help "Try WHAT CAN I DO? at the crossing. The park is through the park gate, and the house is at the blue doorstep."
        entities {"park-gate" (Entity "room" "the park gate" #("gate") "The park gate clicks behind you. The blue doorstep is visible beyond the crossing.")
                  "crossing" (Entity "room" "the crossing" #("crosswalk" "crossroads") "Water runs along the curb. Mrs Reed is patting the pockets of her coat.")
                  "doorstep" (Entity "room" "the blue doorstep" #("doorstep" "front step") "You're on the blue doorstep. From inside, Tom calls, “All aboard!”")
                  "bus-stop" (Entity "room" "the bus stop" #("stop") "A seat at the bus stop is wet at one end. A corner of something green sticks out under the timetable.")
                  "reed" (Entity "person" "Mrs Reed" #("mrs reed" "neighbor" "neighbour") "Mrs Reed has a library book under one arm and an empty card sleeve in her hand.")
                  "timetable" (Entity "feature" "the timetable" #("schedule") "Raindrops tick against the clear timetable cover.")
                  "card" (Entity "item" "the library card" #("card" "green card") "The green card has Mrs Reed's name on it.")
                  "tile" (Entity "feature" "the blue number tile" #("tile") "A glazed tile shows eleven in white." )}
        exits {"park-gate" #("crossing") "crossing" #("park-gate" "bus-stop" "doorstep")
               "bus-stop" #("crossing") "doorstep" #("crossing")}
        gateways {"park" (Gateway "park-gate" "puddles" "bench" "the park" #("puddles"))
                  "house" (Gateway "doorstep" "pirates" "deck" "the house" #("home" "inside" "pirates"))}
        beats #(
          (Beat "asked-reed" "ask-reed" "reed"
            "“What are you looking for?” you ask. Mrs Reed holds up an empty sleeve. “My library card. I had it at the bus stop.”"
            "Mrs Reed remembered having her library card at the bus stop."
            :pattern "ask ?thing what happened")
          (Beat "found-card" "search" "timetable"
            "You ease the green corner out from beneath the timetable. It's a library card with Mrs Reed's name on it."
            "Looking beneath the timetable revealed Mrs Reed's library card."
            :after #("asked-reed") :reveal #(#("card" "here")))
          (Beat "returned-card" "return-card" "reed"
            "“Is this yours?” you ask. Mrs Reed slips the card back into its sleeve. “Just in time. This book's due today.”"
            "You found the card at the bus stop and brought it back to Mrs Reed."
            :after #("found-card") :carry #("card") :reveal #(#("card" "with-reed"))
            :pattern "give the library card to ?thing"))
        actions {} predicates {} seed-rules #()
        instructions (+ rule-instructions "

Lily is on a neighborhood street between the park and the house. The park gate
exits to the park. The blue doorstep exits to the house. The crossing connects
those rooms and the bus stop. Mrs Reed lost a library card near the timetable.
(ask-reed ?person) asks Mrs Reed what happened. (search ?timetable) finds the
card after that conversation. (return-card ?person) gives the carried card
to Mrs Reed. Use (go ?place) for an exit after reaching the room it is in."))

  (defn __init__ [self]
    (.__init__ (super) "park-gate" {"reed" "crossing" "timetable" "bus-stop" "tile" "doorstep"}))

  (defn finish-command [self] None)

  (defn query [self command]
    (when (= command "how did mrs reed get her card back")
      (.get self.story "returned-card" "Mrs Reed is still looking for her library card."))))
