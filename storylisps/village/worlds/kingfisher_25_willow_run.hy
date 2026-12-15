"Two endings on Willow Run."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "kingfisher-25-willow-run")
      street (v.fact "willow-run")
      vik (v.fact "vik-crow")
      tara (v.fact "tara-crow")
      liv (v.fact "liv-aster"))

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (= (tara.one "parent") vik.id))
(assert (and (= (get tara.fields "pronouns") "she")
             (= (get vik.fields "pronouns") "he")
             (= (get liv.fields "pronouns") "she")))
(assert (in liv.id (vik.targets "neighbor")))

(setv entry-room street.id
      anchor-facts #("kingfisher-25-willow-run" "willow-run" "vik-crow" "tara-crow" "liv-aster")
      patch "crow-ending-patch"
      board "crow-ending-board"
      sheet "crow-ending-sheet"
      marker "crow-ending-marker"
      bell-square "crow-ending-bell-square"
      window-square "crow-ending-window-square"
      bell-card "crow-ending-bell-card"
      window-card "crow-ending-window-card")

(defn sheet-place [w] (at-item w sheet))
(defn marker-place [w] (at-item w marker))

(defn choice-state [w]
  (cond
    (in "choose-bell" w.story) "You chose Tara's bell ending."
    (in "choose-window" w.story) "You chose Vik's window ending."
    True "You haven't chosen an ending."))

(defn trial-state [w]
  (if (in "try-together" w.story)
    "Tara and Vik tried their endings at the same time. Liv heard a mix, not two endings."
    "Tara and Vik haven't tried telling their endings together."))

(defn offer-state [w]
  (cond
    (and (in "hear-bell" w.story) (in "hear-window" w.story))
      "Tara offers a bell in the dark. Vik offers a light in a window."
    (in "hear-bell" w.story)
      "Tara has offered a bell in the dark. Vik hasn't told you his ending yet."
    (in "hear-window" w.story)
      "Vik has offered a light in a window. Tara hasn't told you her ending yet."
    True "You haven't heard either ending yet."))

(defn telling-state [w]
  (cond
    (in "bell-end" w.story) "Tara has told her ending, and her bell card is on the board."
    (in "window-end" w.story) "Vik has told his ending, and his window card is on the board."
    (in "tell-bell" w.story) "Tara has begun her ending, but hasn't finished it."
    (in "tell-window" w.story) "Vik has begun his ending, but hasn't finished it."
    True "Neither ending has been told in full yet."))

