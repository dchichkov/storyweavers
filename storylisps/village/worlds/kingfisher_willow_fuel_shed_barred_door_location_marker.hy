"An arrow, a plain tag, and two accounts of an afternoon."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "willow-fuel-shed-barred-door-location-marker")
      shed (v.fact "willow-fuel-shed")
      barred (v.fact "willow-fuel-shed-barred-door")
      road (v.fact "willow-run")
      leat (v.fact "leat-road")
      liv (v.fact "liv-aster")
      beni (v.fact "beni-saab")
      vik (v.fact "vik-crow")
      patch "arrow-afternoon-patch"
      tray "arrow-afternoon-tray"
      sketch "arrow-afternoon-sketch"
      card "arrow-afternoon-card"
      ledge "arrow-afternoon-ledge")

(assert (= (marker.one "owner") shed.id))
(assert (marker.allowed? "shift" liv.id))
(assert (= (get shed.fields "access") "staff"))
(assert (in leat.id (road.targets "joins")))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")
             (= (get vik.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("willow-fuel-shed-barred-door-location-marker"
                     "willow-fuel-shed"
                     "willow-fuel-shed-barred-door"
                     "willow-run"
                     "leat-road"
                     "liv-aster"
                     "beni-saab"
                     "vik-crow"))

(defn marker-place [w]
  (at-item w marker.id))

(defn sketch-place [w]
  (at-item w sketch))

(defn card-place [w]
  (at-item w card))

(defn arrow-memory [w]
  (cond
    (in "beni-remembers" w.story)
    "Beni remembers an arrow on the marker that afternoon. He made his sketch the next day from memory, not by copying the marker."
    (in "compare-faces" w.story)
    "The marker was plain on both faces when Liv showed it. Beni has not yet explained when he drew his arrow."
    (in "beni-account" w.story)
    "Beni remembers an arrow on the marker. His sketch also has an arrow, but he has not yet said when he drew it."
    True
    "Beni has not yet given you his account of the afternoon."))

(defn marker-evidence [w]
  (cond
    (in "compare-faces" w.story)
    "You saw both faces of the marker: they were plain today. That does not show what was on it on the earlier afternoon."
    (in "bring-marker" w.story)
    "Liv brought the marker outside. You have not yet compared both faces with the sketch."
    True
    "You have not yet seen the marker in this visit."))

(defn card-words [w]
  (cond
    (in "write-uncertain" w.story)
    "The card says that Liv and Beni remember the afternoon differently, and that the earlier face is uncertain."
    (in "write-plain" w.story)
    "The card says that the marker was plain on both faces when Liv showed it today."
    (in "choose-uncertain" w.story)
    "You chose to write about the uncertain memory, but have not written it yet."
    (in "choose-plain" w.story)
    "You chose to write about the plain marker today, but have not written it yet."
    (in "receive-card" w.story)
    "Liv gave you a card; you have not written either account on it."
    True
    "Liv has not given you a card yet."))

(defn vik-news [w]
  (cond
    (in "hand-card" w.story)
    "Vik has the card about the uncertain memory. He can read it, but it is not on the public ledge."
    (in "display-card" w.story)
    "Vik heard about the plain faces seen today. The card with that observation is on the public ledge."
    (in "show-card" w.story)
    "Vik has seen the card and heard that there are two possible accounts; you have not yet given him either written account."
    True
    "You have not yet brought the card to Vik."))

(setv story-type
  (connected-story
    "Beni's Arrow and Liv's Plain Tag"
    road.id
    "An arrow slides across Willow Run. It is only a pencil arrow on a small sketch, held by Beni, but Liv stops so suddenly that he nearly drops it. ‘That arrow was on the marker,’ he says. ‘I don't remember one,’ Liv answers. Vik is waiting on Leat Road for information about that afternoon, and both want him to hear something he can use."
    "Find out what the sketch and the marker can show, then choose what to tell Vik."
    {"plain-end" #("plain-on-ledge"
                   "The card about today's plain marker stays on the ledge for others to see.")
     "uncertain-end" #("uncertainty-in-hand"
                       "Vik keeps the card about the uncertain afternoon in his hand.")}
    #(
      (Beat "call-liv" "call-liv" liv.id
        "Liv catches the edge of Beni's sketch before the breeze folds it over his hand. ‘I remember a plain little tag,’ she says. ‘I want Vik to know what we can actually show him, not just which of us speaks louder.’ Her voice is warm, but her finger stays on the empty space beside the pencil arrow. She asks you to listen to Beni before either of them sends a message."
        "Liv wants Vik to hear what the evidence can show."
        :pattern "call ?thing over")

      (Beat "beni-account" "hear-beni" beni.id
        "Beni holds the sketch up at eye level. ‘The arrow was on the tag. It pointed this way,’ he says, turning his hand toward Leat Road. He wants Vik to have a clear direction, not a story with a hole in it. Liv looks at the drawing without touching it. Beni's pencil line is dark and sure; that does not yet tell you when he made it."
        "Beni remembers an arrow and wants to give Vik a clear direction."
        :after #("call-liv")
        :pattern "invite ?thing to remember")

      (Beat "test-turn" "test-turn" beni.id
        "‘I can show you the turn,’ Beni says. He tries to hold the sketch with his elbow while pointing, but the paper slips before he can make his point. It lands arrow up on the clear patch. He reaches for it, stops, and laughs at himself. ‘That didn't work. I was so sure I could do both.’ Now the drawing can be seen without him holding it."
        "Beni's attempt to point while holding the sketch failed; the sketch fell."
        :after #("beni-account")
        :reveal #(#(sketch patch))
        :pattern "test the turn with ?thing")

      (Beat "read-sketch" "read-sketch" beni.id
        "You crouch beside Beni and follow the pencil line on the paper. The arrow is part of a little drawing of a tag, not a loose mark on the street. Beni points to the round end he drew. ‘There. That's how I remember it.’ Liv kneels on the other side, her curls falling forward. Neither of them moves the paper or calls the drawing the tag itself."
        "The fallen sketch shows Beni's drawing of a tag with an arrow."
        :after #("test-turn")
        :pattern "read the sketch with ?thing")

      (Beat "bring-marker" "bring-marker" liv.id
        "Liv looks from the sketch toward the shed. ‘I can bring the marker out for a moment,’ she says. She goes in by herself and returns with the small wooden tag, then sets it on the tray beside you. Its brown face catches the soft light without a shine. Beni bends close, leaving his drawing on the patch. The visitor has not had to enter the shed."
        "Liv brought the actual marker outside and set it on the tray."
        :after #("read-sketch")
        :reveal #(#(marker.id tray))
        :pattern "ask ?thing to bring the marker")

      (Beat "compare-faces" "compare-faces" liv.id
        "At your request, Liv turns the marker over on the tray. Both faces are plain; the edge is round, and the wood is brown with gray trim. You compare it with Beni's arrow on the paper. ‘Plain now,’ Liv says. ‘That part we can all see.’ Beni rubs his chin. The present face of the tag cannot, by itself, settle what either friend saw on the earlier afternoon."
        "Both faces of the marker were plain when shown today."
        :after #("bring-marker")
        :pattern "compare the faces with ?thing")

      (Beat "beni-remembers" "question-pencil" beni.id
        "You ask Beni when he made the drawing. He opens his mouth, then closes it. ‘The next day. I drew what I remembered; I didn't copy the tag.’ He had been treating his own arrow as if it were a second look at the marker. Liv lets out a long breath. Beni still remembers an arrow, but the sketch no longer makes him so certain that it was on the wood."
        "Beni drew the arrow the next day from memory, not from the tag."
        :after #("compare-faces")
        :pattern "question ?thing about the pencil")

      (Beat "shift-detail" "discuss-shift" liv.id
        "‘The marker belongs to the shed,’ Liv says. ‘I'm the one who can shift it. If you want another look, ask me rather than carrying it off.’ She runs a finger around an imaginary oval in the air. ‘It is easy to give a small thing a big job. This one marks a place; it doesn't tell us what Beni saw yesterday.’"
        "Liv explained that she can shift the shed's marker."
        :after #("call-liv")
        :pattern "ask ?thing who can shift the marker")

      (Beat "receive-card" "receive-card" liv.id
        "Liv offers you a small card with one corner folded. ‘Vik is on Leat Road. You can take this to him and write the part you decide to tell him.’ She lends you her pencil long enough to make a mark later. Beni wants the arrow mentioned, though he no longer wants the drawing passed off as a second sighting. You take the card with you."
        "Liv gave the visitor a card to take to Vik."
        :after #("beni-remembers")
        :reveal #(#(card "pack"))
        :pattern "accept a card from ?thing")

      (Beat "return-marker" "return-marker" liv.id
        "Liv lifts the marker from the tray. For a moment its round edge rests against her thumb; then she carries it back into the shed and returns alone. ‘It's back at the Barred Door,’ she says. Beni looks at the empty tray, then at his sketch on the patch. He does not ask her to bring the tag out again merely to make his drawing look more certain."
        "Liv returned the marker to the Barred Door."
        :after #("compare-faces")
        :reveal #(#(marker.id barred.id))
        :pattern "ask ?thing to return the marker")

      (Beat "prepare-message" "prepare-message" beni.id
        "Beni folds his arms and looks along the road. ‘Tell Vik I still remember an arrow,’ he says. ‘But tell him when I drew mine, if you tell him about the sketch.’ Liv wants the plain faces seen today to have their chance as well. They leave the choice of what to write to you. Beni gives you a small nod instead of pointing this time."
        "Beni asked that his drawing not be treated as a second sighting."
        :after #("beni-remembers" "receive-card" "return-marker")
        :carry #(card)
        :pattern "settle the message with ?thing")

      (Beat "show-card" "show-card" vik.id
        "Vik waits on Leat Road by a low, dry ledge. You show him the card and explain that Liv and Beni remember the afternoon differently. ‘I was hoping for a direction,’ he says, ‘but I'd rather know which part you're sure of.’ He leaves space on the ledge and offers you time to write. The card is still yours to carry; nothing has been placed there yet."
        "Vik is ready to hear a chosen account."
        :after #("prepare-message")
        :carry #(card)
        :pattern "show the card to ?thing")

      (Beat "choose-plain" "choose-plain" vik.id
        "You tell Vik you will write what you saw today: both faces of the marker were plain. He nods. ‘That gives people something definite, even if it doesn't tell them about the afternoon.’ He suggests leaving the card on the ledge, where it can be read without his having to repeat it. You have chosen the account, but the card is still in your hand."
        "The visitor chose to report the plain faces of the marker today."
        :after #("show-card")
        :carry #(card)
        :group "account-choice"
        :pattern "choose the plain faces with ?thing")

      (Beat "write-plain" "write-plain" vik.id
        "You write that Liv showed you the marker today and that both faces were plain. Vik reads the words over your shoulder. ‘Today is important,’ he says, tapping that word without touching the paper. You leave out a claim about the earlier afternoon. The card is still with you, its folded corner lifting in the breeze; the writing has not yet been displayed."
        "The card now records the plain faces seen today."
        :after #("choose-plain")
        :carry #(card)
        :pattern "write the plain faces for ?thing")

      (Beat "display-card" "display-card" vik.id
        "You set the card on the dry ledge, with its folded corner tucked under the edge. Vik bends to read it from the road. The words can be seen without taking the card from anyone's hand. ‘That's a good account of today,’ he says. A little breeze lifts the free edge and lets it fall again. The card remains on the ledge, not in your pack."
        "The card about today's plain faces is on the public ledge."
        :after #("write-plain")
        :carry #(card)
        :reveal #(#(card ledge))
        :pattern "display the plain account with ?thing")

      (Beat "plain-end" "finish-plain" vik.id
        "Vik stands back so the card can be read from the road. ‘I can't use it as a direction for that afternoon,’ he says, ‘but I can tell people what you saw today.’ He smiles at the folded corner that won't lie flat. The pencil words remain on the ledge, while the marker itself is back at the Barred Door. Vik leaves the card where you placed it."
        "Vik leaves the account of today's observation on the ledge."
        :after #("display-card")
        :pattern "finish the plain account with ?thing")

      (Beat "choose-uncertain" "choose-uncertain" vik.id
        "You tell Vik you will write about the difference in Liv's and Beni's memories. He looks disappointed for a moment. ‘So I still don't get my direction?’ ‘Not from this,’ you say. Then he holds out his hand for the card when it is ready. He would rather keep this account with him than have a passing reader mistake uncertainty for a sign. The card has not moved yet."
        "The visitor chose to report the uncertain memory."
        :after #("show-card")
        :carry #(card)
        :group "account-choice"
        :pattern "choose the uncertain memory with ?thing")

      (Beat "write-uncertain" "write-uncertain" vik.id
        "You write that Liv remembers a plain tag, Beni remembers an arrow, and neither the present tag nor his next day drawing settles the earlier afternoon. Vik reads slowly. ‘That's less help for finding a turn,’ he says, ‘but it stops me giving someone a direction I can't be sure of.’ The card remains in your hand while the pencil line dries against the paper."
        "The card now records the two memories and their uncertainty."
        :after #("choose-uncertain")
        :carry #(card)
        :pattern "write the uncertain memory for ?thing")

      (Beat "hand-card" "hand-card" vik.id
        "You give the card to Vik. He holds it by the folded corner and reads the words again, his lips moving silently. The ledge beside him stays empty. ‘I can ask Liv and Beni more before I pass this on,’ he says. The answer is less tidy than an arrow, but in his hand it is less likely to be read as a direction by someone passing."
        "Vik holds the card about the uncertain afternoon."
        :after #("write-uncertain")
        :carry #(card)
        :reveal #(#(card vik.id))
        :pattern "hand the uncertain account to ?thing")

      (Beat "uncertain-end" "finish-uncertain" vik.id
        "Vik keeps the card in his hand rather than leaving it on the ledge. ‘I'll ask before I send anyone that way,’ he says. He gives the empty ledge a sideways look. ‘Not much of a sign, is it?’ Then he smiles. The missing direction is a problem, but he has room to find out more without first having to take back a direction he gave as certain."
        "Vik keeps the uncertain account and plans to ask more."
        :after #("hand-card")
        :pattern "finish the uncertain account with ?thing")

      (Beat "turn-detail" "discuss-turn" beni.id
        "Beni points along Willow Run, keeping his hands clear of the sketch this time. ‘I wanted the arrow to make the turn easy to explain. I can still tell Vik which way I remember going, but I shouldn't say the drawing proves the tag showed it.’ He glances at Liv. ‘You were right to ask when I drew it,’ he adds, though his own memory has not disappeared."
        "Beni distinguished his remembered turn from proof on the tag."
        :after #("beni-remembers")
        :pattern "ask ?thing about the turn")

      (Beat "ledge-detail" "discuss-ledge" vik.id
        "Vik runs a hand just above the low ledge without disturbing anything on it. ‘It's dry here, and a card can be read from the road,’ he says. ‘That makes it useful when I want other people to see a short account. It also means a short account may travel without all the words around it.’ He looks at you, waiting to hear which words you want to use."
        "Vik explained the reach and limits of a public card."
        :after #("show-card")
        :pattern "ask ?thing about the ledge")
      )
    :rooms [road.id leat.id shed.id barred.id]
    :closed [shed.id barred.id]
    :cast {liv.id road.id beni.id road.id vik.id leat.id}
    :props {marker.id barred.id
            patch road.id
            tray road.id
            sketch beni.id
            card None
            ledge leat.id}
    :local {patch (Entity "feature" "clear patch" #("patch")
                    "A clear patch beside the paved road.")
            tray (Entity "feature" "small tray" #("tray")
                   "A small tray beside the public path.")
            sketch (Entity "feature" "pencil sketch" #("sketch" "drawing")
                     "A pencil sketch of a round ended tag, with an arrow drawn on it.")
            card (Entity "item" "folded corner card" #("card")
                   "A small card with one corner folded.")
            ledge (Entity "feature" "dry ledge" #("ledge")
                    "A low, dry ledge beside Leat Road.")}
    :fixtures [marker.id patch tray sketch ledge]
    :open-holders {patch "on" tray "on" ledge "on"}
    :aliases {liv.id #("liv")
              beni.id #("beni")
              vik.id #("vik")
              marker.id #("marker" "tag")}
    :answers {"where is the marker" marker-place
              "where is the sketch" sketch-place
              "where is the card" card-place
              "what does beni remember" arrow-memory
              "what did the marker show" marker-evidence
              "what is on the card" card-words
              "what has vik heard" vik-news}
    :village v))

