"A card and a note need the same hour."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "erin-muir-satchel")
      erin (v.fact "erin-muir")
      sami (v.fact "sami-park")
      drive (v.fact "maple-drive")
      sill (v.fact "red-sill")
      gallery (v.fact "little-acorn-gallery")
      aid (v.fact "maple-first-aid-room"))

(assert (and (= (satchel.one "owner") erin.id)
             (= (satchel.attribute "base") "cloth")
             (satchel.allowed? "shift" erin.id)
             (satchel.allowed? "lend" erin.id)))
(assert (and (= (get erin.fields "pronouns") "she")
             (= (get sami.fields "pronouns") "he")))
(assert (and (in erin.id (gallery.targets "stewards"))
             (gallery.allowed? "manage" erin.id)
             (in sami.id (aid.targets "workers"))))
(assert (and (in sill.id (drive.targets "joins"))
             (in drive.id (sill.targets "joins"))))
(assert (and (= (drive.attribute "access") "open")
             (= (sill.attribute "access") "open")))

(setv entry-room drive.id
      anchor-facts #("erin-muir-satchel" "erin-muir" "sami-park"
                     "maple-drive" "red-sill" "little-acorn-gallery"
                     "maple-first-aid-room")
      card "muir-hour-gallery-card"
      note "muir-hour-opening-note"
      tray "muir-hour-working-tray"
      waiting "muir-hour-waiting-tray"
      aid-ledge "muir-hour-aid-ledge"
      gallery-ledge "muir-hour-gallery-ledge")

(defn card-place [w] (at-item w card))
(defn note-place [w] (at-item w note))
(defn satchel-place [w] (at-item w satchel.id))

(defn reading [w]
  (cond
    (in "correct-reading" w.story)
    "Sami first read the note as saying closed all afternoon. He looked again: it says open this afternoon."
    (in "mistake-reading" w.story)
    "Sami read the note as saying closed all afternoon. He has not yet looked again."
    (in "recall-promise" w.story)
    "Sami remembers the promise, but he has not read the note yet."
    True "Sami has not yet read the note."))

(defn waiting-state [w]
  (cond
    (in "post-note" w.story)
    "The opening note is on the first aid ledge. The gallery card waits on the waiting tray."
    (in "set-card-aside" w.story)
    "The gallery card is on the waiting tray. The opening note has not yet been posted."
    (in "display-card" w.story)
    "The gallery card is on the gallery ledge. The opening note waits on the working tray."
    (in "pack-card" w.story)
    "The gallery card is in Erin's satchel. The opening note waits on the working tray."
    (in "choose-aid" w.story)
    "The first aid note was chosen, but the card has not yet been set aside."
    (in "choose-gallery" w.story)
    "The gallery card was chosen, but it has not yet been packed."
    (in "compare-errands" w.story)
    "Neither errand has been chosen."
    True "Erin and Sami have not yet compared the two errands."))

(defn promise-state [w]
  (if (in "recall-promise" w.story)
    "Erin promised that Sami would read the opening note before anyone else took it. She decides where it goes afterward. He did not promise to carry her satchel."
    "Sami has not yet told you about the promise."))

