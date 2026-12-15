"An old note changes a story about Pebble's brush."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "alderbank-pebble-brush")
      mara (v.fact "mara-venn")
      salim (v.fact "salim-dari")
      elin (v.fact "elin-venn")
      pebble (v.fact "alderbank-pebble")
      home (v.fact "alderbank-21-miller-row")
      street (v.fact "miller-row")
      note "pebble-note-paper"
      patch "pebble-note-patch"
      tray "pebble-note-tray"
      card "pebble-note-card"
      board "pebble-note-board")

(assert (and (= (get mara.fields "pronouns") "she")
             (= (get salim.fields "pronouns") "he")
             (= (get elin.fields "pronouns") "she")))
(assert (and (= (brush.one "owner") mara.id)
             (= (brush.one "used-with") pebble.id)))
(assert (and (brush.allowed? "take" mara.id)
             (brush.allowed? "shift" mara.id)))
(assert (= (brush.attribute "base") "wood"))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in street.id (home.targets "street"))
             (in mara.id (salim.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("alderbank-pebble-brush" "mara-venn" "salim-dari"
                     "elin-venn" "alderbank-pebble"
                     "alderbank-21-miller-row" "miller-row"))

(defn note-place [w] (at-item w note))
(defn brush-place [w] (at-item w brush.id))
(defn card-place [w] (at-item w card))

(defn evidence [w]
  (cond
    (in "compare-note" w.story)
      "Salim's note says the brush was down before the tin rang. He wrote it just after that afternoon's accident. He now thinks Mara's order is more likely, though the note doesn't say what moved either thing."
    (in "unfold-note" w.story)
      "The note says the brush was down before the tin rang. Salim wrote it just after the accident; he hasn't yet compared it with what he remembers now."
    (in "see-corner" w.story)
      "Elin found the word tin on a folded corner. The rest of Salim's note is still hidden."
    True
      "The paper has fallen from Salim's pocket. Nobody has read it yet."))

(defn memory [w]
  (cond
    (in "compare-note" w.story)
      "Mara remembered the brush first. Salim had remembered the tin first, but his old note has made him doubt that order."
    (in "hear-salim" w.story)
      "Mara remembers the brush first; Salim remembers the tin first. Neither has checked the writing inside the note."
    (in "steady-paper" w.story)
      "Mara remembers the brush falling before the tin rang. Salim hasn't given his order yet."
    True
      "Mara and Salim haven't yet told you their different memories."))

(defn story-plan [w]
  (cond
    (in "write-brush" w.story)
      "The story card says the brush landed before the tin rang. It also says that the old note is why Elin thinks so."
    (in "write-cat" w.story)
      "The story card says Pebble was under the tray. It doesn't say that the cat knocked anything over."
    (in "choose-brush" w.story)
      "Elin has chosen the order of the sounds, but the card is still blank."
    (in "choose-cat" w.story)
      "Elin has chosen the part about Pebble, but the card is still blank."
    (in "elin-wants" w.story)
      "Elin wants one part for her short story. She hasn't chosen which one."
    True
      "Elin hasn't yet settled on a part for her story."))

(setv story-type
 (connected-story
  "Pebble and the Two Sounds"
  street.id
  "A folded note flies out of Salim's pocket and slides across the paving. Mara stops it with the edge of her boot. ‘That's the afternoon with Pebble's brush,’ Salim says, reaching for it. ‘And I know exactly which sound came first.’ Mara gives him a look. Elin's blank story card waits on a small tray beside them."
  "Help the three neighbors find out what the note can say, then help Elin choose a part for her story."
  {"brush-end" #("first-sound" "Elin's card is on the board, with the order of the sounds in the old note.")
   "cat-end" #("cat-under-tray" "Elin has her card, with the part about Pebble under the tray.")}
  #(
    (Beat "steady-paper" "steady-paper" mara.id
     "You hold your hand by the paper while Mara moves her boot. The note stays on the paving. ‘The brush landed on the tray, then the tin rang,’ she says. ‘I remember the two sounds because I thought Pebble had made both.’ She smiles at Salim. ‘You were there. You can stop looking so certain any time you like.’"
     "Mara recalled the brush sound before the tin." 
     :pattern "steady the paper with ?thing")

    (Beat "hear-salim" "hear-salim" salim.id
     "Salim puts a hand over his heart. ‘The tin rang first. I turned, and then the brush fell.’ He points at the folded paper. It came from an old pocket, and he thinks it may be the note he wrote afterward. ‘You may read it,’ he says. ‘I only hope it behaves better than my memory.’"
     "Salim recalled the tin sound first and offered his note."
     :after #("steady-paper") :pattern "ask ?thing about the sound")

    (Beat "see-corner" "see-corner" elin.id
     "Elin crouches without lifting the paper. One corner has turned back, showing the word ‘tin’ in Salim's hand. ‘That doesn't tell us which sound came first,’ she says. She holds the little tray steady and asks you to lift the note onto it. Her blank card is at the other end, away from the damp edge of the paving."
     "Elin found one word and made room for the note."
     :after #("hear-salim") :pattern "ask ?thing about the corner")

    (Beat "lift-note" "lift-note" note
     "You lift the note from the paving and set it on the tray. Salim keeps a finger by one edge so the breeze can't take it again. Elin draws her card a little farther along the tray without taking it off. The note is still folded. Mara bends close enough to see the paper but leaves Salim's writing for him to share."
     "The note moved from the paving to the tray."
     :after #("see-corner") :reveal #(#(note tray))
     :pattern "lift ?thing onto the tray")

    (Beat "unfold-note" "unfold-note" elin.id
     "Elin opens the note on the tray. Inside, in Salim's quick writing, are the words: ‘Brush down, then tin. Pebble under tray.’ Salim gives a small cough. ‘I wrote that just afterward, while Mara was finding the tin. I meant to tell her what I'd seen, but she came back before I gave her the note.’"
     "The old note gives an order and says where Pebble was."
     :after #("lift-note") :pattern "unfold the note with ?thing")

    (Beat "bring-brush" "bring-brush" mara.id
     "Mara goes to her home and returns with Pebble's brush. She lays it on the tray herself, beside the note. The small wooden comb has gray trim and a plain face. ‘This is the one,’ she says. ‘I had it out for Pebble that afternoon. You can see it from there; I haven't brought Pebble out with it.’"
     "Mara brought her brush outside and set it on the tray."
     :after #("unfold-note") :reveal #(#(brush.id tray))
     :pattern "ask ?thing to bring the brush")

    (Beat "compare-note" "compare-note" salim.id
     "Salim reads his words again, then taps the tray beside the brush. ‘I was so sure I heard the tin first. But I wrote the other order just after it happened, and Mara remembers it too. I think I've had it back to front.’ He looks at the plain brush. ‘The note doesn't tell us what made it fall, though.’"
     "Salim reconsidered the order without assigning a cause."
     :after #("bring-brush") :pattern "compare the note with ?thing")

    (Beat "elin-wants" "elin-wants" elin.id
     "Elin turns her blank card toward you. ‘I've only room for a short story. Should I tell the part about the two sounds, or the part about Pebble under the tray?’ She has a pencil ready. Mara likes the sound of the first part. Salim grins at the second. Elin waits for your advice; nothing has been written yet."
     "Elin offered two parts for her short story."
     :after #("compare-note") :pattern "ask ?thing what she wants")

    (Beat "choose-brush" "choose-brush" elin.id
     "You suggest the order of the sounds. Elin nods. ‘Then I'll say why we think the brush came first, not just say we know.’ Mara gives Salim a quick smile; he answers it with a bow. The blank card stays on the tray while Elin finds a place to write. The note and brush remain beside it."
     "Elin chose the order of the sounds; the card is still blank."
     :after #("elin-wants") :group "story-part"
     :pattern "choose the first sound with ?thing")

    (Beat "write-brush" "write-brush" elin.id
     "Elin asks you to hold the board while she writes on her card: ‘The brush landed, then the tin rang. Salim's old note says so.’ You lift the card from the tray and set it on the board for her to read. She adds a small line under ‘old note’ and puts her pencil beside the board."
     "Elin wrote the sound order; you moved the card to the board."
     :after #("choose-brush") :reveal #(#(card board))
     :pattern "write the first sound with ?thing")

    (Beat "brush-sentence" "brush-sentence" mara.id
     "Mara reads Elin's sentence aloud, soft enough that Salim has to lean closer. ‘You could say I remembered it too,’ she suggests. Elin considers this, then leaves the card as it is. ‘The note is the part that made Salim change his mind,’ she says. Mara accepts that and straightens the board where she stands."
     "Mara offered another detail; Elin kept her sentence."
     :after #("write-brush") :pattern "hear the sentence from ?thing")

    (Beat "brush-end" "brush-end" elin.id
     "Elin reads the card once more. She leaves it on the board while she and Mara look at the letters together. Salim looks from the card to the old note and shakes his head at his own writing. ‘I think I should thank the man who wrote it,’ he says. ‘He seems to have been there.’"
     "Elin left the sound story visible on the board."
     :after #("brush-sentence") :pattern "leave the sound story with ?thing")

    (Beat "choose-cat" "choose-cat" elin.id
     "You suggest the part about Pebble under the tray. Elin laughs. ‘I can draw that. But I won't say the cat knocked the brush down, because we don't know.’ Salim points to the words in his note, pleased that he wrote even that much. Elin's card is still blank and still lies on the tray."
     "Elin chose Pebble's place; the card is still blank."
     :after #("elin-wants") :group "story-part"
     :pattern "choose the cat with ?thing")

    (Beat "write-cat" "write-cat" elin.id
     "Elin writes on the card while you keep the tray from moving: ‘Pebble was under the tray when the brush fell and the tin rang.’ She draws two pointed ears below a long line. Salim peers at them. ‘A good hiding place,’ he says. ‘Though I could see the tail.’ The card stays on the tray."
     "Elin wrote Pebble's place on the card."
     :after #("choose-cat") :pattern "write the cat with ?thing")

    (Beat "hand-card" "hand-card" elin.id
     "You lift the written card from the tray and hand it to Elin. She holds it by a corner so the pencil doesn't rub against her sleeve. Mara asks to see the ears; Elin turns the card toward her, then takes it back into her own hand. ‘I'll keep this one for school,’ she says."
     "Elin received and holds her card."
     :after #("write-cat") :reveal #(#(card elin.id))
     :pattern "hand the card to ?thing")

    (Beat "cat-end" "cat-end" salim.id
     "Salim gives the tray a careful look, as if a tail might still be showing beneath it. Elin keeps the card in her hand. ‘I like that part,’ he says. ‘Pebble stayed under there while we looked in every other place.’ He pauses. ‘I was looking for a cat. It was looking for a better view of my boots.’"
     "Elin kept the card with Pebble's place in her hand."
     :after #("hand-card") :pattern "hear the cat story from ?thing")

    (Beat "porch-memory" "porch-memory" mara.id
     "Mara remembers coming out with the brush that afternoon and setting a tray near the porch. ‘Pebble was by my feet at first. I thought I could brush it before I brought the tray in.’ She makes a small face. ‘Then I heard the brush and the tin. I spent the next minute trying to find the tin.’"
     "Mara recalled bringing the brush out that afternoon."
     :after #("steady-paper") :pattern "ask ?thing about the porch")

    (Beat "note-memory" "note-memory" salim.id
     "‘I wrote it on the back of a bit of paper I had in my pocket,’ Salim says. ‘Mara had gone to fetch the tin, and I didn't want to forget what I'd seen. Then she came back and we spoke about Pebble instead.’ He rubs his chin. ‘It stayed in that pocket rather longer than I meant.’"
     "Salim explained when and why he wrote the note."
     :after #("unfold-note") :pattern "ask ?thing about the writing")

    (Beat "drawing-wish" "drawing-wish" elin.id
     "Elin makes a pair of ears in the air with her pencil. ‘I like drawing Pebble, but I want the words to be right too. If nobody saw what tipped the brush, I can't put that in as if they did.’ She looks at Salim. ‘I could still draw your boots. They're very good boots for a cat to watch.’"
     "Elin wanted a drawing and words that fit what was seen."
     :after #("unfold-note") :pattern "ask ?thing about drawing")

    (Beat "brush-memory" "brush-memory" mara.id
     "‘It's a comb, really, though we call it Pebble's brush,’ Mara says. ‘The wood fits my hand, and the edge is round.’ She remembers wiping it after that afternoon. ‘I was looking for the tin, not a mark on the brush. I can't tell you from looking at it what pushed it off the tray.’"
     "Mara described her brush and the limit of what it shows."
     :after #("bring-brush") :pattern "ask ?thing about the comb")

    (Beat "tin-memory" "tin-memory" salim.id
     "Salim holds his hands apart. ‘I saw the tin on its side after it rang. I didn't see it start to move.’ He thinks for a moment. ‘I put those two sounds together in my head later, and the loud one came first. The note is worth keeping, even if it makes me look rather less sure of myself.’"
     "Salim separated what he saw from his later memory."
     :after #("compare-note") :pattern "ask ?thing about the tin")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {mara.id street.id salim.id street.id elin.id street.id}
  :props {brush.id home.id note patch patch street.id tray street.id
          card tray board street.id}
  :local {
    note (Entity "feature" "Salim's note" #("note" "paper")
                 "A small piece of paper with Salim's writing on it.")
    patch (Entity "feature" "paving patch" #("patch" "paving")
                  "A patch of paving beside the tray.")
    tray (Entity "feature" "small tray" #("tray")
                 "A small tray with room for paper and a brush.")
    card (Entity "feature" "story card" #("card")
                 "A small card Elin brought for her story.")
    board (Entity "feature" "display board" #("board")
                  "A small board with room for Elin's card.")}
  :details {brush.id "A small oval wooden comb with gray trim and a plain face."
            street.id "Paving runs along Miller Row, past Mara's home and the bakehouse."
            home.id "A family home on Miller Row."}
  :aliases {mara.id #("mara") salim.id #("salim") elin.id #("elin")
            brush.id #("brush" "comb")}
  :fixtures [brush.id note patch tray card board]
  :open-holders {patch "on" tray "on" board "on"}
  :answers {"where is the note" note-place
            "where is the brush" brush-place
            "where is the story card" card-place
            "what does the note say" evidence
            "what do mara and salim remember" memory
            "what will elin tell" story-plan}
  :village v))

(setv common
 #("steady the paper with mara"
   "ask salim about the sound"
   "ask elin about the corner"
   "where is the note"
   "lift note onto the tray"
   "where is the note"
   "what does the note say"
   "unfold the note with elin"
   "what does the note say"
   "where is the brush"
   "ask mara to bring the brush"
   "where is the brush"
   "what do mara and salim remember"
   "compare the note with salim"
   "what do mara and salim remember"
   "ask elin what she wants"))

(setv brush-route
 #("what will elin tell"
   "choose the first sound with elin"
   "what will elin tell"
   "where is the story card"
   "write the first sound with elin"
   "where is the story card"
   "what will elin tell"
   "hear the sentence from mara"
   "leave the sound story with elin"))

(setv cat-route
 #("what will elin tell"
   "choose the cat with elin"
   "what will elin tell"
   "write the cat with elin"
   "what will elin tell"
   "where is the story card"
   "hand the card to elin"
   "where is the story card"
   "hear the cat story from salim"))

(setv walkthroughs
 {"brush-end" (+ common brush-route)
  "cat-end" (+ common cat-route)})

(setv optional-common
 #("steady the paper with mara"
   "ask mara about the porch"
   "ask salim about the sound"
   "ask elin about the corner"
   "where is the note"
   "lift note onto the tray"
   "where is the note"
   "unfold the note with elin"
   "ask salim about the writing"
   "ask elin about drawing"
   "where is the brush"
   "ask mara to bring the brush"
   "where is the brush"
   "ask mara about the comb"
   "compare the note with salim"
   "ask salim about the tin"
   "what does the note say"
   "ask elin what she wants"))

(setv optional-walkthroughs
 {"brush-end" (+ optional-common brush-route)
  "cat-end" (+ optional-common cat-route)})
