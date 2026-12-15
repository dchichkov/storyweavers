"A lesson on Nettle End, with a sheet that will not stay still."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "mika-north-gloves")
      mika (v.fact "mika-north")
      safa (v.fact "safa-ames")
      zaki (v.fact "zaki-ames")
      home (v.fact "coppermead-27-nettle-end")
      street (v.fact "nettle-end")
      sheet "glove-lesson-sheet"
      tray "glove-lesson-tray"
      curb "glove-lesson-curb")

(assert (and (= (gloves.one "owner") mika.id)
             (= (gloves.one "kept-at") home.id)
             (= (gloves.attribute "base") "wool")))
(assert (and (gloves.allowed? "lend" mika.id)
             (gloves.allowed? "shift" mika.id)
             (= (gloves.attribute "loan") "ask")))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get safa.fields "pronouns") "she")
             (= (get zaki.fields "pronouns") "he")
             (< (get safa.fields "age") (get mika.fields "age"))
             (< (get safa.fields "age") (get zaki.fields "age"))))
(assert (and (= (safa.one "parent") zaki.id)
             (in zaki.id (mika.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("mika-north-gloves" "mika-north" "safa-ames"
                     "zaki-ames" "coppermead-27-nettle-end" "nettle-end"))

(defn sheet-place [w]
  (at-item w sheet))

(defn glove-place [w]
  (at-item w gloves.id))

(defn sheet-shape [w]
  (cond
    (in "fold-sheet" w.story)
      "The sheet has a shallow fold across it."
    (in "weight-sheet" w.story)
      "The sheet is flat, with Mika's gloves resting on it."
    (in "slide-sheet" w.story)
      "The sheet is still flat; the first slide did not make a fold."
    True
      "The sheet is flat on the tray."))

(defn first-slide [w]
  (if (in "slide-sheet" w.story)
    "Safa pushed the sheet while you held an edge. It slipped out from under your hand and landed by the curb."
    "Safa has not tried the slide yet."))

(defn correction [w]
  (cond
    (in "safa-corrects" w.story)
      "Zaki thought the wind had taken the sheet. Safa told him that her push had sent it off the tray."
    (in "slide-sheet" w.story)
      "Zaki has said the wind is to blame. Safa has not answered him yet."
    True
      "Zaki has not yet seen the sheet leave the tray."))

(defn lesson-plan [w]
  (cond
    (in "weight-sheet" w.story)
      "Mika's gloves are on the flat sheet. Safa can try drawing beside them."
    (in "fold-sheet" w.story)
      "The sheet has a fold to help it stand on the tray."
    (in "choose-weight" w.story)
      "Safa chose the gloves as a weight, but the gloves have not been moved onto the sheet yet."
    (in "choose-fold" w.story)
      "Safa chose a fold, but the sheet has not been folded yet."
    (in "make-plans" w.story)
      "Mika has offered a fold or the gloves as a weight. Safa has not chosen."
    (in "teach-placement" w.story)
      "Mika is teaching where to place the sheet before deciding how to keep it still."
    (in "slide-sheet" w.story)
      "The first slide has given Mika a reason to change the lesson."
    True
      "Mika has not started the lesson."))

(defn glove-permission [w]
  (cond
    (in "show-gloves" w.story)
      "Mika has allowed you to move their gloves for this lesson. The gloves are still theirs."
    (in "try-gloves" w.story)
      "Mika has not lent the gloves. They want to know what the lesson needs first."
    True
      "Mika has not been asked to lend the gloves."))

(setv story-type
 (connected-story
  "Safa's Sliding Sheet" street.id
  "A sheet of paper lifts at one corner on Nettle End. Safa catches it against a small tray, and Zaki catches the tray before it tips. ‘I want to draw the card myself,’ Safa says. Zaki wants a card for the cafe. Mika, their quiet neighbour, has offered to show Safa a way to keep the paper still. Mika has brought their wool gloves outside."
  "Help Safa try the lesson, then let her choose what to do with the sheet."
  {"fold-end" #("folded-sheet" "Safa has a folded sheet on the tray, and Mika has their gloves.")
   "weight-end" #("weighted-sheet" "Safa has a flat sheet under Mika's gloves on the tray.")}
  #(
   (Beat "try-gloves" "try-gloves" mika.id
    "You ask Mika for the gloves. They hold the pair close and shake their head. ‘Not yet. I brought them to keep my hands warm. Let me see what Safa wants to do first.’ Zaki starts to offer the tray instead. Safa has already put one finger on the paper and is waiting for a hand at the other edge."
    "Mika declined to lend the gloves before seeing the task."
    :pattern "ask ?thing for the gloves")

   (Beat "slide-sheet" "slide-sheet" sheet
    "You hold one edge while Safa tries to slide the sheet to the middle of the tray. She pushes harder than she means to. The paper slips from under your hand, runs over the lip and lands flat by the curb. ‘Oh!’ she says. Zaki catches the tray, but he is too late to catch the sheet. Mika watches where it came to rest."
    "Safa's first slide sent the sheet from the tray to the curb."
    :after #("try-gloves")
    :reveal #(#(sheet curb))
    :pattern "slide ?thing toward the middle")

   (Beat "safa-finds" "safa-finds" safa.id
    "Safa crouches beside the curb and points. ‘There it is. The corner isn't torn.’ She keeps her hand beside the sheet rather than moving it again. You can see the pale paper against the paving. Zaki turns the tray so that its low lip faces the curb. Mika asks Safa to tell them what her hand did before the paper slipped."
    "Safa found the sheet by the curb and left it there."
    :after #("slide-sheet")
    :pattern "follow ?thing to the curb")

   (Beat "safa-corrects" "safa-corrects" safa.id
    "‘The wind took it,’ Zaki says. Safa shakes her head. ‘No, Dad. I pushed it. The wind only lifted the corner before that.’ Zaki looks at the tray and then at her hand. ‘You're right. I saw it move and guessed the rest.’ Safa smiles at him. Mika waits for her to finish before speaking."
    "Safa corrected Zaki's guess about the first slide."
    :after #("safa-finds")
    :pattern "hear ?thing correct zaki")

   (Beat "teach-placement" "teach-placement" mika.id
    "Mika speaks so quietly that Zaki leans closer. ‘I was going to start with a fold. Let's start with where the paper is instead.’ They point to the tray's middle and then to its lip. ‘A fold can help, but first we need to get the sheet back without another big push.’ Safa holds out her hand, ready to try a smaller movement."
    "Mika changed the lesson to begin with placement."
    :after #("safa-corrects")
    :pattern "listen to ?thing teach")

   (Beat "show-gloves" "show-gloves" mika.id
    "Mika brings their tan wool gloves into view and lays the pair on the tray. The gray trim catches the light. ‘You may move them for this lesson,’ they tell you. ‘I'd like them back afterward, unless Safa needs them to hold the paper for a little while.’ Safa touches the tray beside the gloves and asks whether wool can hold paper still."
    "Mika placed their gloves on the tray and allowed their use in the lesson."
    :after #("teach-placement")
    :reveal #(#(gloves.id tray))
    :pattern "invite ?thing to show the gloves")

   (Beat "feel-gloves" "feel-gloves" gloves.id
    "You press the gloves lightly against the tray without moving them from it. The wool is soft, and the pair has enough weight to stay where it rests. Safa presses beside your hand. ‘They're warm compared to the tray,’ she says. Mika asks her to notice the space beneath the pair: anything covered there would be harder to draw on."
    "The visitor and Safa felt the gloves on the tray."
    :after #("show-gloves")
    :pattern "feel ?thing on the tray")

   (Beat "zaki-idea" "zaki-idea" zaki.id
    "Zaki points to the tray. ‘At the cafe I'd want the whole sheet flat, so I could see where to write.’ Safa points to the curb. ‘I'd like it not to run away first.’ He laughs. ‘That's the better place to start.’ Mika suggests that what they want might lead to different ways of holding the paper."
    "Zaki and Safa named different things they want from the sheet."
    :after #("feel-gloves")
    :pattern "compare wishes with ?thing")

   (Beat "make-plans" "make-plans" mika.id
    "Mika holds a finger above the tray's middle. ‘You could bring the sheet back and make a shallow fold. Or you could bring it back flat and rest my gloves on one edge.’ Safa looks from the tray to the paper. Mika does not move either object. ‘You choose,’ they say. ‘We can try the way you want to learn.’"
    "Mika offered a fold or the gloves as a weight."
    :after #("zaki-idea")
    :pattern "hear the plans from ?thing")

   (Beat "choose-fold" "choose-fold" safa.id
    "Safa holds her hands like the sides of a small roof. ‘I want to make the paper stand a little. Then the gloves can go back to Mika.’ Zaki asks if that will leave room for her card. ‘I'll draw on one side,’ she says. The sheet remains by the curb; she has chosen a way to try, not moved it yet."
    "Safa chose to fold the sheet."
    :after #("make-plans") :group "sheet-choice"
    :pattern "choose a fold with ?thing")

   (Beat "fold-recover" "fold-recover" sheet
    "You lift the sheet from beside the curb and carry it back to the tray. Safa points to the middle, and you set it there, clear of the lip. This time nobody tries to slide it across the tray. Mika puts a finger near a corner without pressing the paper. Safa checks that both ends are still on the tray."
    "The visitor returned the sheet from the curb to the tray."
    :after #("choose-fold")
    :reveal #(#(sheet tray))
    :pattern "return ?thing for folding")

   (Beat "fold-sheet" "fold-sheet" sheet
    "Safa holds one end while you lift the other. Together you make a shallow fold across the sheet and press the middle of the crease. The paper now stands a little above the tray, with space on one side for her drawing. Safa takes her finger away. The sheet stays on the tray. ‘A little roof,’ she says."
    "Safa and the visitor made a shallow fold."
    :after #("fold-recover")
    :pattern "crease ?thing with safa")

   (Beat "return-gloves" "return-gloves" mika.id
    "You lift the gloves from the tray and give them to Mika. They gather the pair in one hand, leaving the folded paper in place. Safa watches the sheet while Zaki turns the tray a little toward her; it stays in the middle. ‘You can see the fold from here,’ Mika says. Safa traces its line in the air."
    "The visitor returned the gloves to Mika."
    :after #("fold-sheet")
    :reveal #(#(gloves.id mika.id))
    :pattern "return the gloves to ?thing")

   (Beat "fold-end" "fold-end" safa.id
    "Safa bends over the tray and begins a small drawing on one side of the fold. Zaki starts to point to a place for the name, then lets his hand fall. ‘Show me when you're ready,’ he says. Mika holds their gloves and watches Safa work. The folded sheet stands on the tray, and its other side is still blank."
    "Safa began her card on the folded sheet."
    :after #("return-gloves")
    :pattern "leave the folded sheet with ?thing")

   (Beat "choose-weight" "choose-weight" safa.id
    "Safa spreads both hands wide. ‘I want it flat. I'll draw beside the gloves.’ Zaki looks pleased, then asks where she wants the pair. ‘Near the edge, not in the middle,’ she says. Mika agrees to let the gloves rest there for a little while. The paper is still by the curb and the gloves are still on the tray."
    "Safa chose to hold the flat sheet with Mika's gloves."
    :after #("make-plans") :group "sheet-choice"
    :pattern "choose a weight with ?thing")

   (Beat "weight-recover" "weight-recover" sheet
    "You lift the sheet from beside the curb. Safa shows you the middle of the tray, and you lower the paper there without sliding it. The gloves are beside it, not yet on top. Zaki holds the tray steady with both hands. Safa checks that the edge she wants to use for her drawing is clear."
    "The visitor returned the flat sheet from the curb to the tray."
    :after #("choose-weight")
    :reveal #(#(sheet tray))
    :pattern "return ?thing for weighting")

   (Beat "weight-sheet" "weight-sheet" gloves.id
    "You lift Mika's gloves and set the pair on the near edge of the sheet, where Safa points. A corner of the paper lifts and settles under the wool. ‘There,’ Safa says. She puts a finger on the open part of the sheet to mark the place for her drawing. Mika watches the gloves without taking them back yet."
    "The visitor placed Mika's gloves on the sheet."
    :after #("weight-recover")
    :reveal #(#(gloves.id sheet))
    :pattern "rest ?thing on the sheet")

   (Beat "test-weight" "test-weight" safa.id
    "Safa lifts her finger. The sheet stays flat under the gloves. She draws an empty square in the air above the clear space and then makes it smaller. ‘The gloves need their part too,’ she says. Zaki moves his hand away from the tray so she can reach. Mika asks where she would like to start, and Safa points beside the gray trim."
    "Safa found drawing space beside the gloves."
    :after #("weight-sheet")
    :pattern "test the clear space with ?thing")

   (Beat "weight-end" "weight-end" mika.id
    "Mika leaves the gloves on the sheet while Safa begins her drawing in the clear space. Zaki watches the first line appear and keeps his hands off the tray. ‘I'll ask for the gloves back when you're done,’ Mika says. Safa nods without looking up. The sheet is flat, with the pair resting on its near edge."
    "Safa began her card beside the gloves."
    :after #("test-weight")
    :pattern "leave the weighted sheet with ?thing")

   (Beat "ask-first-slide" "ask-first-slide" safa.id
    "‘I pushed with this hand,’ Safa says, showing you her palm. ‘I thought your hand would stop the paper, but it went right past.’ She makes a smaller movement in the air. Zaki watches her rather than answering for her. Safa says the small movement is the one she wants to remember when she tries a slide again."
    "Safa described the push she made earlier."
    :after #("safa-corrects")
    :pattern "ask ?thing about her first push")

   (Beat "ask-card" "ask-card" zaki.id
    "Zaki says he wanted a card for the cafe, but he had not decided what Safa should draw. ‘I was about to tell her where the words should go,’ he says. ‘She already has an idea, and I haven't heard it yet.’ He asks Safa to tell him when she wants help with the words. She says she will."
    "Zaki left the drawing for Safa to decide."
    :after #("zaki-idea")
    :pattern "ask ?thing about the card")

   (Beat "ask-wool" "ask-wool" mika.id
    "Mika says the gloves are a pair of wool gloves, kept on a hook at home when they are not in use. ‘I brought them out because my hands might get cold,’ they say. Safa rubs her own hands together. Mika smiles. ‘They can help with paper for a little while too, if that's what we agree to do.’"
    "Mika explained why they brought their gloves."
    :after #("show-gloves")
    :pattern "ask ?thing about the wool")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {mika.id street.id safa.id street.id zaki.id street.id}
  :props {gloves.id mika.id sheet tray tray street.id curb street.id}
  :local {sheet (Entity "feature" "the sheet" #("sheet" "paper")
                       "A pale sheet of paper.")
          tray (Entity "feature" "the small tray" #("tray")
                      "A small tray with a low lip.")
          curb (Entity "feature" "the curb" #("curb")
                      "The low curb beside the paved street.")}
  :fixtures [gloves.id sheet tray curb]
  :open-holders {tray "on" curb "on" sheet "on"}
  :aliases {mika.id #("mika") safa.id #("safa") zaki.id #("zaki")
            gloves.id #("gloves")}
  :answers {"where is the sheet" sheet-place
            "where are the gloves" glove-place
            "what shape is the sheet" sheet-shape
            "what happened on the first slide" first-slide
            "what did safa correct" correction
            "what is the lesson plan" lesson-plan
            "may i move the gloves" glove-permission}
  :village v))

(setv common
 #("ask mika for the gloves"
   "where is the sheet"
   "slide sheet toward the middle"
   "where is the sheet"
   "follow safa to the curb"
   "hear safa correct zaki"
   "listen to mika teach"
   "where are the gloves"
   "invite mika to show the gloves"
   "where are the gloves"
   "feel gloves on the tray"
   "compare wishes with zaki"
   "hear the plans from mika"))

(setv fold-route
 #("choose a fold with safa"
   "where is the sheet"
   "return sheet for folding"
   "where is the sheet"
   "what shape is the sheet"
   "crease sheet with safa"
   "what shape is the sheet"
   "where are the gloves"
   "return the gloves to mika"
   "where are the gloves"
   "leave the folded sheet with safa"))

(setv weight-route
 #("choose a weight with safa"
   "where is the sheet"
   "return sheet for weighting"
   "where is the sheet"
   "where are the gloves"
   "rest gloves on the sheet"
   "where are the gloves"
   "test the clear space with safa"
   "leave the weighted sheet with mika"))

(setv walkthroughs
 {"fold-end" (+ common fold-route)
  "weight-end" (+ common weight-route)})

(setv optional-walkthroughs
 {"fold-end" (+ common
                 #("ask safa about her first push"
                   "ask zaki about the card"
                   "ask mika about the wool")
                 fold-route)
  "weight-end" (+ common
                   #("ask safa about her first push"
                     "ask zaki about the card"
                     "ask mika about the wool")
                   weight-route)})