(setv story-type
 (connected-story
  "Erin's Card Before the Bell"
  drive.id
  "A cream satchel swings against Erin's coat, and a card slides across Maple Drive. Sami catches the empty tray but not the card. ‘That was meant for the gallery,’ Erin says. ‘The opening note is needed too, and the bell will go before we can do both.’ Sami reaches for the satchel, then stops himself. The card flutters against the curb."
  "Help Erin and Sami choose which errand reaches its place before the bell."
  {"gallery-end" #("gallery-card-out" "The gallery card is out on Red Sill; the opening note waits on Maple Drive.")
   "aid-end" #("opening-note-out" "The opening note is out on Maple Drive; the gallery card waits there too.")}
  #(
    (Beat "steady-card" "steady-card" card
     "You catch the card against the curb and set it on Sami's working tray. A little grit stays on your fingers. The card has a small acorn drawn on it and a time for people to bring pictures to the gallery. Erin lets out a breath. ‘I made that for the window. I don't want it to spend the afternoon in the road.’"
     "The visitor moved the gallery card from the street to the working tray."
     :reveal #(#(card tray))
     :pattern "steady ?thing on the tray")

    (Beat "recall-promise" "recall-promise" sami.id
     "Sami holds up a finger. ‘I nearly took Erin's bag. I said I'd read the opening note before anyone else took the note, not that I'd take her satchel.’ Erin nods. She promised to show him the note first because he knows the first aid room's hours. After he reads it, she can decide where the note goes."
     "Sami recalled Erin's promise about the opening note."
     :after #("steady-card")
     :pattern "recall the promise with ?thing")

    (Beat "mistake-reading" "mistake-reading" sami.id
     "Erin takes the note from her satchel and holds it up for Sami. He reads quickly. ‘Closed all afternoon? Then there isn't much point posting it.’ She lets him take the note, and he sets it on the pavement beside the tray. Erin bends to see the writing. ‘Wait. That first word isn't closed, Sami. Please read it again.’"
     "Sami read the note wrong and set it on the pavement."
     :after #("recall-promise")
     :reveal #(#(note drive.id))
     :pattern "read the opening note with ?thing")

    (Beat "correct-reading" "correct-reading" note
     "You point to the first word. Sami crouches beside you, his finger under the line. ‘Open. I was wrong. Open this afternoon.’ He gives a short laugh, then looks at Erin. With her agreement, you lift the note onto the working tray beside the card. If it had stayed on the pavement, people might never have seen the correct hours."
     "Sami corrected his reading; the visitor moved the note to the working tray."
     :after #("mistake-reading")
     :reveal #(#(note tray))
     :pattern "correct ?thing")

    (Beat "compare-errands" "compare-errands" erin.id
     "Erin points along Red Sill. ‘I can carry the gallery card over there, but I can't get back in time to put the note out too.’ Sami taps the edge of the tray. ‘Or we can post the note here, and the card waits.’ The bell is not far off. Erin asks you to choose which one they should do first."
     "Erin and Sami offered the visitor a choice between the two errands."
     :after #("correct-reading")
     :pattern "compare the errands with ?thing")

    (Beat "choose-gallery" "choose-gallery" erin.id
     "‘The gallery card first,’ you say. Erin looks toward Red Sill and nods. ‘Then the note will have to wait here until after the bell.’ Sami rests his hand near the tray, without covering either piece of paper. The card and the note are still side by side. Erin opens her satchel, ready to pack the card herself."
     "The visitor chose the gallery; neither paper has moved yet."
     :after #("compare-errands")
     :group "muir-hour-choice"
     :pattern "choose the gallery with ?thing")

    (Beat "pack-card" "pack-card" erin.id
     "Erin lifts the card from the tray and slides it into her satchel, with the drawing facing the plain cloth. She closes the bag and keeps its handle in her hand. The opening note remains on the working tray. Sami watches the card disappear. ‘I'll stay by the note,’ he says. ‘It won't be out for people to read yet.’"
     "Erin put the gallery card in her satchel; the note stayed on the tray."
     :after #("choose-gallery")
     :reveal #(#(card satchel.id))
     :pattern "pack the card with ?thing")

    (Beat "head-gallery" "head-gallery" erin.id
     "Erin turns toward the joining street. ‘I'll meet you by the gallery,’ she says. Her boots make a quick sound on the paving as she walks to Red Sill, the satchel still in her hand. Sami remains beside the tray on Maple Drive. You can follow Erin along the public street; she has not yet taken the card out."
     "Erin carried her satchel to Red Sill."
     :after #("pack-card")
     :reveal #(#(erin.id sill.id))
     :pattern "walk ahead with ?thing")

    (Beat "display-card" "display-card" erin.id
     "Outside the gallery, Erin opens her satchel and takes out the card. You hold the corner while she sets it on the little ledge facing the street. The acorn and the time are visible. A breeze lifts the corner, so Erin presses the card under the edge of the ledge. ‘There,’ she says. ‘People can see it before the bell.’"
     "Erin moved the gallery card from her satchel to the gallery ledge."
     :after #("head-gallery")
     :reveal #(#(card gallery-ledge))
     :pattern "set the card out with ?thing")

    (Beat "gallery-end" "gallery-end" erin.id
     "The bell sounds as Erin steps back from the ledge. She reads the time on the card once from the street, then smiles at you. ‘They can see it from here.’ She closes her empty satchel. Back on Maple Drive, Sami is staying beside the note; it will need another trip to the first aid ledge after the bell."
     "The gallery card reached the ledge before the bell; the note waits."
     :after #("display-card")
     :pattern "finish the gallery errand with ?thing")

    (Beat "choose-aid" "choose-aid" sami.id
     "‘The opening note first,’ you say. Sami's face lights up. ‘Good. People will know they can come this afternoon.’ Erin looks at the card for a moment, then agrees that it can wait until after the bell. Neither paper moves as a result of the choice. The card is still beside the note on the working tray."
     "The visitor chose the opening note; neither paper has moved yet."
     :after #("compare-errands")
     :group "muir-hour-choice"
     :pattern "choose the opening note with ?thing")

    (Beat "set-card-aside" "set-card-aside" card
     "You lift the gallery card by its dry edges and set it on the waiting tray. Erin turns the little acorn toward the street, but the card is still on Maple Drive, not at the gallery. ‘I'll take it over after the bell,’ she says. The opening note is alone on the working tray now, ready to be posted."
     "The visitor moved the gallery card to the waiting tray."
     :after #("choose-aid")
     :reveal #(#(card waiting))
     :pattern "set ?thing aside")

    (Beat "post-note" "post-note" note
     "With Erin's agreement, you take the note from the working tray and set it on the ledge outside the first aid room. Sami holds its top edge while you tuck the bottom under the lip of the ledge. The words face the street: open this afternoon. Erin stays by the waiting card, her satchel at her side. The bell has not sounded yet."
     "The visitor moved the opening note to the first aid ledge."
     :after #("set-card-aside")
     :reveal #(#(note aid-ledge))
     :pattern "post ?thing")

    (Beat "read-posted" "read-posted" sami.id
     "Sami takes two steps back and reads the note from the pavement. ‘Open this afternoon,’ he says, with care this time. He grins at his own slow reading. A passer can see the whole line without lifting the paper. Erin points out that the card is still waiting on the other tray; Sami nods and leaves the note where it is."
     "Sami read the posted opening note from the street."
     :after #("post-note")
     :pattern "read the posted note with ?thing")

    (Beat "aid-end" "aid-end" sami.id
     "The bell sounds while Sami is still beside the ledge. He turns to Erin. ‘The note made it. I'm glad you asked me to read that word again.’ Erin picks up her satchel handle but leaves the card on the waiting tray for now. She can take it to Red Sill after the bell; it is not at the gallery yet."
     "The opening note reached the ledge before the bell; the gallery card waits."
     :after #("read-posted")
     :pattern "finish the first aid errand with ?thing")

    (Beat "satchel-story" "satchel-story" erin.id
     "Erin lifts the handle a little. ‘It's a light bag, but the handle is firm. I like it for carrying papers when the wind is up.’ The cream cloth has a gray trim and smells slightly of wood. ‘I'll keep hold of it today,’ she adds. She gives you a quick smile, as if glad the card did not get farther along the street."
     "Erin described her satchel and said she would keep hold of it."
     :after #("steady-card")
     :pattern "ask ?thing about her satchel")

    (Beat "promise-story" "promise-story" sami.id
     "‘The note is for the room where I work,’ Sami says. ‘Erin asked me to read it before anyone else took it, and she promised to show me first.’ He rubs a finger over his chin. ‘That doesn't make me the owner of her bag. I nearly reached for it out of habit, but she hadn't lent it to me.’"
     "Sami explained why he was to read the note first."
     :after #("recall-promise")
     :pattern "ask ?thing about his promise")

    (Beat "gallery-story" "gallery-story" erin.id
     "‘I help at Little Acorn Gallery,’ Erin says. ‘I want people to see when they can bring their pictures. A card by the street can catch someone who wasn't planning to come in.’ She draws a little acorn in the air with her finger. ‘I put one on the card so it would be easy to find among the other writing.’"
     "Erin explained what she wants the gallery card to do."
     :after #("steady-card")
     :pattern "ask ?thing about the gallery")

    (Beat "note-story" "note-story" sami.id
     "Sami says, ‘The note gives the afternoon opening time. It doesn't have anyone's name or anything private on it.’ He makes a small shape in the air with his fingers. ‘I saw one word too quickly and made the whole line mean the opposite. Thank you for pointing at it instead of just taking my word for it.’"
     "Sami described the note and his earlier mistake."
     :after #("correct-reading")
     :pattern "ask ?thing about the note")

    (Beat "fall-story" "fall-story" erin.id
     "‘I saw the card slip from the tray,’ Erin says. ‘For a moment I thought it would go all the way across the road.’ She shows you the space between her thumb and finger. ‘I had only one corner. Then the breeze took it.’ She laughs softly. ‘You were closer to the curb than I was, and you caught it.’"
     "Erin described what she saw when the card fell."
     :after #("steady-card")
     :pattern "ask ?thing about the falling card")

    (Beat "waiting-story" "waiting-story" sami.id
     "Sami looks at the two places for the papers. ‘The waiting tray keeps the card off the pavement. The working tray is a good place for the note until someone can take it to the ledge.’ He pauses. ‘A paper on a tray isn't the same as a paper at its place. Someone still has to make that trip.’"
     "Sami explained the difference between waiting and reaching a ledge."
     :after #("compare-errands")
     :pattern "ask ?thing about the trays")
   )
  :rooms [drive.id sill.id]
  :cast {erin.id drive.id sami.id drive.id}
  :props {satchel.id erin.id
          card drive.id
          note erin.id
          tray drive.id
          waiting drive.id
          aid-ledge drive.id
          gallery-ledge sill.id}
  :local {card (Entity "feature" "the gallery card" #("card")
                 "A card with a small acorn and a time for bringing pictures to the gallery.")
          note (Entity "feature" "the opening note" #("note")
                 "A note saying the first aid room is open this afternoon.")
          tray (Entity "feature" "the working tray" #("working tray")
                 "A shallow tray with room for two pieces of paper.")
          waiting (Entity "feature" "the waiting tray" #("waiting tray")
                 "A dry tray where a card can wait off the pavement.")
          aid-ledge (Entity "feature" "the first aid ledge" #("first aid ledge")
                 "A ledge outside the first aid room, visible from Maple Drive.")
          gallery-ledge (Entity "feature" "the gallery ledge" #("gallery ledge")
                 "A little ledge outside the gallery, visible from Red Sill.")}
  :fixtures [satchel.id card note tray waiting aid-ledge gallery-ledge]
  :open-holders {satchel.id "in" tray "on" waiting "on"
                 aid-ledge "on" gallery-ledge "on"}
  :aliases {erin.id #("erin") sami.id #("sami")
            satchel.id #("satchel")}
  :answers {"where is the gallery card" card-place
            "where is the opening note" note-place
            "where is erins satchel" satchel-place
            "what did sami read" reading
            "what is waiting" waiting-state
            "what was the promise" promise-state}
  :village v))

(setv common
 #("steady the gallery card on the tray"
   "where is the gallery card"
   "where is the opening note"
   "recall the promise with sami"
   "what was the promise"
   "where is the opening note"
   "read the opening note with sami"
   "where is the opening note"
   "what did sami read"
   "correct the opening note"
   "where is the opening note"
   "what did sami read"
   "compare the errands with erin"
   "what is waiting"))

