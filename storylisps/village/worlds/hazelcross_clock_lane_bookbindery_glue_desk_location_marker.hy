(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "clock-lane-bookbindery-glue-desk-location-marker")
      shop (v.fact "clock-lane-bookbindery")
      desk (v.fact "clock-lane-bookbindery-glue-desk")
      street (v.fact "hazel-crescent")
      lena (v.fact "lena-vega")
      huw (v.fact "huw-lang")
      tray "glue-display-street-tray"
      card "glue-display-work-card"
      strip "glue-display-paper-strip")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")
             (= (marker.attribute "hue") "blue")))
(assert (and (= (marker.one "owner") shop.id)
             (= (marker.one "kept-at") desk.id)
             (marker.allowed? "shift" lena.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (get desk.fields "access") "staff")))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")
             (= (huw.one "works-at") shop.id)))
(assert (and (= (street.attribute "access") "open")
             (in "clock-lane" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("clock-lane-bookbindery-glue-desk-location-marker"
                     "clock-lane-bookbindery"
                     "clock-lane-bookbindery-glue-desk"
                     "hazel-crescent"
                     "lena-vega"
                     "huw-lang"))

(defn marker-place [w]
  (at-item w marker.id))

(defn strip-place [w]
  (+ (at-item w strip)
     (if (in "fold-strip" w.story)
       " Huw has folded it into a support."
       " It has not been folded into a support.")))

(defn card-place [w]
  (+ (at-item w card)
     (if (in "set-card" w.story)
       " The fold holds the card at an angle."
       " It is not resting against the folded support.")))

(defn display-choice [w]
  (cond
    (in "choose-support" w.story)
    "Lena chose a folded support. The choice alone did not move the marker."
    (in "choose-turns" w.story)
    "Lena chose to take turns holding the card. The choice alone did not move the marker."
    True
    "Lena has not chosen between taking turns and making a support."))

(defn fall-memory [w]
  (if (in "catch-edge" w.story)
    "Huw thought the strip would hold the card. The card tipped, and Lena's marker fell onto the tray."
    "Huw is trying to slip the strip behind the card while Lena holds the marker."))

(defn marker-permission [w]
  (if (in "agree-shift" w.story)
    "Lena has agreed to move the marker herself when the display is ready."
    "Lena has not yet agreed to move the marker for the display."))

(setv story-type
  (connected-story
    "Lena and the Blue Oval"
    street.id
    "The card tips toward the paving. Lena catches one corner with her wrist, but the little blue oval in her hand starts to slip. Huw has one end of a paper strip behind the card and a surprised look on his face. Their tray stands outside the bookbindery on Hazel Crescent. They are trying to show the Glue Desk marker beside a card without hiding either one."
    "Help Lena and Huw make a display by taking turns or by making a support."
    {"turns-end" #("flat-display" "The card rests flat on the tray, with the marker on the paper strip beside it.")
     "support-end" #("raised-display" "The folded strip supports the card, and the marker rests on the raised card.")}
    #(
      (Beat "hear-sign" "hear-sign" huw.id
        "‘It's for someone coming to see the desk,’ Huw says. He keeps his voice low even as the card starts to tip. ‘I wrote the name on the card. Lena brought the marker out so the two can be seen together.’ He wants the words and the blue oval to be easy to see from the street. His paper strip was meant to hold the card up."
        "Huw explained why he wants the card and marker visible."
        :pattern "ask ?thing about the sign")
      (Beat "catch-edge" "catch-edge" lena.id
        "You catch the card before it reaches the paving. Huw lets go of the strip, thinking its end is already under the card. It isn't. The card tips the other way, and Lena's blue marker slips from her hand with a small wooden click. It lands on the tray. ‘Oh,’ says Huw. ‘I thought that would hold.’ Lena keeps the card from following it."
        "The visitor caught the card; the marker fell onto the tray."
        :reveal #(#(marker.id tray))
        :pattern "steady the card with ?thing")
      (Beat "hear-mistake" "hear-mistake" huw.id
        "Huw rubs a finger along the loose end of the strip. ‘I saw the end go behind the card. I didn't see it come out again.’ He gives a short laugh. ‘I was already letting go when the card tipped.’ Lena says, ‘You caught the sound before I did.’ Huw wants another try, but first he listens to what you suggest."
        "Huw noticed why his first attempt failed."
        :after #("catch-edge")
        :pattern "ask ?thing what slipped")
      (Beat "clear-strip" "clear-strip" huw.id
        "You hold a corner of the card while Huw draws the paper strip clear. He lays the strip on the tray, away from the oval, and smooths it with his palm. The paper makes a dry whisper against the wood. ‘Now we can see both ends,’ he says. Lena watches the marker without reaching across your hand. The card has stopped tipping."
        "Huw moved the paper strip from his hand to the tray."
        :after #("hear-mistake")
        :reveal #(#(strip tray))
        :pattern "clear the strip with ?thing")
      (Beat "read-card" "read-card" huw.id
        "You read the two words at the top of the card: ‘Glue Desk.’ Huw points to the clear space below them. ‘The blue tag is plain, so the words need to do their own work.’ He doesn't want to write on the wooden marker. Lena likes the large letters, though she thinks the card will need more than a loose strip to stand."
        "The visitor read the card and saw its clear space."
        :after #("clear-strip")
        :pattern "read the card with ?thing")
      (Beat "agree-shift" "agree-shift" lena.id
        "Lena looks from the tray to the bindery door. ‘The marker belongs to the bookbindery. I can shift it, and I'll move it myself for this.’ She wants the blue face visible and the oval easy to return to its shelf afterward. She doesn't pick it up yet. Huw says a flat display would do, but he would like the card to stand if they can manage it."
        "Lena agreed to move the marker herself once they have a plan."
        :after #("read-card")
        :pattern "ask ?thing about moving the marker")
      (Beat "compare-plans" "compare-plans" huw.id
        "Huw puts two fingers at the edge of the tray. ‘We could take turns holding the card while Lena places the marker. Then the card can lie flat beside it.’ He lifts the paper strip's end without moving it away. ‘Or we could fold this into a support and let the card lean against it.’ Lena considers the tray. Neither plan has moved the marker."
        "Huw offered a flat display or a folded support."
        :after #("agree-shift")
        :pattern "weigh the plans with ?thing")
      (Beat "choose-turns" "choose-turns" lena.id
        "‘Let's take turns,’ Lena says. She would rather have a display that lies flat than hurry another attempt to make the card stand. Huw nods, though he had hoped to see it raised. You offer to hold the card while he gets its edge clear. Lena points to the paper strip as a place for the marker. The marker is still on the tray."
        "Lena chose to take turns; the marker has not moved."
        :after #("compare-plans")
        :group "display-choice"
        :pattern "choose the turns with ?thing")
      (Beat "hold-corners" "hold-corners" huw.id
        "You hold the card by its two lower corners. Huw presses the edge flat against the tray, then moves his fingers clear. ‘There,’ he says. ‘I can let go and it doesn't pull at the paper.’ Lena has room to reach the marker without moving the card. She waits while you settle your grip; the little oval remains where it fell."
        "The visitor held the card while Huw cleared its edge."
        :after #("choose-turns")
        :pattern "hold the corners with ?thing")
      (Beat "lay-marker" "lay-marker" lena.id
        "While you hold the card steady, Lena lifts the blue oval from the tray and sets it on the paper strip beside the card. The pale paper shows around its rounded edge. ‘That's better,’ she says. The words on the card remain clear. Huw bends close, then steps back to see the two together. Lena takes her hand away from the marker."
        "Lena moved the marker from the tray onto the paper strip."
        :after #("hold-corners")
        :reveal #(#(marker.id strip))
        :pattern "lay the marker with ?thing")
      (Beat "release-card" "release-card" huw.id
        "Huw asks you to ease your hands away one at a time. The card stays flat on the tray, its words beside the blue oval. He tries the view from the other side and smiles. ‘Not standing, but I can read it.’ Lena likes that nothing needs a hand to keep it in place. A breeze lifts one corner and lets it fall again."
        "The card remains flat after the visitor releases it."
        :after #("lay-marker")
        :pattern "release the corners with ?thing")
      (Beat "turns-end" "finish-turns" lena.id
        "Lena stands beside the tray and reads the card from the path. ‘Glue Desk,’ she says, and points to the oval without touching it. Huw can see the blue face too. He wanted the words higher, but he has stopped trying to make the loose paper hold them. The card lies flat; the marker stays on the strip beside it."
        "The flat display is ready."
        :after #("release-card")
        :pattern "finish the flat display with ?thing")
      (Beat "choose-support" "choose-support" lena.id
        "‘Let's make the support,’ Lena says. Huw's face lights up. She wants to see whether the words can stand without anyone keeping a hand on the card. You point to the paper strip he has set out. ‘We'll have to give it a proper fold,’ Huw says. The marker remains on the tray; choosing the support has not placed it on the card."
        "Lena chose to make a support; the marker has not moved."
        :after #("compare-plans")
        :group "display-choice"
        :pattern "choose the support with ?thing")
      (Beat "fold-strip" "fold-strip" huw.id
        "You hold one end of the paper strip against the tray. Huw folds the other back, presses the crease with his thumb, and opens it a little. The paper stands in a low angle instead of opening flat. ‘Two sides now,’ he says. He lets you try pressing the crease as well. The folded strip stays on the tray, ready to support the card."
        "The visitor and Huw folded the strip into a support."
        :after #("choose-support")
        :pattern "fold the strip with ?thing")
      (Beat "set-card" "set-card" huw.id
        "You lift the card just enough for Huw to guide its lower edge against the folded strip. Together you set the card on the paper support. It leans back at an angle, with the words facing the path. Huw holds his hands close, then slowly draws them away. This time the strip stays under the card. Lena smiles at his careful retreat."
        "The card now rests at an angle on the folded strip."
        :after #("fold-strip")
        :reveal #(#(card strip))
        :pattern "settle the card with ?thing")
      (Beat "raise-marker" "raise-marker" lena.id
        "Lena picks up the blue oval and lowers it onto the raised card, below the words. You keep a hand near the card while she finds a place where the marker won't cover the writing. She releases it. The card dips a little, but the folded strip holds. Huw watches without touching. ‘That's the part I wanted to see,’ he says."
        "Lena moved the marker from the tray onto the raised card."
        :after #("set-card")
        :reveal #(#(marker.id card))
        :pattern "raise the marker with ?thing")
      (Beat "support-end" "finish-support" huw.id
        "Huw steps onto the path and reads the card without bending over the tray. The blue oval rests below the words, and the folded paper keeps the card at an angle. ‘It stands!’ he says, louder than before. Lena laughs at his surprise. You take your hand away; the card and marker stay where Lena and Huw placed them."
        "The raised display is ready."
        :after #("raise-marker")
        :pattern "finish the raised display with ?thing")
      (Beat "wood-detail" "hear-wood" lena.id
        "Lena describes the marker from memory: small, blue and wooden, with a rounded edge and a plain face. ‘It feels light in my hand,’ she says. She likes that the oval is easy to pick out among the straight edges of the card. The marker is kept at the Glue Desk; this display is only for the time outside."
        "Lena described the wooden marker and where it is kept."
        :after #("agree-shift")
        :pattern "ask ?thing about the blue oval")
      (Beat "letter-detail" "hear-letters" huw.id
        "‘I made the letters large because the marker has no words on it,’ Huw says. He traces the shape of a letter in the air, not on the card. ‘A blue oval alone doesn't tell a new visitor which desk we mean.’ He is pleased with the card, even if getting the two things to sit together has taken more hands than he expected."
        "Huw explained why he made the words large."
        :after #("read-card")
        :pattern "ask ?thing about the letters")
      (Beat "shelf-detail" "hear-shelf" lena.id
        "Lena says the marker normally has a place on the Glue Desk shelf inside the bindery. ‘I brought it out for this little display. I'll return it when we're done showing it.’ She doesn't ask you to go inside. Huw says he is glad she can shift it, because he wants the real blue oval beside his words rather than a drawing."
        "Lena explained where she plans to return the marker."
        :after #("agree-shift")
        :pattern "ask ?thing about the shelf")
      (Beat "hands-detail" "hear-hands" huw.id
        "Huw opens both hands. ‘One for the card, one for the paper, and then I wanted another for the marker.’ He gives you a quick smile. ‘I counted badly.’ Lena says there are other ways to use two hands: a person can wait while another works, or a fold can hold something for a moment. Huw likes having both ideas."
        "Huw described why the task needs another pair of hands."
        :after #("hear-mistake")
        :pattern "ask ?thing about hands")
      )
    :rooms [street.id shop.id desk.id]
    :closed [shop.id desk.id]
    :cast {lena.id street.id huw.id street.id}
    :props {marker.id lena.id tray street.id card tray strip huw.id}
    :local {tray (Entity "feature" "street tray" #("tray")
                   "A shallow tray beside the bookbindery on Hazel Crescent.")
            card (Entity "feature" "work card" #("card")
                   "A card with the words Glue Desk at the top and clear space below.")
            strip (Entity "feature" "paper strip" #("strip")
                    "A narrow strip of paper, long enough to fold.")}
    :fixtures [marker.id tray card strip]
    :open-holders {tray "on" card "on" strip "on"}
    :aliases {lena.id #("lena") huw.id #("huw") marker.id #("marker" "blue oval")}
    :answers {"where is the marker" marker-place
              "where is the strip" strip-place
              "where is the card" card-place
              "what did lena choose" display-choice
              "what went wrong" fall-memory
              "what did lena agree" marker-permission}
    :village v))

(setv common
  #("ask huw about the sign"
    "where is the marker"
    "steady the card with lena"
    "where is the marker"
    "ask huw what slipped"
    "where is the marker"
    "clear the strip with huw"
    "where is the marker"
    "read the card with huw"
    "ask lena about moving the marker"
    "weigh the plans with huw"))

(setv walkthroughs
  {"turns-end"
   (+ common
      #("choose the turns with lena"
        "where is the marker"
        "hold the corners with huw"
        "where is the marker"
        "lay the marker with lena"
        "where is the marker"
        "release the corners with huw"
        "finish the flat display with lena"))
   "support-end"
   (+ common
      #("choose the support with lena"
        "where is the marker"
        "fold the strip with huw"
        "where is the marker"
        "settle the card with huw"
        "where is the marker"
        "raise the marker with lena"
        "where is the marker"
        "finish the raised display with huw"))})

(setv optional-walkthroughs
  {"turns-end"
   (+ common
      #("ask huw about hands"
        "ask huw about the letters"
        "ask lena about the blue oval"
        "ask lena about the shelf"
        "choose the turns with lena"
        "what did lena choose"
        "hold the corners with huw"
        "where is the marker"
        "lay the marker with lena"
        "where is the marker"
        "release the corners with huw"
        "finish the flat display with lena"))
   "support-end"
   (+ common
      #("ask huw about hands"
        "ask huw about the letters"
        "choose the support with lena"
        "what did lena choose"
        "where is the strip"
        "fold the strip with huw"
        "where is the strip"
        "where is the card"
        "settle the card with huw"
        "where is the card"
        "where is the marker"
        "raise the marker with lena"
        "where is the marker"
        "ask lena about the blue oval"
        "ask lena about the shelf"
        "finish the raised display with huw"))})
