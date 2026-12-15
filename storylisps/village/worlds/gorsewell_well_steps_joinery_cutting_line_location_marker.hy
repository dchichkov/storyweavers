"An afternoon remembered at the joinery door."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "well-steps-joinery-cutting-line-location-marker")
      shop (v.fact "well-steps-joinery")
      line (v.fact "well-steps-joinery-cutting-line")
      street (v.fact "haw-lane")
      dev (v.fact "dev-patel")
      jemal (v.fact "jemal-kade")
      kiran (v.fact "kiran-patel")
      tray "afternoon-joke-tray"
      fake "afternoon-joke-paper-tag"
      sheet "afternoon-joke-old-sheet")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.one "owner") shop.id)
             (marker.allowed? "shift" dev.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (get line.fields "access") "staff")
             (= (line.one "building") shop.id)))
(assert (and (= (marker.one "kept-at") line.id)
             (in marker.id (line.targets "objects"))))
(assert (and (= (street.attribute "access") "open")
             (= (shop.one "street") street.id)
             (= (line.one "street") street.id)))
(assert (and (= (get dev.fields "pronouns") "he")
             (= (get jemal.fields "pronouns") "he")
             (= (get kiran.fields "pronouns") "they")))

(setv entry-room street.id
      anchor-facts #("well-steps-joinery-cutting-line-location-marker"
                     "well-steps-joinery"
                     "well-steps-joinery-cutting-line"
                     "haw-lane"
                     "dev-patel"
                     "jemal-kade"
                     "kiran-patel"))

(defn marker-place [w] (at-item w marker.id))
(defn sheet-place [w] (at-item w sheet))

(defn paper-words [w]
  (if (in "read-sheet" w.story)
    "The sheet says, in pencil, ‘rain at door; blue tag on tray.’ It does not say which happened first."
    (if (in "find-sheet" w.story)
      "Kiran found an old sheet, but you have not read its pencil words yet."
      "You have not found the old sheet yet.")))

(defn memories [w]
  (cond
    (and (in "dev-memory" w.story) (in "jemal-revise" w.story))
      "Dev remembers rain and moving the tag. Jemal first remembered a dry afternoon and the tag on its shelf; the sheet made him less sure about the rain."
    (and (in "dev-memory" w.story) (in "jemal-memory" w.story))
      "Dev remembers rain and moving the tag. Jemal remembers a dry afternoon and the tag staying on its shelf."
    (in "dev-memory" w.story)
      "Dev remembers rain and moving the tag. You have not yet heard Jemal's account."
    (in "jemal-memory" w.story)
      "Jemal remembers a dry afternoon and the tag staying on its shelf. You have not yet heard Dev's account."
    True "You have not yet heard either account of that afternoon."))

(defn kiran-story [w]
  (cond
    (in "rain-end" w.story)
      "Kiran has heard the rain part first and has the old sheet."
    (in "tag-end" w.story)
      "Kiran has heard the tag part first; Dev left the marker on the tray."
    (in "rain-question" w.story)
      "Kiran has heard the rain part first and is asking about the old sheet."
    (in "tag-question" w.story)
      "Kiran has heard the tag part first and has seen the marker on the tray."
    (in "rain-choice" w.story)
      "You chose to begin with the rain. Kiran has not heard that part from you yet."
    (in "tag-choice" w.story)
      "You chose to begin with the tag. Kiran has not heard that part from you yet."
    (in "weigh-stories" w.story)
      "Kiran is waiting to hear which part you will tell first."
    True "Kiran has not asked you to choose a part to tell yet."))

(defn joke-state [w]
  (if (in "spot-joke" w.story)
    "Jemal's blue paper tag is a joke, not the wooden marker."
    "A blue paper tag is waiting on the tray; Dev has not yet looked closely at it."))

