"A small, noisy boat on Mirror Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "bryn-lake-pocket-tin")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      pavel (v.fact "pavel-cruz")
      home (v.fact "northmere-23-mirror-turn")
      street (v.fact "mirror-turn")
      tray "tin-story-tray"
      basket "tin-story-basket"
      patch "tin-story-patch"
      pebble "tin-story-pebble")

(assert (and (= (tin.one "owner") bryn.id)
             (= (tin.one "kept-at") home.id)))
(assert (and (tin.allowed? "shift" bryn.id)
             (= (tin.attribute "base") "tin")
             (= (tin.attribute "loan") "ask")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get bryn.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get pavel.fields "pronouns") "he")))
(assert (and (= (street.attribute "access") "open")
             (in nell.id (bryn.targets "child"))
             (in pavel.id (bryn.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("bryn-lake-pocket-tin" "bryn-lake" "nell-lake"
                     "pavel-cruz" "northmere-23-mirror-turn" "mirror-turn"))

(defn tin-place [w]
  (at-item w tin.id))

(defn pebble-place [w]
  (if (in "uncover" w.story)
    (at-item w pebble)
    "You haven't seen inside the tin yet."))

(defn prediction-state [w]
  (cond
    (in "rock" w.story)
    "You predicted silence. When Bryn tipped the tin, something rattled."
    (in "predict" w.story)
    "You predicted that the tin would be silent when Bryn tipped it. It hasn't been tested yet."
    True
    "You haven't made a prediction about the tin."))

(defn choice-state [w]
  (cond
    (in "basket-end" w.story) "Nell chose a boat ending with you; the mayor has sailed."
    (in "patch-end" w.story) "Nell chose a land ending with you; the mayor has stayed ashore."
    (in "basket-voice" w.story) "Nell chose the boat ending and has given the mayor a voice."
    (in "patch-voice" w.story) "Nell chose the land ending and has given the mayor a voice."
    (in "choose-basket" w.story) "Nell agreed to the boat ending. The choice itself moved nothing."
    (in "choose-patch" w.story) "Nell agreed to the land ending. The choice itself moved nothing."
    (in "invite" w.story) "Nell is waiting for you to choose a boat or a place ashore."
    True "Nell hasn't offered the ending to you yet."))

(defn discovery-state [w]
  (cond
    (in "uncover" w.story)
    "Bryn found a pebble inside the tin. You can ask where the pebble is now."
    (in "rock" w.story)
    "Bryn heard a rattle when they tipped the tin, but they haven't opened it yet."
    (in "hear-nell" w.story)
    "Nell heard a clunk; Bryn thought the tin was empty."
    True
    "Nell has just heard a clunk. Bryn thinks the tin is empty."))

(defn story-state [w]
  (cond
    (in "basket-end" w.story) "The mayor sailed in the tin boat and asked for a quieter sea."
    (in "patch-end" w.story) "The mayor stayed ashore and made the basket into a hill."
    (in "basket-voice" w.story) "Nell has given the mayor in the boat a voice; the ending isn't quite finished."
    (in "patch-voice" w.story) "Nell has given the mayor ashore a voice; the ending isn't quite finished."
    (in "spin-story" w.story) "Bryn began a story about a mayor who wanted a quiet trip."
    True "Bryn hasn't begun the story yet."))

(setv story-type
  (connected-story
    "Bryn and the Mayor of Quiet"
    street.id
    "Clunk! Nell points at the cream tin in Bryn's hand. ‘Your boat just spoke.’ Bryn looks down. ‘It can't have. It's empty.’ Pavel stops on Mirror Turn, with a basket beside a small tray. Nell wants a story, Bryn wants to know about that sound, and Pavel would like the mayor in the story to be very important."
    "Predict what the tin will do, then help Nell give the story a different ending."
    {"basket-end" #("mayor-afloat" "The tin boat rests on the basket, with the pebble mayor inside.")
     "patch-end" #("mayor-ashore" "The tin rests on the patch, and the pebble mayor is on the basket.")}

    #((Beat "hear-nell" "hear-nell" nell.id
       "Nell leans toward Bryn's hand, then draws back and gives the tin a stern look. ‘Boats don't say clunk,’ she says. Pavel puts a hand to his ear. ‘This one might be asking for a captain.’ Bryn laughs, though they still look confused. They keep the tin in their hand; Nell asks you to listen for another sound."
       "Nell heard a clunk and asked for another listen."
       :pattern "listen to ?thing about the boat")

      (Beat "spin-story" "spin-story" bryn.id
       "Bryn gives a cough. ‘Once there was a mayor who wanted a very quiet trip. The mayor had a boat just this size and a hat just this big.’ They hold two fingers a long way apart. Nell laughs. Pavel gives the imaginary hat a bow. ‘But the mayor had one problem,’ Bryn says. ‘The boat kept saying things.’"
       "Bryn began the story of a mayor and a talking boat."
       :after #("hear-nell") :pattern "invite ?thing to begin the story")

      (Beat "predict" "predict" nell.id
       "You tell Nell that, if Bryn tips the tin again, you think it will be silent. Bryn nods. ‘I think it's empty too. Perhaps I knocked it against my hand.’ Nell puts her hands over her ears, then leaves a gap between two fingers. ‘I'm listening through here,’ she says. Pavel looks at the tin rather than her fingers."
       "You predicted silence when Bryn tips the tin."
       :after #("spin-story") :pattern "predict silence with ?thing")

      (Beat "rock" "rock" bryn.id
       "Bryn tips the tin gently in their hand. Rattle, clunk. Nell's fingers fly apart. Pavel gives the boat a low bow. ‘The mayor has brought a bell!’ Bryn shakes their head with a smile. ‘I was sure there was nothing in there.’ Your prediction was wrong as well. The sound came from the tin, but none of you has seen inside it yet."
       "Bryn tipped the tin and heard a rattle."
       :after #("predict") :pattern "ask ?thing to tip the tin")

      (Beat "uncover" "uncover" bryn.id
       "Bryn sets the tin on the small tray and opens it. A pebble sits inside, small and gray. ‘I put that there on a walk,’ they say. ‘I forgot all about it.’ They lift the pebble out onto the tray. Nell points at it. ‘That's the mayor! The hat must be on the other side.’ Pavel bends to see."
       "Bryn placed the tin on the tray and found the pebble."
       :after #("rock") :reveal #(#(tin.id tray) #(pebble tray))
       :pattern "ask ?thing to open the tin")

      (Beat "invite" "invite" nell.id
       "Nell studies the pebble, then the empty tin. ‘The mayor can sail, or stay on the land,’ she says. Pavel offers his basket as a boat place, and points to a clear patch as a place for the tin ashore. Bryn invites you to move their tin for the story. Nell wants you to choose what happens; she hasn't moved anything."
       "Nell offered two endings and Bryn invited you to move the tin."
       :after #("uncover") :pattern "plan an ending with ?thing")

      (Beat "choose-basket" "choose-basket" nell.id
       "You suggest that the mayor should sail. Nell nods so hard her glasses slip down her nose. ‘But the boat needs a sea,’ she says. Pavel turns his basket so its broad side can hold the tin. In the story it can be the sea; no water is needed. The tin and pebble are still on the tray."
       "Nell agreed to the boat ending; neither prop moved."
       :after #("invite") :group "ending-choice"
       :pattern "choose the boat ending with ?thing")

      (Beat "boat-tin" "boat-tin" tin.id
       "You lift Bryn's tin from the tray and set it on the basket. The basket gives a little under it, then stays still. ‘That's a very polite sea,’ Pavel says. Nell leans close to the open tin. The pebble mayor is still on the tray, a short way from the boat. Bryn watches the empty boat without touching it."
       "You moved the tin from the tray onto the basket."
       :after #("choose-basket") :reveal #(#(tin.id basket))
       :pattern "sail ?thing to the basket")

      (Beat "boat-pebble" "boat-pebble" pebble
       "You lift the pebble from the tray and settle it inside the tin. It makes a little tick against the bottom. Nell's mouth opens. ‘The mayor has very loud shoes.’ Pavel says that important people often do. Bryn puts a finger to their lips, but the smile on their face makes Nell laugh before anyone can be quiet."
       "You placed the pebble inside the tin on the basket."
       :after #("boat-tin") :reveal #(#(pebble tin.id))
       :pattern "seat ?thing in the boat")

      (Beat "basket-voice" "basket-voice" nell.id
       "Nell gives the mayor a deep, low voice. ‘Sea, please stop making so much sea noise.’ Pavel makes a tiny splash sound with his lips. ‘I said stop!’ says Nell, louder. Bryn is too busy with laughs to answer. The little pebble stays in the tin, and the tin stays on the basket while Nell waits for the sea to reply."
       "Nell spoke for the mayor aboard the boat."
       :after #("boat-pebble") :pattern "hear the boat mayor with ?thing")

      (Beat "basket-end" "basket-end" pavel.id
       "Pavel makes one last tiny splash and whispers, ‘Sorry, Mayor.’ Nell looks into the tin. ‘The mayor says thank you, but please whisper even more quietly.’ Bryn tries to whisper without making a sound, and Nell does it back. The boat is still on its basket sea, with the pebble inside. Nobody can hear the mayor say anything against it now."
       "Pavel answered the mayor in the boat; the boat remains on the basket."
       :after #("basket-voice") :pattern "finish the sea story with ?thing")

      (Beat "choose-patch" "choose-patch" nell.id
       "You suggest that the mayor should stay ashore. Nell considers this with her head on one side. ‘Then the boat can have a rest,’ she says. Pavel points to the clear patch beside the tray, and offers the basket as a hill for the mayor. Bryn likes the idea. The tin and pebble are still where they were on the tray."
       "Nell agreed to the land ending; neither prop moved."
       :after #("invite") :group "ending-choice"
       :pattern "choose the land ending with ?thing")

      (Beat "patch-tin" "patch-tin" tin.id
       "You lift Bryn's tin from the tray and set it on the clear patch. ‘The boat is having a rest,’ Nell tells it. Pavel folds his arms and pretends to be the boat resting. His head tips sideways, and Bryn catches him before he tips too far. The pebble mayor is still on the tray, waiting for a place of its own."
       "You moved the tin from the tray onto the patch."
       :after #("choose-patch") :reveal #(#(tin.id patch))
       :pattern "rest ?thing on the patch")

      (Beat "patch-pebble" "patch-pebble" pebble
       "You lift the pebble from the tray and set it on the basket. Nell crouches to look up at it. ‘That's a good hill,’ she says. ‘The mayor can see all the way to the boat.’ Pavel crouches too, but his knees give a loud crack. Nell points at him. ‘The hill is talking!’ Bryn has to sit down to laugh."
       "You placed the pebble on the basket while the tin rested on the patch."
       :after #("patch-tin") :reveal #(#(pebble basket))
       :pattern "raise ?thing onto the hill")

      (Beat "patch-voice" "patch-voice" nell.id
       "Nell gives the mayor a deep, low voice. ‘Hill, please stop making so much hill noise.’ Pavel bends one knee again. Crack. ‘I said stop!’ says Nell, louder. Bryn laughs and asks whether the mayor would like a quieter hill. Nell looks at the pebble on the basket. ‘No. This one can say sorry.’ The tin remains on the patch."
       "Nell spoke for the mayor on the basket hill."
       :after #("patch-pebble") :pattern "hear the hill mayor with ?thing")

      (Beat "patch-end" "patch-end" pavel.id
       "Pavel whispers, ‘Sorry, Mayor,’ and stands very still. Nell gives him a careful look. ‘You're a good hill now.’ Bryn tries to stand as still as Pavel, but their shoulders keep moving with laughs. The pebble stays on the basket hill, looking toward the tin on the patch. Nell gives the mayor one small, very quiet bow."
       "Pavel answered the mayor ashore; the pebble remains on the basket."
       :after #("patch-voice") :pattern "finish the hill story with ?thing")

      (Beat "pavel-hat" "pavel-hat" pavel.id
       "Pavel puts both hands above his head. ‘A mayor needs a hat wide enough to shade a whole basket,’ he says. Nell asks how the mayor would get through a door. Pavel thinks for a moment. ‘Sideways. Very slowly.’ Bryn tries a sideways step and nearly walks into Pavel. Nell says the hat should have a bell as well."
       "Pavel imagined a very wide hat for the mayor."
       :after #("hear-nell") :pattern "ask ?thing about the hat")

      (Beat "bryn-tin" "bryn-tin" bryn.id
       "Bryn says the little tin has a place on a shelf at home. ‘I brought it out with me today. I like how it fits in my hand, though I seem to have forgotten what I put in it.’ They trace an oval in the air. Nell traces one too, then makes hers enormous. ‘That's the mayor's other boat,’ she says."
       "Bryn described the usual shelf and shape of the tin."
       :after #("spin-story") :pattern "ask ?thing about the little tin")

      (Beat "nell-mayor" "nell-mayor" nell.id
       "Nell says a mayor should be able to tell a funny story and listen to one as well. ‘And have a hat,’ she adds. Pavel asks if the hat gets a vote. Nell shakes her head. ‘It can't talk. It can only fall off.’ She makes a soft plop sound, then waits for Pavel to make one back."
       "Nell described what she wants from a mayor."
       :after #("spin-story") :pattern "ask ?thing about the mayor")

      (Beat "pavel-rattle" "pavel-rattle" pavel.id
       "Pavel tries to make the sound he heard when Bryn tipped the tin. ‘Rattle, clunk,’ he says, very softly. Nell says the clunk was bigger. He tries again, so loud that Bryn jumps and then laughs. ‘That was a whole cart, not a tin,’ they say. Pavel gives both of them a bow and gives the small version one more try."
       "Pavel remembered and copied the sound of the tipped tin."
       :after #("rock") :pattern "ask ?thing to copy the sound")

      (Beat "bryn-mistake" "bryn-mistake" bryn.id
       "Bryn admits they had been certain the tin was empty before they opened it. ‘I remembered taking the other things out, and I thought I'd taken everything.’ Nell asks if the pebble was hiding. ‘Only from my memory,’ Bryn says. Pavel suggests a very small hiding place for a very small mayor. Nell holds her thumb and finger close together."
       "Bryn explained why they had expected an empty tin."
       :after #("uncover") :pattern "ask ?thing about the surprise")

      (Beat "nell-quiet" "nell-quiet" nell.id
       "Nell tries out the mayor's voice without moving any of the story things. ‘Quiet, please,’ she says in a deep voice, and then adds, ‘Except for laughs.’ Pavel asks if he may laugh twice. Nell holds up one finger, then another. ‘Only twice at a time.’ Bryn tries to count their own laughs and loses track at once."
       "Nell tried a voice and a funny rule for the mayor."
       :after #("invite") :pattern "ask ?thing for a quiet voice"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {bryn.id street.id nell.id street.id pavel.id street.id}
    :props {tin.id bryn.id pebble tin.id tray street.id basket street.id patch street.id}
    :local {tray (Entity "feature" "the small tray" #("tray")
                         "A small, flat tray with room for the tin and pebble.")
            basket (Entity "feature" "the broad basket" #("basket")
                           "Pavel's broad basket can be a sea or a hill in the story.")
            patch (Entity "feature" "the clear patch" #("patch")
                          "A clear patch beside the tray.")
            pebble (Entity "feature" "the gray pebble" #("pebble" "mayor")
                           "A small gray pebble, just right for Nell's mayor.")}
    :details {street.id "Mirror Turn bends past the houses. There is room beside the paved way for a small story."
              tin.id "Bryn's small oval tin is cream, with a plain, dull face and a round edge."
              bryn.id "Bryn has a warm voice and a quick smile."
              nell.id "Nell has wire glasses and a low voice."
              pavel.id "Pavel is tall, with gray curls and a warm voice."}
    :aliases {bryn.id #("bryn") nell.id #("nell") pavel.id #("pavel")
              tin.id #("tin" "pocket tin")}
    :fixtures [tin.id pebble tray basket patch]
    :open-holders {tray "on" basket "on" patch "on" tin.id "in"}
    :answers {"where is the tin" tin-place
              "where is the pebble" pebble-place
              "was my prediction right" prediction-state
              "which ending did nell choose" choice-state
              "what did bryn find" discovery-state
              "what happens in the story" story-state}
    :village v))

(setv common #("listen to nell about the boat"
               "invite bryn to begin the story"
               "predict silence with nell"
               "ask bryn to tip the tin"
               "ask bryn to open the tin"
               "plan an ending with nell"))

(setv walkthroughs
  {"basket-end"
   (+ common #("choose the boat ending with nell"
               "sail tin to the basket"
               "seat pebble in the boat"
               "hear the boat mayor with nell"
               "finish the sea story with pavel"))
   "patch-end"
   (+ common #("choose the land ending with nell"
               "rest tin on the patch"
               "raise pebble onto the hill"
               "hear the hill mayor with nell"
               "finish the hill story with pavel"))})

(setv optional-walkthroughs
  {"basket-end"
   (+ common #("ask pavel about the hat"
               "ask bryn about the little tin"
               "ask nell about the mayor"
               "ask pavel to copy the sound"
               "ask bryn about the surprise"
               "ask nell for a quiet voice"
               "choose the boat ending with nell"
               "sail tin to the basket"
               "seat pebble in the boat"
               "hear the boat mayor with nell"
               "finish the sea story with pavel"))})
