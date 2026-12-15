"A word lost on Pond Walk, and two places for Safa's labels."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      labels (v.fact "safa-ames-plant-labels")
      safa (v.fact "safa-ames")
      zaki (v.fact "zaki-ames")
      june (v.fact "june-cope")
      home (v.fact "coppermead-25-pond-walk")
      street (v.fact "pond-walk")
      tray "labels-noise-tray"
      mat "labels-noise-mat"
      sun "labels-noise-sun"
      shade "labels-noise-shade"
      wagon "labels-noise-wagon")

(assert (and (= (labels.one "owner") safa.id)
             (= (labels.one "kept-at") home.id)))
(assert (and (= (labels.attribute "base") "wood")
             (= (labels.attribute "mark") "none")
             (labels.allowed? "shift" safa.id)))
(assert (and (= (get safa.fields "pronouns") "she")
             (= (get zaki.fields "pronouns") "he")
             (= (get june.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "bell-green" (street.targets "joins"))
             (in zaki.id (june.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("safa-ames-plant-labels" "safa-ames" "zaki-ames"
                     "june-cope" "coppermead-25-pond-walk" "pond-walk"))

(defn label-place [w]
  (at-item w labels.id))

(defn tray-place [w]
  (at-item w tray))

(defn mat-place [w]
  (at-item w mat))

(defn heard-sun [w]
  (cond
    (in "close-reply" w.story)
      "June heard shade earlier. The visitor has since told her sun from close by, and she repeated it."
    (in "signal-reply" w.story)
      "June heard shade earlier. She has since seen the agreed raised hand for sun."
    (in "call" w.story)
      "June heard shade when the visitor called sun. She has not yet received a correction."
    True
      "June has asked where Safa wants the plants. The visitor has not called the answer to her yet."))

(defn tray-story [w]
  (cond
    (in "slide-tray" w.story)
      "Zaki first set the tray in shade by mistake. The visitor has since slid it into the sun."
    (in "mistake" w.story)
      "Zaki set the tray in shade because he thought June had heard Safa's answer."
    (in "call" w.story)
      "June heard shade, but Zaki has not set the tray down yet."
    True
      "Zaki is holding the tray. He has not set it down."))

(defn chosen-plan [w]
  (cond
    (in "sun-end" w.story)
      "The close reply reached June. Safa's labels are on the tray in the sun."
    (in "mat-end" w.story)
      "The raised hand reached June. Safa's labels are on the mat in the shade."
    (in "tray-labels" w.story)
      "Safa chose the tray and has set her labels on it."
    (in "mat-labels" w.story)
      "Safa chose the mat and has set her labels on it."
    (in "choose-close" w.story)
      "Safa chose a close reply and the tray in the sun. Choosing did not move either the tray or her labels."
    (in "choose-signal" w.story)
      "Safa chose a raised hand and the mat in the shade. Choosing did not move her labels or lay out the mat."
    True
      "Safa has not chosen how to send the correction or where to set her labels."))

(defn plant-wish [w]
  (if (in "safa-wish" w.story)
    "Safa said she wants the plants in the sun. She was talking about the plants, not telling Zaki where to set the tray."
    "Safa called sun for the plants. The visitor has not yet asked her what she meant."))

(setv story-type
 (connected-story
  "Safa's Sun Across the Noise"
  street.id
  "A wagon rattles between two stretches of Pond Walk. Safa, beside Zaki, calls ‘Sun!’ to June at the other end. June had asked where Safa wants the plants, but the wheels cover the answer. Safa has brought her plain wooden plant labels out from home. Zaki holds a tray, ready for them. June cups a hand to her ear."
  "Get Safa's answer to June, then let Safa set her labels where she chooses."
  {"sun-end" #("sun-tray" "The labels remain visible on the tray in the sun.")
   "mat-end" #("shade-mat" "The labels remain visible on the mat in the shade.")}
  #(
   (Beat "call" "call-sun" june.id
    "You call, ‘Safa says sun!’ The wagon gives a great clatter just as you reach the last word. June points toward the shade and calls, ‘Shade?’ Zaki sees her pointing, but the wheels cover the question in her voice. Safa stamps one boot. ‘No, sun!’ she says, too late for June to hear her."
    "June heard shade instead of sun."
    :pattern "call ?thing across the noise")

   (Beat "mistake" "follow-point" zaki.id
    "Zaki takes June's pointing for an answer. He sets the tray on the shaded patch beside the path and clears a little space around it. ‘There,’ he says. Safa's face falls. She still has her labels; he has not touched them. The wagon rattles on, and June cannot see Safa's small shake of the head from where she stands."
    "Zaki set the tray in shade after mistaking June's question for an answer."
    :after #("call")
    :reveal #(#(tray shade))
    :pattern "follow the pointing with ?thing")

   (Beat "notice" "notice-mistake" safa.id
    "Safa points at the tray and then at the bright patch farther along. ‘He thought she said shade. I said sun.’ Zaki looks from one patch to the other. ‘I saw June point, but I didn't hear her ask.’ He rubs his forehead and gives Safa a small smile. ‘Let's find out what she heard before I move anything else.’"
    "Safa noticed why Zaki set the tray in the wrong place."
    :after #("mistake")
    :pattern "notice the mistake with ?thing")

   (Beat "safa-wish" "hear-wish" safa.id
    "Safa holds the cream labels against her coat. ‘The plants need the sun. That's what I was answering. The labels can wait wherever I put them.’ She turns one oval over in her hand; both sides are plain. ‘I want to keep them together until June knows. Then I can set them down myself.’ Zaki listens without reaching for them."
    "Safa wants the plants in the sun and wants to keep her labels together."
    :after #("notice")
    :pattern "hear the plant wish from ?thing")

   (Beat "june-heard" "check-hearing" june.id
    "You catch June's eye and point to your ear. She points to the shaded patch again, then calls, ‘Shade?’ You nod to show that you caught her word, not that it was Safa's answer. June sees the difference and waits. The wagon is still between you; a longer reply from here would have to be heard above the same noise."
    "June repeated the word she thought she had heard."
    :after #("notice")
    :pattern "check the heard word with ?thing")

   (Beat "work-out" "work-out" zaki.id
    "You tell Zaki what June repeated. ‘So my eyes were quicker than my ears,’ he says. Safa laughs, then looks toward June. Zaki offers two ideas: you could go close enough to speak to June, or agree on a hand signal she can see above the wagon. Neither way asks June to guess another word through the clatter."
    "Zaki suggested a close reply or an agreed hand signal."
    :after #("safa-wish" "june-heard")
    :pattern "work out a reply with ?thing")

   (Beat "offer" "offer-places" safa.id
    "Safa considers the bright patch and the shaded one. ‘If you go and speak, could we have the tray in the sun? I can put my labels there.’ She points to a folded mat by Zaki's feet. ‘Or I can use that here in the shade while we try a signal.’ The choice is hers; neither place has her labels yet."
    "Safa offered two places for her labels, each paired with a way to reply."
    :after #("work-out")
    :pattern "offer the two places to ?thing")

   (Beat "choose-close" "choose-close" safa.id
    "Safa chooses the tray in the sun and the close reply. ‘Tell June the plants, not the labels,’ she says. ‘I don't mind if the labels get sun too.’ Zaki agrees to make room for the tray to slide. Safa keeps the labels in her hand; the tray is still in the shade, just where Zaki put it."
    "Safa chose a close reply and the tray in the sun."
    :after #("offer") :group "reply-choice"
    :pattern "choose the close reply with ?thing")

   (Beat "slide-tray" "slide-tray" zaki.id
    "You put a hand on the edge of the empty tray. Zaki steadies the other side as you slide it along the path to the bright patch. It makes a soft scrape that is almost lost beneath the wagon. Safa follows with her eyes. ‘That's the place,’ she says. Her labels are still in her hand, not on the tray."
    "The visitor and Zaki slid the tray into the sun."
    :after #("choose-close")
    :reveal #(#(tray sun))
    :pattern "slide the tray with ?thing")

   (Beat "close-reply" "speak-close" june.id
    "You walk around the end of the wagon to June. Close by, you can hear her boots on the paving. ‘Safa wants the plants in the sun,’ you say. June repeats, ‘The plants in the sun.’ She smiles at her mistake and raises her voice just enough for Safa to catch the word. Safa gives a quick nod."
    "June heard and repeated the correction from close by."
    :after #("slide-tray")
    :pattern "speak close to ?thing")

   (Beat "tray-labels" "settle-tray" safa.id
    "Safa comes to the bright patch and sets her labels on the tray herself. The cream wood shows clearly against it. She spreads the set a little without marking any of the plain faces. ‘Now I can see them,’ she says. Zaki keeps his hands at his sides. The shaded patch where he first put the tray is empty."
    "Safa set her labels on the tray in the sun."
    :after #("close-reply")
    :reveal #(#(labels.id tray))
    :pattern "settle the labels with ?thing")

   (Beat "sun-end" "finish-sun" june.id
    "June comes nearer and looks at the labels on the tray. ‘Sun for the plants,’ she says, pointing to the bright patch rather than the shade. Safa grins. ‘You got it that time.’ Zaki laughs at the long scrape he and you made with the empty tray. For now the labels stay where Safa can see them."
    "June and Safa shared the corrected word; the labels remain on the sunny tray."
    :after #("tray-labels")
    :pattern "finish beside the tray with ?thing")

   (Beat "choose-signal" "choose-signal" safa.id
    "Safa chooses the mat in the shade and the hand signal. ‘One hand high for sun,’ she says, lifting hers to show you. ‘Not a point at the ground. That looked like shade before.’ Zaki nods at the folded mat. Safa lowers her hand again and keeps hold of the labels. The mat has not been laid out."
    "Safa chose a raised hand for sun and the mat in the shade."
    :after #("offer") :group "reply-choice"
    :pattern "choose the hand signal with ?thing")

   (Beat "lay-mat" "lay-mat" zaki.id
    "Zaki unfolds the small mat and holds an edge while you smooth the other onto the shaded patch beside the tray. A breeze lifts one corner; together you press it flat. ‘Room for the whole set,’ he says. Safa looks at the space and keeps her labels close. The mat is ready, but she has not placed them on it."
    "The visitor and Zaki laid the mat in the shade."
    :after #("choose-signal")
    :reveal #(#(mat shade))
    :pattern "lay the mat with ?thing")

   (Beat "signal-reply" "signal-sun" june.id
    "You lift one hand high above the wagon, as Safa suggested. June sees it and lifts one hand in return. You point toward the bright patch and call ‘Sun’ as well; this time she can see both hand and place. June shapes the word with her lips. Safa catches it and gives a little hop, her labels still held against her coat."
    "June saw the agreed signal for sun and returned it."
    :after #("lay-mat")
    :pattern "signal sun to ?thing")

   (Beat "mat-labels" "settle-mat" safa.id
    "Safa kneels beside the mat and sets her labels on it herself. The pale oval labels stand out against the darker cloth. She moves them into a little group, leaving their faces plain. ‘They won't slide off here,’ she says. The empty tray is still beside the mat in the shade, where Zaki first put it."
    "Safa set her labels on the mat in the shade."
    :after #("signal-reply")
    :reveal #(#(labels.id mat))
    :pattern "settle the set with ?thing")

   (Beat "mat-end" "finish-mat" june.id
    "June comes nearer and sees the labels on the mat. Safa raises one hand again, and June answers with hers. ‘Sun for the plants,’ June says. ‘And shade for the labels for now,’ Safa adds. Zaki holds down the corner of the mat while Safa takes her hand away. The labels remain together on the cloth."
    "June received the signal; the labels remain on the shaded mat."
    :after #("mat-labels")
    :pattern "finish beside the mat with ?thing")

   (Beat "label-detail" "ask-label-detail" safa.id
    "Safa tells you that the labels are hers. She brought them outside because she wants them ready when the plants are put in place. ‘They're smooth here,’ she says, showing you with a finger how she finds the rounded edge. ‘I can hold the set together.’ She likes their plain faces and has not put any names on them yet."
    "Safa described her own plain wooden labels."
    :after #("safa-wish")
    :pattern "ask ?thing about the labels")

   (Beat "zaki-detail" "ask-zaki-detail" zaki.id
    "Zaki says he brought the tray out for Safa to use if she wanted it. ‘I thought a flat place would be handy. I was too quick to pick which flat place.’ He makes a little pointing gesture and stops halfway through. ‘I saw June point earlier. I didn't hear the question that went with it.’"
    "Zaki separated what he saw earlier from what he heard."
    :after #("mistake")
    :pattern "ask ?thing about the pointing")

   (Beat "june-detail" "ask-june-detail" june.id
    "June makes a small circle beside her ear with one finger. ‘I caught the end of a sound and thought it was shade,’ she says. ‘Then I asked, but the wagon was louder than me.’ She smiles at Safa. ‘I should have made it clearer that I was asking, not telling Zaki where to set anything.’"
    "June described the sound she thought was shade and her question."
    :after #("june-heard")
    :pattern "ask ?thing about the sound")

   (Beat "safa-detail" "ask-safa-detail" safa.id
    "Safa points toward the bright patch. ‘I like seeing the sun on the plants,’ she says. ‘The labels tell us their names, but they don't have to go in the same place yet.’ She holds her finger up against the light, then lowers it. ‘I thought June would hear me the first time. The wagon was very loud.’"
    "Safa explained why the plant place and label place can differ."
    :after #("safa-wish")
    :pattern "ask ?thing about the plants")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {safa.id street.id zaki.id street.id june.id street.id}
  :props {labels.id safa.id tray zaki.id mat None
          sun street.id shade street.id wagon street.id}
  :local
   {tray (Entity "feature" "the small tray" #("tray")
           "A flat tray with a low edge.")
    mat (Entity "feature" "the cloth mat" #("mat")
          "A small cloth mat with soft corners.")
    sun (Entity "feature" "the bright patch" #("sunny patch")
          "A bright patch on the paved path.")
    shade (Entity "feature" "the shaded patch" #("shade")
            "A shaded patch beside the paved path.")
    wagon (Entity "feature" "the rattling wagon" #("wagon")
            "A wagon between the two stretches of path makes a loud clatter.")}
  :fixtures [labels.id tray mat sun shade wagon]
  :open-holders {sun "on" shade "on" tray "on" mat "on"}
  :aliases {safa.id #("safa") zaki.id #("zaki") june.id #("june")
            labels.id #("labels" "plant labels")}
  :answers {"where are safas labels" label-place
            "where is the tray" tray-place
            "where is the mat" mat-place
            "what did june hear" heard-sun
            "why did zaki set the tray in shade" tray-story
            "what is safas plan" chosen-plan
            "where does safa want the plants" plant-wish}
  :village v))

(setv common
 #("call june across the noise"
   "what did june hear"
   "where is the tray"
   "follow the pointing with zaki"
   "where is the tray"
   "notice the mistake with safa"
   "hear the plant wish from safa"
   "check the heard word with june"
   "work out a reply with zaki"
   "offer the two places to safa"))

(setv close-route
 #("choose the close reply with safa"
   "where is the tray"
   "slide the tray with zaki"
   "where is the tray"
   "speak close to june"
   "what did june hear"
   "where are safas labels"
   "settle the labels with safa"
   "where are safas labels"
   "finish beside the tray with june"))

(setv signal-route
 #("choose the hand signal with safa"
   "where is the mat"
   "lay the mat with zaki"
   "where is the mat"
   "signal sun to june"
   "what did june hear"
   "where are safas labels"
   "settle the set with safa"
   "where are safas labels"
   "finish beside the mat with june"))

(setv walkthroughs
 {"sun-end" (+ common close-route)
  "mat-end" (+ common signal-route)})

(setv optional-common
 (+ common
    #("ask safa about the labels"
      "ask zaki about the pointing"
      "ask june about the sound"
      "ask safa about the plants"
      "what is safas plan")))

(setv optional-walkthroughs
 {"sun-end" (+ optional-common close-route)
  "mat-end" (+ optional-common signal-route)})
