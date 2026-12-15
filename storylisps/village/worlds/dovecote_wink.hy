"Paper Ears for Em."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      wink (v.fact "dovecote-wink")
      anna (v.fact "anna-yu")
      cora (v.fact "cora-yu")
      em (v.fact "em-daw")
      home (v.fact "dovecote-25-pear-tree-row")
      road (v.fact "pear-tree-row")
      ears "wink-return-paper-ears"
      table "wink-return-folding-table"
      tray "wink-return-tray")

(assert (= (wink.one "owner") anna.id))
(assert (and (= (wink.one "home") home.id)
             (= (wink.attribute "trick") "none")
             (= (wink.attribute "coat") "short")))
(assert (and (= (get anna.fields "pronouns") "she")
             (= (get cora.fields "pronouns") "she")
             (= (get em.fields "pronouns") "they")
             (= (get wink.fields "pronouns") "it")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in "stone-arch" (road.targets "joins"))
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("dovecote-wink" "anna-yu" "cora-yu" "em-daw"
                     "dovecote-25-pear-tree-row" "pear-tree-row"))

(defn ears-place [w]
  (at-item w ears))

(defn return-plan [w]
  (cond
    (in "tray-end" w.story)
      "Em's upside down boots were shown on the tray. Ask where the paper ears are to find them now."
    (in "hand-end" w.story)
      "Em showed Cora the tall paper hat. Ask where the paper ears are to find them now."
    (in "choose-tray" w.story)
      "Em and the visitor have chosen the upside down boots for the tray. The choice itself did not move the ears."
    (in "choose-hand" w.story)
      "Em and the visitor have chosen the tall paper hat. The choice itself did not move the ears."
    (in "invent-return" w.story)
      "Em has suggested upside down boots on the tray or a tall paper hat in their hand. Neither has been chosen yet."
    True "Em has not designed a return trick yet."))

(defn promise-state [w]
  (if (in "recall-promise" w.story)
    "Cora promised Anna she would not take Wink out to help with a trick. Anna has not agreed to use Wink for this one; the return will use paper instead."
    "Anna and Cora have not yet told you about their promise."))

(defn em-memory [w]
  (cond
    (in "tell-shape" w.story)
      "Em saw a tan and gray shape move earlier and thought Wink was outside. Cora has explained that the shape was her paper ears. That earlier sighting does not tell Em where the ears are now."
    (in "call-back" w.story)
      "Em saw a tan and gray shape move earlier and thought it might be Wink. They have not yet heard Cora's explanation."
    True
      "Em has just seen a tan and gray shape move and called out about Wink. They have not yet heard what it was."))

(defn wink-state [w]
  (if (in "recall-promise" w.story)
    "Anna says Wink was inside at home when she came out. Nobody here can see it from the street, and the paper game does not bring it out."
    "Em thought Wink might be outside. Anna has not yet said where she last saw it."))

(defn cora-wish [w]
  (cond
    (in "invent-return" w.story)
      "Cora wanted to surprise Anna, not make Em afraid. She has agreed to close her eyes for Em's paper surprise."
    (in "tell-shape" w.story)
      "Cora wanted Anna to see her paper ears. She did not mean Em to think Wink was outside."
    True "Cora has not yet explained what she intended."))

