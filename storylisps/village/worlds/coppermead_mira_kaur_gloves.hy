"Two errands meet a small pair of gloves on Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "mira-kaur-gloves")
      mira (v.fact "mira-kaur")
      selma (v.fact "selma-kaur")
      june (v.fact "june-cope")
      home (v.fact "coppermead-21-copper-way")
      road (v.fact "copper-way")
      board "mira-deadline-board"
      patch "mira-deadline-patch"
      basket "mira-deadline-basket"
      drawing "mira-deadline-drawing"
      tin "mira-deadline-tin")

(assert (and (= (get mira.fields "pronouns") "she")
             (= (get selma.fields "pronouns") "she")
             (= (get june.fields "pronouns") "she")))
(assert (and (= (gloves.one "owner") mira.id)
             (= (gloves.one "kept-at") home.id)
             (gloves.allowed? "shift" mira.id)))
(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "loan") "ask")
             (= (get gloves.fields "state") "ready")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "bell-green" (road.targets "joins"))
             (in june.id (selma.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("mira-kaur-gloves" "mira-kaur" "selma-kaur"
                     "june-cope" "coppermead-21-copper-way" "copper-way"))

(defn glove-place [w]
  (at-item w gloves.id))

(defn drawing-place [w]
  (at-item w drawing))

(defn tin-place [w]
  (at-item w tin))

(defn waiting-state [w]
  (cond
    (in "shelter-drawing" w.story)
      "Mira's drawing is in the basket. June will have to come back for it."
    (in "shelter-tin" w.story)
      "June's tin is in the basket. Selma will return it to her later."
    (in "give-tin" w.story)
      "June has the tin. The drawing is still on the board."
    (in "give-drawing" w.story)
      "June has the drawing. The tin is still on the board."
    (in "choose-tin" w.story)
      "The tin is first, but it is still on the board. The drawing is there too."
    (in "choose-drawing" w.story)
      "The drawing is first, but it is still on the board. The tin is there too."
    (in "rescue-drawing" w.story)
      "The drawing and the tin are on the board. Neither errand has been done."
    (in "glove-test" w.story)
      "The drawing is on the patch beside the path; the tin is on the board."
    True "The drawing and the tin are on the board."))

(defn glove-test-state [w]
  (cond
    (in "glove-test" w.story)
      "Mira tried to hold the drawing with her gloves. The paper slipped onto the patch; the gloves stayed on the board."
    (in "fetch-gloves" w.story)
      "Mira has brought her gloves out, but she has not tried them on the drawing."
    True "Mira's gloves are still at home. She has not tried them on the drawing."))

(defn june-state [w]
  (cond
    (in "give-drawing" w.story)
      "June has received Mira's drawing. She has not received the tin."
    (in "give-tin" w.story)
      "June has received her tin. She has not received the drawing."
    True "June has received neither the drawing nor the tin."))

(defn choice-state [w]
  (cond
    (in "choose-drawing" w.story)
      "The drawing was chosen for June's first trip; the tin must wait."
    (in "choose-tin" w.story)
      "The tin was chosen for June's first trip; the drawing must wait."
    (in "weigh-errands" w.story)
      "Both errands are ready to consider. No choice has been made."
    True "No choice has been made."))

(setv story-type
 (connected-story
  "Mira's Gloves and the Last Minute"
  road.id
  "A sheet of paper lifts at one corner on Copper Way. Mira catches it with a finger just before it can blow away. Beside the sheet is a small tin. June is waiting with one hand full, and Selma has just noticed the time. Mira says, ‘I know what might hold the paper!’ She looks toward her home."
  "Help Mira, Selma and June decide which errand can be done before June's meeting, and leave the other where it can wait."
  {"drawing-end" #("drawing-first" "June has Mira's drawing for her meeting. Her tin waits in the basket.")
   "tin-end" #("tin-first" "June has her tin for her meeting. Mira's drawing waits in the basket.")}
  #(
   (Beat "fetch-gloves" "fetch-gloves" mira.id
    "Mira lets Selma hold the paper and runs up the path to her own home. She comes back with her cream wool gloves and sets the pair on the board. ‘They were on my hook,’ she says, holding up her cold hands. ‘I thought the paper might like a pair.’ June smiles, but keeps her other hand on her satchel."
    "Mira brought her gloves outside and set them on the board."
    :reveal #(#(gloves.id board))
    :pattern "call ?thing for her gloves")

   (Beat "glove-test" "glove-test" mira.id
    "Mira lays her gloves across the drawing. For a moment the paper stays flat. Then a puff of air lifts the free edge, and the sheet slips from under the light wool. It sails down onto the clear patch beside the path. The gloves stay on the board. ‘Oh,’ Mira says. ‘I thought they were heavier than that.’"
    "Mira's light gloves failed to hold the drawing; it fell onto the patch."
    :after #("fetch-gloves")
    :reveal #(#(drawing patch))
    :pattern "try the gloves with ?thing")

   (Beat "rescue-drawing" "rescue-drawing" mira.id
    "You lift the drawing from the patch by its clean edge and set it back on the board. Mira holds one corner while you smooth the other. A pencil bird looks up from the page, its mouth a little crooked. ‘That's meant to be June's bird,’ Mira says. ‘I was going to give it to her before she went.’"
    "The visitor returned Mira's drawing to the board."
    :after #("glove-test")
    :reveal #(#(drawing board))
    :pattern "rescue the drawing with ?thing")

   (Beat "hear-deadline" "hear-deadline" june.id
    "June looks down the street, then at the tin and the drawing. ‘I have a meeting when the bell sounds. One hand is busy with my satchel, so I can take one thing with me now. I'll come back for the other.’ Mira wants June to see her bird today. Selma touches the lid of the tin and says nothing yet."
    "June can take one errand to her meeting and return for the other."
    :after #("rescue-drawing")
    :pattern "hear the time from ?thing")

   (Beat "weigh-errands" "weigh-errands" selma.id
    "Selma turns the tin so its lid faces you. ‘I borrowed this from June. I'd like it back with her, not sitting here another day.’ Mira says, ‘But I want her to have the bird while it's still today.’ June offers a small basket for whichever thing must wait. She leaves both on the board and asks you to choose."
    "Selma and Mira explained the two errands; June offered a place for the one that waits."
    :after #("hear-deadline")
    :pattern "weigh the errands with ?thing")

   (Beat "choose-drawing" "choose-drawing" mira.id
    "You tell Mira that June should take the drawing first. Mira's face lights up, and she begins to show you where she would fold the sheet. Selma nods at the tin. ‘Then that waits for June's return,’ she says. No one has picked either thing up yet. June keeps her free hand ready beside the board."
    "The visitor chose the drawing first; both things remain on the board."
    :after #("weigh-errands") :group "first-errand"
    :pattern "choose the drawing for ?thing")

   (Beat "fold-drawing" "fold-drawing" mira.id
    "You fold the paper along the line Mira points out, keeping the bird on the inside. Mira presses the crease with the side of her hand. ‘Now it won't try to fly before June does,’ she says. The folded drawing is still on the board. June asks Mira which way up to open it, and Mira shows her."
    "The visitor and Mira folded the drawing on the board."
    :after #("choose-drawing")
    :pattern "fold the bird with ?thing")

   (Beat "give-drawing" "give-drawing" june.id
    "You lift the folded drawing from the board and give it to June. She takes it in her free hand, holding the folded edge between her fingers. Mira watches June turn it the right way up but not open it yet. ‘I'll look at the bird when I sit down,’ June says. The tin remains on the board."
    "The visitor gave Mira's drawing to June."
    :after #("fold-drawing")
    :reveal #(#(drawing june.id))
    :pattern "hand the bird to ?thing")

   (Beat "shelter-tin" "shelter-tin" selma.id
    "You lift the tin from the board and set it in June's basket. Its lid gives a little click against the side. Selma bends to make sure it is standing flat. ‘I'll keep it here until she comes back,’ she says. The board has Mira's gloves on it, but the tin is now visible inside the basket."
    "The visitor put June's tin in the basket to wait."
    :after #("give-drawing")
    :reveal #(#(tin basket))
    :pattern "shelter the tin with ?thing")

   (Beat "drawing-end" "drawing-end" june.id
    "A bell sounds down the street. June shifts her satchel against her side and gives Mira a quick smile. ‘I have time to get to my meeting, and something to look at when I sit down.’ Mira waves at the folded paper in June's hand. June looks at her full hands and adds quietly, ‘My hand thinks it's a shelf.’"
    "June has the drawing for her meeting; the tin waits in the basket."
    :after #("shelter-tin")
    :pattern "see the bird off with ?thing")

   (Beat "choose-tin" "choose-tin" selma.id
    "You tell Selma that June should take the tin first. Selma smiles and rests a finger on its lid without lifting it. Mira looks at the drawing, then at the basket. ‘Will she come back for my bird?’ she asks. June says she will. The tin and the drawing are both still on the board."
    "The visitor chose the tin first; both things remain on the board."
    :after #("weigh-errands") :group "first-errand"
    :pattern "choose the tin for ?thing")

   (Beat "check-lid" "check-lid" selma.id
    "Selma invites you to press the lid. One edge clicks down a little farther under your thumb. ‘I thought I'd shut it,’ she says, surprised. ‘Good thing you tried that edge.’ She turns the tin once so June can take it without touching the lid. It remains on the board, and Mira keeps a finger on her drawing."
    "The visitor pressed the loose lid of the tin closed."
    :after #("choose-tin")
    :pattern "press the lid with ?thing")

   (Beat "give-tin" "give-tin" june.id
    "You lift the tin and give it to June. She takes it in her free hand and turns it once, feeling the lid stay in place. ‘Thank you, both of you,’ she says to you and Selma. Selma lets out a breath. Mira's drawing is still on the board, with Mira holding down its corner."
    "The visitor returned June's tin to her."
    :after #("check-lid")
    :reveal #(#(tin june.id))
    :pattern "return the tin to ?thing")

   (Beat "shelter-drawing" "shelter-drawing" mira.id
    "You carry the drawing a short way from the board and lay it in the basket. Mira smooths it against the bottom. ‘The bird can wait here,’ she says, though she looks at June as she says it. June promises to come back and see it properly. The paper is visible in the basket, out of the puff of air."
    "The visitor put Mira's drawing in the basket to wait."
    :after #("give-tin")
    :reveal #(#(drawing basket))
    :pattern "shelter the bird with ?thing")

   (Beat "tin-end" "tin-end" june.id
    "A bell sounds down the street. June holds the tin close against her satchel and gives Mira a quick smile. ‘I'll come back for your bird after the meeting.’ Mira pats the basket gently. June glances at the tin in her hand. ‘It has had a longer visit with Selma than I have,’ she says quietly."
    "June has her tin for the meeting; the drawing waits in the basket."
    :after #("shelter-drawing")
    :pattern "see the tin off with ?thing")

   (Beat "bird-story" "bird-story" mira.id
    "Mira points to the little pencil marks on her sleeve. ‘I drew the bird this morning. Its first mouth looked like a spoon, so I rubbed it out. This one still looks a bit like a spoon, but I like it.’ She wants June to see the drawing herself rather than have someone describe every line of it."
    "Mira described drawing the bird."
    :after #("rescue-drawing")
    :pattern "hear the bird story from ?thing")

   (Beat "tin-story" "tin-story" selma.id
    "Selma says June lent her the small tin when Selma needed somewhere to keep a few loose things. ‘I emptied it before I brought it out,’ she says. ‘Then I nearly forgot to give it back.’ She gives a short laugh. ‘It's surprising how good an empty tin can be at making itself hard to remember.’"
    "Selma explained why she has June's tin."
    :after #("rescue-drawing")
    :pattern "hear the tin story from ?thing")

   (Beat "witness" "witness" june.id
    "June says she saw the paper lift when Mira tried the gloves. ‘For a moment I thought the bird was going to make it to Bell Green without me.’ She points to the clear patch where it landed earlier. ‘It didn't go far. You were quick to bring it back, and Mira caught the corner this time.’"
    "June described seeing the drawing fall and return."
    :after #("rescue-drawing")
    :pattern "ask ?thing what she saw")

   (Beat "board-edge" "board-edge" selma.id
    "You run a finger along the board's edge. It is smooth, but it slopes a little toward the patch. Selma bends to see. ‘That helped the paper along,’ she says. She had thought the puff of air did it all. Mira looks at the slope and then at her gloves. ‘The bird had a road,’ she says."
    "The visitor found the gentle slope at the board's edge."
    :after #("rescue-drawing")
    :pattern "trace the board with ?thing")

   (Beat "wool-talk" "wool-talk" mira.id
    "Mira rubs her hands together. ‘I like my gloves because they're warm, not because they're heavy,’ she says. She looks at the cream wool and the gray trim. ‘I can put them on when we're done here. Next time I'll try holding the paper with my hand first.’ She does not move the gloves as she speaks."
    "Mira explained what she likes about her gloves."
    :after #("fetch-gloves")
    :pattern "ask ?thing about her wool")

   (Beat "meeting-talk" "meeting-talk" june.id
    "June says she is looking forward to sitting down at her meeting, though she is not looking forward to being late. ‘I can come back along this way afterward,’ she says. ‘I don't need anyone to run after me with the other thing.’ Mira asks if there will be tea. June smiles. ‘I do hope so.’"
    "June expects to return after her meeting."
    :after #("hear-deadline")
    :pattern "ask ?thing about the meeting")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {mira.id road.id selma.id road.id june.id road.id}
  :props {gloves.id home.id board road.id patch road.id basket road.id
          drawing board tin board}
  :local {
   board (Entity "feature" "the small board" #("board")
          "A small board beside the public path has a smooth edge.")
   patch (Entity "feature" "the clear patch" #("patch")
          "A clear patch beside the path, close to the board.")
   basket (Entity "feature" "June's basket" #("basket")
           "A small open basket with a flat bottom.")
   drawing (Entity "feature" "Mira's drawing" #("drawing" "paper" "bird")
            "A sheet of paper with a bird drawn in pencil.")
   tin (Entity "feature" "June's tin" #("tin")
        "A small tin with a lid.")
  }
  :fixtures [gloves.id board patch basket drawing tin]
  :open-holders {board "on" patch "on" basket "in"}
  :aliases {mira.id #("mira") selma.id #("selma") june.id #("june")
            gloves.id #("gloves")}
  :answers {
   "where are miras gloves" glove-place
   "where is the drawing" drawing-place
   "where is the tin" tin-place
   "what is waiting" waiting-state
   "what happened to the drawing" glove-test-state
   "what has june received" june-state
   "what was chosen" choice-state
  }
  :village v))

(setv common
 #("call mira for her gloves"
   "try the gloves with mira"
   "rescue the drawing with mira"
   "hear the time from june"
   "weigh the errands with selma"))

(setv walkthroughs
 {"drawing-end"
   (+ common
      #("choose the drawing for mira"
        "what is waiting"
        "fold the bird with mira"
        "hand the bird to june"
        "where is the drawing"
        "shelter the tin with selma"
        "what is waiting"
        "see the bird off with june"))
  "tin-end"
   (+ common
      #("choose the tin for selma"
        "what is waiting"
        "press the lid with selma"
        "return the tin to june"
        "where is the tin"
        "shelter the bird with mira"
        "what is waiting"
        "see the tin off with june"))})

(setv optional-walkthroughs
 {"drawing-end"
   (+ common
      #("hear the bird story from mira"
        "hear the tin story from selma"
        "ask june what she saw"
        "trace the board with selma"
        "ask mira about her wool"
        "ask june about the meeting"
        "choose the drawing for mira"
        "fold the bird with mira"
        "hand the bird to june"
        "shelter the tin with selma"
        "see the bird off with june"))
  "tin-end"
   (+ common
      #("choose the tin for selma"
        "press the lid with selma"
        "return the tin to june"
        "shelter the bird with mira"
        "hear the bird story from mira"
        "hear the tin story from selma"
        "ask june what she saw"
        "trace the board with selma"
        "ask mira about her wool"
        "ask june about the meeting"
        "see the tin off with june"))})
