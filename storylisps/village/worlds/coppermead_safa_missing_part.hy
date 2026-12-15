"Safa makes space for a missing part of a family story."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) safa (v.fact "safa-ames") zaki (v.one safa.id "parent")
 notebook (v.fact "safa-ames-notebook") home (v.one safa.id "home") pond (v.one home.id "street")
 hall (v.fact "copper-notice-room") green (v.one hall.id "street") ula (v.one hall.id "stewards")
 screen (v.fact "copper-notice-room-folding-screen") screen-marker (v.fact "copper-notice-room-folding-screen-location-marker")
 board (v.fact "copper-notice-room-pinboard") board-marker (v.fact "copper-notice-room-pinboard-location-marker")
 bench (v.fact "copper-notice-room-long-bench") brush (v.fact "copper-notice-room-long-bench-bench-brush")
 slate (v.fact "copper-notice-room-kit-booking-slate")
 picture "safa-memory-picture" flap "safa-memory-flap" card "safa-memory-card" chair "safa-memory-chair" strip "safa-memory-strip")
(assert (= (safa.one "parent") zaki.id))
(assert (= (notebook.one "owner") safa.id))
(assert (notebook.allowed? "shift" safa.id))
(assert (not (notebook.allowed? "take" zaki.id)))
(assert (= (v.initial-placement notebook.id) #(home.id "desk")))
(assert (= (get hall.fields "access") "public"))
(assert (hall.allowed? "manage" ula.id))
(assert (in green.id (pond.targets "joins")))
(for [item [screen-marker board-marker brush slate]]
 (assert (= (item.one "owner") hall.id))
 (assert (item.allowed? "shift" ula.id))
 (assert (not (item.allowed? "take" safa.id))))

(defn plan-answer [w]
 (cond (in "tell-with-gap" w.story) "Safa tells the story at the bench and leaves a pause for anyone who remembers the missing part."
       (in "picture-flap" w.story) "Safa uses a flap on the picture: the family can lift it to find the part Zaki remembers."
       (in "keep-question" w.story) "Safa kept the question in her notebook and asked the family; nobody was certain, so she wrote ask again."
       True "Safa has not chosen how to share the missing part."))
(defn memory-answer [w]
 (if (in "compare-stories" w.story) "Safa remembers a red cup and a song; Zaki remembers the cup but is unsure who began the song." "Safa and Zaki have not compared their memories yet."))
(defn permission-answer [w]
 (if (in "ask-notebook" w.story) "Safa owns the notebook and chooses who may look inside; Zaki asks before turning a page." "Safa has not yet offered anyone a look in her notebook."))
(setv story-type
 (connected-story "The Part We Both Remember" pond.id
  (str "Safa is walking toward the notice room with her notebook held shut. Zaki asks what she has drawn inside. ‘The day of the song,’ she says, ‘but I can't remember who started it.’ Zaki remembers a red cup on the table and thinks someone sang before the cups were put away. Safa remembers the cup too, but says the song came first. They want to tell the family about that day. Neither wants to invent the missing part just to make the story complete.")
  "Help Safa and Zaki compare what they remember and choose how to leave room for the part they do not know."
  {"tell-with-gap" #("a-pause-in-the-story" "Safa tells the family about the red cup and stops where the missing part belongs. Zaki waits beside her. Someone says, ‘I remember the song too,’ and Safa makes room for that memory without crossing out her own.")
   "picture-flap" #("a-picture-with-a-flap" "A visitor lifts the flap and finds Zaki's memory of the cups. Safa points to the song on her side. ‘We don't know which came first,’ she says, and the visitor closes the flap gently.")
   "keep-question" #("a-question-kept-safe" "Safa shuts her notebook with the question inside. At the family table she asks it herself. When nobody is quite sure, she leaves the page open for another day instead of writing down a guess as fact.")}
  #((Beat "ask-safa" "ask-about-memory" safa.id
     "‘There was a red cup,’ Safa says. ‘And everybody sang.’ Zaki says, ‘I remember the cup too. I thought we sang while I was putting the others away.’ Safa frowns. ‘I thought we sang before that.’ You ask whether both remember who began. They shake their heads. Zaki says, ‘I don't want to tell you my guess as if I know.’ Safa presses one finger on the closed notebook. ‘Me neither.’"
     "Safa and Zaki agree about a red cup but are unsure who began the song." :pattern "ask ?thing about the memory")
    (Beat "ask-notebook" "ask-to-see-notebook" safa.id
     (+ "Safa owns the notebook and brought it from her desk at home. Its cover is " (notebook.attribute "hue" "spring-morning") ". You ask whether she wants to show the page. She opens it herself and lets Zaki look. He reaches toward the corner, then asks before turning it. ‘This page is mine,’ she says, ‘and you can look at this one.’ Zaki keeps his hand on his own knee while she turns the page.")
     "Safa chooses to show one page of her own notebook; Zaki asks before touching it." :after #("ask-safa") :reveal #(#(notebook.id safa.id)) :pattern "ask ?thing to show her notebook")
    (Beat "compare-stories" "compare-memories" zaki.id
     "Safa points to a red circle on the page. ‘Cup.’ Zaki points beside it. ‘There were other cups here. I remember carrying them away.’ Safa makes a small mark for a song at the top. ‘I remember the singing before the cups moved.’ Zaki thinks for a moment. ‘I remember singing and cups, but I can't place the beginning. My memory doesn't prove yours wrong.’ They agree to keep the things they both remember and mark the order as a question."
     "Both remember the cup and song; the order and the first singer remain uncertain." :after #("ask-notebook") :pattern "compare memories with ?thing")
    (Beat "walk-to-room" "ask-about-room" ula.id
     (+ "Ula waits outside " (get hall.fields "address") " on " green.name ". Safa asks whether they may use the public room for a short family story. Ula checks the booking slate and agrees. ‘You have a little time before the next group. Keep the passage by the folding screen clear, and leave the hall's markers where visitors can find them.’ Safa shows Ula the closed cover of her notebook, not the page. Ula says she may choose what to share.")
     "Ula offers the public room briefly before the next group and asks for a clear passage." :after #("compare-stories") :pattern "ask ?thing about the room")
    (Beat "check-screen" "check-screen-passage" screen-marker.id
     (+ "The " (screen-marker.attribute "hue" "spring-morning") " marker identifies Folding Screen. Ula leaves it on its shelf. Safa carries a paper picture through the passage while Zaki walks beside her. When they hold the paper wide, its edge reaches the screen. They turn it upright and pass without touching anything. ‘We could tell the story on the bench side,’ Zaki says, ‘and keep the way clear for the next group.’")
     "An upright picture passes the screen while the hall's marker and passage remain clear." :after #("walk-to-room") :reveal #(#(picture screen.id)) :pattern "check the passage by ?thing")
    (Beat "check-bench" "ask-about-bench" brush.id
     "The long bench has a brush on its shelf. Ula uses it to clear a dry patch, then returns the brush. Safa sits with her notebook on her knees. Zaki sits beside her, leaving room for another listener. ‘If we tell it here,’ Safa says, ‘I can stop at the part I don't know.’ Ula says the next group will need the bench later; a story they can finish or pause before then would fit the booking."
     "Ula clears the bench and returns the brush; the family has a short time before the next group." :after #("check-screen") :pattern "ask ula about ?thing")
    (Beat "first-telling" "try-the-story" safa.id
     "Safa begins, ‘There was a red cup on the table.’ Zaki nods. ‘And there was a song,’ she says, then goes quiet. Zaki starts to say who he thinks sang first. Safa raises a hand. ‘I want the bit where we don't know to be in the story too.’ He stops. ‘Then I'll wait there with you.’ They try again, leaving a space after the cup. The silence is long enough for Safa to breathe, but not so long that the story feels lost."
     "Safa and Zaki practice a pause where neither is sure who began the song." :after #("check-bench") :pattern "try the story with ?thing")
    (Beat "draw-two-parts" "draw-two-memories" safa.id
     "Safa draws the red cup on one side of a separate sheet and a song mark on the other. Zaki adds a little line of cups, after asking where she wants it. ‘We can say I remember moving these,’ he tells her, ‘without saying it happened first.’ Safa leaves a blank space between the two parts. She says it is not a mistake; it is the part they can ask about."
     "A shared drawing separates the remembered cup and song with a deliberate blank space." :after #("first-telling") :reveal #(#(picture bench.id)) :pattern "draw the two memories with ?thing")
    (Beat "test-flap" "make-picture-flap" zaki.id
     "Zaki folds a piece of paper over his row of cups. Safa lifts it and lowers it again. ‘I can show your part when I get to it,’ she says. You ask what happens if someone thinks the flap proves the order. Safa adds a question mark beneath the fold. Zaki reads it aloud: ‘We don't know which came first.’ They keep the separate drawing apart from Safa's notebook so she can decide what to show."
     "A flap can reveal Zaki's memory while a question mark keeps the order uncertain." :after #("draw-two-parts") :reveal #(#(flap picture)) :pattern "make a picture flap with ?thing")
    (Beat "check-board" "check-pinboard" board-marker.id
     "At Pinboard, Ula shows Safa the location marker on its shelf and a clear space beside it. ‘A temporary card may go here while the family is in the room,’ Ula says. ‘Please take it down before the next booking.’ Safa practices carrying the separate drawing to the board. She decides not to put her notebook there: she wants to hold it herself and turn only the pages she chooses."
     "Ula permits a temporary card by the pinboard; Safa keeps control of her notebook." :after #("draw-two-parts") :pattern "check the board by ?thing")
    (Beat "prepare-question" "write-the-question" safa.id
     "Safa asks you to write WHO STARTED THE SONG? on a small strip. She checks the words by asking you to read them back, then copies a question mark into her notebook. Zaki offers an answer beginning ‘I think,’ but Safa says, ‘Let's ask first.’ He agrees. They fold the strip into the notebook so it will not fall out before the family arrives. Safa can ask aloud, or leave the question for another day."
     "Safa keeps an open question in her notebook instead of recording Zaki's guess as fact." :after #("draw-two-parts") :reveal #(#(strip notebook.id)) :pattern "write the question with ?thing")
    (Beat "choose-sharing" "discuss-sharing" safa.id
     "You ask Safa how she wants to share the story. ‘I can tell it and leave a space,’ she says. Zaki holds up the separate drawing. ‘Or we can show both parts with the flap, and say we don't know the order.’ Safa closes her notebook. ‘Or I can keep my question and ask at the family table.’ Ula reminds them that any card in the hall must come down before the next group. Safa says she wants the family to help remember, not to choose a winner."
     "Safa can tell with a pause, show a picture with a flap, or keep a private question for later." :after #("draw-two-parts") :pattern "discuss sharing with ?thing")
    (Beat "tell-with-gap" "tell-with-a-pause" safa.id
     "Safa sits at the long bench with Zaki beside her. She tells about the red cup, then says, ‘There is a part we don't know.’ Zaki waits rather than filling it in. Safa describes the song and invites the family to say what they remember. When someone offers a different order, she points to the blank space on her drawing. ‘That can go here until we know,’ she says. She keeps her notebook closed on her knees."
     "Safa tells the story at the bench, leaving a pause for the uncertain part." :after #("choose-sharing") :group "sharing" :reveal #(#(safa.id bench.id) #(zaki.id bench.id) #(picture bench.id) #(notebook.id safa.id)) :pattern "tell the story with a pause with ?thing")
    (Beat "picture-flap" "show-picture-flap" zaki.id
     "Ula helps place the separate drawing beside the pinboard marker, outside the passage. Safa lifts the flap to show Zaki's row of cups, then points to her song mark. She tells the family that nobody is sure which came first. Zaki thanks her for making room for his part without putting it over hers. After the short gathering Ula takes the drawing down for Safa, keeping the pinboard ready for the next group. Safa holds her notebook throughout."
     "Safa shows both memories with a flap and an explicit question; Ula removes the drawing after the gathering." :after #("choose-sharing" "test-flap" "check-board") :group "sharing" :reveal #(#(picture safa.id) #(flap picture) #(notebook.id safa.id) #(safa.id board.id) #(zaki.id board.id)) :pattern "show the picture flap with ?thing")
    (Beat "keep-question" "save-the-question" safa.id
     "Safa folds the question strip inside her notebook and closes the cover. She tells Zaki she will ask at the family table, where she can decide whether to show the page. They leave the separate drawing on the bench for Ula to hand back, and clear the room before the next group arrives. At the family table Safa asks who started the song. Nobody is certain, so she writes ‘ask again’ beside the question instead of choosing the answer she likes best."
     "Safa keeps her question in her notebook and records that the family is still unsure." :after #("choose-sharing" "prepare-question") :group "sharing" :reveal #(#(notebook.id safa.id) #(strip notebook.id) #(picture bench.id) #(safa.id pond.id) #(zaki.id pond.id)) :pattern "save the question with ?thing"))
  :rooms [pond.id green.id hall.id screen.id board.id bench.id home.id] :closed [home.id] :cast {safa.id pond.id zaki.id pond.id ula.id green.id}
  :props {notebook.id safa.id screen-marker.id None board-marker.id None brush.id None slate.id None picture None flap None card None chair None strip None}
  :local {picture (Entity "item" "the shared memory picture" #("picture") "A cup and a song mark have a blank space between them.") flap (Entity "feature" "the paper flap" #("flap") "The flap reveals Zaki's row of cups.") card (Entity "item" "the temporary card" #("card") "A card can be shown only during the family gathering.") chair (Entity "feature" "the family chair" #("chair") "A chair for a listener beside the bench.") strip (Entity "item" "the song question" #("question") "The strip asks who started the song.")}
  :fixtures [notebook.id screen-marker.id board-marker.id brush.id slate.id picture card strip] :open-holders {notebook.id "in" picture "on"}
  :aliases {safa.id #("safa") zaki.id #("zaki") ula.id #("ula") notebook.id #("notebook") screen-marker.id #("screen marker") board-marker.id #("board marker") brush.id #("bench brush") slate.id #("booking slate")}
  :answers {"how will the story be shared" plan-answer "what do they remember" memory-answer "who may open the notebook" permission-answer "where is safa's notebook" (fn [w] (at-item w notebook.id)) "where is the bench brush" (fn [w] (at-item w brush.id))}
  :village v))
(setv entry-room pond.id anchor-facts #("safa-ames" "safa-ames-notebook" "zaki-ames" "copper-notice-room" "copper-notice-room-folding-screen-location-marker" "copper-notice-room-pinboard-location-marker" "copper-notice-room-long-bench-bench-brush" "copper-notice-room-kit-booking-slate" "ula-dunn"))
(setv walkthroughs {"tell-with-gap" #("Ask Safa Ames about the memory." "Ask Safa Ames to show her notebook." "Compare memories with Zaki Ames." "Go to Bell Green." "Ask Ula Dunn about the room." "Go to Copper Notice Room." "Go to Folding Screen." "Check the passage by Folding Screen location marker." "Go to Copper Notice Room." "Go to Long Bench." "Ask ula about Long Bench bench brush." "Go to Copper Notice Room." "Go to Bell Green." "Go to Pond Walk." "Try the story with Safa Ames." "Draw the two memories with Safa Ames." "Discuss sharing with Safa Ames." "Tell the story with a pause with Safa Ames.")
 "picture-flap" #("Ask Safa Ames about the memory." "Ask Safa Ames to show her notebook." "Compare memories with Zaki Ames." "Go to Bell Green." "Ask Ula Dunn about the room." "Go to Copper Notice Room." "Go to Folding Screen." "Check the passage by Folding Screen location marker." "Go to Copper Notice Room." "Go to Long Bench." "Ask ula about Long Bench bench brush." "Go to Copper Notice Room." "Go to Bell Green." "Go to Pond Walk." "Try the story with Safa Ames." "Draw the two memories with Safa Ames." "Discuss sharing with Safa Ames." "Make a picture flap with Zaki Ames." "Go to Bell Green." "Go to Copper Notice Room." "Go to Pinboard." "Check the board by Pinboard location marker." "Go to Copper Notice Room." "Go to Bell Green." "Go to Pond Walk." "Show the picture flap with Zaki Ames.")
 "keep-question" #("Ask Safa Ames about the memory." "Ask Safa Ames to show her notebook." "Compare memories with Zaki Ames." "Go to Bell Green." "Ask Ula Dunn about the room." "Go to Copper Notice Room." "Go to Folding Screen." "Check the passage by Folding Screen location marker." "Go to Copper Notice Room." "Go to Long Bench." "Ask ula about Long Bench bench brush." "Go to Copper Notice Room." "Go to Bell Green." "Go to Pond Walk." "Try the story with Safa Ames." "Draw the two memories with Safa Ames." "Discuss sharing with Safa Ames." "Write the question with Safa Ames." "Save the question with Safa Ames.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