(setv story-type
  (connected-story
    "Paper Ears for Em"
    road.id
    "‘Wink is out!’ Em calls, stopping so suddenly that a boot taps the curb. Cora has both hands close to her coat. Anna turns toward the house, then toward Em. A little folding table and a shallow tray stand on the paved edge of Pear Tree Row. You can see no rabbit. Em points to where a tan and gray shape moved a moment ago."
    "Find out what Em saw, then help them make a paper surprise for Cora."
    {"tray-end" #("paper-boots"
      "Cora bends to see the paper boots. Em's laugh comes out bright and short, and Anna laughs with them.")
     "hand-end" #("paper-hat"
      "Cora gives Em a low bow for the tall paper hat. Anna tries one too, and Em nearly loses their place as they laugh.")}
    #(
      (Beat "call-back" "call-back" em.id
        "‘Wait,’ you say. Em stops at your call and looks again. ‘I saw long ears by Cora's coat, and then they were gone. I thought Wink had got out.’ Their voice is bright, but their hands are still tight together. Anna has not gone to the house. Cora looks down at her hands and takes a breath."
        "Em stopped and explained the first sight."
        :pattern "call ?thing back")

      (Beat "tell-shape" "tell-shape" cora.id
        "Cora opens her hands just enough for Em to see folded paper. ‘I was going to make these jump up for Mum,’ she says softly. ‘I didn't know you were looking.’ One side is tan and the other gray. Em lets out a breath. ‘I saw the colors and guessed the rest. Sorry, Cora. I thought it was Wink.’"
        "Cora explained the paper shape Em saw."
        :after #("call-back") :pattern "ask ?thing about the shape")

      (Beat "recall-promise" "recall-promise" anna.id
        "Anna smiles at Cora, then remembers something. ‘You promised you wouldn't take Wink out to help with a trick. I promised to ask you before making it part of a game, too.’ Cora nods. Anna says she last saw Wink inside at home; she has not agreed to bring it out for this. ‘Paper can do the work today,’ she says."
        "Anna recalled the promises and did not agree to use Wink."
        :after #("tell-shape") :pattern "recall the promise with ?thing")

      (Beat "spread-ears" "spread-ears" cora.id
        "Cora takes the paper ears from her coat and spreads them on the little folding table. Their long tips straighten in the air. There is no rabbit underneath, only a crease where she joined the two pieces. ‘They were going to jump up when Mum looked,’ she says. Em leans closer, then grins at the empty space beneath them."
        "Cora placed the paper ears on the table."
        :after #("recall-promise") :reveal #(#(ears table))
        :pattern "spread the ears with ?thing")

      (Beat "invent-return" "invent-return" em.id
        "‘My turn to make something of them,’ Em says. They suggest turning the ears upside down on the tray so Cora sees a pair of very long boots. Or you could pass the ears to Em, who will hold them up as a very, very tall hat. Cora agrees to close her eyes for either surprise. Em asks you to choose which one to help make."
        "Em designed two paper surprises and Cora agreed to wait."
        :after #("spread-ears") :pattern "invent a return with ?thing")

      (Beat "choose-tray" "choose-tray" em.id
        "You choose the upside down boots. ‘Excellent,’ says Em. ‘We'll need the tray for the stage and a little space between the tips.’ Cora turns away and closes her eyes, her smile already making each cheek round. Anna stays where she can see Cora. Nobody has moved the paper ears as part of this choice."
        "The visitor chose Em's tray idea."
        :after #("invent-return") :group "paper-choice"
        :pattern "choose the boots with ?thing")

      (Beat "tray-ready" "tray-ready" anna.id
        "Anna holds a hand near Cora's shoulder without turning her around. ‘I can tell you when to open your eyes,’ she says. Em points to the shallow tray and shows you, with two fingers, how the long tips should stand like boots. ‘Not rabbit ears at all,’ they whisper. Cora makes a small sound that might be a laugh."
        "Anna agreed to give Cora the signal for the tray surprise."
        :after #("choose-tray") :pattern "arrange the signal with ?thing")

      (Beat "tray-cue" "tray-cue" em.id
        "You hold the paper ears while Em tries a very firm voice. ‘Please welcome our visitor's excellent boots.’ Anna presses her lips together. ‘Too early?’ Em whispers. Cora keeps her eyes shut and says, ‘I heard that.’ Em shakes their head at their own mistake, then asks you to finish setting the paper on the tray."
        "Em tested the words for the tray surprise."
        :after #("tray-ready") :carry #(ears)
        :pattern "rehearse the boots with ?thing")

      (Beat "tray-end" "settle-boots" em.id
        "You turn the paper ears upside down and set them on the tray. Em points at the long tips. ‘The tallest boots on Pear Tree Row!’ Anna gives Cora the signal. Cora opens her eyes, looks at the tray, and makes a proud walking motion with two fingers. ‘They need a very small person,’ she says. The paper stays on the tray."
        "The paper ears became visible boots on the tray."
        :after #("tray-cue") :carry #(ears) :reveal #(#(ears tray))
        :pattern "settle the boots with ?thing")

      (Beat "choose-hand" "choose-hand" em.id
        "You choose the tall hat. Em touches the top of their head and tries not to smile. ‘I can hold the paper high enough to make it look quite impossible.’ Cora turns away and closes her eyes. Anna stays beside her. The choice has not moved the ears; Em is only showing you where they plan to hold them."
        "The visitor chose Em's hand held hat idea."
        :after #("invent-return") :group "paper-choice"
        :pattern "choose the hat with ?thing")

      (Beat "hand-ready" "hand-ready" anna.id
        "Anna asks Cora to keep her eyes closed until she hears the word hat. ‘Even if Em starts to laugh?’ Cora asks. ‘Most of all then,’ Anna says. Em stands very straight and gives you a proud little bow. They want the paper passed to them for the surprise, but they leave you to fetch it rather than reaching across Cora."
        "Anna agreed to give Cora the signal for the hat surprise."
        :after #("choose-hand") :pattern "settle the hat signal with ?thing")

      (Beat "hand-cue" "hand-cue" em.id
        "With the paper ears in your hand, you watch Em practise standing tall. Their straight face lasts only a moment. ‘I need a name for my hat,’ they whisper. Anna suggests High Hat, and Cora says from behind her closed eyes, ‘I heard that one too.’ Em puts out a hand, ready for you to pass over the paper."
        "Em practiced standing tall for the hat."
        :after #("hand-ready") :carry #(ears)
        :pattern "practise the hat with ?thing")

      (Beat "hand-end" "give-hat" em.id
        "You pass the paper ears to Em. They hold them high over their head, one in each hand, and Anna says, ‘Hat!’ Cora opens her eyes. For a moment Em stands as tall as they can with a straight face; then Cora gives the hat a deep bow. Em lowers the paper and keeps it in their hands, a smile still on their face."
        "Em received and holds the paper ears after the hat surprise."
        :after #("hand-cue") :carry #(ears) :reveal #(#(ears em.id))
        :pattern "present the hat to ?thing")

      (Beat "paper-making" "paper-making" cora.id
        "Cora shows you with her fingers how she folded the paper. ‘The tips kept going sideways, so I made the bottom wider.’ She had used tan on one side and gray on the other because she wanted Anna to think of Wink. ‘I didn't make a face,’ she adds. ‘I thought Mum would know from the ears.’"
        "Cora described making the paper ears."
        :after #("tell-shape") :pattern "ask ?thing how she folded")

      (Beat "first-sight" "first-sight" em.id
        "Em points to the place where they stood when the shape moved. ‘I saw it only for a moment, beside Cora's coat. The colors made me think of Wink, and I called out before I looked again.’ They lift both hands. ‘A very quick guess. I didn't see a rabbit's face or feet.’ Cora nods at that."
        "Em separated their earlier sight from their guess."
        :after #("tell-shape") :pattern "ask ?thing about the first sight")

      (Beat "wink-habits" "wink-habits" anna.id
        "Anna describes Wink's short coat, tan at the front and gray at the back. ‘It likes a quiet place, and it can be shy,’ she says. ‘Paper ears are much easier company for a busy street.’ She does not claim to see Wink from here. Cora says the real ears were what gave her the idea for the folds."
        "Anna described Wink and Cora's idea."
        :after #("recall-promise") :pattern "ask ?thing about wink")

      (Beat "promise-detail" "promise-detail" cora.id
        "‘I wanted Wink in a game once,’ Cora says. ‘Mum and I talked about it, and I promised not to take Wink out for a trick. She promised to ask me before making Wink part of a game too.’ She rubs a finger along her sleeve. ‘I can make paper do funny things without asking Wink to do anything.’"
        "Cora explained why she made the promise."
        :after #("recall-promise") :pattern "ask ?thing why she promised")

      (Beat "wrong-person" "wrong-person" em.id
        "‘I was the wrong person for the first surprise,’ Em says. ‘Your mum knew you were making something, didn't she?’ Cora nods. Em gives a small bow. ‘I supplied my own story before you could show me yours.’ Cora's smile returns. ‘You were very quick,’ she says. ‘I hadn't even made the ears jump yet.’"
        "Em admitted their quick guess took them in."
        :after #("tell-shape") :pattern "discuss the wrong person with ?thing")

      (Beat "return-words" "return-words" em.id
        "Em tries out a low, proud voice, then stops and tries a much smaller one. ‘Perhaps the small voice makes a better joke for a very tall thing.’ Cora asks whether she is allowed to know the words. ‘You can know some words,’ Em says, ‘but I won't tell you exactly when I'll use them.’ Anna turns her laugh into a cough."
        "Em tried a voice for the paper surprise."
        :after #("invent-return") :pattern "ask ?thing for a voice")

      (Beat "closed-eyes" "closed-eyes" cora.id
        "Cora covers her eyes with her hands for a moment, then uncovers them. ‘I can wait,’ she says. ‘But if you laugh too much, I might laugh before I see anything.’ She wants a surprise she can see afterward, not a story that Wink has gone missing. Em says their ideas are both made from the paper shape."
        "Cora described the kind of surprise she wants."
        :after #("invent-return") :pattern "ask ?thing about waiting")

      (Beat "anna-memory" "anna-memory" anna.id
        "Anna remembers Cora asking whether paper could stand up like ears without a head beneath it. ‘I said I didn't know. She told me not to watch while she found out.’ Anna smiles at her child. ‘I was ready to be surprised, but Em got there first.’ Cora says that was not quite the result she had planned."
        "Anna recalled what Cora had asked before the surprise."
        :after #("tell-shape") :pattern "ask ?thing what she remembers")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {anna.id road.id cora.id road.id em.id road.id}
    :props {ears cora.id table road.id tray table}
    :local {ears (Entity "item" "paper ears" #("ears")
                   "Two long folded paper ears, tan on one side and gray on the other.")
            table (Entity "feature" "folding table" #("table")
                    "A little folding table beside the public path.")
            tray (Entity "feature" "shallow tray" #("tray")
                   "A shallow tray with room for the folded paper.")}
    :fixtures [table tray]
    :open-holders {table "on" tray "on"}
    :aliases {anna.id #("anna") cora.id #("cora") em.id #("em")}
    :answers {"where are the paper ears" ears-place
              "what is the return trick" return-plan
              "what was the promise" promise-state
              "what did em see" em-memory
              "where is wink" wink-state
              "what did cora want" cora-wish}
    :village v))

(setv common
  #("call em back"
    "what did em see"
    "ask cora about the shape"
    "what was the promise"
    "recall the promise with anna"
    "what was the promise"
    "where are the paper ears"
    "spread the ears with cora"
    "where are the paper ears"
    "invent a return with em"))

(setv tray-route
  #("what is the return trick"
    "where are the paper ears"
    "choose the boots with em"
    "where are the paper ears"
    "what is the return trick"
    "arrange the signal with anna"
    "where are the paper ears"
    "take paper ears"
    "where are the paper ears"
    "rehearse the boots with em"
    "where are the paper ears"
    "settle the boots with em"
    "where are the paper ears"))

(setv hand-route
  #("what is the return trick"
    "where are the paper ears"
    "choose the hat with em"
    "where are the paper ears"
    "what is the return trick"
    "settle the hat signal with anna"
    "where are the paper ears"
    "take paper ears"
    "where are the paper ears"
    "practise the hat with em"
    "where are the paper ears"
    "present the hat to em"
    "where are the paper ears"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"tray-end"
    (+ common
       #("ask cora how she folded"
         "ask em about the first sight"
         "ask anna about wink"
         "ask cora why she promised"
         "discuss the wrong person with em"
         "ask em for a voice"
         "ask cora about waiting"
         "ask anna what she remembers"
         "where is wink"
         "what did cora want")
       tray-route)
   "hand-end"
    (+ common
       #("ask em about the first sight"
         "ask cora how she folded"
         "ask anna what she remembers"
         "ask cora about waiting"
         "ask em for a voice"
         "what did em see")
       hand-route)})
