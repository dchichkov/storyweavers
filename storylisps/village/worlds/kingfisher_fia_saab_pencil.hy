"Fia's Two Afternoon Sketches."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "fia-saab-pencil")
      fia (v.fact "fia-saab")
      liv (v.fact "liv-aster")
      beni (v.fact "beni-saab")
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      patch "afternoon-sketch-patch"
      board "afternoon-sketch-board"
      rail "afternoon-sketch-rail"
      sheet "afternoon-sketch-sheet"
      card "afternoon-sketch-card")

(assert (= (pencil.one "owner") fia.id))
(assert (and (pencil.allowed? "shift" fia.id)
             (pencil.allowed? "lend" fia.id)
             (= (pencil.attribute "base") "wood")))
(assert (and (= (get fia.fields "pronouns") "she")
             (= (get liv.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("fia-saab-pencil" "fia-saab" "liv-aster" "beni-saab"
                     "kingfisher-21-kingfisher-way" "kingfisher-way"))

(defn pencil-place [w] (at-item w pencil.id))
(defn sheet-place [w] (at-item w sheet))
(defn card-place [w] (at-item w card))

(defn fia-memory [w]
  (if (.get w.story "fia-recall")
    "Fia remembers making the fold before drawing the blue line."
    "Fia has not yet told you which came first."))

(defn liv-memory [w]
  (cond
    (.get w.story "second-sketch")
      "Liv first remembered the blue line before the fold. After seeing the second sketch and hearing Fia, she thinks the fold came first."
    (.get w.story "liv-recall")
      "Liv remembers the blue line before the fold; she has not yet seen the second sketch."
    True "Liv has not yet told you her memory."))

(defn sketch-evidence [w]
  (cond
    (.get w.story "second-sketch")
      "The numbered sketches show a folded sheet without a line, then a folded sheet with a blue line. Fia says she drew each one at the time."
    (.get w.story "unfold-sheet")
      "Both numbered sketches are open to view. You have not yet heard what Liv makes of the second one."
    (.get w.story "first-sketch")
      "The first sketch shows a folded sheet without a blue line. Another part of the page is still folded under."
    True "You have not yet looked closely at the sketches."))

(defn beni-news [w]
  (cond
    (.get w.story "fold-end")
      "Beni has heard about the fold first and holds the original sheet."
    (.get w.story "line-end")
      "Beni has heard about the later blue line. The new card is on the rail."
    (.get w.story "give-sheet")
      "Beni holds the original sheet, but has not yet spoken about the other side."
    (.get w.story "display-card")
      "The new blue card is on the rail. Beni has not yet heard Liv's account of it."
    (.get w.story "choose-fold")
      "Fia has chosen to tell Beni about the fold first. The sheet has not been handed over."
    (.get w.story "choose-line")
      "Fia has chosen to tell Beni about the blue line. The card has not been moved to the rail."
    (.get w.story "invite-beni")
      "Beni is ready to hear the part Fia chooses."
    True "Beni has not yet been asked to hear the afternoon story."))

(defn card-story [w]
  (if (.get w.story "make-card")
    "Fia drew a blue line on the new card to show Beni the later mark. It is not one of the old sketches."
    "Fia has not yet made a new card for Beni."))

(setv story-type
 (connected-story
  "Fia's Two Afternoon Sketches"
  street.id
  "A gust sends a folded sheet flying low across Kingfisher Way. It stops beside Fia's boot. ‘That was our afternoon,’ she says. Liv reaches for it, then stops: ‘I remember the blue line coming first.’ Fia shakes her head. Beni, on his way past, wants to hear what the two made. The pencil Fia used is at home; the sheet is out here with you."
  "Help Fia and Liv find what the sketches show, then help Fia choose a part of the afternoon to tell Beni."
  {"fold-end" #("fold-told" "Beni keeps the original sheet in his hand. Fia can ask him for it later.")
   "line-end" #("line-told" "The new blue card stays on the rail, and the original sheet stays on the drawing board.")}
  #(
    (Beat "catch-sheet" "catch-sheet" fia.id
     "You catch the sheet before the breeze can take it across the paving. Fia holds the drawing board steady while you set the sheet on it. A folded corner still covers part of the paper. Liv lets out a breath. ‘I thought it was going to the drain.’ Beni waits a little way back, leaving the three of you room."
     "The sheet is on the drawing board." 
     :reveal #(#(sheet board))
     :pattern "catch the sheet with ?thing")

    (Beat "liv-recall" "hear-liv" liv.id
     "Liv taps her sleeve as she thinks. ‘I remember Fia making a blue line, then folding the paper over it. I can see her hand in my mind.’ She smiles at Fia. ‘You said the line would show us where to make the next fold.’ Fia opens her mouth, then waits. Liv's memory is clear to her, but she has not opened the sheet."
     "Liv remembers the line before the fold."
     :after #("catch-sheet")
     :pattern "hear the afternoon from ?thing")

    (Beat "fia-recall" "hear-fia" fia.id
     "‘I remember the fold first,’ Fia says. She presses two fingers together to show you. ‘Then I drew the line across it, so Liv could see where I wanted the next fold.’ She gives Liv a quick smile. ‘We did both things, anyway.’ Liv smiles back, though she still thinks the pencil came out first."
     "Fia remembers the fold before the line."
     :after #("catch-sheet")
     :pattern "hear the fold from ?thing")

    (Beat "first-sketch" "study-first" fia.id
     "Fia points to the part of the sheet that is showing. A small sketch is numbered one: it shows a folded piece of paper with no blue line. The paper under it is tucked out of sight. ‘I drew that while we were making it,’ she says. ‘There should be another picture. I folded this sheet to carry it.’"
     "The first sketch shows a fold without a blue line."
     :after #("catch-sheet")
     :pattern "study the first sketch with ?thing")

    (Beat "compare-memories" "compare-memories" liv.id
     "Liv leans close to the first sketch. ‘A fold with no line. But perhaps you drew it after the line was on the other side?’ Fia thinks for a moment. ‘I drew what I could see from here. The next picture may help.’ You keep the board steady against the breeze while they agree to open the tucked part."
     "Liv and Fia want to see the tucked sketch."
     :after #("liv-recall" "fia-recall" "first-sketch")
     :pattern "compare the memories with ?thing")

    (Beat "unfold-sheet" "unfold-sheet" fia.id
     "Fia loosens the corner and you hold the sheet flat on the board. A second sketch appears, numbered two. It shows the same folded shape with a blue line across it. There is a little crease through the picture where the sheet was folded for carrying. Fia keeps one hand at the edge so the wind cannot close it again."
     "Both numbered sketches are open on the board."
     :after #("compare-memories")
     :pattern "open the tucked sketch with ?thing")

    (Beat "second-sketch" "read-second" liv.id
     "Liv follows the blue line with a finger held just above the page. Fia says she drew the two pictures in order, while they worked, and the first shows the side they were looking at. ‘Oh,’ Liv says. ‘I put my pencil memory too early. The fold was already there.’ She laughs softly. ‘My clear picture was the wrong one.’"
     "Liv changes her memory after seeing the second sketch."
     :after #("unfold-sheet")
     :pattern "read the second sketch with ?thing")

    (Beat "fetch-pencil" "fetch-pencil" fia.id
     "Fia looks toward her home. ‘I can make Beni a clear blue line of his own. I'll get my pencil.’ She goes inside and returns to the street with her pencil in her hand. Its blue wood catches the soft light. ‘It stays with me,’ she says, and sets a small blank card beside the drawing board."
     "Fia brought her pencil out and keeps it in her hand."
     :after #("second-sketch")
     :reveal #(#(pencil.id fia.id) #(card board))
     :pattern "fetch the pencil with ?thing")

    (Beat "make-card" "make-card" fia.id
     "Fia draws a blue line across the card, then holds the pencil clear for you to see. ‘This is a new line, not the old one,’ she says. Liv suggests making it long enough for Beni to see from the other side of the board. Fia adds to it. The card remains beside the original sheet."
     "Fia made a new blue line on the card."
     :after #("fetch-pencil")
     :pattern "draw a new line with ?thing")

    (Beat "invite-beni" "invite-beni" beni.id
     "Beni comes over when you call him. ‘I wasn't there,’ he says. ‘I want to hear what you two made, not guess from a blue mark.’ Fia looks from the old sheet to the new card. Liv says she can help tell him, but Fia should choose which part to begin with. Beni waits, his hands at his sides."
     "Beni is ready to hear Fia's choice."
     :after #("second-sketch" "make-card")
     :pattern "invite ?thing to hear the story")

    (Beat "choose-fold" "choose-fold" fia.id
     "Fia points to the first sketch. ‘Let's tell Dad about the fold first. I want him to see the picture I made before the blue line.’ Liv agrees to explain what she remembered differently. Beni bends toward them, but nobody has handed him the sheet yet. The old paper and the new card remain on the drawing board."
     "Fia chose to tell Beni about the fold first."
     :after #("invite-beni")
     :group "afternoon-choice"
     :pattern "choose the first fold with ?thing")

    (Beat "give-sheet" "give-sheet" fia.id
     "With Fia's agreement, you lift the original sheet from the board and pass it to Beni. He holds it close to see the little fold in sketch one. Fia tells him she drew that picture before making the blue line. Liv begins, ‘I had it the other way round.’ The new card stays on the board."
     "Beni holds the original sheet."
     :after #("choose-fold")
     :reveal #(#(sheet beni.id))
     :pattern "give the sketch to beni with ?thing")

    (Beat "fold-cost" "notice-cost" beni.id
     "Beni turns the sheet in his hands to follow Fia's pointing finger. The back faces you now. ‘I've got it,’ he says, and folds the corner in so he can keep hold of it in the breeze. Fia reaches to point again, then stops: she cannot see sketch two from where she stands. Beni offers to open it later."
     "Beni's hold hides the sketches from the others for now."
     :after #("give-sheet")
     :pattern "notice the hidden sketch with ?thing")

    (Beat "fold-end" "finish-fold" fia.id
     "Fia tells Beni how she made the fold before drawing across it. Liv adds that she had remembered the line first, until the pictures helped her see her mistake. ‘Keep the sheet for now,’ Fia tells Beni. ‘I want you to see both pictures when you have a hand free.’ She keeps her pencil and looks at the new card."
     "Beni heard about the fold and keeps the sheet for now."
     :after #("fold-cost")
     :pattern "finish the fold story with ?thing")

    (Beat "choose-line" "choose-line" fia.id
     "Fia points to the new card. ‘Let's tell Dad about the blue line. It showed Liv where I wanted the next fold.’ Liv offers to tell him about getting the order wrong as well. Beni looks at the card but leaves it where it is. Fia has chosen the line; neither the card nor the original sheet has moved."
     "Fia chose to tell Beni about the blue line."
     :after #("invite-beni")
     :group "afternoon-choice"
     :pattern "choose the blue line with ?thing")

    (Beat "display-card" "display-card" fia.id
     "Fia asks you to set the new card on the low display rail beside the board. You lift the card and place it there, blue line facing out. Beni steps around for a better view. The original sheet remains flat on the drawing board, both sketches showing. Fia holds her pencil while the breeze lifts one edge of the card."
     "The new card is on the display rail."
     :after #("choose-line")
     :reveal #(#(card rail))
     :pattern "set the blue card on the rail with ?thing")

    (Beat "line-account" "line-account" liv.id
     "Liv points from the blue card to the second old sketch. ‘That is what I remembered seeing,’ she tells Beni. ‘But I thought the line came before the fold.’ Fia points to sketch one, then sketch two. Liv nods. ‘The pictures brought the first bit back to me.’ Beni looks from the old page to the new card."
     "Liv tells Beni how the sketches changed her memory."
     :after #("display-card")
     :pattern "tell the line story with ?thing")

    (Beat "line-end" "finish-line" beni.id
     "Beni traces the air above the card without touching it. ‘A line to show the next fold. Now I can see what you meant.’ Fia laughs. ‘It's much bigger than the one I made that afternoon.’ She leaves the new card on the rail and the original sheet on the board, where Liv can still see both sketches."
     "Beni heard about the blue line; both papers stay visible."
     :after #("line-account")
     :pattern "finish the blue story with ?thing")

    (Beat "picture-order" "picture-order" fia.id
     "Fia points to the little number beside the first picture. ‘I put the numbers there while we were making the folds. I didn't want the pictures to get mixed up.’ She remembers drawing quickly so Liv would not have to wait. ‘The page was on my knee. The board is much better for keeping it flat.’"
     "Fia explains when she numbered the sketches."
     :after #("first-sketch")
     :pattern "ask ?thing about the picture numbers")

    (Beat "liv-hand" "liv-hand" liv.id
     "Liv holds up her hand as she remembers. ‘I can still see Fia's hand with the pencil. I think that was the part I kept, and I put it before everything else.’ She curls her fingers as if holding a pencil, then lets them fall. ‘I'm glad Fia made two pictures. One alone might not have helped me.’"
     "Liv describes the part she remembered clearly."
     :after #("second-sketch")
     :pattern "ask ?thing about the remembered hand")

    (Beat "beni-witness" "beni-witness" beni.id
     "Beni smiles at the two. ‘I didn't see you make it. I only came along after the sheet blew down the street.’ He holds up both hands. ‘So don't ask me which came first. I'd like to hear what you found, though. I can tell Salma about it when I see her.’ Fia says that sounds fair."
     "Beni says he did not witness the afternoon."
     :after #("invite-beni")
     :pattern "ask ?thing what he witnessed")

    (Beat "pencil-owner" "pencil-owner" fia.id
     "Fia turns the pencil in her fingers. ‘It's mine. I brought it out because I wanted to make the card.’ She shows you the blue wood and the plain side. ‘I can lend it when I want to, but today I'll do the drawing.’ She keeps it in her hand, ready to carry it home afterward."
     "Fia explains that she is keeping her pencil."
     :after #("fetch-pencil")
     :pattern "ask ?thing about her pencil")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {fia.id street.id liv.id street.id beni.id street.id}
  :props {pencil.id home.id patch street.id board street.id rail street.id
          sheet patch card None}
  :local {patch (Entity "feature" "paved patch" #("patch")
                       "A patch of paving beside the drawing board.")
          board (Entity "feature" "drawing board" #("board")
                       "A flat board with room for a sheet and a card.")
          rail (Entity "feature" "display rail" #("rail")
                      "A low rail with a flat top.")
          sheet (Entity "feature" "sketch sheet" #("sheet")
                       "Fia's paper has pencil sketches and a carrying fold.")
          card (Entity "feature" "blue card" #("card")
                      "A small card for Fia's new line.")}
  :fixtures [pencil.id patch board rail sheet card]
  :open-holders {patch "on" board "on" rail "on"}
  :aliases {fia.id #("fia") liv.id #("liv") beni.id #("beni")
            pencil.id #("pencil")}
  :answers {"where is fias pencil" pencil-place
            "where is the sketch sheet" sheet-place
            "where is the blue card" card-place
            "what does fia remember" fia-memory
            "what does liv remember" liv-memory
            "what do the sketches show" sketch-evidence
            "what has beni heard" beni-news
            "what is the blue card" card-story}
  :village v))

(setv common
 #("catch the sheet with fia"
   "where is the sketch sheet"
   "hear the afternoon from liv"
   "hear the fold from fia"
   "study the first sketch with fia"
   "compare the memories with liv"
   "open the tucked sketch with fia"
   "read the second sketch with liv"
   "what does liv remember"
   "fetch the pencil with fia"
   "draw a new line with fia"
   "invite beni to hear the story"))

(setv walkthroughs
 {"fold-end"
  (+ common #("choose the first fold with fia"
              "what has beni heard"
              "give the sketch to beni with fia"
              "where is the sketch sheet"
              "notice the hidden sketch with beni"
              "finish the fold story with fia"))
  "line-end"
  (+ common #("choose the blue line with fia"
              "what has beni heard"
              "set the blue card on the rail with fia"
              "where is the blue card"
              "tell the line story with liv"
              "finish the blue story with beni"))})

(setv optional-walkthroughs
 {"line-end"
  (+ common #("ask fia saab about the picture numbers"
              "ask liv aster about the remembered hand"
              "ask beni saab what he witnessed"
              "ask fia about her pencil"
              "what do the sketches show"
              "where is fias pencil"
              "choose the blue line with fia saab"
              "set the blue card on the rail with fia"
              "tell the line story with liv"
              "finish the blue story with beni"))})
