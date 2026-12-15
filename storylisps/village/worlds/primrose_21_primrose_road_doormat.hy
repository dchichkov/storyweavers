"An unexpected clack gives Arno's rehearsal a new cue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "primrose-21-primrose-road-doormat")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      sacha (v.fact "sacha-noel")
      arno (v.fact "arno-noel")
      blythe (v.fact "blythe-pope")
      sheet "noel-rustle-sheet"
      tin "noel-rustle-tin"
      patch "noel-rustle-patch"
      crate "noel-rustle-crate")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (and (= (get home.fields "access") "family")
             (not (mat.allowed? "shift" sacha.id))))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get arno.fields "pronouns") "he")
             (= (get blythe.fields "pronouns") "she")))
(assert (in blythe.id (sacha.targets "neighbor")))

(setv entry-room road.id
      anchor-facts #("primrose-21-primrose-road-doormat"
                     "primrose-21-primrose-road"
                     "primrose-road"
                     "sacha-noel"
                     "arno-noel"
                     "blythe-pope"))

(defn sheet-place [w]
  (at-item w sheet))

(defn tin-place [w]
  (at-item w tin))

(defn mat-place [w]
  (at-item w mat.id))

(defn choice-state [w]
  (cond
    (in "choose-crate" w.story)
      "Arno chose the crate. He wants the tin to give him a cue."
    (in "choose-hand" w.story)
      "Arno chose to hold the sheet. He wants to give his own cue."
    (in "offer-choice" w.story)
      "Arno has heard both ideas, but he hasn't chosen."
    True
      "Arno hasn't been offered the two ideas yet."))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Sacha promised Arno that he would decide before anyone moved his rehearsal sheet."
    "You haven't heard Sacha's promise about the sheet yet."))

(defn cue-state [w]
  (cond
    (in "crate-listen" w.story)
      "Blythe heard the tin after Sacha's line. Arno can use that sound as his cue."
    (in "hand-signal" w.story)
      "Arno has tried raising his free hand after Sacha's line. He can use that as his cue."
    (in "choose-crate" w.story)
      "Arno wants the tin to sound after Sacha's line, but he hasn't tried that cue yet."
    (in "choose-hand" w.story)
      "Arno wants to raise his hand after Sacha's line, but he hasn't tried that cue yet."
    (in "hear-clack" w.story)
      "Blythe heard the clack interrupt Sacha's line. There isn't a new cue yet."
    True
      "The first clack interrupted the rehearsal. Nobody has settled on a new cue."))

(defn rehearsal-state [w]
  (cond
    (in "crate-end" w.story)
      "Arno spoke after the tin sounded. His sheet is on the crate under the tin."
    (in "hand-end" w.story)
      "Arno spoke after raising his hand. He holds the sheet, and the tin is on the patch."
    (in "weight-sheet" w.story)
      "The sheet is on the crate with the tin on it. The new sound hasn't been tried yet."
    (in "settle-tin" w.story)
      "Arno holds the sheet, and the tin is on the patch. His hand cue hasn't been tried yet."
    (in "crate-sheet" w.story)
      "The sheet is on the crate. The tin is still on the road."
    (in "give-sheet" w.story)
      "Arno holds the sheet. The tin is still on the road."
    (in "hear-clack" w.story)
      "Blythe has described the early clack. The sheet remains where it fell."
    True
      "The rehearsal stopped when the tin made a clack and Arno dropped the sheet."))

