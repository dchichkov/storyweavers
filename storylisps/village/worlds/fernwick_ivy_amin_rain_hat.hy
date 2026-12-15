"An unexpected welcome and a hat offered for a picture."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "ivy-amin-rain-hat")
      ivy (v.fact "ivy-amin")
      lena (v.fact "lena-amin")
      sam (v.fact "sam-flint")
      home (v.fact "fernwick-21-fern-road")
      road (v.fact "fern-road")
      hill (v.fact "bracken-hill"))

(assert (and (= (hat.one "owner") ivy.id)
             (= (hat.attribute "base") "nylon")
             (hat.allowed? "lend" ivy.id)))
(assert (and (= (get ivy.fields "pronouns") "she")
             (= (get lena.fields "pronouns") "she")
             (= (get sam.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (hat.one "kept-at") home.id)
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in hill.id (road.targets "joins"))))
(assert (and (in ivy.id (lena.targets "sibling"))
             (in "hal-amin" (sam.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("ivy-amin-rain-hat" "ivy-amin" "lena-amin"
                     "sam-flint" "fernwick-21-fern-road" "fern-road"
                     "bracken-hill")
      sign "ivy-welcome-sign"
      path "ivy-welcome-path"
      tray "ivy-welcome-tray"
      box "ivy-welcome-box"
      stool "ivy-welcome-stool"
      chalk "ivy-welcome-chalk"
      line "ivy-welcome-line")

(defn sign-place [w]
  (at-item w sign))

(defn hat-place [w]
  (at-item w hat.id))

(defn path-state [w]
  (cond
    (in "clear-path" w.story)
      "The sign was moved off the walking space. The path is clear of it."
    (in "spread-sign" w.story)
      "The sign is spread across part of the walking space."
    True
      "Lena has the sign. It is not on the walking space."))

(defn sam-place [w]
  (at-item w sam.id))

(defn picture-plan [w]
  (cond
    (in "hat-to-lena" w.story)
      "Ivy lent the hat to Lena to hold for the picture."
    (in "hat-to-visitor" w.story)
      "Ivy lent the hat to you to hold for the picture."
    (in "choose-lena" w.story)
      "Ivy agreed that Lena can hold the hat for the picture. Ivy has not handed it over yet."
    (in "choose-visitor" w.story)
      "Ivy agreed that you can hold the hat for the picture. She has not handed it over yet."
    (in "share-chalk" w.story)
      "Ivy wants someone to hold her hat while she makes a picture of it."
    (in "ivy-arrives" w.story)
      "Ivy has seen the welcome, but has not yet made a picture plan."
    True
      "Ivy has not arrived for the welcome yet."))

(defn sam-saw [w]
  (cond
    (in "test-path" w.story)
      "Sam saw that the sign took up walking space when they arrived. It has since been moved if the path has been cleared."
    (in "sam-arrives" w.story)
      "Sam has arrived, but has not yet tried the walking space beside the sign."
    True
      "Sam has not arrived at Lena's welcome yet."))

(setv story-type
 (connected-story
  "Ivy's Hat in the Welcome Picture"
  road.id
  "A sheet of paper snaps in Lena's hands on Fern Road. ‘It's for Ivy,’ she whispers, catching one corner against her coat. Sam was meant to arrive before Ivy, but there is no sign of them yet. Lena wants to make a surprise welcome outside, where Ivy will see it at once. The paved path is open to everyone, and the sheet is almost as wide as Lena's arms spread wide."
  "Help Lena make room for a welcome, then let Ivy decide who will hold her hat for a picture."
  {"hat-to-lena" #("hat-with-lena" "Lena holds the hat for Ivy's picture; the welcome sign rests on the box.")
   "hat-to-visitor" #("hat-with-visitor" "You hold the hat for Ivy's picture; the welcome sign rests on the stool.")}
  #(
    (Beat "spread-sign" "spread-sign" lena.id
     "You help Lena spread the sheet on the paving. The paper makes a dry, flat sound under your hands. ‘There,’ she says. ‘I thought we could make the letters big enough for Ivy to see from the door.’ She stands back, pleased with the space for writing. One corner lies well into the walking space, though neither of you has tried to pass it yet."
     "The welcome sheet is spread across part of the path."
     :reveal #(#(sign path))
     :pattern "spread the sign with ?thing")

    (Beat "sam-arrives" "greet-late-sam" lena.id
     "Footsteps come quickly from Bracken Hill. Sam arrives out of breath. ‘Sorry! I stopped to help a neighbor with a wheel.’ Lena puts a finger to her lips, then points at the sheet. Sam's face lights up. ‘A welcome for Ivy? Good. But let me get past first.’ They stop short of the paper and look along the narrow space beside it."
     "Sam arrived late from Bracken Hill."
     :after #("spread-sign")
     :reveal #(#(sam.id road.id))
     :pattern "greet late sam with ?thing")

    (Beat "test-path" "test-walking-space" sam.id
     "Sam tries a slow step beside the paper, then stops with one boot at its edge. ‘I could squeeze past, but someone with a bag might step on it,’ they say. Lena's smile disappears. ‘I made it too wide for here.’ Sam points to the tray at the side. ‘Your big letters can still be big. Let's move the sheet, not the people.’"
     "Sam found that the sheet leaves too little walking space."
     :after #("sam-arrives")
     :pattern "test the walking space with ?thing")

    (Beat "clear-path" "clear-welcome-path" lena.id
     "You take one edge and Lena takes the other. Together you lift the sheet onto the tray at the side of the path. Sam presses down a curling corner until it stays flat. A person can now walk through without stepping over the paper. Lena lets out a small laugh. ‘My first idea was a good size for a sign, not for a path.’"
     "The sheet moved from the path onto the side tray."
     :after #("test-path")
     :reveal #(#(sign tray))
     :pattern "clear the path with ?thing")

    (Beat "welcome-plan" "plan-surprise-welcome" sam.id
     "Sam bends to see Lena's big letters. ‘Welcome, Ivy,’ they read softly. Lena nods. ‘She'll be surprised if we're all here when she comes out.’ Sam suggests standing beside the tray rather than across the path. You can help hold the paper steady while Lena calls. The little box and stool nearby give them two more places to set the sheet later."
     "Sam and Lena settled on a welcome from the side of the path."
     :after #("clear-path")
     :pattern "plan the welcome with ?thing")

    (Beat "ivy-arrives" "call-out-ivy" lena.id
     "Lena calls toward home. Ivy comes out carrying her tan rain hat, its gray trim bright against her coat. She stops when she sees the letters and the people beside them. ‘For me?’ Her voice rises. Sam says, ‘Every big letter.’ Ivy smiles so quickly that Lena laughs. Ivy keeps her hat in her own hand as she comes over to read."
     "Ivy came outside with her own hat and saw the welcome."
     :after #("welcome-plan")
     :reveal #(#(ivy.id road.id) #(hat.id ivy.id))
     :pattern "call ivy with ?thing")

    (Beat "share-chalk" "share-welcome-chalk" lena.id
     "Lena gives Ivy a piece of chalk. Ivy studies the sign, then her hat. ‘Can I make a picture too? I want the round edge, and the gray bit.’ Sam says the paper can be moved to a better height first. Ivy would like someone to hold the hat where she can see it; she keeps it in her hand while everyone thinks about who that might be."
     "Lena gave Ivy chalk; Ivy proposed a picture of her hat."
     :after #("ivy-arrives")
     :reveal #(#(chalk ivy.id))
     :pattern "share the chalk with ?thing")

    (Beat "choose-lena" "choose-lena-holder" ivy.id
     "You ask whether Lena could hold the hat for the picture. Ivy looks from the hat to her sister. ‘Yes, Lena can hold it a little while,’ she says. Lena offers both hands but waits. She wants the paper on the low box, where Ivy can reach it easily. Ivy still has the hat; agreeing to lend it has not moved it."
     "Ivy agreed to lend the hat to Lena for the picture."
     :after #("share-chalk")
     :group "hat-holder-choice"
     :pattern "ask ?thing to let lena hold the hat")

    (Beat "box-sign" "set-sign-on-box" lena.id
     "You and Lena lift the sign from the tray and lay it on the low box. The box is at the side of the path, with its broad top turned toward Ivy. The paper's edge hangs over a little, but the letters are easy to see. Lena rests a hand near the corner. Ivy keeps her hat while she decides where to start drawing."
     "The sign moved from the tray onto the box."
     :after #("choose-lena")
     :reveal #(#(sign box))
     :pattern "set the sign on the box with ?thing")

    (Beat "lena-line" "begin-box-picture" ivy.id
     "Ivy draws a short chalk line on the paper. It is not the hat yet: it is the place where she wants its bottom edge to be. Lena crouches beside the box and holds her hands ready. ‘I can hold it just above your line,’ she says. Ivy shakes her head with a smile. ‘Beside it, please. I need to see both.’"
     "Ivy drew a starting line on the sign on the box."
     :after #("box-sign")
     :reveal #(#(line sign))
     :pattern "begin the box picture with ?thing")

    (Beat "hat-to-lena" "lend-hat-to-lena" ivy.id
     "Ivy puts her rain hat into Lena's waiting hands. Lena holds it beside the sign, turning the oval edge toward her sister without covering the letters. Ivy lifts the chalk and looks from the real hat to her little line. ‘That's the way,’ she says. Sam steps back to give her a clear view, and Lena keeps the hat steady for her."
     "Ivy lent her hat to Lena to hold for the picture."
     :after #("lena-line")
     :reveal #(#(hat.id lena.id))
     :pattern "lend the hat to lena with ?thing")

    (Beat "choose-visitor" "choose-visitor-holder" ivy.id
     "You ask Ivy whether you may hold the hat for her picture. She considers, then nods. ‘For a little while, please. I want to see the edge.’ Sam suggests the stool for the sign: it can face Ivy while you stand beside it. Ivy has agreed to lend the hat, but she keeps it in her own hand until the paper is ready."
     "Ivy agreed to lend the hat to the visitor for the picture."
     :after #("share-chalk")
     :group "hat-holder-choice"
     :pattern "ask ?thing to let me hold the hat")

    (Beat "stool-sign" "set-sign-on-stool" sam.id
     "You lift the sign with Sam and set it on the stool at the side of the path. Sam turns the stool so Ivy can reach the paper and see the hat beside it. The letters face her, and the tray is left empty. ‘That works for my eyes,’ Ivy says. She still has the hat; you have not taken it from her."
     "The sign moved from the tray onto the stool."
     :after #("choose-visitor")
     :reveal #(#(sign stool))
     :pattern "set the sign on the stool with ?thing")

    (Beat "visitor-line" "begin-stool-picture" ivy.id
     "Ivy draws a short chalk line on the sign. ‘The hat can go above that,’ she says. You move beside the stool so she can see where you will hold it. Sam notices that your shadow falls over the line, and you shift a step. The chalk mark comes bright again. Ivy looks up, ready to pass you the hat."
     "Ivy drew a starting line on the sign on the stool."
     :after #("stool-sign")
     :reveal #(#(line sign))
     :pattern "begin the stool picture with ?thing")

    (Beat "hat-to-visitor" "receive-hat-for-picture" ivy.id
     "Ivy places her rain hat in your hands. Its light nylon edge holds its shape as you turn it toward her. ‘A little higher,’ she says, and you lift it beside the stool. Now she can see the oval and the gray trim without either covering her chalk line. Lena watches her sister pick a place to begin the round edge."
     "Ivy lent her hat to the visitor to hold for the picture."
     :after #("visitor-line")
     :reveal #(#(hat.id "pack"))
     :pattern "receive the hat for the picture from ?thing")

    (Beat "lena-welcome-idea" "hear-welcome-idea" lena.id
     "Lena tells you why she made the letters so large. ‘I wanted Ivy to know it was hers before she could read every word.’ She drew each letter slowly, then carried the paper outside with both hands. ‘I didn't tell her. I nearly did at breakfast.’ She presses her lips together at the memory, then gives you a quick, pleased smile."
     "Lena described her idea for the welcome letters."
     :after #("spread-sign")
     :pattern "hear the welcome idea from ?thing")

    (Beat "sam-late-story" "hear-sam-delay" sam.id
     "Sam explains the delay in a low voice. A neighbor's wheel had been making a noise, and they stopped to see what was catching. ‘I thought it would take a moment. It took several.’ They lift one hand in a small apology to Lena. ‘I should have guessed you might start without me.’ Lena says she did not want Ivy to wait all day."
     "Sam explained why they arrived late."
     :after #("sam-arrives")
     :pattern "hear about the delay from ?thing")

    (Beat "sam-path-view" "compare-path-width" sam.id
     "Sam points along the paved walking space. ‘When the sheet was there, I could see the edge but not much room beyond it,’ they say. They spread their hands to show the width they tried. ‘A person carrying something might need more than I did.’ Lena tries the same width with her hands and makes it wider. The two compare it without moving the sign again."
     "Sam described the walking space they tested earlier."
     :after #("clear-path")
     :pattern "compare the path width with ?thing")

    (Beat "ivy-hat-detail" "hear-hat-detail" ivy.id
     "Ivy tells you what she likes about her rain hat. ‘It's tan, but the bit round it is gray. I can find the front even when I'm in a hurry.’ She traces a small oval in the air with one finger. ‘The edge goes all the way round. That's the hard part to draw.’ She studies your finger when you try the same shape."
     "Ivy described the colors and round edge of her hat."
     :after #("ivy-arrives")
     :pattern "hear about the hat from ?thing")

    (Beat "lena-chalk-story" "hear-chalk-story" lena.id
     "Lena says she brought the chalk for the welcome, but Ivy's picture is a better use for the space beside the letters. ‘I gave it to her because I wanted her to add something herself.’ She rubs a pale mark from her thumb onto her coat. ‘I can make big letters. Ivy can make the part that looks like Ivy.’"
     "Lena explained why she gave Ivy the chalk."
     :after #("share-chalk")
     :pattern "hear about the chalk from ?thing")

    (Beat "sam-picture-view" "hear-picture-view" sam.id
     "Sam looks at the blank space near the welcome letters. ‘A picture doesn't have to be the same size as the thing,’ they say. ‘But Ivy will want to see the edge while she draws it.’ They make a small oval in the air, then a much larger one. Lena laughs at the second. Sam says, ‘That one would need more paper.’"
     "Sam suggested looking at the hat's edge while drawing."
     :after #("share-chalk")
     :pattern "hear the picture idea from ?thing")

    (Beat "ivy-surprise" "hear-ivy-surprise" ivy.id
     "‘I thought Lena wanted to show me a stone,’ Ivy says. ‘She called in her quiet voice.’ She remembers seeing Sam first, then the big letters, and finally her own name. ‘I nearly said hello before I saw it.’ Lena says the quiet voice was meant to keep the surprise. Ivy tries it herself, but her hello comes out bright and loud."
     "Ivy described how she first saw the welcome."
     :after #("ivy-arrives")
     :pattern "hear about the surprise from ?thing")
   )
  :rooms [road.id hill.id home.id]
  :closed [home.id]
  :cast {lena.id road.id sam.id hill.id ivy.id home.id}
  :props {hat.id home.id sign lena.id path road.id tray road.id
          box road.id stool road.id chalk lena.id line None}
  :local
   {sign (Entity "feature" "the welcome sign" #("sign" "sheet")
                 "A broad paper sign with large welcome letters.")
    path (Entity "feature" "the walking space" #("path" "walking space")
                 "The paved walking space along Fern Road.")
    tray (Entity "feature" "the side tray" #("tray")
                 "A broad tray at the side of the path.")
    box (Entity "feature" "the low box" #("box")
                "A low box with a broad top, beside the path.")
    stool (Entity "feature" "the small stool" #("stool")
                  "A small stool beside the path.")
    chalk (Entity "feature" "the welcome chalk" #("chalk")
                  "A piece of pale chalk for the welcome paper.")
    line (Entity "feature" "the chalk line" #("line")
                 "A short pale line made as a starting place for a picture.")}
  :fixtures [sign path tray box stool chalk line]
  :open-holders {path "on" tray "on" box "on" stool "on" sign "on"}
  :aliases {ivy.id #("ivy") lena.id #("lena") sam.id #("sam")
            hat.id #("rain hat" "hat")}
  :answers {"where is the welcome sign" sign-place
            "where is ivys rain hat" hat-place
            "is the path clear" path-state
            "where is sam" sam-place
            "what is the picture plan" picture-plan
            "what did sam see" sam-saw}
  :village v))

(setv common
 #("spread the sign with lena"
   "where is the welcome sign"
   "is the path clear"
   "where is sam"
   "greet late sam with lena"
   "where is sam"
   "test the walking space with sam"
   "where is the welcome sign"
   "clear the path with lena"
   "where is the welcome sign"
   "is the path clear"
   "plan the welcome with sam"
   "where is ivys rain hat"
   "call ivy with lena"
   "where is ivys rain hat"
   "share the chalk with lena"))

(setv lena-route
 #("what is the picture plan"
   "ask ivy to let lena hold the hat"
   "what is the picture plan"
   "where is the welcome sign"
   "set the sign on the box with lena"
   "where is the welcome sign"
   "begin the box picture with ivy"
   "where is ivys rain hat"
   "lend the hat to lena with ivy"))

(setv visitor-route
 #("what is the picture plan"
   "ask ivy to let me hold the hat"
   "what is the picture plan"
   "where is the welcome sign"
   "set the sign on the stool with sam"
   "where is the welcome sign"
   "begin the stool picture with ivy"
   "where is ivys rain hat"
   "receive the hat for the picture from ivy"))

(setv walkthroughs
 {"hat-to-lena" (+ common lena-route)
  "hat-to-visitor" (+ common visitor-route)})

(setv optional-walkthroughs
 {"hat-to-lena"
  (+ common
     #("hear the welcome idea from lena"
       "hear about the delay from sam"
       "compare the path width with sam"
       "what did sam see"
       "hear about the hat from ivy"
       "hear about the chalk from lena"
       "hear the picture idea from sam"
       "hear about the surprise from ivy")
     lena-route)})
