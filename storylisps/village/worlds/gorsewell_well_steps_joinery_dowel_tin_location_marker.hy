"An arrow, a promise, and a plain tag on Haw Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "well-steps-joinery-dowel-tin-location-marker")
      joinery (v.fact "well-steps-joinery")
      tin (v.fact "well-steps-joinery-dowel-tin")
      lane (v.fact "haw-lane")
      dev (v.fact "dev-patel")
      jemal (v.fact "jemal-kade")
      kiran (v.fact "kiran-patel")
      board "arrow-afternoon-board"
      tray "arrow-afternoon-tray"
      card "arrow-afternoon-card"
      note "arrow-afternoon-note")

(assert (and (= (marker.one "owner") joinery.id)
             (= (marker.one "kept-at") tin.id)
             (= (marker.attribute "base") "wood")))
(assert (and (marker.allowed? "shift" dev.id)
             (marker.allowed? "lend" dev.id)))
(assert (and (= (get joinery.fields "access") "staff")
             (= (get tin.fields "access") "staff")
             (= (tin.one "building") joinery.id)))
(assert (and (= (get dev.fields "pronouns") "he")
             (= (get jemal.fields "pronouns") "he")
             (= (get kiran.fields "pronouns") "they")))
(assert (and (= (lane.attribute "access") "open")
             (in "well-steps" (lane.targets "joins"))
             (= (jemal.one "works-at") joinery.id)))

(setv entry-room lane.id
      anchor-facts #("well-steps-joinery-dowel-tin-location-marker"
                     "well-steps-joinery" "well-steps-joinery-dowel-tin"
                     "haw-lane" "dev-patel" "jemal-kade" "kiran-patel"))

(defn marker-place [w]
  (at-item w marker.id))

(defn note-place [w]
  (at-item w note))

(defn card-place [w]
  (at-item w card))

(defn card-face [w]
  (cond
    (in "display-back" w.story)
      "The card is on the board with its blank back showing. The arrow is on the other side."
    (in "turn-card" w.story)
      "The card is on the tray with its blank back showing. The arrow is on the other side."
    True
      "The card is on the board with Kiran's arrow showing."))

(defn promise-state [w]
  (cond
    (in "read-note" w.story)
      "Jemal's note says to show Kiran the tag and ask Dev before it goes. It doesn't say that Dev promised to lend it."
    (in "dev-memory" w.story)
      "Dev remembers promising to show Kiran the tag. Jemal remembers a loan as well. They haven't read the note yet."
    (in "jemal-memory" w.story)
      "Jemal remembers a loan. Dev hasn't yet said what he remembers."
    True
      "The group haven't yet told you what they remember of their promise."))

(defn report-state [w]
  (cond
    (in "choose-showing" w.story)
      "You told Kiran about the promise to show the tag, rather than a promise to lend it."
    (in "choose-asking" w.story)
      "You told Kiran that the note said to ask Dev before the tag went anywhere."
    (in "weigh-report" w.story)
      "Kiran is waiting for you to choose which part of the afternoon to tell them."
    True
      "You haven't chosen a part of the afternoon to tell Kiran."))

(defn tag-seen [w]
  (cond
    (in "lend-marker" w.story)
      "Kiran saw both plain faces on the tray. Kiran has the tag now; it isn't on the tray."
    (in "return-marker" w.story)
      "Kiran saw both plain faces on the tray. Dev has taken the tag back to the Dowel Tin."
    (in "show-marker" w.story)
      "The tag is on the tray. Kiran saw its two plain faces there."
    (in "fetch-marker" w.story)
      "Dev has the tag, but he hasn't shown its faces yet."
    True
      "Kiran hasn't seen the tag this afternoon."))

(defn loan-state [w]
  (cond
    (in "lend-marker" w.story)
      "Dev agreed to lend the tag to Kiran and handed it to them."
    (in "choose-asking" w.story)
      "You chose to tell Kiran about asking Dev. Dev hasn't lent the tag yet."
    (in "return-marker" w.story)
      "Dev took the tag back inside; he didn't lend it."
    (in "choose-showing" w.story)
      "You chose to tell Kiran about showing the tag; no loan has been made."
    (in "explain-note" w.story)
      "Dev says the old note was not a loan. He can decide whether to lend the tag now."
    True
      "Dev hasn't made a loan this afternoon."))