(setv story-type
 (connected-story
  "The Bell and the Window" street.id
  "A sheet of paper hits the paving on Willow Run. Tara reaches for it, but a small wooden marker rolls across her boot first. Vik catches the marker and sets it on a clear patch. Liv laughs, then sees the sheet lying at the curb. ‘That's the ending,’ Tara says. ‘Well, one ending. Dad has another.’"
  "Help the listeners choose which ending Tara and Vik will tell."
  {"bell-end" #("bell-ending" "The bell card stays on the board, and the marker rests on the bell square.")
   "window-end" #("window-ending" "The window card stays on the board, and the marker rests on the window square.")}
  #(
   (Beat "call-tara" "call-tara" tara.id
    "Tara holds out a hand toward the sheet, then stops to explain. She and Vik made up a story about someone walking home in the dark. ‘We got as far as the bend,’ she says. ‘Then we each had an ending, and neither of us would give it up.’ Liv has stopped to listen. Vik smiles, but keeps his hand near the paper."
    "Tara explained why there are two endings."
    :pattern "ask ?thing about the fallen ending")

   (Beat "both-idea" "both-idea" tara.id
    "You suggest that Tara and Vik tell both endings at once. Tara shakes her head. ‘Then how will anyone hear my bell?’ Vik says his ending is quiet enough to be lost too. Liv tilts her head. ‘Let's try a little bit. I can tell you what I hear.’ Tara folds her arms, but she agrees to the test."
    "Tara didn't agree with telling both endings at once."
    :after #("call-tara") :pattern "suggest both endings to ?thing")

   (Beat "try-together" "try-together" vik.id
    "Vik begins in his low voice. Tara comes in softly with a bell, and both speed up when Liv leans closer. ‘Light, bell, window, ring,’ Liv says afterward. ‘I heard those words, but I couldn't tell where either story went.’ Vik rubs his chin. ‘I thought mine would be easy to follow.’ Tara gives him a quick smile."
    "The two voices together made the endings hard to follow."
    :after #("both-idea") :pattern "test the two voices with ?thing")

   (Beat "secure-sheet" "secure-sheet" sheet
    "You lift the sheet from the paving and slide it onto the small board. Its edge curls, so Tara lays the board's wooden strip across the corner. The paper stays there. ‘That's better,’ she says. ‘The beginning is on the other side, but we know it already.’ The marker remains on the clear patch beside the board."
    "The sheet moved from the patch onto the board."
    :after #("try-together") :reveal #(#(sheet board))
    :pattern "secure ?thing on the board")

   (Beat "hear-bell" "hear-bell" tara.id
    "Tara taps the bell square with one finger. ‘My walker can't see home yet,’ she says. ‘Then a bell rings. She follows the sound around the bend and finds a door open for her.’ Tara wants the listener to hear the bell before knowing who rang it. Vik listens without speaking, although his eyebrow rises at the open door."
    "Tara offered an ending with a bell."
    :after #("secure-sheet") :pattern "hear the bell idea from ?thing")

   (Beat "hear-window" "hear-window" vik.id
    "Vik points to the window square. ‘Mine sees a light before he hears anything. He knows the window, and that tells him where to turn.’ He wants the walk home to end with something steady and small. Tara says a bell would be more exciting. ‘It might,’ Vik says. ‘But I like the moment before the walker reaches the door.’"
    "Vik offered an ending with a light in a window."
    :after #("secure-sheet") :pattern "hear the window idea from ?thing")

   (Beat "invite-choice" "invite-choice" liv.id
    "Liv looks from the bell square to the window square. ‘I can listen, but you're here too,’ she tells you. ‘Pick one for this telling. Move the marker to its square after you've made up your mind.’ Tara wants the bell; Vik wants the window. Both agree that the other ending can wait. The marker hasn't moved from the patch."
    "Liv invited the visitor to choose one ending."
    :after #("hear-bell" "hear-window") :pattern "invite a choice with ?thing")

   (Beat "choose-bell" "choose-bell" tara.id
    "You tell Tara you want the bell ending. She draws a breath and grins at Vik. He gives the bell square a long look, then nods. ‘I'll listen for the door,’ he says. Tara asks you to show the choice with the marker so Liv can see it too. The little wooden marker is still on the patch."
    "The visitor chose Tara's ending without moving the marker."
    :after #("invite-choice") :group "ending-choice"
    :pattern "choose the bell with ?thing")

   (Beat "slide-bell" "slide-bell" marker
    "You slide the wooden marker onto the bell square. It makes a dry little scrape, then comes to rest inside the drawn bell. Liv can see the choice without asking. Tara puts her hands behind her back, ready to speak. Vik moves a little to one side so he can see both Tara and the square from where he stands."
    "The visitor moved the marker onto the bell square."
    :after #("choose-bell") :reveal #(#(marker bell-square))
    :pattern "slide ?thing to the bell")

   (Beat "tell-bell" "tell-bell" tara.id
    "Tara begins at the bend. ‘The walker couldn't see the door. She could only hear her own boots, and the wind in the trees.’ Tara pauses. Liv waits through the quiet, watching her face. Vik opens his mouth, then closes it again. Tara's smile returns. ‘That's the bit where you think she might have to turn back,’ she says."
    "Tara began telling the chosen bell ending."
    :after #("slide-bell") :pattern "start the bell ending with ?thing")

   (Beat "bell-end" "bell-end" tara.id
    "‘Then a bell rang,’ Tara says. ‘Just once. The walker followed it around the bend, and there was the open door. Someone inside had heard her boots.’ Tara sets her bell card on the board beside the sheet. Liv makes a little ringing sound, softly. Vik laughs. ‘All right. I wanted to know who was at the door.’"
    "Tara finished her ending and placed the bell card on the board."
    :after #("tell-bell") :reveal #(#(bell-card board))
    :pattern "finish the bell ending with ?thing")

   (Beat "choose-window" "choose-window" vik.id
    "You tell Vik you want the window ending. Tara presses her lips together for a moment. ‘I still like my bell,’ she says. ‘But I want to hear how his walker finds the right turn.’ Vik thanks her and points to the marker. He asks you to show Liv the choice. The marker remains on the clear patch."
    "The visitor chose Vik's ending without moving the marker."
    :after #("invite-choice") :group "ending-choice"
    :pattern "choose the window with ?thing")

   (Beat "slide-window" "slide-window" marker
    "You slide the wooden marker onto the window square. It scrapes over the board and stops within the drawn frame. Liv can see the choice from beside Tara. Vik looks at the marker, then at the bend in the street. Tara leans against the rail and waits. She doesn't add a bell, though she looks as if she might."
    "The visitor moved the marker onto the window square."
    :after #("choose-window") :reveal #(#(marker window-square))
    :pattern "slide ?thing to the window")

   (Beat "tell-window" "tell-window" vik.id
    "Vik begins at the bend. ‘The walker couldn't see the door. He stopped and listened, but the wind was louder than his boots.’ Vik lets the silence stretch. Tara raises a finger as though about to make a sound, then puts it down. Liv gives her a quick smile. Vik goes on in his low voice, just loud enough to reach them."
    "Vik began telling the chosen window ending."
    :after #("slide-window") :pattern "start the window ending with ?thing")

   (Beat "window-end" "window-end" vik.id
    "‘Then he saw a light in a window,’ Vik says. ‘He knew that window. He turned toward it, and found the door just where he remembered.’ Vik sets his window card on the board beside the sheet. Tara looks at the card. ‘He didn't even knock?’ ‘Not yet,’ Vik says. Liv laughs. ‘You can keep that bit for another day.’"
    "Vik finished his ending and placed the window card on the board."
    :after #("tell-window") :reveal #(#(window-card board))
    :pattern "finish the window ending with ?thing")

   (Beat "opening-detail" "opening-detail" tara.id
    "Tara tells you how the made up story starts. A walker sets out late, taking the long way home because the sky is still light. By the bend, the light has gone. ‘Dad says the walker should have started earlier,’ she says. ‘But then there wouldn't be a dark bend, would there?’ Vik says he never said there shouldn't be a bend."
    "Tara described the beginning of their made up story."
    :after #("call-tara") :pattern "ask ?thing how the story begins")

   (Beat "trial-detail" "trial-detail" vik.id
    "Vik admits that he expected his low voice to be easy to follow beside Tara's soft one. ‘I was listening to myself, not to both of us,’ he says. Liv tells him she caught a few words from each. ‘But I couldn't put them in order.’ Vik nods. ‘That is a different thing from hearing a story.’"
    "Vik reconsidered his guess about the two voices."
    :after #("try-together") :pattern "ask ?thing about the voice test")

   (Beat "listener-detail" "listener-detail" liv.id
    "Liv says she likes listening for the little pause before an ending. ‘It gives me time to wonder what comes next.’ She isn't asking either of them to change a word. She points out that the two squares make the choice visible from where she stands. ‘I can look and know which voice to wait for,’ she says."
    "Liv explained what she wants as a listener."
    :after #("invite-choice") :pattern "ask ?thing about listening")

   (Beat "paper-detail" "paper-detail" tara.id
    "Tara points to the sheet on the board. She wrote the beginning there so she and Vik could start from the same place. ‘The endings are on separate cards,’ she says. ‘We didn't want to squeeze them into the same space.’ The wooden strip holds the corner down, and a small shadow lies across the edge of the paper."
    "Tara explained why the beginning has its own sheet."
    :after #("secure-sheet") :pattern "ask ?thing about the story sheet")

   (Beat "bell-detail" "bell-detail" tara.id
    "Tara says the bell in her ending is small, not a great loud bell. She makes a clear little sound and cups one hand by her ear. ‘The walker has to stop to hear it. If she keeps walking fast, she might miss it.’ Liv tries the sound too, but hers comes out as a laugh. Tara laughs with her."
    "Tara described the small bell in her ending."
    :after #("hear-bell") :pattern "ask ?thing about the small bell")

   (Beat "window-detail" "window-detail" vik.id
    "Vik says the light in his ending isn't a signal arranged for the walker. ‘Someone has simply left a lamp on. He sees it and knows where he is.’ He likes that the walker must notice the familiar window. Tara considers this. ‘I still want a sound,’ she says. ‘But I can see the light in my head.’"
    "Vik described the familiar light in his ending."
    :after #("hear-window") :pattern "ask ?thing about the window light")
  )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {tara.id street.id vik.id street.id liv.id street.id}
  :props {patch street.id board street.id sheet patch marker patch
          bell-square board window-square board bell-card None window-card None}
  :local {
   patch (Entity "feature" "the clear patch" #("patch") "A clear patch beside the board.")
   board (Entity "feature" "the story board" #("board") "A small board with a wooden strip across one corner.")
   sheet (Entity "feature" "the story sheet" #("sheet" "paper") "A sheet used for the beginning of Tara and Vik's story.")
   marker (Entity "feature" "the wooden marker" #("marker") "A small wooden marker for showing an audience choice.")
   bell-square (Entity "feature" "the bell square" #("bell square") "A square with a bell drawn inside it.")
   window-square (Entity "feature" "the window square" #("window square") "A square with a window drawn inside it.")
   bell-card (Entity "feature" "the bell card" #("bell card") "Tara's card for her bell ending.")
   window-card (Entity "feature" "the window card" #("window card") "Vik's card for his window ending.")}
  :fixtures [patch board sheet marker bell-square window-square bell-card window-card]
  :open-holders {patch "on" board "on" bell-square "on" window-square "on"}
  :aliases {tara.id #("tara") vik.id #("vik") liv.id #("liv")}
  :answers {"where is the story sheet" sheet-place
            "where is the marker" marker-place
            "which ending did i choose" choice-state
            "what happened when they spoke together" trial-state
            "what endings are offered" offer-state
            "who has told an ending" telling-state}
  :village v))

(setv common
 #("ask tara about the fallen ending"
   "suggest both endings to tara"
   "test the two voices with vik"
   "secure sheet on the board"
   "hear the bell idea from tara"
   "hear the window idea from vik"
   "invite a choice with liv"))

(setv walkthroughs
 {"bell-end" (+ common
   #("choose the bell with tara"
     "slide marker to the bell"
     "start the bell ending with tara"
     "finish the bell ending with tara"))
  "window-end" (+ common
   #("choose the window with vik"
     "slide marker to the window"
     "start the window ending with vik"
     "finish the window ending with vik"))})

(setv optional-walkthroughs
 {"bell-end" (+ common
   #("ask tara how the story begins"
     "ask vik about the voice test"
     "ask tara about the story sheet"
     "ask tara about the small bell"
     "ask vik about the window light"
     "ask liv about listening"
     "choose the bell with tara"
     "slide marker to the bell"
     "start the bell ending with tara"
     "finish the bell ending with tara"))})