(setv gallery-route
 #("choose the gallery with erin"
   "where is the gallery card"
   "what is waiting"
   "pack the card with erin"
   "where is the gallery card"
   "where is erins satchel"
   "walk ahead with erin"
   "where is erins satchel"
   "go to red sill"
   "where is the gallery card"
   "set the card out with erin"
   "where is the gallery card"
   "what is waiting"
   "finish the gallery errand with erin"))

(setv aid-route
 #("choose the opening note with sami"
   "where is the gallery card"
   "what is waiting"
   "set the gallery card aside"
   "where is the gallery card"
   "where is the opening note"
   "post the opening note"
   "where is the opening note"
   "what is waiting"
   "read the posted note with sami"
   "finish the first aid errand with sami"))

(setv walkthroughs
 {"gallery-end" (+ common gallery-route)
  "aid-end" (+ common aid-route)})

(setv optional-walkthroughs
 {"gallery-end"
  (+ common
     #("ask erin about her satchel"
       "ask sami about his promise"
       "ask erin about the gallery"
       "ask sami about the note"
       "ask erin about the falling card"
       "ask sami about the trays")
     gallery-route)
  "aid-end"
  (+ common
     #("ask sami about his promise"
       "ask erin about the falling card"
       "ask sami about the note"
       "ask erin about her satchel"
       "ask erin about the gallery"
       "ask sami about the trays")
     aid-route)})