(setv story-type
 (connected-story
  "Arno and the Uninvited Clack"
  road.id
  "Clack! A round tin jumps against the paving on Primrose Road. Arno says ‘Push!’ before Sacha has finished speaking, then drops his rehearsal sheet. Blythe opens her mouth to laugh and stops. The sheet lies on a clear patch; the tin has rolled a little way off. Arno's face is hot. ‘That wasn't my turn,’ he says."
  "Help Arno make a new cue for the rehearsal without moving his sheet before he decides."
  {"crate-end" #("tin-cue" "The tin rests on Arno's sheet on the crate, ready to sound after Sacha's line.")
   "hand-end" #("hand-cue" "Arno holds his sheet and can give his own cue; the tin rests on the patch.")}
  #(
   (Beat "first-sound" "hear-arno" arno.id
    "Arno points at the tin. ‘I knocked it with my boot. I thought the clack meant Sacha was done, so I said my word. Then I dropped the sheet.’ Sacha's quick smile disappears when they see his face. ‘We can try that bit again,’ they say softly. Blythe waits beside the crate, looking at Arno rather than the paper."
    "Arno explained how the clack interrupted his turn."
    :pattern "ask ?thing about the sound")

   (Beat "test-clack" "tap-tin" tin
    "You tap the round tin with one finger. It gives a bright, short clack against the paving. Arno jumps a little, then grins at being able to expect it. Sacha starts the line, but the sound comes before they reach the end. Blythe lifts a hand. ‘There! I nearly listened for him instead of listening to you.’"
    "The visitor tested the tin while Sacha spoke."
    :after #("first-sound")
    :pattern "tap ?thing gently")

   (Beat "hear-clack" "hear-blythe" blythe.id
    "‘I heard the clack first, and I thought a word was coming,’ Blythe says. ‘Then I missed the end of Sacha's line. I want to hear both of you.’ Arno looks down at his sheet. She adds, ‘It isn't a bad sound. It just came at a bad time.’ Sacha offers to say the line again whenever Arno is ready."
    "Blythe described what the early clack made her miss."
    :after #("test-clack")
    :pattern "ask ?thing what she heard")

   (Beat "mat-idea" "ask-mat" sacha.id
    "Sacha looks toward the house. ‘The doormat might make the tin quieter,’ they say, then shake their head. ‘It's a coir mat, and it stays indoors at our door. Let's leave it there.’ From the road you can't see the mat. Arno nudges the edge of the patch with his boot instead. Blythe watches the tin, thinking of another idea."
    "Sacha considered the mat and left it at home."
    :after #("hear-clack")
    :pattern "ask ?thing about the mat")

   (Beat "remember-promise" "recall-promise" sacha.id
    "Sacha reaches toward the fallen sheet, then stops. ‘I promised I'd ask Arno before moving his rehearsal sheet. I nearly forgot.’ Arno looks up. ‘I want to decide where it goes,’ he says. Sacha draws their hand back and nods. The sheet stays on the patch. Blythe points to the crate, but she doesn't reach for the sheet either."
    "Sacha remembered their promise to let Arno decide about the sheet."
    :after #("mat-idea")
    :pattern "remember the promise with ?thing")

   (Beat "offer-choice" "offer-choice" arno.id
    "You point first to the crate, then to Arno's hands. ‘The sheet could go on the crate with the tin on top. Or I could hand it to you, and move the tin onto the patch.’ Arno considers both. Blythe wants a cue she can hear; Arno wants to know when his turn comes. He hasn't chosen, and nothing has moved."
    "Arno heard two ways to continue."
    :after #("remember-promise")
    :pattern "offer the choice to ?thing")

   (Beat "choose-crate" "choose-crate" arno.id
    "‘The crate,’ Arno says. ‘And could the tin make the sound after Sacha's line? Then I can listen for it.’ Blythe smiles. ‘So can I.’ Sacha agrees to leave a little space after their last word. Arno points to the middle of the crate and gives you permission to move the sheet there. The sheet still lies on the patch."
    "Arno chose the crate and gave permission to move the sheet."
    :after #("offer-choice")
    :group "sheet-choice"
    :pattern "choose the crate with ?thing")

   (Beat "crate-sheet" "slide-sheet" sheet
    "You lift the rehearsal sheet from the patch and slide it onto the middle of the low crate, where Arno pointed. One corner lifts in the air. Arno catches it with a finger, then lets go when you smooth it flat. ‘The tin can hold that corner,’ he says. The round tin is still on the paving nearby."
    "The visitor moved Arno's sheet from the patch to the crate."
    :after #("choose-crate")
    :reveal #(#(sheet crate))
    :pattern "slide ?thing onto the crate")

   (Beat "weight-sheet" "weight-sheet" tin
    "You bring the round tin over and set it on the lifted corner of the sheet. The paper settles against the crate. Arno leans close enough to read his word without touching the tin. ‘I can see it,’ he says. Blythe asks you for a very small tap when Sacha finishes, not while they are still speaking."
    "The visitor placed the tin on the sheet."
    :after #("crate-sheet")
    :reveal #(#(tin sheet))
    :pattern "weigh the sheet with ?thing")

   (Beat "crate-listen" "listen-crate" blythe.id
    "Sacha says, ‘The boat is ready.’ You tap the tin after the last word. The sheet gives a little rustle under it, and Arno says, ‘Push!’ Blythe nods before anyone speaks again. ‘I heard the whole line that time, and then I heard his word.’ Arno asks for one more try; he wants the cue just as late."
    "Blythe heard the tin after Sacha's complete line."
    :after #("weight-sheet")
    :pattern "try the tin cue with ?thing")

   (Beat "crate-end" "finish-crate" arno.id
    "Sacha begins again, their voice soft but clear. This time you wait for ‘ready’ before tapping the tin. ‘Push!’ says Arno, and Blythe gives the little boat in the story a lively push with her hand. Arno laughs. His sheet stays on the crate, its corner held by the tin. ‘Again later,’ he says, ‘with that sound.’"
    "Arno used the tin cue with the sheet on the crate."
    :after #("crate-listen")
    :pattern "finish the tin rehearsal with ?thing")

   (Beat "choose-hand" "choose-hand" arno.id
    "Arno holds out both hands. ‘Please give me the sheet. I want to tell you when I'm ready, not wait for the tin.’ Blythe's eyes open wider. ‘A quiet cue? I'll watch for it.’ Sacha asks which hand he will use. Arno lifts his left hand, then points at the sheet. He has chosen, but it is still on the patch."
    "Arno chose to hold the sheet and gave permission to move it."
    :after #("offer-choice")
    :group "sheet-choice"
    :pattern "choose the hand cue with ?thing")

   (Beat "give-sheet" "offer-sheet" sheet
    "You lift the sheet from the patch and offer it to Arno. He takes it by the edges and holds it in his right hand, leaving his left hand free. The paper bends but doesn't fold. ‘I can still see my word,’ he says. Sacha steps beside him to read the first line. The tin remains on the paving."
    "The visitor handed Arno his rehearsal sheet."
    :after #("choose-hand")
    :reveal #(#(sheet arno.id))
    :pattern "offer ?thing to arno")

   (Beat "settle-tin" "settle-tin" tin
    "You roll the tin onto the patch where the sheet lay. It makes one last little clack, then settles. Arno watches it stop before looking back at his sheet. ‘Now I won't knock it with my boot,’ he says. Blythe looks from the tin to his free hand. Sacha waits for him to say he is ready."
    "The visitor moved the tin onto the patch."
    :after #("give-sheet")
    :reveal #(#(tin patch))
    :pattern "roll ?thing onto the patch")

   (Beat "hand-signal" "try-hand" arno.id
    "Sacha says, ‘The boat is ready.’ Arno raises his free hand, waits until Blythe nods, and says, ‘Push!’ Blythe has to watch closely, but she doesn't miss Sacha's last word. ‘I liked having time to see you,’ she says. Arno lowers his hand and holds the sheet a little higher. He asks to try once more."
    "Arno tried a raised hand as his cue."
    :after #("settle-tin")
    :pattern "try the hand cue with ?thing")

   (Beat "hand-end" "finish-hand" arno.id
    "Sacha reads the line again. Arno raises his hand, and Blythe nods. ‘Push!’ he says, with enough force to make Sacha laugh. Blythe gives the boat in the story a small push with her own hand. Arno keeps the sheet in his right hand and waves his left. The round tin stays on the patch, away from his boot."
    "Arno used his hand cue while holding the sheet."
    :after #("hand-signal")
    :pattern "finish the hand rehearsal with ?thing")

   (Beat "audience" "ask-audience" blythe.id
    "‘An audience can help without saying the next word,’ Blythe tells you. ‘I can listen, or I can watch, and I can tell Arno what reached me.’ She puts a finger beside her ear, then beside her eye. ‘Those aren't always the same thing.’ Her warm smile turns toward Arno. ‘I do like a story with a boat in it.’"
    "Blythe described how she likes to listen."
    :pattern "ask ?thing about an audience")

   (Beat "boat-story" "ask-story" arno.id
    "‘The boat won't move at first,’ Arno says. ‘Sacha says it's ready, and I say push. Then it goes.’ He makes a small boat with his hands and sends it across an empty space. ‘I want my word to sound big, even though it's short.’ Blythe offers a very small clap, and he answers with a much larger one."
    "Arno described the word he wants to make big."
    :pattern "ask ?thing about the boat story")

   (Beat "brush-patch" "brush-patch" patch
    "You brush a finger along the edge of the paving patch. The sound is a soft scrape, quite different from the sharp clack of the tin. Arno bends to hear it. ‘That could be the boat on the shore,’ he says, and makes the sound again with his boot. Sacha tries a low voice for the shore; Blythe asks them to keep it for another day."
    "The visitor found a soft sound at the edge of the patch."
    :after #("first-sound")
    :pattern "brush ?thing lightly")

   (Beat "promise-detail" "ask-promise" sacha.id
    "‘Arno asked me for that promise when we started,’ Sacha says. ‘He wanted to know where his words were, even when he wasn't holding them.’ They smile at him. ‘I nearly picked the sheet up without asking. I'm glad I stopped.’ Arno says, ‘It's my sheet. You can ask me.’ Sacha answers, ‘I will.’"
    "Sacha explained why they promised to ask Arno."
    :after #("remember-promise")
    :pattern "ask ?thing about the promise")

   (Beat "first-listening" "ask-first" blythe.id
    "‘At the first clack, I looked at the tin,’ Blythe says. ‘Then Arno spoke and the sheet fell. I didn't hear all of Sacha's line.’ She taps her own ear. ‘That is what happened then. If we try something different, I'll tell you what I notice that time, too.’ Arno thanks her for not pretending she heard every word."
    "Blythe separated what she heard earlier from a later try."
    :after #("hear-clack")
    :pattern "ask ?thing about the first clack")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {sacha.id road.id arno.id road.id blythe.id road.id}
  :props {mat.id home.id
          sheet patch
          tin road.id
          patch road.id
          crate road.id}
  :local {sheet (Entity "feature" "rehearsal sheet" #("sheet")
                 "Arno's rehearsal sheet has a large word written on it.")
          tin (Entity "feature" "round tin" #("tin")
               "A small round tin makes a bright clack when tapped.")
          patch (Entity "feature" "paving patch" #("patch")
                 "A clear patch at the edge of the public path.")
          crate (Entity "feature" "low crate" #("crate")
                 "A low crate with a flat top, brought out for the rehearsal.")}
  :fixtures [mat.id sheet tin patch crate]
  :open-holders {patch "on" crate "on" sheet "on"}
  :aliases {sacha.id #("sacha") arno.id #("arno") blythe.id #("blythe")
            mat.id #("doormat" "mat")}
  :answers {"where is arnos sheet" sheet-place
            "where is the tin" tin-place
            "where is the doormat" mat-place
            "what did arno choose" choice-state
            "what did sacha promise" promise-state
            "what is the cue" cue-state
            "what happened to the rehearsal" rehearsal-state}
  :village v))

(setv common
 #("ask arno about the sound"
   "tap round tin gently"
   "ask blythe what she heard"
   "ask sacha about the mat"
   "remember the promise with sacha"
   "offer the choice to arno"
   "where is arnos sheet"
   "where is the tin"))

(setv walkthroughs
 {"crate-end"
  (+ common
     #("choose the crate with arno"
       "where is arnos sheet"
       "where is the tin"
       "slide rehearsal sheet onto the crate"
       "where is arnos sheet"
       "where is the tin"
       "weigh the sheet with round tin"
       "where is arnos sheet"
       "where is the tin"
       "try the tin cue with blythe"
       "finish the tin rehearsal with arno"))
  "hand-end"
  (+ common
     #("choose the hand cue with arno"
       "where is arnos sheet"
       "where is the tin"
       "offer rehearsal sheet to arno"
       "where is arnos sheet"
       "where is the tin"
       "roll round tin onto the patch"
       "where is arnos sheet"
       "where is the tin"
       "try the hand cue with arno"
       "finish the hand rehearsal with arno"))})

(setv optional-walkthroughs
 {"crate-end"
  (+ common
     #("ask blythe about an audience"
       "ask arno about the boat story"
       "brush paving patch lightly"
       "ask sacha about the promise"
       "ask blythe about the first clack"
       "choose the crate with arno"
       "where is arnos sheet"
       "slide rehearsal sheet onto the crate"
       "where is arnos sheet"
       "where is the tin"
       "weigh the sheet with round tin"
       "where is the tin"
       "try the tin cue with blythe"
       "what is the cue"
       "finish the tin rehearsal with arno"))
  "hand-end"
  (+ common
     #("ask blythe about an audience"
       "ask arno about the boat story"
       "brush paving patch lightly"
       "ask sacha about the promise"
       "choose the hand cue with arno"
       "where is arnos sheet"
       "offer rehearsal sheet to arno"
       "where is arnos sheet"
       "where is the tin"
       "roll round tin onto the patch"
       "where is the tin"
       "ask blythe about the first clack"
       "try the hand cue with arno"
       "what is the cue"
       "finish the hand rehearsal with arno"))})