(setv story-type
  (connected-story
    "Kiran's Arrow and Jemal's Note"
    lane.id
    "An arrow points straight at Well Steps Joinery from a card on a board. Kiran steps back to enjoy it. ‘That's what's on the Dowel Tin tag,’ they say. Jemal opens his mouth, then shuts it. Dev looks from the arrow to his friend. A breeze lifts one corner of the card, and Kiran catches it before it can fly."
    "Find out what the group promised, then decide which part Kiran should hear."
    {"showing-end" #("the-note-on-show" "The note remains on the board. The tag is back at the Dowel Tin.")
     "asking-end" #("the-tag-on-loan" "Kiran holds the tag Dev lent them. The card shows its blank back on the board.")}
    #(
      (Beat "notice-arrow" "notice-arrow" kiran.id
        "You point to the arrow. Kiran presses the card flat with one hand. ‘I thought the tag had one just like it. I want to show what I remember, not make up a new sign.’ They look toward Dev and Jemal. ‘You both said something about the tag that afternoon. Did I get the arrow right?’"
        "Kiran wants their card to show what they remember."
        :pattern "point out the arrow to ?thing")

      (Beat "jemal-memory" "jemal-memory" jemal.id
        "Jemal rubs a thumb along the edge of the board. ‘I remember saying Kiran could borrow the tag for a drawing,’ he says. ‘Dev and I had just been talking about the Dowel Tin. I was so sure of the loan that I told Kiran to make room on the card.’ He gives the arrow a doubtful look."
        "Jemal remembers a loan and giving Kiran support for their drawing."
        :after #("notice-arrow")
        :pattern "hear the afternoon from ?thing")

      (Beat "dev-memory" "dev-memory" dev.id
        "Dev shakes his head. ‘I remember promising to show Kiran the tag, not promising a loan. We were talking beside the joinery door, and Jemal wrote something down.’ His voice stays warm, but he takes a moment before adding, ‘I could have forgotten a word. I'd rather see the note than have an argument about it.’"
        "Dev remembers a promise to show the tag."
        :after #("jemal-memory")
        :pattern "hear the promise from ?thing")

      (Beat "find-note" "find-note" jemal.id
        "Jemal pats one pocket, then the other. ‘There it is. I put it away with a pencil, and the pencil has gone somewhere else.’ He takes out a folded note and sets it on the tray beside the board. A corner curls up in the breeze. He holds it down until you can reach the tray."
        "Jemal put his note on the tray."
        :after #("dev-memory")
        :reveal #(#(note tray))
        :pattern "find the note with ?thing")

      (Beat "read-note" "read-note" note
        "You unfold the note on the tray. Jemal's writing says, ‘Show Kiran the tag. Ask Dev before it goes.’ There is no arrow and no word saying that Dev has already agreed to a loan. Jemal leans close enough to read it too. ‘I wrote that,’ he says. ‘I remember the pencil now.’"
        "The note records showing the tag and asking Dev before it goes."
        :after #("find-note")
        :pattern "read the ?thing")

      (Beat "explain-note" "explain-note" dev.id
        "‘That's the part I meant,’ Dev says, tapping the edge of the note. ‘Showing it wasn't the same as lending it. You can ask me about a loan now, though.’ Jemal gives a short laugh. ‘I made the asking into an answer in my head.’ Kiran watches them both. ‘Can we see the tag first?’ they ask."
        "Dev distinguishes the old promise from a possible new loan."
        :after #("read-note")
        :pattern "ask ?thing to explain the note")

      (Beat "fetch-marker" "fetch-marker" dev.id
        "Dev goes into the joinery and comes back with the Dowel Tin location marker in his hand. He keeps his fingers over it while he closes the door. ‘The tag belongs to the joinery,’ he says. ‘I can shift it, and I can decide whether to lend it. First, let's give everyone a proper look.’"
        "Dev brought the marker out and holds it."
        :after #("explain-note")
        :reveal #(#(marker.id dev.id))
        :pattern "ask ?thing to fetch the marker")

      (Beat "show-marker" "show-marker" dev.id
        "Dev sets the marker on the tray beside the note. The cream wood has a gray edge. He turns it over once, slowly, so Kiran can see both faces, then leaves it on the tray. Jemal bends down, his glasses catching the light. Kiran holds their card still against the board and looks from one thing to the other."
        "Dev placed the actual marker on the tray and showed both faces."
        :after #("fetch-marker")
        :reveal #(#(marker.id tray))
        :pattern "ask ?thing to show the marker")

      (Beat "compare-faces" "compare-faces" kiran.id
        "‘Oh,’ says Kiran. ‘Both sides are plain.’ They hold a finger near the arrow on their card without touching the tag. ‘I made that part up. Jemal, when you said I could draw it, I thought you meant you remembered an arrow too.’ Jemal looks uncomfortable. ‘I was thinking about the loan, not the face.’"
        "Kiran discovered that their arrow is not on the marker."
        :after #("show-marker")
        :pattern "compare the faces with ?thing")

      (Beat "turn-card" "turn-card" kiran.id
        "Kiran lifts the card off the board and offers it to you. You turn it over and set it blank side up on the tray. The arrow is still on the other side; it hasn't been rubbed out. ‘That gives me room to decide what to show,’ Kiran says. The marker stays beside the card."
        "You moved the card to the tray with its blank back up."
        :after #("compare-faces")
        :reveal #(#(card tray))
        :pattern "turn the card with ?thing")

      (Beat "weigh-report" "weigh-report" kiran.id
        "Kiran rests a finger on the blank side of the card. ‘Tell me the part you think I should remember. Was it that you were going to show me a plain tag, or that someone had to ask Dev before it went anywhere?’ Jemal starts to answer, then smiles and lets you speak. Dev waits beside the tray."
        "Kiran asks the visitor to choose which part to tell."
        :after #("turn-card")
        :pattern "weigh the story with ?thing")

      (Beat "choose-showing" "choose-showing" kiran.id
        "‘Remember the showing,’ you tell Kiran. ‘The note says they would show you the tag, and both its faces are plain.’ Kiran nods at the note. ‘I'd like that on the board instead of my arrow, so I can read the actual words.’ Dev looks toward the marker. Nothing has moved yet."
        "You chose to tell Kiran about showing the plain tag."
        :after #("weigh-report") :group "arrow-report-choice"
        :pattern "tell the showing part to ?thing")

      (Beat "return-marker" "return-marker" dev.id
        "Dev picks up the marker from the tray. ‘I'll put it back at the Dowel Tin while you make room for the note.’ He takes it through the joinery door and returns without it. Kiran watches the door close. ‘I did get to see it,’ they say, ‘even if I didn't get the face right in my head.’"
        "Dev returned the marker to the Dowel Tin."
        :after #("choose-showing")
        :reveal #(#(marker.id tin.id))
        :pattern "ask ?thing to return the marker")

      (Beat "display-note" "display-note" note
        "You lift Jemal's open note from the tray and set it on the board where the card was. Jemal catches the top corner and tucks it under the edge of the board. The words face outward. Kiran stands back to read them; the blank side of their own card remains on the tray beside you."
        "You moved Jemal's note from the tray to the board."
        :after #("return-marker")
        :reveal #(#(note board))
        :pattern "display the ?thing")

      (Beat "showing-end" "showing-finish" kiran.id
        "Kiran reads the first sentence aloud: ‘Show Kiran the tag.’ They stop there, then grins at Jemal. ‘You can have your note back after I've had another look.’ Jemal agrees. Dev stands beside them on the lane, with the joinery door closed behind him. Kiran leaves the note open on the board for now."
        "Kiran can read the note on the board."
        :after #("display-note")
        :pattern "finish the showing story with ?thing")

      (Beat "choose-asking" "choose-asking" kiran.id
        "‘Remember the asking,’ you tell Kiran. ‘The note says to ask Dev before the tag goes. It doesn't say he had already agreed to lend it.’ Kiran looks at Dev. ‘Then I'd like to ask now. May I hold it while I work out what to draw?’ The tag is still on the tray."
        "You chose to tell Kiran about asking before a loan."
        :after #("weigh-report") :group "arrow-report-choice"
        :pattern "tell the asking part to ?thing")

      (Beat "lend-marker" "lend-marker" dev.id
        "Dev picks up the marker and offers it to Kiran. ‘Yes, you may hold it here while we work out your drawing. Please give it back to me afterward.’ Kiran takes the tag in both hands. Jemal moves the note clear of their elbow. The visitor can no longer inspect the tag on the tray."
        "Dev lent the marker to Kiran, who holds it."
        :after #("choose-asking")
        :reveal #(#(marker.id kiran.id))
        :pattern "ask ?thing to lend the marker")

      (Beat "display-back" "display-back" card
        "You pick up Kiran's card by its corners and set it back on the board, blank side out. Kiran holds the tag beside it, then lowers their hands. ‘A blank face is a start,’ they say. ‘I can make another drawing after I've had a good look.’ The old arrow stays out of sight on the other side."
        "You moved the card to the board with its blank back showing."
        :after #("lend-marker")
        :reveal #(#(card board))
        :pattern "mount the blank side of ?thing")

      (Beat "asking-end" "asking-finish" kiran.id
        "Kiran turns to Dev with the tag still in their hands. ‘I'm glad I asked. I want to try drawing the shape before I give it back.’ Dev smiles. ‘I'll wait here.’ Jemal looks at the blank card on the board. ‘An oval this time,’ he says, tracing one in the air with his finger."
        "Kiran holds the loaned tag while Dev waits."
        :after #("display-back")
        :pattern "finish the asking story with ?thing")

      (Beat "jemal-pencil" "jemal-pencil" jemal.id
        "‘I remember the pencil because it was too blunt,’ Jemal says. ‘I turned the note sideways to write the last words. I don't remember putting an arrow on anything.’ He taps his pocket and smiles. ‘Perhaps the pencil will turn up when I stop looking for it.’ He doesn't claim that his memory proves what was on the tag."
        "Jemal recalls writing the note with a blunt pencil."
        :after #("read-note")
        :pattern "ask ?thing about the pencil")

      (Beat "kiran-drawing" "kiran-drawing" kiran.id
        "Kiran describes making the arrow before Dev brought the tag out. ‘I wanted the card to be easy to read from the lane. I thought the arrow was a detail I remembered, so I drew it big.’ They laugh at themselves. ‘I can keep the drawing without calling it a picture of the tag.’"
        "Kiran explains why they drew the arrow."
        :after #("compare-faces")
        :pattern "ask ?thing about the drawing")
     )
    :rooms [lane.id joinery.id tin.id]
    :closed [joinery.id tin.id]
    :cast {dev.id lane.id jemal.id lane.id kiran.id lane.id}
    :props {marker.id tin.id board lane.id tray lane.id card board note jemal.id}
    :local {board (Entity "feature" "card board" #("board")
                    "A small board with an edge that can hold a card or a note.")
            tray (Entity "feature" "wooden tray" #("tray")
                   "A shallow wooden tray beside the board.")
            card (Entity "feature" "drawing card" #("card")
                   "Kiran's card has a drawing on one face and a blank back.")
            note (Entity "feature" "afternoon note" #("note")
                   "A small note in Jemal's writing.")}
    :details {lane.id "Haw Lane is paved. The joinery door is beside the lane; a board and a tray stand outside."
              marker.id "A light, cream oval of wood with gray trim and two plain faces."
              joinery.id "The stone joinery has a wooden door and a wide window."
              tin.id "The Dowel Tin is inside the joinery."}
    :aliases {dev.id #("dev") jemal.id #("jemal") kiran.id #("kiran")
              marker.id #("marker" "tag")}
    :fixtures [marker.id board tray card note]
    :open-holders {board "on" tray "on"}
    :answers {"where is the marker" marker-place
              "where is the note" note-place
              "where is the card" card-place
              "which side of the card is showing" card-face
              "what did the friends remember" promise-state
              "what did i tell kiran" report-state
              "what did kiran see" tag-seen
              "did dev lend the marker" loan-state}
    :village v))

(setv common
  #("point out the arrow to kiran"
    "hear the afternoon from jemal"
    "hear the promise from dev"
    "where is the note"
    "find the note with jemal"
    "where is the note"
    "read the afternoon note"
    "ask dev to explain the note"
    "where is the marker"
    "ask dev to fetch the marker"
    "where is the marker"
    "ask dev to show the marker"
    "where is the marker"
    "compare the faces with kiran"
    "where is the card"
    "turn the card with kiran"
    "where is the card"
    "weigh the story with kiran"))

(setv showing-route
  #("tell the showing part to kiran"
    "where is the marker"
    "ask dev to return the marker"
    "where is the marker"
    "where is the note"
    "display the afternoon note"
    "where is the note"
    "finish the showing story with kiran"))

(setv asking-route
  #("tell the asking part to kiran"
    "where is the marker"
    "ask dev to lend the marker"
    "where is the marker"
    "where is the card"
    "mount the blank side of drawing card"
    "where is the card"
    "finish the asking story with kiran"))

(setv walkthroughs
  {"showing-end" (+ common showing-route)
   "asking-end" (+ common asking-route)})

(setv optional-walkthroughs
  {"showing-end" (+ common #("ask jemal about the pencil"
                              "ask kiran about the drawing")
                            showing-route)
   "asking-end" (+ common #("ask kiran about the drawing"
                             "ask jemal about the pencil")
                           asking-route)})