(setv common
  #("call liv over"
    "invite beni to remember"
    "where is the sketch"
    "test the turn with beni"
    "where is the sketch"
    "read the sketch with beni"
    "where is the marker"
    "ask liv to bring the marker"
    "where is the marker"
    "compare the faces with liv"
    "question beni about the pencil"
    "where is the card"
    "accept a card from liv"
    "where is the card"
    "where is the marker"
    "ask liv to return the marker"
    "where is the marker"
    "settle the message with beni"
    "go to leat road"
    "show the card to vik"))

(setv walkthroughs
  {"plain-end"
   (+ common #("choose the plain faces with vik"
               "what is on the card"
               "write the plain faces for vik"
               "what is on the card"
               "where is the card"
               "display the plain account with vik"
               "where is the card"
               "finish the plain account with vik"))
   "uncertain-end"
   (+ common #("choose the uncertain memory with vik"
               "what is on the card"
               "write the uncertain memory for vik"
               "what is on the card"
               "where is the card"
               "hand the uncertain account to vik"
               "where is the card"
               "finish the uncertain account with vik"))})

(setv optional-walkthroughs
  {"plain-end"
   (+ #("call liv over"
        "ask liv who can shift the marker"
        "invite beni to remember"
        "test the turn with beni"
        "read the sketch with beni"
        "ask liv to bring the marker"
        "compare the faces with liv"
        "question beni about the pencil"
        "ask beni about the turn"
        "accept a card from liv"
        "ask liv to return the marker"
        "settle the message with beni"
        "go to leat road"
        "show the card to vik"
        "ask vik about the ledge")
      #("choose the plain faces with vik"
        "write the plain faces for vik"
        "display the plain account with vik"
        "finish the plain account with vik"))
   "uncertain-end"
   (+ #("call liv over"
        "ask liv who can shift the marker"
        "invite beni to remember"
        "test the turn with beni"
        "read the sketch with beni"
        "ask liv to bring the marker"
        "compare the faces with liv"
        "question beni about the pencil"
        "accept a card from liv"
        "ask liv to return the marker"
        "ask beni about the turn"
        "settle the message with beni"
        "go to leat road"
        "show the card to vik"
        "ask vik about the ledge")
      #("choose the uncertain memory with vik"
        "write the uncertain memory for vik"
        "hand the uncertain account to vik"
        "finish the uncertain account with vik"))})
