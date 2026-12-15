"An offcut, a doormat, and a story that grew on Stone Arch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "dovecote-27-stone-arch-doormat")
      home (v.fact "dovecote-27-stone-arch")
      street (v.fact "stone-arch")
      billy (v.fact "billy-dean")
      tim (v.fact "tim-dean")
      anna (v.fact "anna-yu")
      billy-pronoun (get billy.fields "pronouns")
      tim-pronoun (get tim.fields "pronouns")
      anna-pronoun (get anna.fields "pronouns")
      board "stone-arch-rumor-board"
      offcut "stone-arch-rumor-offcut"
      card "stone-arch-rumor-card")

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" billy.id))))
(assert (= (get home.fields "access") "family"))
(assert (and (= billy-pronoun "he") (= tim-pronoun "he")
             (= anna-pronoun "she")
             (in anna.id (billy.targets "neighbor"))))
(assert (in "dove-street" (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("dovecote-27-stone-arch-doormat"
                     "dovecote-27-stone-arch" "stone-arch"
                     "billy-dean" "tim-dean" "anna-yu" "dove-street"))

(defn card-place [w]
  (at-item w card))

(defn offcut-place [w]
  (at-item w offcut))

(defn card-words [w]
  (cond
    (in "sign-card" w.story)
      "Anna wrote that Billy saw the mat at home and that Tim saw a brown shape. Tim added that he had guessed."
    (in "write-card" w.story)
      "Anna wrote that Billy saw the mat at home and that Tim saw a brown shape. Tim has not added his words."
    True
      "Anna's card says the mat has gone. She has not changed those words."))

(defn tim-view [w]
  (cond
    (in "compare-shapes" w.story)
      "Tim saw part of a brown shape and guessed it was the mat. Billy said he was carrying an offcut; Tim did not see the whole thing at the time."
    (in "tim-guess" w.story)
      "Tim saw part of a brown shape and guessed it was the mat. He did not see the whole thing."
    (in "tim-place" w.story)
      "Tim has shown where he stood, but has not yet explained his guess."
    True
      "Tim has not yet said what he saw."))

(defn mat-witness [w]
  (cond
    (in "check-mat" w.story)
      "Billy went to his door and saw the mat at home. That was what he saw at that moment; the visitor stayed on the street."
    (in "billy-shape" w.story)
      "Billy said he had seen the mat at home earlier. He has not yet gone back to check it."
    True
      "Billy has not yet said when he last saw the mat."))

(defn anna-story [w]
  (if (in "anna-source" w.story)
    "Anna repeated Tim's guess as if he had seen the mat go. Tim had not said he saw the whole thing."
    "Anna has said the mat has gone, but has not yet explained where she heard it."))

(setv story-type
  (connected-story
    "The Brown Shape at Stone Arch"
    street.id
    "‘Billy's mat has gone!’ Anna says, holding up a card before turning it toward herself again. Tim's quick smile disappears. Billy stops beside them, a long brown offcut tucked under his arm. The card is meant for someone else on Stone Arch, but Anna has not shown it to them. A small wooden board stands beside the public path. The visitor has arrived just in time to ask what happened."
    "Find out what each witness actually saw, then help decide what to do with Anna's card."
    {"board-end" #("card-on-board" "The card has been offered for the board. The words on it now say what each witness could see.")
     "hand-end" #("card-in-hand" "Billy has been offered the card instead of a public display. The words on it now say what each witness could see.")}

    #((Beat "anna-source" "trace-anna"
        anna.id
        "Anna lets the card fall against her coat. ‘Tim said he saw a brown thing go from Billy's place. I said it was the mat, and then I wrote that the mat had gone.’ Her warm voice gets quieter. ‘I was going to show this to a neighbor. I thought Tim had seen it all. Did I ask him that?’ Tim looks at his boots."
        "Anna gave the source of her story."
        :pattern "ask ?thing who told her")

      (Beat "tim-place" "trace-tim"
        tim.id
        "Tim points to a place on the pavement near the bend. ‘I was there. Billy was by the path, over there.’ He holds a hand beside his face to show how his book had blocked part of the view. ‘I was trying to read and walk. The book was ahead.’ Anna steps to his place and sees how little of the path he could have seen."
        "Tim showed where he stood and what blocked part of his view."
        :after #("anna-source")
        :pattern "ask ?thing where he stood")

      (Beat "tim-guess" "unpick-guess"
        tim.id
        "‘I saw a brown round edge beside Billy,’ Tim says. ‘Then he went away with it. I thought it was the mat.’ He makes a small oval with his fingers, then lets the shape open. ‘I didn't see the other end. I didn't see it come from the door, either.’ Anna draws in a breath. ‘I made your thought into a thing you saw.’"
        "Tim separated the brown edge he saw from his guess."
        :after #("tim-place")
        :pattern "ask ?thing about his guess")

      (Beat "billy-shape" "name-shape"
        billy.id
        "Billy brings the long brown offcut from under his arm. One end has a broad round cut; the other is straight. ‘I was taking this to the frame shop,’ he says in his low voice. ‘I turned back for it just now. This morning I saw the mat at home before I came out.’ Tim leans forward. ‘I only saw the round end.’"
        "Billy identified his offcut and recalled seeing the mat earlier."
        :after #("tim-guess")
        :pattern "ask ?thing about the shape")

      (Beat "lay-offcut" "display-offcut"
        billy.id
        "You ask Billy to show the whole piece. He lays his offcut on the wooden board, with its straight end clear of the edge. The wood makes a dry little knock. From Tim's place, the round end is easy to see, while a raised hand can hide the rest. Billy leaves the offcut there for the comparison; no one has touched the mat."
        "Billy moved the offcut from his arm to the board."
        :after #("billy-shape")
        :reveal #(#(offcut board))
        :pattern "lay the offcut out with ?thing")

      (Beat "compare-shapes" "compare-ends"
        tim.id
        "Tim stands where he stood before and covers part of the offcut with his hand. ‘That bit could have been the mat. But I couldn't see this bit.’ He moves his hand to show the straight end. Billy nods: he remembers carrying the offcut, while Tim remembers only the brown edge. Anna rubs a thumb over her card. ‘Those aren't the same thing,’ she says."
        "Tim compared his partial view with Billy's account."
        :after #("lay-offcut")
        :pattern "compare the ends with ?thing")

      (Beat "check-mat" "check-door"
        billy.id
        "Billy goes up his front path, opens his door and looks inside. The others wait on Stone Arch. He returns with a quick smile. ‘The brown coir mat is there, just where I left it. I could see the plain oval edge.’ He has not brought it out or shifted it. Tim looks less worried, though he keeps watching Anna's card rather than the door."
        "Billy saw the mat at home when he checked."
        :after #("compare-shapes")
        :pattern "ask ?thing to check his door")

      (Beat "write-card" "correct-card"
        anna.id
        "Anna turns her card over in her hands. ‘I can change this before anyone else reads it.’ At your suggestion she writes that Billy saw the mat at home, and that Tim saw a brown shape. She leaves room beneath the words. ‘I won't write that Tim saw the mat go,’ she says. Tim gives her a small nod of thanks."
        "Anna replaced her claim with the two witness accounts."
        :after #("check-mat")
        :pattern "help ?thing correct the card")

      (Beat "release-card" "offer-card"
        anna.id
        "Anna sets the corrected card on the board beside the offcut. The breeze lifts one corner, so she lays it flat again. ‘You can take it while we decide,’ she says. Billy would rather have it in his hand than have people read the old story; Anna thinks the new words might stop that story if someone has already heard it. Neither has chosen for the other."
        "Anna put the corrected card on the board and offered it to the visitor."
        :after #("write-card")
        :reveal #(#(card board))
        :pattern "ask ?thing to offer the card")

      (Beat "choose-board" "choose-display"
        anna.id
        "You suggest letting people see the corrected card on the board. Anna likes the idea. Billy considers it, then agrees to the words Anna has written, not to the first story. Tim wants to add that the mistake was his guess as well. The card has not been placed by this choice; you still have it while they make room beside the offcut."
        "The group chose to display the corrected card."
        :after #("release-card")
        :carry #(card)
        :group "card-choice"
        :pattern "choose the board with ?thing")

      (Beat "pin-card" "pin-correction"
        anna.id
        "You place the card on the board beside the brown offcut. Anna tucks its top edge beneath the board's small clip. The straight end of the offcut points toward the written lines, and the breeze can no longer lift the card. Tim reads slowly from where he stands. ‘That says what I saw,’ he says. He asks if he can add one short line."
        "The visitor placed the card on the board."
        :after #("choose-board")
        :carry #(card)
        :reveal #(#(card board))
        :pattern "pin the card with ?thing")

      (Beat "sign-card" "add-guess"
        card
        "Tim asks for the card and, with your help, adds three words: ‘I guessed wrong.’ His letters are smaller than Anna's, but clear. He reads the line once and gives the pencil back to her. ‘I don't want it to sound as if Anna made up the whole thing,’ he says. Billy's quick smile returns. The words are Tim's own, not a name someone put there for him."
        "Tim added that he had guessed wrong."
        :after #("pin-card")
        :pattern "add tims words to ?thing")

      (Beat "board-end" "finish-display"
        anna.id
        "Anna reads the corrected lines aloud in her warm voice, then falls quiet long enough for Tim to hear his own words. Billy looks at the brown offcut and shakes his head. ‘I thought that end was too round for the frame,’ he says. Tim says softly, ‘It's done very well as a mat, though.’ Even Billy has to laugh at that."
        "Anna read the corrected card; Tim found a last word for the offcut."
        :after #("sign-card")
        :pattern "finish the display with ?thing")

      (Beat "choose-hand" "choose-quiet"
        billy.id
        "You suggest giving Billy the corrected card rather than putting it on display. He nods. ‘I'd like to keep it for now. If anyone asks, I can show them what we found.’ Anna agrees, though she had hoped to put the words where people could read them. Tim asks to see the card once more before it changes hands. Your choice has not moved it."
        "The group chose to give Billy the corrected card."
        :after #("release-card")
        :carry #(card)
        :group "card-choice"
        :pattern "choose a quiet handoff with ?thing")

      (Beat "fold-card" "fold-correction"
        billy.id
        "You hold the card so Tim can read it. He follows Anna's lines with one finger and stops at the words about the brown shape. ‘Yes. That's all I could see.’ Billy asks you to fold the card once, with the writing inside, so it will fit in his pocket. You make the fold, but keep the card until he is ready to take it."
        "The visitor folded the card after Tim read it."
        :after #("choose-hand")
        :carry #(card)
        :pattern "fold the card with ?thing")

      (Beat "hand-card" "give-correction"
        billy.id
        "You hand the folded card to Billy. He takes it by the dry edge and slips it into his pocket. Anna watches without trying to take it back. ‘If someone asks me, I'll tell them what we found too,’ she says. Billy thanks her. The card is no longer in your hand, and the first words Anna wrote have not been left on display."
        "The visitor transferred the folded card to Billy."
        :after #("fold-card")
        :carry #(card)
        :reveal #(#(card billy.id))
        :pattern "give the card to ?thing")

      (Beat "hand-end" "finish-handoff"
        tim.id
        "Tim looks from Billy's pocket to the offcut. ‘I thought I was telling you something useful,’ he says to Anna. ‘You were telling me what you thought,’ she replies. Billy gives the brown piece a small tap. ‘And I was taking this to the frame shop.’ Tim considers it. ‘It nearly got a new job as a mat,’ he says. Billy laughs under his breath."
        "Billy received the card; Tim gave the offcut a new job in words."
        :after #("hand-card")
        :pattern "finish the handoff with ?thing")

      (Beat "anna-words" "recall-words"
        anna.id
        "‘When I first spoke, I said the mat had gone,’ Anna tells you. ‘Tim had said a brown thing went away. I joined those words up too fast.’ She looks at Tim. ‘I'm sorry I spoke for your eyes.’ He gives a quick nod. ‘I did say I thought it was the mat,’ he adds. Anna smiles at him, but lets him finish."
        "Anna recalled how she changed Tim's guess into a claim."
        :after #("anna-source")
        :pattern "ask ?thing about her words")

      (Beat "tim-corner" "recall-corner"
        tim.id
        "Tim shows you the way he held his book, with one hand raised beside his face. ‘I was at the bend, not at the door. I could see Billy and a bit of brown. I couldn't see around my book.’ He lowers his hand. ‘I wanted to finish the page before I got home.’ He grins. ‘I still don't know how it ends.’"
        "Tim recalled the book and the bend."
        :after #("tim-place")
        :pattern "ask ?thing about the bend")

      (Beat "billy-cut" "recall-cut"
        billy.id
        "Billy draws the curve in the air with one broad finger. ‘The round end was left when I cut a shape out of the wood. I kept the piece for the frame shop.’ He holds his hands apart to show its length. ‘From the end, I think it could look like something else. From the side, not much like a mat at all.’"
        "Billy described the shape of his offcut."
        :after #("billy-shape")
        :pattern "ask ?thing about the cutting")

      (Beat "tim-sure" "recall-certainty"
        tim.id
        "‘I was sure for a bit,’ Tim says. ‘Not because I saw the whole thing. I knew the mat was brown, and I saw brown, and then I stopped asking myself what else it could be.’ He presses his palms together, then opens them. ‘The straight end changed my mind.’ His voice is quiet, but Anna waits until he has said it all."
        "Tim described why the comparison changed his mind."
        :after #("compare-shapes")
        :pattern "ask ?thing about being sure"))

    :rooms [street.id "dove-street" home.id]
    :closed [home.id]
    :cast {billy.id street.id tim.id street.id anna.id street.id}
    :props {mat.id home.id board street.id offcut billy.id card anna.id}
    :local {board (Entity "feature" "wooden board" #("board")
                    "A small wooden board with a clip stands beside the public path.")
            offcut (Entity "feature" "brown offcut" #("offcut")
                     "A long brown piece of wood has one round end and one straight end.")
            card (Entity "item" "street card" #("card")
                   "A small card with room for a few lines of writing.")}
    :details {street.id "The paved walk follows Stone Arch past the front paths. At the bend, a small wooden board stands beside the public path."
              home.id "The Dean family home stands off Stone Arch, reached by a front path."
              mat.id "A plain brown coir mat with a round oval edge."
              billy.id "Billy Dean speaks in a low voice and has a quick smile."
              tim.id "Tim Dean is quiet, with a quick smile."
              anna.id "Anna Yu has a warm voice and a quick smile."}
    :aliases {billy.id #("billy") tim.id #("tim") anna.id #("anna")
              mat.id #("mat" "doormat")}
    :fixtures [mat.id board offcut]
    :open-holders {board "on"}
    :answers {"where is the street card" card-place
              "where is the brown offcut" offcut-place
              "what is written on the card" card-words
              "what did tim see" tim-view
              "when did billy see the mat" mat-witness
              "what did anna repeat" anna-story}
    :village v))

(setv common
  #("ask anna yu who told her"
    "ask tim dean where he stood"
    "ask tim about his guess"
    "ask billy dean about the shape"
    "where is the brown offcut"
    "lay the offcut out with billy"
    "where is the brown offcut"
    "compare the ends with tim"
    "when did billy see the mat"
    "ask billy to check his door"
    "when did billy see the mat"
    "help anna correct the card"
    "where is the street card"
    "ask anna to offer the card"
    "where is the street card"
    "take street card"
    "where is the street card"))

(setv walkthroughs
  {"board-end"
    (+ common
       #("choose the board with anna"
         "where is the street card"
         "pin the card with anna"
         "where is the street card"
         "add tims words to street card"
         "finish the display with anna"))
   "hand-end"
    (+ common
       #("choose a quiet handoff with billy"
         "where is the street card"
         "fold the card with billy"
         "where is the street card"
         "give the card to billy"
         "where is the street card"
         "finish the handoff with tim"))})

(setv optional-walkthroughs
  {"board-end"
    (+ common
       #("ask anna about her words"
         "ask tim about the bend"
         "ask billy about the cutting"
         "ask tim about being sure"
         "what did tim see"
         "choose the board with anna"
         "where is the street card"
         "pin the card with anna"
         "where is the street card"
         "add tims words to street card"
         "what is written on the card"
         "finish the display with anna"))})
