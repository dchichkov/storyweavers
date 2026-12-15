"One Name Under the Clip"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "meg-gray-notebook")
      meg (v.fact "meg-gray")
      bina (v.fact "bina-gray")
      jem (v.fact "jem-nash")
      home (v.fact "eastgate-27-gravel-cross")
      cross (v.fact "gravel-cross")
      avenue (v.fact "east-avenue")
      card "meg-name-card"
      paving "meg-name-paving"
      stand "meg-name-stand"
      flowers "meg-name-flowers")

(assert (and (= (notebook.one "owner") meg.id)
             (= (notebook.one "kept-at") home.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (notebook.allowed? "shift" meg.id)))
(assert (= (get home.fields "access") "family"))
(assert (in avenue.id (cross.targets "joins")))
(assert (and (= (get meg.fields "pronouns") "she")
             (= (get bina.fields "pronouns") "she")
             (= (get jem.fields "pronouns") "they")))

(setv entry-room cross.id
      anchor-facts #("meg-gray-notebook" "meg-gray" "bina-gray" "jem-nash"
                     "eastgate-27-gravel-cross" "gravel-cross" "east-avenue"))

(defn card-place [w]
  (at-item w card))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn card-writing [w]
  (cond
    (in "post-card" w.story)
    "The card shows ‘Flowers at four’ on the stand. The fold under the clip hides Nia's name."
    (in "pass-card" w.story)
    "Jem has the folded card. The name is inside, and Jem has not opened it."
    (in "public-fold" w.story)
    "Meg folded the name behind the card. The public words are on the outside, but the card is not on the stand yet."
    (in "hand-fold" w.story)
    "Meg folded the writing inside. The card has not been passed to Jem yet."
    (in "confide" w.story)
    "The card has Nia's name with the flower message. Meg is keeping the writing out of sight."
    (in "steady" w.story)
    "Meg has the card with its writing turned away. You have not asked what Bina wrote."
    True
    "The card lies writing side down. You cannot read what is on it."))

(defn plan-state [w]
  (cond
    (in "public-end" w.story)
    "The public card is on the stand, with the name hidden. Jem can tell people about flowers at four."
    (in "hand-end" w.story)
    "Jem has the folded card and will pass the time and place by word of mouth. The stand is empty."
    (in "post-card" w.story)
    "The public card is on the stand. Bina and Jem have not yet settled what Jem will say."
    (in "pass-card" w.story)
    "Jem has the folded card. Bina and Jem have not yet settled whom Jem will tell."
    (in "choose-public" w.story)
    "Bina chose a public card with the name hidden. It has not been posted yet."
    (in "choose-hand" w.story)
    "Bina chose to send a folded card to Jem. It has not been passed yet."
    (in "compare" w.story)
    "Bina can post a short public message or send the folded card to Jem. She has not chosen."
    True
    "Bina has not settled how to get the flower message out."))

(defn jem-knowledge [w]
  (cond
    (in "hand-arrange" w.story)
    "Jem knows the time and place and will tell people in person. They have not opened the folded card or been told Nia's name."
    (in "public-invite" w.story)
    "Jem knows the public words and can point people to the stand. They have not been told Nia's name."
    (in "meet-jem" w.story)
    "Jem knows there are flowers to hold until four. They have not been told who the flowers are for."
    True
    "Jem saw a card fall, but the bus kept them from hearing Bina's call. They have not been told about the flowers."))

(defn surprise-state [w]
  (if (in "confide" w.story)
    "Meg and Bina are keeping the flowers as a surprise for Nia. They want people to hear the time without hearing her name."
    "Bina says the card contains something that should not be called out. She has not yet told you what it is."))

(defn mistake-state [w]
  (cond
    (in "confide" w.story)
    "Bina copied the name along with the useful words. The wind turned the card writing side down before Jem could read it."
    (in "hail" w.story)
    "Bina's call did not reach Jem over the bus. She has not yet explained the writing."
    True
    "A gust turned the card over. Bina has not yet explained the writing."))

