"Jay gives a paper boot two ways to end a story."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "coppermead-29-copper-way-doormat")
      home (v.fact "coppermead-29-copper-way")
      road (v.fact "copper-way")
      ren (v.fact "ren-tan")
      mika (v.fact "mika-north")
      jay (v.fact "jay-north")
      board "boot-tale-board"
      ground "boot-tale-ground"
      roof "boot-tale-roof"
      water "boot-tale-water"
      boot "boot-tale-boot"
      bun "boot-tale-bun")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" ren.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get ren.fields "pronouns") "he")
             (= (get mika.fields "pronouns") "they")
             (= (get jay.fields "pronouns") "they")))
(assert (and (in mika.id (ren.targets "neighbor"))
             (in mika.id (jay.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("coppermead-29-copper-way-doormat"
                     "coppermead-29-copper-way" "copper-way"
                     "ren-tan" "mika-north" "jay-north"))

(defn boot-place [w] (at-item w boot))
(defn bun-place [w] (at-item w bun))

(defn ren-change [w]
  (if (in "ren-mistake" w.story)
    "Ren blew at the paper boot to make it fly. It fell onto the pavement instead."
    "Ren has not blown at the paper boot."))

(defn mika-notice [w]
  (cond
    (in "see-fall" w.story)
      "Mika noticed that the paper boot fell beyond the board. They asked for an ending they could see."
    (in "ren-mistake" w.story)
      "Mika saw the paper boot fall, but has not yet spoken about it."
    True "Mika is listening; the paper boot has not fallen."))

(defn story-ending [w]
  (cond
    (in "roof-end" w.story)
      "Jay's boot became a king on a roof, with a paper bun for its crown."
    (in "water-end" w.story)
      "Jay's boot fell into the water and carried a paper bun to the bank."
    (in "roof-story" w.story)
      "Jay has told the roof ending; the paper boot and bun are on the roof."
    (in "water-story" w.story)
      "Jay has told the water ending; the paper boot and bun are on the blue patch."
    (in "roof-test" w.story)
      "The paper bun is on the roof with the boot. Jay has not yet told the ending."
    (in "water-test" w.story)
      "The paper bun is on the blue patch with the boot. Jay has not yet told the ending."
    (in "roof-move" w.story)
      "The paper boot is on the roof. The bun has not joined it."
    (in "water-move" w.story)
      "The paper boot is on the blue patch. The bun has not joined it."
    (in "choose-roof" w.story)
      "The roof is chosen, but the boot has not been moved there."
    (in "choose-water" w.story)
      "The water is chosen, but the boot has not been moved there."
    (in "story-middle" w.story)
      "Jay has stopped at the choice between the roof and the water."
    True "Jay has not reached the end of the story."))

(defn mat-story [w]
  (if (in "hear-start" w.story)
    "Ren's real doormat stays at home. In Jay's story a mat tells a boot to wipe its feet."
    "Ren's real doormat is at home. Jay has not started the story yet."))

(setv story-type
 (connected-story
  "Jay and the Boot That Wanted a Crown" road.id
  "‘I will not wipe my feet!’ A paper boot has said this in Jay's voice. Jay stands beside a low board on Copper Way, with Ren and Mika listening. On the board are a paper roof, a blue patch, a paper bun and the boot. Ren looks ready to add a sound of his own. Mika folds their arms and waits for the boot to explain itself."
  "Listen to Jay's story and use the paper boot to give it an ending."
  {"roof-end" #("boot-on-roof" "The paper boot and bun remain on the roof.")
   "water-end" #("boot-on-water" "The paper boot and bun remain on the blue patch.")}
  #(
   (Beat "hear-start" "hear-start" jay.id
    "Jay makes the boot speak again, in a voice much deeper than their own. ‘I am a very important boot. I shall not wipe my feet.’ Ren says softly, ‘But a boot is all foot.’ Jay gives him a look. ‘That is why it takes so long.’ Mika's quiet laugh makes Jay start the story once more, with the boot standing outside a door."
    "Jay began the story of a boot that will not wipe its feet."
    :pattern "listen to the beginning with ?thing")

   (Beat "ren-mistake" "ren-mistake" ren.id
    "Ren leans toward the board. ‘Perhaps it can fly over the mat,’ he says, and blows. The paper boot lifts, turns once, and lands on the pavement beside the board. ‘Oh. A very short flight.’ Jay reaches out, then stops. Mika looks down at the boot, which is still in sight. Ren had meant to help the story along, not send its boot away."
    "Ren blew the paper boot off the board."
    :after #("hear-start") :reveal #(#(boot ground))
    :pattern "invite a flying sound from ?thing")

   (Beat "see-fall" "see-fall" mika.id
    "Mika bends to see the paper boot against the pavement. ‘I thought it had gone under the board,’ they say. ‘There it is.’ They straighten and point to the roof and the blue patch. ‘When it comes back, please put it where I can see it. I want to know what happens, not just hear a noise and guess.’ Jay nods."
    "Mika found the fallen paper boot and asked for a visible ending."
    :after #("ren-mistake")
    :pattern "follow the fall with ?thing")

   (Beat "story-middle" "story-middle" jay.id
    "Jay takes up the story without moving the paper boot. The mat says, ‘Wipe, please.’ The boot says, ‘Make me king instead.’ A gust carries it past a roof and a stretch of water. ‘Here is the difficult bit,’ Jay says. ‘Does it land on the roof, or in the water? You can choose. I have an ending for each, but you must move the boot to show me.’"
    "Jay offered a roof or water ending; the paper boot is still on the pavement."
    :after #("see-fall")
    :pattern "hear the turning point from ?thing")

   (Beat "choose-roof" "choose-roof" jay.id
    "‘The roof,’ Jay says, following your pointing finger. ‘That sounds like the sort of place a king would pick.’ Ren makes a little sound as if a very small crowd is calling. Mika smiles, but keeps watching the pavement. Jay waits too: choosing the roof has not put the paper boot there. The blue patch is still beside the paper roof on the board."
    "The roof was chosen; the paper boot has not moved."
    :after #("story-middle") :group "boot-ending"
    :pattern "choose the roof with ?thing")

   (Beat "roof-move" "roof-move" jay.id
    "You lift the paper boot from the pavement and slide it onto the paper roof. Jay holds the board steady with one finger while you set it down. The boot lies across the roof, its toe pointing toward the blue patch. ‘That is a great landing,’ Ren says. Mika can see it from where they stand, even without bending down again."
    "The visitor moved the paper boot onto the paper roof."
    :after #("choose-roof") :reveal #(#(boot roof))
    :pattern "set the boot on the roof with ?thing")

   (Beat "roof-test" "roof-test" ren.id
    "Ren points at the paper bun. ‘A king needs a crown. May I suggest a bun?’ You slide the bun onto the roof beside the boot. Jay tries a deep voice for the king, then a high one, and nearly loses it as they laugh. The two paper pieces rest side by side; the real bun in the story can be a crown without anyone having to eat paper."
    "The visitor moved the paper bun onto the roof beside the boot."
    :after #("roof-move") :reveal #(#(bun roof))
    :pattern "try the bun crown with ?thing")

   (Beat "roof-story" "roof-story" jay.id
    "‘The boot became king of the roof,’ Jay says. ‘Its crown was a bun. Every morning it said, “I am above wiping my feet.”’ Ren asks who could hear it up there. Jay pauses. ‘The birds. They ate the crown.’ Mika laughs. ‘Did the boot come down?’ ‘Not yet. It is still making a speech about the birds.’"
    "Jay told the roof ending: the boot became king and birds ate its bun crown."
    :after #("roof-test")
    :pattern "hear the roof ending from ?thing")

   (Beat "roof-end" "roof-end" mika.id
    "Mika looks at the boot and bun on the paper roof. ‘I like that the birds got the crown,’ they say. Ren tries a deep voice for the boot: ‘I shall make a rule against hungry birds.’ Jay answers in a bird's voice, ‘Make it a rule against buns instead.’ The paper bun stays where it is, though the story birds have eaten their own."
    "Mika enjoyed the roof ending; both paper pieces remain on the roof."
    :after #("roof-story")
    :pattern "share the roof ending with ?thing")

   (Beat "choose-water" "choose-water" jay.id
    "‘The water,’ Jay says, watching your hand point to the blue patch. ‘That is a bad place for a boot that wants to be important.’ Ren gives a low splash in his soft voice. Mika wants to know whether the boot can get out, but Jay holds up a finger. The choice is made; the paper boot is still on the pavement."
    "The water was chosen; the paper boot has not moved."
    :after #("story-middle") :group "boot-ending"
    :pattern "choose the water with ?thing")

   (Beat "water-move" "water-move" jay.id
    "You lift the paper boot from the pavement and slide it onto the blue patch. Jay steadies the board while you set it flat. ‘Splash,’ says Ren, much more quietly this time. The toe of the boot points toward the edge of the patch. Mika leans in, then steps back; they can see the boot from where they were standing after all."
    "The visitor moved the paper boot onto the blue patch."
    :after #("choose-water") :reveal #(#(boot water))
    :pattern "set the boot on the water with ?thing")

   (Beat "water-test" "water-test" ren.id
    "Ren points to the paper bun. ‘What if that fell in too?’ You slide it onto the blue patch, alongside the boot. Jay tries pushing the two together with a fingertip, then leaves them side by side so Mika can see both. ‘A bun cannot swim,’ Jay says. Ren considers this. ‘Neither can a king, necessarily.’ Mika asks what the boot does."
    "The visitor moved the paper bun onto the blue patch beside the boot."
    :after #("water-move") :reveal #(#(bun water))
    :pattern "try the bun afloat with ?thing")

   (Beat "water-story" "water-story" jay.id
    "‘The boot fell in,’ Jay says. ‘The birds and the mat began to laugh. Even the bun began to laugh, until it fell in too.’ Jay tips their head toward the blue patch. ‘Then the boot carried the bun to the bank. Nobody called it king, but the bun called it a boat.’ Ren gives a very small shout. Mika asks if the bun was still good to eat."
    "Jay told the water ending: the boot carried the fallen bun to the bank."
    :after #("water-test")
    :pattern "hear the water ending from ?thing")

   (Beat "water-end" "water-end" mika.id
    "‘Was the bun good to eat?’ Mika asks again. Jay thinks. ‘A little wet. The birds ate it anyway.’ Ren laughs, and makes the sound of a bird asking for another. The boot never got its crown, but Jay's bun reached the bank because of it. On the board, the paper boot and paper bun remain together on the blue patch."
    "Mika enjoyed the water ending; both paper pieces remain on the blue patch."
    :after #("water-story")
    :pattern "share the water ending with ?thing")

   (Beat "mat-memory" "mat-memory" ren.id
    "Ren tells you about the mat at his home. ‘It is cream, with a gray edge, and it is made of coir. Its job is to wipe boots, not speak to them.’ He smiles at Jay. ‘I told you it was firm underfoot, not that it was firm with people.’ Jay says a mat can be both in a story."
    "Ren described his coir doormat and its place in Jay's story."
    :after #("hear-start")
    :pattern "ask ?thing about the real mat")

   (Beat "voice-game" "voice-game" jay.id
    "Jay gives you the voice of the mat: low and slow, with a pause before ‘please’. Then they give you the voice of the boot: loud, until it has to answer a question. ‘The boot knows all about being important,’ Jay says, ‘but it has never met a mat that talks back.’ Ren asks for a turn at the mat voice and makes it sound rather like a door."
    "Jay showed how the mat and boot sound different."
    :after #("hear-start")
    :pattern "ask ?thing for the voices")

   (Beat "listening" "listening" mika.id
    "Mika admits they like stories they can follow with their eyes as well as their ears. ‘Jay goes fast when they are pleased with an idea,’ they say. Jay grins and speaks one very slow word: ‘Yes.’ Mika laughs. ‘That is slower than I need.’ They point to the paper pieces and ask Jay to keep them part of the telling."
    "Mika explained why the paper pieces help them follow Jay's story."
    :after #("hear-start")
    :pattern "ask ?thing about listening")

   (Beat "fall-memory" "fall-memory" ren.id
    "‘I thought a strong blow would send it over the roof,’ Ren says. ‘I did not think about where it would come down.’ He shows you the small space between his hands, then opens them wide. ‘A very large idea, a very small bit of paper.’ Jay says the boot will be telling everyone about its flight for weeks, no matter how short it was."
    "Ren explained his mistaken attempt to make the paper boot fly."
    :after #("ren-mistake")
    :pattern "ask ?thing about the flight")

   (Beat "bun-idea" "bun-idea" jay.id
    "Jay points to the paper bun. ‘It started as a sun, but Ren said it looked good to eat.’ Ren says he was hungry at the time. ‘You are hungry now,’ Jay answers. He does not say otherwise. Mika asks whether a story bun can be both a crown and something to eat. Jay says yes, provided nobody eats the paper."
    "Jay explained how the paper sun became a bun."
    :after #("story-middle")
    :pattern "ask ?thing about the paper bun")

   (Beat "endings" "endings" mika.id
    "Mika considers the two places Jay offered. ‘A roof sounds special. Water sounds uncomfortable,’ they say. ‘But Jay is looking at the water with a smile, so I think there is more to it.’ Jay tries not to smile and fails. Ren says a boot can look important and still feel alone. Mika asks him not to tell the story before Jay has a chance."
    "Mika compared the two possible story places."
    :after #("story-middle")
    :pattern "ask ?thing about the two places")

   (Beat "boot-question" "boot-question" jay.id
    "‘Does the boot know it is acting like a fool?’ you ask. Jay thinks for a moment. ‘Not at first. It thinks wiping is for other feet.’ Ren looks down at his own boots. Jay adds, ‘These are not the same boots. Yours have already met a mat.’ Mika asks if the story boot has ever met a sock. Jay says that is another story."
    "Jay explained what the story boot thinks of itself."
    :after #("story-middle")
    :pattern "ask ?thing about the boot")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {ren.id road.id mika.id road.id jay.id road.id}
  :props {mat.id home.id
          board road.id ground road.id roof board water board
          boot board bun board}
  :local {board (Entity "feature" "the low board" #("board")
                   "A low board holds the paper pieces for Jay's story.")
          ground (Entity "feature" "the pavement patch" #("pavement")
                    "A clear patch of pavement beside the board.")
          roof (Entity "feature" "the paper roof" #("roof")
                  "A paper roof with room for two small pieces.")
          water (Entity "feature" "the blue patch" #("water" "blue patch")
                   "A blue paper patch stands for water in Jay's story.")
          boot (Entity "feature" "the paper boot" #("boot")
                  "A little paper boot, cut out for Jay's story.")
          bun (Entity "feature" "the paper bun" #("bun")
                 "A round paper piece that Jay calls a bun.")}
  :fixtures [mat.id board ground roof water boot bun]
  :open-holders {board "on" ground "on" roof "on" water "on"}
  :aliases {ren.id #("ren") mika.id #("mika") jay.id #("jay")
            mat.id #("doormat" "mat")}
  :answers {"where is the paper boot" boot-place
            "where is the paper bun" bun-place
            "what did ren do" ren-change
            "what did mika notice" mika-notice
            "how does the story end" story-ending
            "what about the real mat" mat-story}
  :village v))

(setv common
  #("listen to the beginning with jay"
    "where is the paper boot"
    "invite a flying sound from ren"
    "where is the paper boot"
    "follow the fall with mika"
    "hear the turning point from jay"
    "how does the story end"))

(setv roof-route
  #("choose the roof with jay"
    "where is the paper boot"
    "set the boot on the roof with jay"
    "where is the paper boot"
    "where is the paper bun"
    "try the bun crown with ren"
    "where is the paper bun"
    "hear the roof ending from jay"
    "share the roof ending with mika"))

(setv water-route
  #("choose the water with jay"
    "where is the paper boot"
    "set the boot on the water with jay"
    "where is the paper boot"
    "where is the paper bun"
    "try the bun afloat with ren"
    "where is the paper bun"
    "hear the water ending from jay"
    "share the water ending with mika"))

(setv walkthroughs
  {"roof-end" (+ common roof-route)
   "water-end" (+ common water-route)})

(setv longer
  (+ common
     #("ask ren about the real mat"
       "ask jay for the voices"
       "ask mika about listening"
       "ask ren about the flight"
       "ask jay about the paper bun"
       "ask mika about the two places"
       "ask jay about the boot"
       "what about the real mat"
       "what did ren do"
       "what did mika notice")))

(setv optional-walkthroughs
  {"roof-end" (+ longer roof-route)
   "water-end" (+ longer water-route)})
