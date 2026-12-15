"An old note and a small joke on Maple Drive."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "mina-soto-pocket-tin")
      mina (v.fact "mina-soto")
      tom (v.fact "tom-soto")
      moss (v.fact "moss-dan")
      home (v.fact "maplefold-21-maple-drive")
      road (v.fact "maple-drive")
      red (v.fact "red-sill")
      patch "afternoon-tin-patch"
      tray "afternoon-tin-tray"
      board "afternoon-tin-board"
      lid "afternoon-tin-lid"
      slip "afternoon-tin-slip")

(assert (and (= (tin.one "owner") mina.id)
             (tin.allowed? "shift" mina.id)))
(assert (= (tin.attribute "base") "tin"))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in red.id (road.targets "joins"))))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")
             (= (get moss.fields "pronouns") "they")))

(setv entry-room road.id
      anchor-facts #("mina-soto-pocket-tin" "mina-soto" "tom-soto"
                     "moss-dan" "maplefold-21-maple-drive"
                     "maple-drive" "red-sill"))

(defn tin-place [w]
  (at-item w tin.id))

(defn note-place [w]
  (cond
    (not (in "open-tin" w.story))
      "You haven't found the old note yet."
    (and (in "rain-end" w.story)
         (= (.get w.positions slip) tin.id))
      "The folded note is inside Mina's tin, under its lid."
    True (at-item w slip)))

(defn note-words [w]
  (if (in "read-note" w.story)
    "The note says, ‘I put this under your tin. Tom.’ It doesn't say when it was put there."
    (if (in "unfold-note" w.story)
      "The note is open, but you haven't read its writing yet."
      "You haven't read the old note.")))

(defn memories [w]
  (cond
    (in "compare-memories" w.story)
      "Tom thought Moss put the note under the tin. Moss remembered Tom doing it. The signed note supports Moss's memory, though it doesn't say when the note was placed."
    (in "moss-memory" w.story)
      "Tom remembered Moss putting the note under the tin. Moss remembered Tom doing it."
    (in "tom-memory" w.story)
      "Tom remembered Moss putting the note under the tin. You haven't heard Moss's memory yet."
    True "You haven't asked Tom or Moss about the old afternoon."))

(defn rain-state [w]
  (cond
    (in "tell-rain" w.story)
      "You told Mina that Tom and Moss remember the rain differently. The note doesn't settle when it began."
    (in "moss-memory" w.story)
      "Tom remembers the rain stopping before the note came into sight. Moss remembers rain still falling. The note has no time on it."
    (in "tom-memory" w.story)
      "Tom remembers the rain stopping before the note came into sight. You haven't heard Moss's account yet."
    True "You haven't asked about the rain that afternoon."))

(defn telling [w]
  (cond
    (in "tell-note" w.story)
      "You told Mina about Tom's signed words. The note doesn't settle the rain."
    (in "tell-rain" w.story)
      "You told Mina about the two memories of the rain. The signed words remain on the note."
    (in "choose-note" w.story)
      "You chose to tell Mina about the signed words, but haven't told her yet."
    (in "choose-rain" w.story)
      "You chose to tell Mina about the rain, but haven't told her yet."
    True "You haven't chosen which part to tell Mina."))