(setv story-type
  (connected-story
    "Jemal's Flying Tag"
    street.id
    "A blue oval on a tray outside Well Steps Joinery has a message: ‘I can fly.’ Jemal keeps a straight face. Dev stops so suddenly that Kiran nearly walks into him. The afternoon is dry, the paved lane smells slightly of wood, and the joinery door is shut."
    "Find out what Dev and Jemal remember, then choose which part of the afternoon to tell Kiran first."
    {"rain-end" #("rain-first" "Kiran holds the old sheet and has a question ready for later.")
     "tag-end" #("tag-first" "The wooden marker rests on the tray, and Kiran has seen it.")}
    #((Beat "spot-joke" "spot-joke" jemal.id
       "‘It came out by itself,’ Jemal says. Dev reaches toward the blue oval, then stops. You lift one corner: paper, not wood. On the back Jemal has written, ‘Please open the door for me.’ Kiran laughs. Dev laughs too, a little late. ‘For a moment I thought you'd brought the marker out,’ he says."
       "Jemal's flying marker is a paper joke."
       :pattern "spot the joke with ?thing")
      (Beat "dev-memory" "hear-dev-memory" dev.id
       "Dev studies the paper oval. ‘Last time I saw that tag away from its shelf, rain was coming in at the door. I moved it onto a tray while we cleared up.’ He rubs a thumb along his sleeve. ‘Jemal says it stayed on the shelf. I remember being wet, and I remember picking it up.’"
       "Dev remembers rain and moving the marker."
       :after #("spot-joke") :pattern "hear the wet afternoon from ?thing")
      (Beat "jemal-memory" "hear-jemal-memory" jemal.id
       "‘Dry as this,’ Jemal says, holding out a hand to the pale light. ‘I was brushing wood dust off a tray. The tag was up on its shelf the whole time.’ He gives Dev a quick smile. ‘You may have been wet another day.’ Dev opens his mouth, then lets Jemal finish."
       "Jemal remembers dry weather and the marker on its shelf."
       :after #("spot-joke") :pattern "hear the dry afternoon from ?thing")
      (Beat "kiran-question" "invite-kiran" kiran.id
       "Kiran turns the paper joke over, careful not to tear it. ‘I'm telling a story at school. Can you tell me about that afternoon? Start with the part you think I should hear first.’ They want something more interesting than two people saying the other is wrong. ‘You can tell me the rest afterward,’ they add."
       "Kiran wants one part of the afternoon to hear first."
       :after #("spot-joke") :pattern "invite a question from ?thing")
      (Beat "find-sheet" "find-old-sheet" kiran.id
       "‘Wait. Dad gave me a bit of paper that afternoon.’ Kiran opens their pouch and finds a creased old sheet among their things. They lay it on the tray beside Jemal's paper tag. Pencil shows through the fold. ‘I kept it because I liked the little drawing on the other side. I didn't know the words mattered.’"
       "Kiran found an old sheet and put it on the tray."
       :after #("kiran-question") :reveal #(#(sheet tray))
       :pattern "find the old sheet with ?thing")
      (Beat "read-sheet" "read-old-sheet" kiran.id
       "You open the sheet with Kiran. In pencil it says, ‘rain at door; blue tag on tray.’ A small drawing fills the other side. Dev leans closer. Jemal takes off his glasses and puts them on again. The words are real enough, but there is no time written beside either part of the note."
       "The old sheet notes rain and a blue tag on a tray."
       :after #("find-sheet") :pattern "read the old sheet with ?thing")
      (Beat "dev-writing" "recognize-writing" dev.id
       "Dev points without touching the paper. ‘That's my writing. I made the note when we were clearing up, and I gave Kiran the sheet for their drawing.’ He looks at Jemal. ‘I don't know why I didn't write a time. I thought I'd remember.’ The pencil line is light, but the words can still be read."
       "Dev recognizes his writing but did not record a time."
       :after #("read-sheet") :pattern "show the writing to ?thing")
      (Beat "jemal-revise" "reconsider-weather" jemal.id
       "Jemal holds the sheet by two corners, then lets it rest on the tray again. ‘I was sure there was no rain. I may have been inside when it came to the door.’ He still remembers brushing wood dust from a tray. ‘I can't tell you from this note when I did that, though.’"
       "Jemal is less certain the whole afternoon was dry."
       :after #("read-sheet" "jemal-memory") :pattern "show the weather note to ?thing")
      (Beat "paper-limits" "test-paper-note" kiran.id
       "Kiran puts a finger between the two parts of the note. ‘Does this mean the rain came first?’ Dev says the words don't show that. ‘And does it say who moved the tag?’ Jemal shakes his head. Kiran looks disappointed, then grins. ‘Good. I can ask better questions than that at school.’"
       "Kiran found two things the note does not establish."
       :after #("read-sheet" "dev-writing" "jemal-revise")
       :pattern "test the note with ?thing")
      (Beat "weigh-stories" "weigh-afternoon" kiran.id
       "Kiran looks from Dev to Jemal. ‘I want the part you choose first, not a guess dressed up as a fact.’ You could start with the rain and pass them the old sheet. Or you could start with the tag and ask Dev to bring it out. Either way, Kiran can hear the other part later."
       "Kiran is ready for a choice of what to hear first."
       :after #("dev-memory" "jemal-memory" "kiran-question" "paper-limits")
       :pattern "weigh the two stories with ?thing")
      (Beat "rain-choice" "choose-rain" kiran.id
       "‘Start with the rain,’ you say. Kiran nods and gives the old sheet a longer look. ‘Then I want to hear exactly what the note says, not just what someone thought it meant.’ Dev makes room beside the tray. No one has moved the sheet or brought the wooden marker outside yet."
       "You chose to start with the rain."
       :after #("weigh-stories") :group "first-part"
       :pattern "choose the rain with ?thing")
      (Beat "pass-sheet" "pass-old-sheet" sheet
       "You lift the old sheet from the tray and pass it to Kiran. They hold it by the edges, with the drawing facing them, then turn it to the pencil side. The tray still holds Jemal's paper joke. Dev watches Kiran read, but he does not reach across them to point at his words."
       "You passed the old sheet to Kiran."
       :after #("rain-choice") :reveal #(#(sheet kiran.id))
       :pattern "pass the sheet to kiran from ?thing")
      (Beat "rain-question" "tell-rain-part" kiran.id
       "You tell Kiran that Dev remembers rain at the door. The old note also notes rain, although it does not give a time. ‘So Jemal might not have seen it,’ Kiran says. Jemal nods. Kiran keeps the sheet in their hands. ‘Did it make a noise on the paving? That's the part I want next.’"
       "Kiran heard the rain part and asked what it sounded like."
       :after #("pass-sheet") :pattern "tell the rain part to ?thing")
      (Beat "rain-end" "finish-rain-story" kiran.id
       "Dev thinks for a moment. ‘I remember a patter by the door. I can't tell you how long it continued.’ Kiran tries the word aloud: ‘Patter.’ They smile at the sound and keep hold of the sheet. Jemal offers to tell them about the wood dust next, and Kiran says yes."
       "Kiran kept the sheet and wants to hear Jemal next."
       :after #("rain-question") :pattern "finish the rain story with ?thing")
      (Beat "tag-choice" "choose-tag" kiran.id
       "‘Start with the tag,’ you say. Kiran looks from the paper joke to the closed joinery door. ‘Can I see the real one while you tell me?’ Dev says he can bring it from its shelf. He has not gone inside yet, and the paper sheet remains where Kiran left it."
       "You chose to start with the tag."
       :after #("weigh-stories") :group "first-part"
       :pattern "choose the tag with ?thing")
      (Beat "fetch-marker" "fetch-wooden-marker" dev.id
       "Dev goes into the joinery alone. After a short wait he comes back, closing the door behind him. He has the wooden marker in his closed hand. ‘From the Cutting Line shelf,’ he says. Kiran leans forward, but Dev keeps his hand shut for a moment. ‘Not quite as light as Jemal's flying one.’"
       "Dev brought the marker from its shelf and holds it."
       :after #("tag-choice") :reveal #(#(marker.id dev.id))
       :pattern "ask ?thing to fetch the marker")
      (Beat "set-marker" "show-wooden-marker" dev.id
       "You ask Dev to show Kiran the marker. He opens his hand and sets the small blue wooden oval on the tray, beside the paper joke and the old sheet. Its edge is round, its faces plain. Kiran bends close. Jemal taps the paper tag instead. ‘Mine has better handwriting,’ he says."
       "Dev put the wooden marker on the tray."
       :after #("fetch-marker") :reveal #(#(marker.id tray))
       :pattern "ask ?thing to set out the marker")
      (Beat "tag-question" "tell-tag-part" kiran.id
       "You tell Kiran that Dev remembers moving the marker, while Jemal thought it stayed on the shelf. The note notes a blue tag on a tray. Kiran points at the marker in front of them. ‘Seeing it now doesn't tell me where it was then,’ they say. ‘But now I know what they were talking about.’"
       "Kiran heard the tag part and distinguished the present view from the past."
       :after #("set-marker") :pattern "tell the tag part to ?thing")
      (Beat "tag-end" "finish-tag-story" kiran.id
       "Kiran draws an oval in the air, then a much bigger one. ‘Jemal made it fly in the story. I might do that too.’ Dev smiles. ‘Say it was paper when it flew.’ The wooden marker remains on the tray. Jemal asks Kiran whether they would like to hear about the rain next."
       "Kiran saw the marker and wants to make the paper joke part of the story."
       :after #("tag-question") :pattern "finish the tag story with ?thing")
      (Beat "joke-detail" "hear-paper-trick" jemal.id
       "Jemal points to the blue paper. ‘I cut it round with scissors and wrote on the back. I thought Dev would see it at once.’ He smiles at Dev. ‘I didn't expect him to stop that fast.’ Dev says the colour caught his eye before he saw how thin the thing was."
       "Jemal explained how he made his paper joke."
       :after #("spot-joke") :pattern "hear the paper trick from ?thing")
      (Beat "rain-detail" "hear-rain-sound" dev.id
       "‘The sound is what stayed with me,’ Dev says. ‘A quick patter, then water by the door. I thought the tray would keep the tag clear while we worked.’ He pauses. ‘That's how I remember it. The note doesn't tell us whether I moved it before the rain or after.’"
       "Dev described the sound he remembers without assigning a time to the note."
       :after #("dev-memory") :pattern "hear the rain sound from ?thing")
      (Beat "drawing-detail" "hear-drawing-story" kiran.id
       "Kiran says the little drawing on the old sheet is meant to be a boat. ‘I wanted a big sail, but I ran out of paper.’ They tilt their head as if the boat might still be there in front of them. ‘Dad said I could keep the sheet. I put it in my pouch because I liked it.’"
       "Kiran explained why they kept the old sheet."
       :after #("find-sheet") :pattern "hear the drawing story from ?thing"))
    :rooms [street.id shop.id line.id]
    :closed [shop.id line.id]
    :cast {dev.id street.id jemal.id street.id kiran.id street.id}
    :props {marker.id line.id tray street.id fake tray sheet None}
    :local {tray (Entity "feature" "the outside tray" #("tray")
                   "A small tray standing outside the joinery.")
            fake (Entity "feature" "the paper tag" #("paper tag")
                   "A blue paper oval with writing on its back.")
            sheet (Entity "item" "the old sheet" #("sheet" "old sheet")
                    "An old sheet with pencil words on one side and a drawing on the other.")}
    :details {street.id "Haw Lane is paved. The joinery door faces the lane."
              shop.id "The joinery has a wooden door and a wide window."
              line.id "The Cutting Line is inside the joinery."
              marker.id "A small blue wooden oval with plain faces and a round edge."}
    :aliases {dev.id #("dev") jemal.id #("jemal") kiran.id #("kiran")
              marker.id #("marker" "wooden marker" "cutting line marker")}
    :fixtures [marker.id tray fake sheet]
    :open-holders {tray "on"}
    :answers {"where is the marker" marker-place
              "where is the sheet" sheet-place
              "what does the sheet say" paper-words
              "what do they remember" memories
              "what will kiran hear" kiran-story
              "what is the joke" joke-state}
    :village v))

(setv common
  #("spot the joke with jemal"
    "what is the joke"
    "hear the wet afternoon from dev"
    "hear the dry afternoon from jemal"
    "invite a question from kiran"
    "where is the sheet"
    "find the old sheet with kiran"
    "where is the sheet"
    "read the old sheet with kiran"
    "show the writing to dev"
    "show the weather note to jemal"
    "test the note with kiran"
    "weigh the two stories with kiran"))

(setv rain-route
  #("what will kiran hear"
    "choose the rain with kiran"
    "what will kiran hear"
    "where is the sheet"
    "pass the sheet to kiran from old sheet"
    "where is the sheet"
    "tell the rain part to kiran"
    "finish the rain story with kiran"))

(setv tag-route
  #("what will kiran hear"
    "choose the tag with kiran"
    "what will kiran hear"
    "where is the marker"
    "ask dev to fetch the marker"
    "where is the marker"
    "ask dev to set out the marker"
    "where is the marker"
    "tell the tag part to kiran"
    "finish the tag story with kiran"))

(setv extra
  #("hear the paper trick from jemal"
    "hear the rain sound from dev"
    "hear the drawing story from kiran"
    "what do they remember"
    "what does the sheet say"))

(setv walkthroughs
  {"rain-end" (+ common rain-route)
   "tag-end" (+ common tag-route)})

(setv optional-walkthroughs
  {"rain-end" (+ common extra rain-route)
   "tag-end" (+ common extra tag-route)})
