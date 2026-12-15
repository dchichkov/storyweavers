"A green corner, a splash, and a hat on Acorn Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "lise-clay-rain-hat")
      lise (v.fact "lise-clay")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      home (v.fact "maplefold-25-acorn-row")
      road (v.fact "acorn-row"))

(assert (and (= (hat.one "owner") lise.id)
             (hat.allowed? "shift" lise.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "hue") "green")))
(assert (and (= (get lise.fields "pronouns") "she")
             (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")))
(assert (and (in moss.id (rin.targets "parent"))
             (< (get rin.fields "age") (get moss.fields "age"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("lise-clay-rain-hat" "lise-clay" "moss-dan"
                     "rin-dan" "maplefold-25-acorn-row" "acorn-row")
      patch "hat-rumor-patch"
      board "hat-rumor-board"
      paper "hat-rumor-paper"
      stone "hat-rumor-stone"
      tray "hat-rumor-tray"
      basin "hat-rumor-basin")

(defn hat-place [w]
  (cond
    (in "wear-hat" w.story) "Lise is wearing her rain hat."
    (in "tray-hat" w.story) (at-item w hat.id)
    (in "bring-hat" w.story) "Lise has her rain hat in her hand."
    True "Lise's rain hat is at 25 Acorn Row, where she left it on the hook."))

(defn paper-place [w]
  (if (in "lift-board" w.story)
    (at-item w paper)
    "A green edge shows beneath the board. The whole piece is still covered."))

(defn moss-witness [w]
  (cond
    (in "show-paper" w.story)
    "Moss saw a green flash and heard a splash. They did not see a hat enter the drain; they have now seen the green paper."
    (in "splash" w.story)
    "Moss saw a green flash and heard a splash, but did not see what made either one."
    (in "news" w.story)
    "Moss said Lise's hat went down the drain. They have not yet described everything they saw."
    True
    "Moss has not yet told you what they saw."))

(defn rin-witness [w]
  (cond
    (in "rin-edge" w.story)
    "Rin saw a green corner catch under the board and saw water fall from the edge of the basin. They did not see a hat go down the drain."
    (in "rin-talk" w.story)
    "Rin says the green thing went under the board, not down the drain."
    True
    "You have not yet asked Rin what they saw."))

(defn hat-plan [w]
  (cond
    (in "tray-end" w.story)
    "Lise left her hat on the tray while she and Rin made space for the green paper."
    (in "wear-end" w.story)
    "Lise put on her hat, and Rin floated the green paper in the basin."
    (in "tray-hat" w.story)
    "Lise chose the tray and set her hat on it."
    (in "wear-hat" w.story)
    "Lise chose to wear her hat and put it on."
    (in "choose-tray" w.story)
    "Lise chose the tray; she has not set her hat on it yet."
    (in "choose-wear" w.story)
    "Lise chose to wear her hat; she has not put it on yet."
    (in "discuss" w.story)
    "Lise can set her hat on the tray or put it on. She has not chosen yet."
    (in "bring-hat" w.story)
    "Lise has brought her hat out, but has not decided what to do with it."
    True
    "Lise has not brought her hat out."))

(setv story-type
 (connected-story
  "Rin and the Green Corner" road.id
  "On Acorn Row, Moss points at the drain. ‘Lise's rain hat went down there!’ A green corner sticks out from under a small board beside the curb. Rin is already shaking their head. Lise stands by a dry tray, one hand on her coat. Beside Rin is a shallow basin of water. ‘I left my hat on the hook at home this morning,’ Lise says. ‘What did you actually see?’"
  "Follow the green corner and the splash back to what was seen, then help Lise and Rin decide what to do."
  {"tray-end" #("hat-on-tray" "The hat stays on the dry tray, and the green paper rests on the stone.")
   "wear-end" #("hat-on-lise" "Lise wears her hat while the green paper floats in Rin's basin.")}
  #(
   (Beat "news" "repeat-news" moss.id
    "Moss speaks fast, their low voice nearly lost under a passing step. ‘I told someone Lise's hat had gone down the drain. I saw green move by the curb and heard a splash, so I thought it was her hat.’ Lise looks at the drain cover. ‘I want to know before I go looking for it,’ she says. Rin points at the board."
    "Moss repeated a guess as a fact." :pattern "repeat the news with ?thing")

   (Beat "rin-talk" "hear-rin" rin.id
    "‘Not down there,’ Rin says. They crouch beside the board without lifting it. ‘The green bit went under this. I saw a corner.’ Moss leans over them, then stops short of the board. Rin taps the air above the edge. ‘I want to see the rest. It might be good for my boat.’ Lise watches the small green point."
    "Rin identified a green corner beneath the board."
    :after #("news") :pattern "hear the corner story from ?thing")

   (Beat "lift-board" "lift-board" board
    "You lift the board by one end and set it on the stone. A piece of green paper lies on the patch, its corner still turned up. Rin takes a quick little breath, pleased. Moss bends close enough to see the whole piece. ‘That is not a hat,’ they say. Lise looks from the paper to the drain, then smiles at Rin."
    "The board moved to the stone, revealing the green paper."
    :after #("rin-talk") :reveal #(#(board stone))
    :pattern "lift ?thing from the patch")

   (Beat "splash" "trace-splash" moss.id
    "‘The splash came just after the green flash,’ Moss says. ‘I was looking along the curb, not into the drain. I put those two things together.’ Rin points to the basin. ‘I tipped it a little. Water came over that side.’ Moss looks at the damp edge and takes a breath. ‘I heard water. I didn't see a hat fall.’"
    "Moss separated the sound from what they saw."
    :after #("rin-talk") :pattern "trace the splash with ?thing")

   (Beat "show-paper" "show-paper" moss.id
    "You point out the paper on the patch and ask Moss to look at it from the curb. They walk a short way back, then turn. ‘From there I saw green, not its shape,’ they say. Rin holds up two fingers. ‘And water went over my basin.’ Moss nods. ‘I told that part as if I knew much more.’"
    "Moss compared the visible paper with their earlier view."
    :after #("lift-board" "splash") :pattern "show the green piece to ?thing")

   (Beat "lise-memory" "ask-lise-memory" lise.id
    "Lise touches the side of her head. ‘I took my hat off at home this morning and hung it up. I haven't seen it since.’ Her voice is low and easy, but she looks toward her door. ‘I could go and see if it's still there. I'd rather know than send Moss after a hat that may not be missing.’"
    "Lise remembered leaving her hat on the home hook."
    :after #("show-paper") :pattern "ask ?thing where she left it")

   (Beat "bring-hat" "fetch-hat" lise.id
    "Lise goes home and comes back with her rain hat in her hand. The green nylon is plain, with gray trim around its edge. ‘Still on the hook,’ she says. Moss lets out a long breath. Rin looks from the paper to the hat. ‘Same green, nearly. Not the same shape.’ Lise holds the hat up for them to see."
    "Lise brought her own hat from home."
    :after #("lise-memory") :reveal #(#(hat.id lise.id))
    :pattern "ask ?thing to fetch her hat")

   (Beat "discuss" "discuss-space" lise.id
    "A breeze turns the edge of Rin's paper. Lise catches the board before it can slide from the stone. ‘I can set my hat on the dry tray and help with the paper,’ she says, ‘or put it on and let Rin try their boat in the basin.’ Rin likes both ideas. Moss offers to tell the person they spoke to what really happened."
    "Lise offered two ways to use the space."
    :after #("bring-hat") :pattern "discuss the space with ?thing")

   (Beat "choose-tray" "choose-tray" lise.id
    "‘The tray, please,’ Lise says. ‘I want both hands free for a moment.’ Rin points to the stone beside the board, where there is room for the paper. Moss moves back to give them space. Lise still holds her hat; she has only chosen where she means to set it. The tray waits, dry and empty, beside her."
    "Lise chose the tray without moving her hat."
    :after #("discuss") :group "hat-rumor-choice"
    :pattern "choose the tray with ?thing")

   (Beat "tray-hat" "set-hat-tray" lise.id
    "Lise sets her rain hat on the dry tray, its gray edge facing the curb. It is easy to see there, and the paper cannot slip beneath it. ‘Now I can help,’ she says, rubbing her hands together. Rin watches the board on the stone. Moss stands at the other side of the tray, out of the way."
    "Lise moved her hat onto the tray."
    :after #("choose-tray") :reveal #(#(hat.id tray))
    :pattern "set the hat on the tray with ?thing")

   (Beat "stone-paper" "settle-paper" rin.id
    "Rin lifts the green paper from the patch. Lise holds the board steady while Rin slides the paper onto the clear part of the stone. They press one corner down with a finger, then let it go. The corner stays. ‘It can rest here,’ Rin says. The hat remains on the tray, a little way from the board."
    "Rin moved the paper from the patch onto the stone."
    :after #("tray-hat") :reveal #(#(paper stone))
    :pattern "settle the paper with ?thing")

   (Beat "tray-end" "finish-tray" moss.id
    "Moss looks at the paper and then at Lise's hat. ‘I'll say I was wrong when I see that person again,’ they say. Rin points to the stone. ‘And you can say I found the corner.’ Lise laughs. ‘Please do.’ She leaves the hat on the tray for the moment and helps Rin keep the board from moving toward the paper."
    "Moss plans to correct what they said; the hat remains on the tray."
    :after #("stone-paper") :pattern "finish by the tray with ?thing")

   (Beat "choose-wear" "choose-wear" lise.id
    "Lise looks up at the pale sky. ‘I'll wear it. Rin can have the basin and try the paper on the water.’ Rin gives the basin a little tap and looks at the paper. Moss smiles at them. Lise still has the hat in her hand; choosing to wear it has not yet put it on her head."
    "Lise chose to wear her hat without putting it on yet."
    :after #("discuss") :group "hat-rumor-choice"
    :pattern "choose the hat for wearing with ?thing")

   (Beat "wear-hat" "fit-hat" lise.id
    "Lise puts her rain hat on, settling the round edge above her glasses. She turns her head so Rin can see the gray trim. ‘Fits as it did this morning,’ she says. Rin looks pleased. Moss makes a small bow to the hat. ‘Very glad to see you again,’ they say, and Lise answers with a quick smile."
    "Lise put on her rain hat."
    :after #("choose-wear") :reveal #(#(hat.id lise.id))
    :pattern "fit the rain hat with ?thing")

   (Beat "pick-paper" "ready-paper" rin.id
    "Rin picks up the green paper from the patch and holds it in both hands. They turn the little folded edge upward. ‘This side first,’ they say. Lise leans down to look without taking it. Moss moves the basin a little closer with one hand, leaving the water inside. Rin waits until the water is still."
    "Rin picked up the paper for the basin."
    :after #("wear-hat") :reveal #(#(paper rin.id))
    :pattern "ready the green paper with ?thing")

   (Beat "float-paper" "float-paper" rin.id
    "Rin lowers the paper onto the water. For a moment one edge dips; then the piece floats across the shallow basin and touches the other side. ‘It went across, not down,’ Rin says. Moss laughs and watches the green shape turn. Lise keeps her hat on and holds the basin steady while Rin reaches toward the floating paper."
    "Rin placed the green paper on the water in the basin."
    :after #("pick-paper") :reveal #(#(paper basin))
    :pattern "float the paper with ?thing")

   (Beat "wear-end" "finish-wear" moss.id
    "‘I'll find the person I told,’ Moss says. ‘I'll tell them I saw a green flash, heard water, and guessed the rest.’ Rin watches the paper touch the side of the basin again. ‘Tell them it floats, too.’ Lise tips the edge of her hat toward Rin. ‘That part you can say you saw yourself, Moss.’"
    "Moss plans to correct what they said; Lise wears her hat."
    :after #("float-paper") :pattern "finish by the basin with ?thing")

   (Beat "rin-edge" "ask-rin-edge" rin.id
    "Rin shows you with one finger how the green corner went under the board. With the other hand they make a short falling motion. ‘Water came out when I tipped the basin. I saw that.’ They shake their head again. ‘I didn't see a hat in the drain.’ Moss listens without interrupting, their hands tucked into their coat."
    "Rin described the corner and the water they saw earlier."
    :after #("rin-talk") :pattern "ask ?thing about the green corner")

   (Beat "moss-distance" "ask-moss-view" moss.id
    "Moss points to a place a few steps back along the curb. ‘I was there when I saw the green move. The board hid most of it from me.’ They spread their hands. ‘I know what I heard, but I didn't see the water leave the basin then.’ A step sounds on the pavement, and they glance toward it."
    "Moss described the limits of their earlier view."
    :after #("splash") :pattern "ask ?thing about the view")

   (Beat "lise-trim" "ask-lise-trim" lise.id
    "‘It's a small cap, not a square of paper,’ Lise says. She traces a round shape in the air. ‘The gray trim is easy to see when you're close. At a distance, though, I can see how a bit of green might make someone think of it.’ Rin traces a much smaller square beside her hand and smiles."
    "Lise described the hat and its gray trim."
    :after #("bring-hat") :pattern "ask ?thing about the trim")

   (Beat "moss-words" "ask-moss-words" moss.id
    "‘I said the hat went down the drain,’ Moss says. ‘I didn't say I had only seen a flash. That's the part I need to put right.’ They glance at Rin. ‘Thank you for stopping me.’ Rin rocks back on their heels. ‘You were going to look in the drain,’ they say. ‘I wanted you to look here.’"
    "Moss remembered the words they passed on."
    :after #("show-paper") :pattern "ask ?thing about the words")

   (Beat "rin-fold" "ask-rin-fold" rin.id
    "Rin holds up a finger and bends its tip. ‘I saw the little fold when the green bit caught. It looked like the front of a boat to me.’ They make the finger travel slowly across the air. ‘I wanted to know what the rest looked like.’ Lise follows the little journey with her eyes, then gives Rin a quick smile."
    "Rin explained why the green corner interested them."
    :after #("rin-talk") :pattern "ask ?thing about the fold")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {lise.id road.id moss.id road.id rin.id road.id}
  :props {hat.id home.id patch road.id board patch paper patch
          stone road.id tray road.id basin road.id}
  :local {patch (Entity "feature" "the curb patch" #("patch")
                       "A clear patch beside the curb.")
          board (Entity "feature" "the small board" #("board")
                       "A small wooden board.")
          paper (Entity "feature" "the green paper" #("paper")
                       "A piece of green paper.")
          stone (Entity "feature" "the flat stone" #("stone")
                       "A flat stone beside the patch.")
          tray (Entity "feature" "the dry tray" #("tray")
                      "A dry tray with room for Lise's hat.")
          basin (Entity "feature" "the shallow basin" #("basin")
                       "A shallow basin of water.")}
  :details {hat.id "A small dull green nylon cap with gray trim and a round edge."}
  :aliases {lise.id #("lise") moss.id #("moss") rin.id #("rin")
            hat.id #("rain hat" "hat")}
  :fixtures [hat.id patch board paper stone tray basin]
  :open-holders {patch "on" stone "on" tray "on" basin "in"}
  :holder-covers {patch board}
  :answers {"where is lises hat" hat-place
            "where is the green paper" paper-place
            "what did moss see" moss-witness
            "what did rin see" rin-witness
            "what is lises plan" hat-plan}
  :village v))

(setv questions #("where is lises hat" "where is the green paper")
      common
      (+ #("repeat the news with moss"
           "hear the corner story from rin")
         questions
         #("lift board from the patch")
         questions
         #("trace the splash with moss"
           "show the green piece to moss"
           "ask lise where she left it")
         questions
         #("ask lise to fetch her hat")
         questions
         #("discuss the space with lise"))
      tray-route
      (+ #("choose the tray with lise")
         questions
         #("set the hat on the tray with lise")
         questions
         #("settle the paper with rin")
         questions
         #("finish by the tray with moss"))
      wear-route
      (+ #("choose the hat for wearing with lise")
         questions
         #("fit the rain hat with lise")
         questions
         #("ready the green paper with rin")
         questions
         #("float the paper with rin")
         questions
         #("finish by the basin with moss")))

(setv walkthroughs
 {"tray-end" (+ common tray-route)
  "wear-end" (+ common wear-route)})

(setv optional-common
 (+ #("repeat the news with moss"
      "hear the corner story from rin"
      "ask rin about the green corner"
      "ask rin about the fold")
    questions
    #("lift board from the patch")
    questions
    #("trace the splash with moss"
      "ask moss about the view"
      "show the green piece to moss"
      "ask moss about the words"
      "ask lise where she left it")
    questions
    #("ask lise to fetch her hat")
    questions
    #("ask lise about the trim"
      "what did moss see"
      "what did rin see"
      "discuss the space with lise"
      "what is lises plan")))

(setv optional-walkthroughs
 {"tray-end" (+ optional-common tray-route)
  "wear-end" (+ optional-common wear-route)})