(setv story-type
  (connected-story
    "Mina's Tin and Tom's Rain"
    road.id
    "Clack! Mina's pocket tin hits the paving on Maple Drive. Tom has just made a folded bit of paper shake behind her and called it rain. She jumped, and the tin slipped from her hand. ‘That was a bad joke,’ he says, looking at the little brown tin. Mina looks at him over her glasses. ‘It was a very good jump, though.’ Moss, Tom's friend, has just gone round the corner to Red Sill."
    "Find out what Tom and Moss remember, read the old note, and decide what to tell Mina."
    {"note-end" #("signed-words" "The open note stays on the board, and Mina holds her tin.")
     "rain-end" #("different-rain" "The note is folded inside the closed tin on the tray.")}
    #(
      (Beat "hear-joke" "hear-joke" tom.id
        "Tom folds the bit of paper he used to make the sound. ‘I thought it would sound like rain on a roof,’ he says. ‘I didn't think she'd drop the tin.’ Mina bends toward it, then waits while it stops turning. Tom points to a tray and a small board beside them. ‘I brought those out with the tea. The tray's clear.’"
        "Tom explained the joke and noticed the clear tray."
        :pattern "ask ?thing about the noise")

      (Beat "steady-tin" "steady-tin" mina.id
        "You hold the tray steady at the edge of the patch. Mina picks up her tin and sets it on the tray herself. Its round edge gives one last soft knock. ‘Thank you,’ she says. ‘I brought it out from my shelf to show you something, and now I've nearly sent it down the street.’ The tin is still closed."
        "Mina moved her tin from the paving to the tray."
        :after #("hear-joke")
        :reveal #(#(tin.id tray))
        :pattern "steady the tray for ?thing")

      (Beat "tom-memory" "tom-memory" tom.id
        "Tom looks at the tin. ‘Moss and I were outside the woodshop one afternoon. There was a note under that tin, and I thought Moss put it there for a joke.’ He taps his folded paper against his palm. ‘The rain had stopped by then. I'm sure of that part. Moss said I had it wrong, but they had to go.’"
        "Tom remembered Moss placing the note after the rain stopped."
        :after #("steady-tin")
        :pattern "ask ?thing about the old afternoon")

      (Beat "moss-memory" "moss-memory" moss.id
        "On Red Sill, Moss stops at your call. ‘The little tin? I remember Tom putting a note under it. I thought he wanted Mina to find it.’ They rub a thumb along their sleeve. ‘Rain was still coming down. I remember trying to keep the paper dry.’ They smile. ‘Tom can be very sure of a thing and still be wrong.’"
        "Moss remembered Tom placing the note while rain fell."
        :after #("tom-memory")
        :pattern "ask ?thing about that afternoon")

      (Beat "open-tin" "open-tin" mina.id
        "Mina lifts the lid from her tin and sets it on the tray. Inside is a folded slip of paper. ‘This is what I meant to show you,’ she says. ‘I found it under the tin that afternoon and kept it. I haven't read it today.’ Tom leans closer, then stops. ‘May I see?’ Mina nods and leaves the slip in the tin."
        "Mina opened her tin and revealed the folded note."
        :after #("steady-tin")
        :reveal #(#(lid tray) #(slip tin.id))
        :pattern "ask ?thing to open the tin")

      (Beat "unfold-note" "unfold-note" mina.id
        "Mina lifts the slip out and offers it to you. You unfold it on the tray, holding down one corner as a little air moves across the street. The paper has a soft crease through the middle and writing on one side. Mina keeps a finger near the edge until it lies flat. Tom watches from the other side of the tray."
        "The folded note was opened on the tray."
        :after #("open-tin")
        :reveal #(#(slip tray))
        :pattern "unfold the note beside ?thing")

      (Beat "read-note" "read-note" mina.id
        "You read aloud: ‘I put this under your tin. Tom.’ Tom's mouth opens, then closes. Mina turns the paper a little so he can see the writing. ‘That looks like my hand,’ he says. ‘I must have meant you to find it.’ There is no date or time on the slip, and nothing on it says whether rain was falling."
        "The note has Tom's words but gives no time."
        :after #("unfold-note")
        :pattern "read the note with ?thing")

      (Beat "compare-memories" "compare-memories" tom.id
        "You tell Tom what Moss remembers and point to the name on the note. He bends over the tray. ‘I thought Moss put it there. I even told them so.’ He rubs his chin. ‘I wrote that, didn't I? Moss may have been right about the note.’ He looks up. ‘I still remember the rain stopping. The paper can't tell us that.’"
        "Tom reconsidered who placed the note, not the weather."
        :after #("tom-memory" "moss-memory" "read-note")
        :pattern "compare the memories with ?thing")

      (Beat "prepare-telling" "prepare-telling" mina.id
        "Mina looks from Tom to you. ‘I heard the words on the paper, but I was busy holding its corner. Tell me the part you think I should remember.’ Tom offers the little board as a place to show the note. Mina points to her tin as well. ‘Or fold it away. I'd like to hear about the rain, too, if that's your choice.’"
        "Mina invited you to choose which part to tell her."
        :after #("compare-memories")
        :pattern "ask ?thing what she wants to hear")

      (Beat "choose-note" "choose-note" mina.id
        "You choose the signed words. ‘Let me show you what Tom wrote,’ you say. Mina moves her hand away from the board to leave room for the paper. Tom gives a short laugh. ‘My own name, right there.’ The note is still open on the tray; choosing what to tell Mina has not moved it. She waits for you to show her."
        "You chose the signed words; the note remains on the tray."
        :after #("prepare-telling") :group "telling-choice"
        :pattern "choose the written words for ?thing")

      (Beat "place-note" "place-note" mina.id
        "You lift the open note by its dry edges and lay it on the small board. Mina turns the board toward the light. The crease is still visible, and so is Tom's name. Tom holds the tray while you move the paper; Mina's tin and its lid stay where they are. ‘Now I can see it without holding it down,’ she says."
        "You moved the open note from the tray to the board."
        :after #("choose-note")
        :reveal #(#(slip board))
        :pattern "show the note on the board to ?thing")

      (Beat "tell-note" "tell-note" mina.id
        "You point to the words and tell Mina that Tom thought Moss had put the note under her tin, while Moss remembered Tom doing it. Tom recognizes his own writing. Mina reads his name, then looks at him. ‘You left me a note to tell me you'd left me a note?’ He grins. ‘I thought it was a better joke that afternoon.’ Even Mina laughs."
        "Mina heard about the signed note and the two memories."
        :after #("place-note")
        :pattern "tell the written part to ?thing")

      (Beat "note-end" "note-end" mina.id
        "Mina picks up her tin from the tray and holds it in her left hand. She leaves the note open on the board so she can read it again. ‘I'll keep that for a little while,’ she says, tapping the board beside the paper. Tom looks at his folded bit of paper. ‘No more rain noises,’ he says. Mina gives him a doubtful look."
        "Mina took her tin; the open note remains on the board."
        :after #("tell-note")
        :reveal #(#(tin.id mina.id))
        :pattern "leave the note visible with ?thing")

      (Beat "choose-rain" "choose-rain" mina.id
        "You choose the rain. ‘The two of them remember it differently,’ you tell Mina. ‘I'd rather tell you that part.’ She nods toward the open tin. ‘Then let's fold the note back first, before it blows away.’ The paper is still on the tray, just as it was when you made your choice. Tom waits with his hand beside it."
        "You chose the rain; the note remains open on the tray."
        :after #("prepare-telling") :group "telling-choice"
        :pattern "choose the rain story for ?thing")

      (Beat "fold-note" "fold-note" mina.id
        "You fold the slip along its old crease. Mina holds her tin steady on the tray while you slide the paper inside. It fits without being pressed against the round edge. The lid is still beside the tin, not over it. Tom reaches for the lid, then waits. ‘You were going to tell Mina about the rain,’ he says."
        "You folded the note and returned it to the open tin."
        :after #("choose-rain")
        :reveal #(#(slip tin.id))
        :pattern "fold the note into the tin with ?thing")

      (Beat "tell-rain" "tell-rain" mina.id
        "You tell Mina that Tom remembers the rain stopping before the note came into sight, but Moss remembers it still falling. The note says nothing about the time. Mina glances up at the dry sky. ‘I remember carrying the tin home, but not the rain,’ she says. Tom smiles. ‘Then there are three of us, and we still can't settle it.’"
        "Mina heard both memories of the rain."
        :after #("fold-note")
        :pattern "tell the rain part to ?thing")

      (Beat "rain-end" "close-tin" mina.id
        "Mina sets the lid on her tin. The little knock is much quieter than the sound it made on the paving. The folded note is hidden inside, and the closed tin stays on the tray. Tom offers her his bit of paper. She shakes her head and smiles. ‘Keep that. If it starts to rain, I want to hear the real thing.’"
        "Mina closed the tin over the folded note."
        :after #("tell-rain")
        :reveal #(#(lid tin.id))
        :pattern "ask ?thing to close the tin")

      (Beat "joke-detail" "joke-detail" tom.id
        "Tom holds up the paper he shook. ‘I was going to make the sound once, then hand Mina her tea. I didn't see how close she was to the edge of the tray.’ He folds the paper into a smaller square. ‘She has a quick jump. I had a slow thought.’ He keeps the square rather than shaking it again."
        "Tom explained how his joke went wrong."
        :after #("hear-joke")
        :pattern "ask ?thing how he made the sound")

      (Beat "tin-detail" "tin-detail" mina.id
        "Mina traces an oval in the air with her finger. ‘It's a handy little tin. I keep it on my shelf, and I brought it out myself today.’ She smiles at Tom. ‘I'm glad the edge is round. It can turn a long way before it decides where to stop.’ She asks him to save the rain sound for another day."
        "Mina explained where she keeps her tin."
        :after #("steady-tin")
        :pattern "ask ?thing about her tin")

      (Beat "moss-detail" "moss-detail" moss.id
        "Moss lifts a hand as if holding a small sheet over something. ‘That's how I remember it: my hand above the paper, and Tom laughing at me for making a roof.’ They lower their hand. ‘Perhaps the rain had nearly stopped. I can't tell you how many drops there were. I can only tell you what I thought I saw.’"
        "Moss described their memory without counting the rain."
        :after #("moss-memory")
        :pattern "ask ?thing about the little roof")

      (Beat "writing-detail" "writing-detail" tom.id
        "Tom makes a slow curve in the air with one finger. ‘That's how I make my name. I used to curl the last stroke even more.’ He smiles at the memory. ‘I thought the note was a joke from Moss. It seems I saved them the work.’ He doesn't offer the shape of his writing as a way to tell the weather."
        "Tom recognized the shape of his writing."
        :after #("read-note")
        :pattern "ask ?thing about the writing")
      )
    :rooms [road.id red.id home.id]
    :closed [home.id]
    :cast {mina.id road.id tom.id road.id moss.id red.id}
    :props {tin.id patch
            patch road.id
            tray road.id
            board road.id
            lid None
            slip None}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the path.")
            tray (Entity "feature" "the tea tray" #("tray")
                   "A small tray with a flat surface.")
            board (Entity "feature" "the small board" #("board")
                    "A small, flat board beside the tray.")
            lid (Entity "feature" "the tin lid" #("lid")
                  "The lid fits Mina's small oval tin.")
            slip (Entity "feature" "the old note" #("note" "slip")
                   "A small slip of paper with an old crease and writing on one side.")}
    :details {road.id "Maple Drive is paved and open. Red Sill joins it around the corner."
              red.id "Red Sill rises gently from Maple Drive. Moss is outside on the street."
              tin.id "Mina's small brown tin is oval, with a plain face and a round edge."
              mina.id "Mina wears wire glasses and has a quick smile."
              tom.id "Tom has a bright voice and a quick smile."
              moss.id "Moss has a low voice and a quick smile."}
    :aliases {mina.id #("mina") tom.id #("tom") moss.id #("moss")
              tin.id #("tin" "pocket tin")}
    :fixtures [tin.id patch tray board lid slip]
    :open-holders {patch "on" tray "on" board "on" tin.id "in"}
    :holder-covers {tin.id lid}
    :answers {"where is the pocket tin" tin-place
              "where is the old note" note-place
              "what does the note say" note-words
              "what do tom and moss remember" memories
              "what happened to the rain" rain-state
              "what have i told mina" telling}
    :village v))

