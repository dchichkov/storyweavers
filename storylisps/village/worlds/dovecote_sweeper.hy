"An uncertain hen and a card on Pear Tree Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      sweeper (v.fact "dovecote-sweeper")
      anna (v.fact "anna-yu")
      cora (v.fact "cora-yu")
      em (v.fact "em-daw")
      home (v.fact "dovecote-25-pear-tree-row")
      street (v.fact "pear-tree-row")
      road (v.fact "stone-arch")
      card "sweeper-rumor-card"
      display "sweeper-rumor-display"
      mat "sweeper-rumor-mat"
      broom "sweeper-rumor-broom"
      leaf "sweeper-rumor-leaf")

(assert (= (sweeper.one "owner") anna.id))
(assert (= (get sweeper.fields "species") "hen"))
(assert (= (get home.fields "access") "family"))
(assert (= (get em.fields "pronouns") "they"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("dovecote-sweeper" "anna-yu" "cora-yu" "em-daw"
                     "dovecote-25-pear-tree-row" "pear-tree-row" "stone-arch"))

(defn card-place [w]
  (at-item w card))

(defn card-words [w]
  (cond
    (in "fold-card" w.story)
      "Em has folded the card. Its words are covered."
    (in "write-card" w.story)
      "The new side says that Sweeper is home now and Cora saw a brown shape. A leaf can look like it."
    (in "turn-card" w.story)
      "The first words are underneath. The blank side is up."
    True
      "The card says Sweeper put the bread in the drain. Em wrote that before checking."))

(defn cora-saw [w]
  (cond
    (in "compare-shape" w.story)
      "Cora saw a brown shape near the broom and thought it was Sweeper. The leaf makes a similar shape now, but that does not show what she saw earlier."
    (in "cora-shape" w.story)
      "Cora saw a brown shape near the broom. She thought it was Sweeper, but she did not see a hen's head."
    True
      "Cora has not yet described the shape she saw."))

(defn anna-saw [w]
  (if (in "check-hen" w.story)
    "Anna went home and saw Sweeper inside. She knows where it was at that check, not where it was all morning."
    "Anna has not yet checked on Sweeper. She cannot see it from the street."))

(defn em-heard [w]
  (if (in "em-words" w.story)
    "Em heard Cora call that Sweeper was by the drain. They saw bread by the drain, but did not see Sweeper there."
    (if (in "hear-news" w.story)
      "Em repeated that Sweeper had put bread in the drain. They have not yet explained how they came to say it."
      "Em has not yet told you the story.")))

(defn card-plan [w]
  (cond
    (in "display-end" w.story) "The corrected card is on the display."
    (in "pocket-end" w.story) "Em has the folded card and will speak to anyone they told."
    (in "return-card" w.story) "The corrected card is back on the display."
    (in "fold-card" w.story) "Em has the folded card. The plan is to speak to anyone they told."
    (in "choose-display" w.story) "Cora chose a corrected card for the display. The card has not gone back yet."
    (in "choose-pocket" w.story) "Cora chose to take the card away and have Em speak to anyone they told. The card has not moved yet."
    (in "discuss-card" w.story) "Cora can choose a corrected card or ask Em to take it away."
    True "No one has chosen what to do with the card yet."))

(setv story-type
  (connected-story
    "Sweeper and the Bread by the Drain"
    street.id
    "A card on a little display says that Sweeper put bread in the drain. Em has just repeated the story to Anna, and Cora is looking hard at the card. A broom rests nearby; a brown leaf lies on the paving. Anna looks toward home. ‘Sweeper?’ she says. ‘How did it get into this story?’"
    "Find out what each person actually saw, then help Cora decide what happens to the card."
    {"display-end" #("corrected-card" "The corrected card stays on the display, with its new words showing.")
     "pocket-end" #("folded-card" "Em keeps the folded card and sets off to speak to the people they told.")}

    #((Beat "hear-news" "hear-news" em.id
       "Em points to the card. ‘Sweeper put the bread in the drain,’ they say. Anna looks surprised. Cora opens her mouth, then closes it. A few crumbs lie beside the drain cover, and the broom casts a long shadow across the paving. Em looks from the crumbs to Anna. ‘I thought you'd want to know. I wrote it so you would see it.’"
       "Em repeated the story on the card."
       :pattern "hear the news from ?thing")

      (Beat "turn-card" "turn-card" anna.id
       "Anna catches the card as a breeze lifts one corner. ‘Could we turn that over while we find out?’ she asks. You lift it from the display and lay it on the mat, with the first words underneath. The blank side is up. Cora lets out a breath. The card is still there to use; nobody has decided what should replace its words."
       "The card moved from the display to the mat."
       :after #("hear-news")
       :reveal #(#(card mat))
       :pattern "turn the card with ?thing")

      (Beat "cora-shape" "cora-shape" cora.id
       "Cora points past the broom. ‘I saw something brown down there, and I said Sweeper was by the drain.’ Her voice gets very soft. ‘I thought it was its back. I didn't see a head.’ Anna crouches beside her. Cora keeps pointing at the place, not at the card. ‘I was coming along here, and I only looked for a moment.’"
       "Cora described a brown shape, not a whole hen."
       :after #("turn-card")
       :pattern "ask ?thing about the shape")

      (Beat "compare-shape" "compare-shape" cora.id
       "You crouch beside Cora and follow her pointing hand. From here the brown leaf and the broom make a shape about the size she shows with her hands. A breeze moves the leaf. ‘Oh,’ Cora says. ‘That looks like what I saw.’ She watches it settle. She cannot be sure it is the same leaf she noticed earlier, and she says so."
       "The present leaf looks like Cora's remembered shape."
       :after #("cora-shape")
       :pattern "compare the shape with ?thing")

      (Beat "em-words" "em-words" em.id
       "Em listens to Cora and rubs a thumb against their sleeve. ‘You called that Sweeper was by the drain. I saw bread there, and I put the two together.’ They look at Anna. ‘I didn't see Sweeper, or see anything put the bread there. I told you I had something to tell you, not that I had made a guess. I'm sorry.’"
       "Em separated Cora's words and the bread from their guess."
       :after #("compare-shape")
       :pattern "question ?thing about the words")

      (Beat "anna-compare" "anna-compare" anna.id
       "‘I heard a hen had done something,’ Anna says, ‘but Cora saw a shape, and Em saw bread.’ She looks toward the green trim of home. ‘I haven't seen Sweeper since I came out. I won't say it was inside all that time just because that's where I left it.’ Cora asks if Anna can go and see it now."
       "Anna distinguished the report from what she knows."
       :after #("em-words")
       :pattern "compare the stories with ?thing")

      (Beat "check-hen" "check-hen" anna.id
       "Anna goes along the front path and comes back a moment later, with a smile. ‘Sweeper is inside. I saw its long tail, and then it turned its little brown eyes on me.’ Cora asks if that means it was never by the drain. ‘It tells us where it is now,’ Anna says. ‘I didn't watch it from here all morning.’"
       "Anna saw Sweeper inside at the time of her check."
       :after #("anna-compare")
       :pattern "ask ?thing to check sweeper")

      (Beat "discuss-card" "discuss-card" em.id
       "Em looks at the card on the mat. ‘I can write what we do know on the other side and put it back. Or I can take it away and speak to the people I told.’ Cora touches the edge of the mat. ‘May I choose? I started it.’ Em nods. Anna waits, leaving Cora room to think."
       "Em offered two ways to deal with the card."
       :after #("check-hen")
       :pattern "discuss the card with ?thing")

      (Beat "cora-drawing" "cora-drawing" cora.id
       "Cora uses a finger to draw a small shape in the air. ‘I thought that end was a tail. But a leaf has a point too.’ She makes the shape again, then adds a round head. ‘I didn't see this part. I added it in my mind.’ Anna follows the drawing with her eyes and lets Cora finish before answering."
       "Cora showed which part she imagined."
       :after #("compare-shape")
       :pattern "follow the drawing from ?thing")

      (Beat "em-repeat" "em-repeat" em.id
       "‘I told Anna, and I told two people as they passed,’ Em says. ‘I used the same words each time. I didn't tell them it was a guess.’ Their bright voice goes quiet for a moment. ‘I can find those two again. If someone else read the card, I may not know who they are.’"
       "Em recalled repeating the guess to Anna and two passersby."
       :after #("em-words")
       :pattern "ask ?thing who heard it")

      (Beat "anna-hen" "anna-hen" anna.id
       "Anna smiles at Cora. ‘Sweeper is small, with a tan front and a gray back. It likes grain, and it can be shy.’ She makes a little cluck, then laughs at herself. ‘I saw it inside when I checked. As for the bread, I didn't see who left that there any more than Em did.’"
       "Anna described Sweeper and the limit of her check."
       :after #("check-hen")
       :pattern "ask ?thing about sweeper")

      (Beat "leaf-view" "leaf-view" leaf
       "The leaf is brown and pointed. Beside the broom it makes a small shape against the paving. You shift your head and the shape changes; from a little farther back, the broom hides part of it. Cora comes down beside you. ‘From there I might have looked twice,’ she says. She does not claim that you have found the earlier shape."
       "A different view changes the present shape."
       :after #("compare-shape")
       :pattern "study the angle of ?thing")

      (Beat "em-bread" "em-bread" em.id
       "Em points to the crumbs by the drain cover. ‘I saw these after Cora called out. I didn't see them fall, and I didn't see a hen near them.’ They pause. ‘It was easy to make a whole story from two little things.’ Cora peers at the crumbs too. Neither of them can tell how long the bread has been there."
       "Em described seeing crumbs, not their arrival."
       :after #("em-words")
       :pattern "ask ?thing about the bread")

      (Beat "cora-call" "cora-call" cora.id
       "‘I called it loudly because I thought Anna would want to know,’ Cora says. ‘I didn't mean to say I saw Sweeper carrying bread.’ She tries the words again, more quietly: ‘I thought I saw Sweeper by the drain.’ Em nods. ‘That gives me a much better idea of what you meant.’ Cora gives them a small smile."
       "Cora explained what she meant when she called."
       :after #("em-words")
       :pattern "ask ?thing about the call")

      (Beat "choose-display" "choose-display" cora.id
       "Cora looks at the empty display, then at the card on the mat. ‘I'd like the new words up where the first ones were,’ she says. ‘Someone might have read it and gone on before Em could speak to them.’ Em agrees to write. Cora has made a choice, but the card stays on the mat for the moment."
       "Cora chose a corrected card for the display."
       :after #("discuss-card")
       :group "card-choice"
       :pattern "choose the display with ?thing")

      (Beat "write-card" "write-card" em.id
       "You hold the card steady on the mat while Em writes on its blank side. They print slowly: ‘Sweeper is home now. Cora saw a brown shape. A leaf can look like it.’ Cora reads the words aloud. ‘That sounds like what happened,’ she says. The first words remain on the other side, underneath; the card is still on the mat."
       "Em wrote the checked details on the card's blank side."
       :after #("choose-display")
       :pattern "write the new words with ?thing")

      (Beat "return-card" "return-card" cora.id
       "Cora holds the display steady while you lift the card from the mat and lay it on top, new words showing. She reads them once more, her finger just above the line. The old words are underneath. Em stands back to see whether the writing can be read from the path. ‘Yes,’ they say. ‘And there's room to ask us more.’"
       "The corrected card moved from the mat to the display."
       :after #("write-card")
       :reveal #(#(card display))
       :pattern "return the card with ?thing")

      (Beat "display-end" "display-end" anna.id
       "Anna reads the card without touching it. Cora stands beside her, looking pleased with the clear space between the lines. Em says they will still speak to the two people they told; the card cannot tell them who has already passed. Anna glances at the broom. ‘It hasn't asked me for grain, anyway,’ she says quietly."
       "The corrected card remains visible on the display."
       :after #("return-card")
       :pattern "finish by the display with ?thing")

      (Beat "choose-pocket" "choose-pocket" cora.id
       "Cora shakes her head at the empty display. ‘I'd rather not have my mistake on a card at all. Could you take it away and tell the people you spoke to?’ Em says they can. Anna gives Cora a quick smile. The card remains on the mat while Em waits for Cora to say she is ready."
       "Cora chose to have Em take the card away."
       :after #("discuss-card")
       :group "card-choice"
       :pattern "choose to remove the card with ?thing")

      (Beat "fold-card" "fold-card" em.id
       "You lift the card from the mat and pass it to Em. They fold it with the first words inside and slip it into their pocket. The mat and display are both clear. ‘I'll find the two people I told,’ they say. ‘I can tell them what Cora saw, and what Anna found when she checked.’ Cora nods."
       "The card moved from the mat into Em's keeping."
       :after #("choose-pocket")
       :reveal #(#(card em.id))
       :pattern "fold the card with ?thing")

      (Beat "pocket-end" "pocket-end" anna.id
       "Em starts along the path, one hand on the folded card in their pocket. Cora calls that she can come too, and Em waits for her. Anna looks at the empty display, then at the broom beside it. ‘It hasn't asked me for grain, anyway,’ she says quietly. Cora laughs and goes to catch up with Em."
       "Em keeps the folded card and goes to speak with Cora."
       :after #("fold-card")
       :pattern "finish by the clear mat with ?thing"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {anna.id street.id cora.id street.id em.id street.id sweeper.id home.id}
    :props {card display display street.id mat street.id broom street.id leaf street.id}
    :local {card (Entity "feature" "the notice card" #("card") "A small card with a crease across its middle.")
            display (Entity "feature" "the card display" #("display") "A little display beside the public path.")
            mat (Entity "feature" "the writing mat" #("mat") "A flat mat beside the display.")
            broom (Entity "feature" "the street broom" #("broom") "A broom with a long handle and brown bristles.")
            leaf (Entity "feature" "the brown leaf" #("leaf") "A pointed brown leaf on the paving.")}
    :details {street.id "Pear Tree Row is paved, with a low curb and a drain cover near the path."
              road.id "Stone Arch joins Pear Tree Row."
              home.id "Anna and Cora's home stands along Pear Tree Row."
              sweeper.id "Sweeper is a small hen with a tan front, a gray back and a long tail."
              anna.id "Anna's red-brown hair is woven in three strands. Her voice is warm."
              cora.id "Cora has short brown hair and a soft voice."
              em.id "Em has yellow hair and a bright voice."}
    :aliases {anna.id #("anna") cora.id #("cora") em.id #("em") sweeper.id #("sweeper")}
    :fixtures [card display mat broom leaf sweeper.id]
    :open-holders {display "on" mat "on"}
    :answers {"where is the card" card-place
              "what does the card say" card-words
              "what did cora see" cora-saw
              "what did anna see" anna-saw
              "what did em hear" em-heard
              "what is the plan for the card" card-plan}
    :village v))

(setv common
  #("hear the news from em"
    "where is the card"
    "turn the card with anna"
    "where is the card"
    "ask cora about the shape"
    "compare the shape with cora"
    "question em about the words"
    "compare the stories with anna"
    "ask anna to check sweeper"
    "discuss the card with em"))

(setv walkthroughs
  {"display-end"
    (+ common #("choose the display with cora"
                "write the new words with em"
                "where is the card"
                "return the card with cora"
                "where is the card"
                "finish by the display with anna"))
   "pocket-end"
    (+ common #("choose to remove the card with cora"
                "where is the card"
                "fold the card with em"
                "where is the card"
                "finish by the clear mat with anna"))})

(setv optional-walkthroughs
  {"display-end"
    (+ common #("follow the drawing from cora"
                "ask em who heard it"
                "ask anna about sweeper"
                "study the angle of leaf"
                "ask em about the bread"
                "ask cora about the call"
                "go to stone arch"
                "go to pear tree row"
                "choose the display with cora"
                "write the new words with em"
                "where is the card"
                "return the card with cora"
                "where is the card"
                "finish by the display with anna"))
   "pocket-end"
    (+ common #("follow the drawing from cora"
                "ask em who heard it"
                "ask anna about sweeper"
                "study the angle of leaf"
                "ask em about the bread"
                "ask cora about the call"
                "choose to remove the card with cora"
                "where is the card"
                "fold the card with em"
                "where is the card"
                "finish by the clear mat with anna"))})