(setv story-type
  (connected-story
    "One Name Under the Clip"
    cross.id
    "A card glides across Gravel Cross and lands writing side down by the curb. Bina puts out a boot, misses it, and calls, ‘Don't turn it over!’ A bus is coming past. Meg has her small notebook in her hand; Jem is a few steps away with a bundle of flowers. The card has to be taken care of before the next gust."
    "Help Bina get the flower message out without giving away the name on her card."
    {"public-end" #("a-card-on-the-stand"
                    "The card stays on the stand, its hidden edge held under the clip.")
     "hand-end" #("a-card-in-jems-hand"
                  "Jem keeps the folded card, and the stand stays empty.")}
    #(
      (Beat "hail" "hail-jem" bina.id
        "Bina cups her hands and calls to Jem. The bus rattles between them, and Jem only raises a hand without coming closer. ‘That didn't work,’ she says, with a quick laugh, not a happy one. The card is still on the paving, writing side down. Meg puts her notebook against her coat and reaches toward you, ready to take the card if you can catch it."
        "The bus made Bina's call impossible to hear."
        :pattern "hail jem with ?thing")

      (Beat "steady" "steady-card" meg.id
        "You pin the card with two fingers before the breeze can lift it. Meg crouches beside you; you pass it straight to her without turning the writing toward the street. She holds it against her notebook. The paving is clear now. ‘Thank you,’ she says softly. Bina watches the last of the bus go by, then looks at the card in Meg's hand."
        "You recovered the card and handed it to Meg."
        :after #("hail")
        :reveal #(#(card meg.id))
        :pattern "steady the card with ?thing")

      (Beat "confide" "hear-name" bina.id
        "Bina leans close enough to keep her voice low. ‘The flowers are a surprise for Nia. I meant to write the time for everyone, but I copied her name too.’ Meg nods. Bina had read the words in Meg's notebook with her agreement, then hurried over the card. ‘I thought the card would help. I didn't think who might see it.’"
        "Bina explained the name she copied onto the card."
        :after #("steady")
        :pattern "hear the name from ?thing")

      (Beat "notebook" "consult-notebook" meg.id
        "Meg opens her small tan notebook just enough to check her own entry. Its gray trim catches the light. ‘Four, here at the cross,’ she says. ‘That's the part people need.’ She closes the book again, holding it herself. She brought it out from home to check the time; the notebook is not the notice, and she does not offer it for the stand."
        "Meg checked the time in her notebook."
        :after #("confide")
        :pattern "check the time with ?thing")

      (Beat "meet-jem" "brief-jem" jem.id
        "When the bus has gone, you bring Jem into the talk without using Nia's name. They hold up the flower bundle. ‘I can keep these until four,’ they say. ‘But I can't tell people where to come if nobody tells me what to say.’ Bina tells them the time and the cross. Jem looks at Meg rather than reaching for the card."
        "Jem learned the time and agreed to hold the flowers."
        :after #("notebook")
        :pattern "brief ?thing about the flowers")

      (Beat "compare" "test-fold" meg.id
        "Meg bends one corner of the card and lets it spring back. ‘We could fold the name behind the words we want people to see,’ she says. Bina points to the clip on the notice stand. Jem has another idea: a folded card could go from hand to hand, while they tell people the time themselves. The card remains in Meg's hand while you consider both."
        "Meg and Jem offered two ways to use the card."
        :after #("meet-jem")
        :pattern "test the fold with ?thing")

      (Beat "choose-public" "choose-notice" bina.id
        "You point to the stand. Bina takes a breath. ‘A short notice, then. More people can see it than Jem can find in time.’ Meg agrees to fold the name out of sight before anything goes up. Jem watches the stand from beside the flower bundle. The choice is made, but Meg still holds the card and has not folded or posted it."
        "Bina chose the public notice."
        :after #("compare")
        :group "message-choice"
        :pattern "choose the notice with ?thing")

      (Beat "public-fold" "fold-notice" meg.id
        "Meg folds the card so the name goes behind and the words ‘Flowers at four’ face out. She presses the crease with her thumb, then holds the card at arm's length for Bina to read. Bina can see the time but not the name. ‘That will do,’ she says. Meg keeps hold of it; the clip on the stand is still empty."
        "Meg folded the name behind the public words."
        :after #("choose-public")
        :pattern "fold the notice with ?thing")

      (Beat "post-card" "post-notice" meg.id
        "You hold the clip open while Meg slides the folded edge underneath. The card now rests on the notice stand, with ‘Flowers at four’ facing the street. She gives the edge a light tug; the clip holds both sides of the fold, and the name stays behind. Bina steps back to read the words from the path. Meg closes her hand around her notebook again."
        "You and Meg secured the folded card to the stand."
        :after #("public-fold")
        :reveal #(#(card stand))
        :pattern "secure the notice with ?thing")

      (Beat "public-invite" "invite-reader" jem.id
        "Jem reads the short notice and grins. ‘I can point to that without making a speech.’ They suggest telling people to come to Gravel Cross at four, while keeping the flowers with them until then. Bina likes the reach of the sign. She also sees that anyone passing can read those few words, not just the people Jem happens to meet."
        "Jem agreed to point people to the public notice."
        :after #("post-card")
        :pattern "invite readers with ?thing")

      (Beat "public-end" "finish-notice" bina.id
        "Bina stands beside you for one more look at the card. A breeze lifts its free corner, but the clipped fold stays in place. ‘I wanted a message people could find without finding me,’ she says. Jem moves the flower bundle clear of the path. Meg keeps her notebook closed, and Bina leaves the short notice for passersby to read."
        "The public notice remains on the stand."
        :after #("public-invite")
        :pattern "finish the notice with ?thing")

      (Beat "choose-hand" "choose-whisper" bina.id
        "You suggest that Jem tell people in person instead of putting the card up. Bina looks at the empty stand. ‘That may reach fewer people,’ she says, ‘but Jem can answer if the time has to change.’ Jem nods, still holding the flowers. Meg agrees to fold the card before passing it. The card remains in Meg's hand; nobody has moved it yet."
        "Bina chose a hand to hand message."
        :after #("compare")
        :group "message-choice"
        :pattern "choose the quiet message with ?thing")

      (Beat "hand-fold" "fold-private" meg.id
        "Meg folds the whole message inward, including Nia's name. The outside is plain. ‘Jem doesn't need to open it,’ she says. ‘The card can remind them that we've settled the time, and we can tell them the useful words.’ She keeps it between finger and thumb while Bina checks that no writing shows. The notice stand is still empty."
        "Meg folded the writing inside the card."
        :after #("choose-hand")
        :pattern "fold the private card with ?thing")

      (Beat "pass-card" "deliver-card" jem.id
        "Meg offers you the folded card, and you carry it the few steps to Jem. They take it by the plain edge and keep it closed. ‘Four at Gravel Cross,’ they repeat. ‘I can remember that without reading the rest.’ Bina watches the card disappear into Jem's hand. The stand stays empty, and Meg keeps her notebook with her."
        "You delivered the folded card to Jem."
        :after #("hand-fold")
        :reveal #(#(card jem.id))
        :pattern "deliver the folded card to ?thing")

      (Beat "hand-arrange" "arrange-whispers" jem.id
        "Jem names two people they expect to pass on the way and offers to tell each the time and place. ‘I won't find everyone who might read a notice,’ they say. ‘But if you need to change four to later, tell me before I go and I can give them the new time.’ Bina's face clears. A smaller audience can still be useful."
        "Jem agreed to carry the time and place by word of mouth."
        :after #("pass-card")
        :pattern "arrange the quiet message with ?thing")

      (Beat "hand-end" "finish-whispers" bina.id
        "Bina thanks Jem and taps the empty stand. ‘No card for Nia to find on her way past,’ she says. Jem keeps the folded card closed and lifts the flowers with their other hand. Meg slips her notebook against her coat. There may be people who never hear the time, but Bina now has someone she can reach if the plan changes."
        "Jem holds the folded card for the quiet message."
        :after #("hand-arrange")
        :pattern "finish the quiet message with ?thing")

      (Beat "why-notebook" "ask-record" meg.id
        "Meg runs a finger along the closed edge of her notebook. ‘I write things down because a time can slip out of my head when I'm busy,’ she says. ‘That doesn't mean every line is for everyone.’ She recalls showing Bina the entry so they could agree on four. Bina was trying to help when she copied more than the time."
        "Meg explained why she checked her own record."
        :after #("notebook")
        :pattern "ask ?thing about her record")

      (Beat "copy-mistake" "ask-copy" bina.id
        "‘I was looking at the page and thinking about the stand,’ Bina says. ‘My hand copied the whole line before my head caught up.’ She gives a short sigh. ‘The gust was a surprise, but the name was my mistake.’ She remembers seeing the card land with the writing down; that was why she called out before anyone turned it over."
        "Bina described how she copied the extra words."
        :after #("confide")
        :pattern "ask ?thing about copying")

      (Beat "jem-saw" "ask-glimpse" jem.id
        "Jem remembers a piece of paper sliding toward the curb and Bina making a grab with her boot. ‘I saw the plain side, not the writing,’ they say. The bus made so much noise that Bina's first call was only a shape at her mouth. They laugh at their own wave. ‘I thought she was saying hello until I came closer.’"
        "Jem described what they saw and failed to hear."
        :after #("meet-jem")
        :pattern "ask ?thing about the glimpse")

      (Beat "four-time" "ask-four" meg.id
        "‘Four gives us time to get the flowers ready,’ Meg says. She chose the time with Bina before bringing her notebook out. ‘It's a plan for today, not a bell that makes everyone appear at once.’ She likes the idea of leaving a little room for someone who walks slowly. Jem says that sounds easier than asking everyone to arrive together."
        "Meg explained why she and Bina chose four."
        :after #("meet-jem")
        :pattern "ask ?thing why four")

      (Beat "audience" "ask-audience" bina.id
        "Bina remembers that she wanted people to find the message even if she was busy with the flowers. ‘A sign can do that while I'm somewhere else,’ she says. ‘Jem can do something a sign can't: listen when somebody asks a question.’ She had not thought of that difference when she first wrote the card. She is glad Jem offered another way."
        "Bina considered the difference between a sign and a person."
        :after #("compare")
        :pattern "ask ?thing about the audience")
    )
    :rooms [cross.id avenue.id home.id]
    :closed [home.id]
    :cast {meg.id cross.id bina.id cross.id jem.id cross.id}
    :props {notebook.id meg.id
            card paving
            paving cross.id
            stand cross.id
            flowers jem.id}
    :local {card (Entity "feature" "the card" #("card")
                   "A small paper card. Its writing may be hidden by the way it is held or folded.")
            paving (Entity "feature" "the paving" #("paving")
                     "The paved edge of Gravel Cross, beside the curb.")
            stand (Entity "feature" "the notice stand" #("stand" "notice stand")
                    "A small stand with a clip for a card.")
            flowers (Entity "feature" "the flower bundle" #("flowers" "bundle")
                      "A small bundle of flowers for later.")}
    :fixtures [notebook.id card paving stand flowers]
    :open-holders {paving "on" stand "on"}
    :aliases {meg.id #("meg") bina.id #("bina") jem.id #("jem")
              notebook.id #("notebook")}
    :answers {"where is the card" card-place
              "where is megs notebook" notebook-place
              "what can be read on the card" card-writing
              "what is the plan" plan-state
              "what does jem know" jem-knowledge
              "what is the surprise" surprise-state
              "what went wrong" mistake-state}
    :village v))