(setv tin-question "where is the pocket tin"
      note-question "where is the old note"
      common
  #("ask tom about the noise"
    tin-question
    "steady the tray for mina"
    tin-question
    "ask tom about the old afternoon"
    "go to red sill"
    "ask moss about that afternoon"
    "go to maple drive"
    note-question
    "ask mina to open the tin"
    note-question
    "unfold the note beside mina"
    note-question
    "read the note with mina"
    "compare the memories with tom"
    "ask mina what she wants to hear"))

(setv walkthroughs
  {"note-end"
    (+ common
       #("choose the written words for mina"
         note-question
         "show the note on the board to mina"
         note-question
         "tell the written part to mina"
         tin-question
         "leave the note visible with mina"))
   "rain-end"
    (+ common
       #("choose the rain story for mina"
         note-question
         "fold the note into the tin with mina"
         note-question
         "tell the rain part to mina"
         note-question
         "ask mina to close the tin"))})

(setv optional-common
  #("ask tom about the noise"
    "ask tom how he made the sound"
    tin-question
    "steady the tray for mina"
    tin-question
    "ask mina about her tin"
    "ask tom about the old afternoon"
    "go to red sill"
    "ask moss about that afternoon"
    "ask moss about the little roof"
    "go to maple drive"
    note-question
    "ask mina to open the tin"
    note-question
    "unfold the note beside mina"
    note-question
    "read the note with mina"
    "ask tom about the writing"
    "compare the memories with tom"
    "ask mina what she wants to hear"))

(setv optional-walkthroughs
  {"note-end"
    (+ optional-common
       #("choose the written words for mina"
         note-question
         "show the note on the board to mina"
         note-question
         "tell the written part to mina"
         tin-question
         "leave the note visible with mina"))
   "rain-end"
    (+ optional-common
       #("choose the rain story for mina"
         note-question
         "fold the note into the tin with mina"
         note-question
         "tell the rain part to mina"
         note-question
         "ask mina to close the tin"))})