(setv common
  #("hail jem with bina"
    "where is the card"
    "steady the card with meg"
    "where is the card"
    "hear the name from bina"
    "check the time with meg"
    "brief jem about the flowers"
    "test the fold with meg"))

(setv walkthroughs
  {"public-end"
   (+ common
      #("what is the plan"
        "choose the notice with bina"
        "what is the plan"
        "what can be read on the card"
        "fold the notice with meg"
        "what can be read on the card"
        "where is the card"
        "secure the notice with meg"
        "where is the card"
        "invite readers with jem"
        "finish the notice with bina"))
   "hand-end"
   (+ common
      #("what is the plan"
        "choose the quiet message with bina"
        "what is the plan"
        "what can be read on the card"
        "fold the private card with meg"
        "what can be read on the card"
        "where is the card"
        "deliver the folded card to jem"
        "where is the card"
        "arrange the quiet message with jem"
        "finish the quiet message with bina"))})

(setv optional-walkthroughs
  {"public-end"
   (+ common
      #("ask meg about her record"
        "ask bina about copying"
        "ask jem about the glimpse"
        "ask meg why four"
        "ask bina about the audience"
        "go to east avenue"
        "go to gravel cross"
        "choose the notice with bina"
        "fold the notice with meg"
        "secure the notice with meg"
        "what does jem know"
        "invite readers with jem"
        "finish the notice with bina"))
   "hand-end"
   (+ common
      #("ask meg about her record"
        "ask bina about copying"
        "ask jem about the glimpse"
        "ask meg why four"
        "choose the quiet message with bina"
        "fold the private card with meg"
        "deliver the folded card to jem"
        "ask bina about the audience"
        "what does jem know"
        "arrange the quiet message with jem"
        "finish the quiet message with bina"))})
