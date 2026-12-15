"An overdue key ring and a sheet on Gravel Cross."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "meg-gray-key-ring")
      meg (v.fact "meg-gray")
      bina (v.fact "bina-gray")
      nia (v.fact "nia-gray")
      home (v.fact "eastgate-27-gravel-cross")
      gravel (v.fact "gravel-cross")
      avenue (v.fact "east-avenue")
      sheet "key-sheet-paper"
      trestle "key-sheet-trestle"
      stone "key-sheet-stone")

(assert (and (= (ring.attribute "base") "steel")
             (= (ring.one "owner") meg.id)))
(assert (and (ring.allowed? "take" meg.id)
             (ring.allowed? "lend" meg.id)
             (ring.allowed? "shift" meg.id)))
(assert (= (get home.fields "access") "family"))
(assert (= #((get meg.fields "pronouns") (get bina.fields "pronouns")
             (get nia.fields "pronouns"))
           #("she" "she" "she")))
(assert (in avenue.id (gravel.targets "joins")))

(setv entry-room gravel.id
      anchor-facts #("meg-gray-key-ring" "meg-gray" "bina-gray" "nia-gray"
                     "eastgate-27-gravel-cross" "gravel-cross" "east-avenue"))

(defn ring-place [w]
  (at-item w ring.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn sheet-history [w]
  (cond
    (in "stone-end" w.story)
      "The sheet fell, was lifted back onto the trestle, and now has a stone on it."
    (in "ring-end" w.story)
      "The sheet fell, was lifted back onto the trestle, and now has the ring on it."
    (in "stone-sheet" w.story)
      "The sheet fell and was lifted back. A stone is holding it on the trestle."
    (in "ring-sheet" w.story)
      "The sheet fell and was lifted back. The ring is holding it on the trestle."
    (in "rescue-sheet" w.story)
      "The sheet fell and was lifted back onto the trestle."
    (in "sheet-falls" w.story)
      "The sheet slipped off the trestle onto the road."
    True
      "The sheet is lifting at one edge. It has not fallen yet."))

(defn meg-wish [w]
  (cond
    (in "hand-back" w.story)
      "Meg has the ring back and can take it home."
    (in "agree-time" w.story)
      "Meg has agreed that Bina can use the ring a little longer, then bring it back."
    (in "ask-time" w.story)
      "You have asked Meg for more time. She has not agreed yet."
    (in "return-choice" w.story)
      "You have offered to return the ring. Meg is waiting for you to hand it to her."
    (in "meet-meg" w.story)
      "Meg wants her ring back for the door at home, but she has heard about the sheet."
    True
      "Nia brought word that Meg wants her ring back for the door at home."))

(defn sheet-weight [w]
  (cond
    (= (.get w.positions ring.id) sheet) "Meg's key ring is on the sheet."
    (= (.get w.positions stone) sheet) "The stone is on the sheet."
    True "Neither the ring nor the stone is on the sheet."))

(defn nia-memory [w]
  (if (in "sheet-falls" w.story)
    "Nia saw the light ring slip when the paper lifted. Bina caught the ring, but the sheet fell."
    "Nia saw the light ring slip when the paper began to lift. Bina caught the ring."))

(setv story-type
  (connected-story
    "Meg's Ring and the Flying Sheet"
    gravel.id
    "A sheet snaps up on a little trestle at Gravel Cross. Nia has just brought word from Meg: she needs her key ring back for the door at home. Bina borrowed it, with Meg's agreement, to hold the sheet while she works. Nia thought the small ring would hold the paper; it slipped, and Bina caught it. Now the sheet is lifting again. Meg is waiting on East Avenue."
    "Help Bina deal with the sheet and Meg's request."
    {"stone-end" #("stone-on-sheet" "The stone holds the sheet while Meg has her ring.")
     "ring-end" #("ring-on-sheet" "The ring holds the sheet for a little longer, with Meg's agreement.")}
    #(
      (Beat "sheet-falls" "watch-sheet-fall" nia.id
        "Nia catches at the lifting corner, but the sheet slides past her hand. It lands on the paved road with a dry clap. Bina holds the little red ring clear of it. ‘I thought that was enough weight,’ Nia says. ‘It looked so steady.’ A breeze turns one edge of the paper, and she bends to keep it from going farther."
        "The sheet fell onto Gravel Cross; Bina kept hold of the ring."
        :reveal #(#(sheet gravel.id))
        :pattern "watch the sheet with ?thing")

      (Beat "rescue-sheet" "rescue-flying-sheet" nia.id
        "You and Nia lift the sheet by its corners and lay it on the trestle again. The paper has a faint smell of paint. Nia keeps a hand on the near edge while Bina steadies the other. ‘Those lines took a long time,’ Nia says. They are still visible, though a corner is now bent. The ring remains in Bina's hand."
        "You and Nia returned the sheet to the trestle."
        :after #("sheet-falls")
        :reveal #(#(sheet trestle))
        :pattern "rescue the sheet with ?thing")

      (Beat "remember-slip" "recall-ring-slip" bina.id
        "Bina remembers Nia setting the ring on the paper. ‘Meg said I could borrow it, and I thought it would do for a minute. Then the edge rose and the ring slid. I caught that, but not the sheet.’ She gives Nia a small smile. ‘We both saw how light it was. We didn't see what the breeze would do.’"
        "Bina described the mistake with the light ring."
        :after #("sheet-falls")
        :pattern "ask ?thing about the slip")

      (Beat "plan-message" "plan-key-message" bina.id
        "Bina looks along the road towards East Avenue. ‘Meg asked for the ring, and I can't leave this sheet to fly about again. Would you carry it to her? You can give it back, or ask if she's willing to wait while we finish.’ Nia offers to keep her hand on the paper. Bina wants to hear Meg's own answer."
        "Bina asked you to carry the ring to Meg."
        :after #("rescue-sheet")
        :pattern "make a plan with ?thing")

      (Beat "borrow-ring" "carry-ring-message" bina.id
        "Bina places Meg's ring in your hand for the walk to East Avenue. The steel is cool and the red finish is dull. ‘Meg lent it to me,’ she says. ‘Please tell her the sheet isn't finished. She can have this back now if she needs it.’ Nia presses the bent corner flat with her palm as you set off."
        "Bina entrusted the ring to you to take to Meg."
        :after #("plan-message")
        :reveal #(#(ring.id "pack"))
        :pattern "carry the ring for ?thing")

      (Beat "meet-meg" "tell-meg-sheet" meg.id
        "Meg listens on East Avenue, her voice soft under the sound of steps. ‘I need my ring for the door at home. I had hoped Bina was done with it.’ She looks at the ring in your hand. ‘Is the sheet still out?’ You tell her what Nia saw and how the paper fell. Meg waits to hear what you suggest."
        "Meg heard about the fallen sheet and asked for her ring."
        :after #("borrow-ring")
        :carry #(ring.id)
        :pattern "tell ?thing about the sheet")

      (Beat "return-choice" "offer-ring-back" meg.id
        "You offer to return the ring now. Meg nods. ‘Yes, please. I can go home when I have it.’ You tell her you will help Bina find another way to hold the sheet. ‘That would be kind,’ she says. For the moment the ring is still in your hand; Meg holds out hers without taking it yet."
        "You offered to return the ring; it has not moved yet."
        :after #("meet-meg")
        :group "key-choice"
        :pattern "offer the ring to ?thing")

      (Beat "hand-back" "return-ring-to-meg" meg.id
        "You place the ring in Meg's hand. She closes her fingers around the cool steel and smiles. ‘Thank you. Tell Bina I hope the lines are still there.’ She stays on East Avenue for a moment while you turn towards Gravel Cross. Bina will have to finish without the ring; Meg has not lent it again."
        "You returned the ring to Meg."
        :after #("return-choice")
        :carry #(ring.id)
        :reveal #(#(ring.id meg.id))
        :pattern "hand the ring to ?thing")

      (Beat "find-stone" "suggest-stone-weight" bina.id
        "Back at the trestle, you tell Bina that Meg has her ring. Nia keeps one hand on the paper and points with the other. A smooth stone lies beside the road. ‘That one stayed when my hat didn't,’ she says. Bina turns it over with her boot. ‘It looks heavier than the ring. Let's try it on the clear corner.’"
        "Bina and Nia chose a stone to try."
        :after #("hand-back")
        :pattern "suggest the stone to ?thing")

      (Beat "stone-sheet" "weight-sheet-with-stone" bina.id
        "You lift the stone onto the clear corner of the sheet. Bina keeps the paper flat while Nia slowly takes her hand away. The corner stays down. ‘There,’ Nia says, then watches through another little breath of wind. The paper shifts only a little under the stone. Bina can reach the painted lines without moving the weight."
        "You put the stone on the sheet."
        :after #("find-stone")
        :reveal #(#(stone sheet))
        :pattern "settle the stone with ?thing")

      (Beat "stone-lines" "finish-lines-by-stone" bina.id
        "Bina bends over the trestle and adds the last short lines to the sheet. Nia watches from the other side, careful not to lean on the damp paint. ‘That corner is bent,’ Bina says, ‘but it hasn't covered the drawing.’ She leaves the stone where you put it. The paper is still flat enough for the lines to dry."
        "Bina finished the lines with the stone holding the sheet."
        :after #("stone-sheet")
        :pattern "finish the lines beside ?thing")

      (Beat "stone-end" "leave-stone-in-place" bina.id
        "Bina lifts her brush clear and looks at Nia. ‘We can let it dry here for a little while.’ Nia points at the bent corner and says it looks like a small sail. Bina laughs. The stone stays on the sheet, and Meg has her ring. You leave the two of them looking at the new lines in the soft light."
        "The stone remains on the sheet; Meg has the ring."
        :after #("stone-lines")
        :pattern "leave the stone with ?thing")

      (Beat "ask-time" "request-more-time" meg.id
        "You ask whether Bina may use the ring a little longer. Meg glances along East Avenue towards Gravel Cross. ‘I do want to get home,’ she says. ‘How much is left?’ You explain that Bina still has a few lines to add, and that Nia is holding the sheet. Meg thinks before answering. The ring stays with you."
        "You asked Meg for more time with her ring."
        :after #("meet-meg")
        :group "key-choice"
        :pattern "ask ?thing for more time")

      (Beat "agree-time" "settle-loan-time" meg.id
        "Meg nods. ‘All right. Bina may use it for the last lines, then bring it back to me. I'll wait here a little longer.’ She points towards Gravel Cross. ‘Please tell her I need it afterward.’ You agree to carry that message with the ring. Meg has changed the time of the loan; she has not handed you another key."
        "Meg agreed to a little more time, with the ring to be returned afterward."
        :after #("ask-time")
        :carry #(ring.id)
        :pattern "settle the time with ?thing")

      (Beat "bring-answer" "bring-loan-answer" bina.id
        "You find Bina and Nia at the trestle and give them Meg's answer. ‘Only the last lines, then back to Meg,’ Bina says. ‘I can do that.’ Nia lifts her hand just enough to show where the ring had rested. The paper begins to rise, and she quickly puts her palm down again. You still have the ring."
        "Bina heard Meg's new time for the loan."
        :after #("agree-time")
        :carry #(ring.id)
        :pattern "bring the answer to ?thing")

      (Beat "ring-sheet" "weight-sheet-with-ring" bina.id
        "You set Meg's ring on the clear part of the sheet. Bina moves it a little farther from the edge, where the paper lies flatter. Nia eases her hand away. This time the near corner stays down, though the far edge still lifts. Bina keeps a hand near that edge and reaches for her brush with the other."
        "You put the actual ring on the sheet; Bina shifted it inward."
        :after #("bring-answer")
        :carry #(ring.id)
        :reveal #(#(ring.id sheet))
        :pattern "settle the ring with ?thing")

      (Beat "ring-lines" "finish-lines-by-ring" nia.id
        "Nia holds the far edge while Bina adds the last lines. ‘I'll watch this end,’ Nia says. She keeps her fingers away from the wet paint and looks up only when Bina lifts the brush. The ring is still on the clear part of the sheet. Bina says she will take it back to Meg when she lifts it."
        "Nia held the far edge while Bina finished the lines."
        :after #("ring-sheet")
        :pattern "hold the far edge with ?thing")

      (Beat "ring-end" "leave-ring-in-place" bina.id
        "Bina gives the last line a moment in the air. ‘I'll leave the ring there while the paint settles, then take it straight to Meg,’ she says. Nia watches the corner, ready to hold it when Bina lifts the ring. The small red ring remains on the sheet for now; Meg is waiting for its return."
        "The ring remains on the sheet for the agreed short wait."
        :after #("ring-lines")
        :pattern "leave the ring with ?thing")

      (Beat "nia-witness" "hear-nia-witness" nia.id
        "Nia shows you with her hands how the corner rose. ‘I saw the ring slide before the paper fell. Bina caught it, and I went after the sheet, but I was too slow.’ She makes a little sound like paper striking the road. ‘I didn't know a breeze that small could move a whole sheet like that.’"
        "Nia described what she saw before the sheet fell."
        :after #("sheet-falls")
        :pattern "hear the story from ?thing")

      (Beat "meg-key" "hear-meg-key" meg.id
        "Meg says the ring is small enough to sit in her hand. ‘The steel is light, and I keep it at home when I'm not using it. Bina asked before borrowing it.’ She smiles at the thought of a key ring serving as a weight for paper. ‘It can do more than one job, though I still need it for the door.’"
        "Meg described her ring and the loan."
        :after #("meet-meg")
        :pattern "hear about the key from ?thing")

      (Beat "bina-wind" "hear-bina-wind" bina.id
        "Bina points towards the open stretch of road. ‘The air came along there and got under the corner. I was watching my lines, not the edge.’ She holds her hands apart to show the width of the sheet. ‘Nia noticed the ring move first. By the time I caught it, the paper was already slipping away.’"
        "Bina described the breeze and what Nia noticed."
        :after #("sheet-falls")
        :pattern "hear about the breeze from ?thing")

      (Beat "nia-lines" "hear-nia-lines" nia.id
        "Nia says the lines on the sheet are for a picture she and Bina have been making. ‘I like the long one best. It goes nearly all the way across.’ She traces its path in the air without touching the paper. ‘Bina said I could choose where that one went. I didn't want the road to keep it.’"
        "Nia explained why the lines matter to her."
        :after #("rescue-sheet")
        :pattern "hear about the lines from ?thing")
     )
    :rooms [gravel.id avenue.id home.id]
    :closed [home.id]
    :cast {meg.id avenue.id bina.id gravel.id nia.id gravel.id}
    :props {ring.id bina.id sheet trestle trestle gravel.id stone gravel.id}
    :local {sheet (Entity "feature" "the painted sheet" #("sheet" "paper")
                    "A broad sheet of paper with painted lines and a bent corner.")
            trestle (Entity "feature" "the small trestle" #("trestle")
                      "A small trestle standing beside the public road.")
            stone (Entity "feature" "the smooth stone" #("stone")
                    "A smooth stone, heavier than the little key ring.")}
    :details {ring.id "Meg's small steel key ring has a dull red finish."
              gravel.id "Gravel Cross is paved, with a gravel edge. A little trestle stands beside the road."
              avenue.id "East Avenue rises away from Gravel Cross. Meg waits here."
              home.id "27 Gravel Cross is a family home."}
    :aliases {meg.id #("meg") bina.id #("bina") nia.id #("nia")
              ring.id #("key ring" "ring")}
    :fixtures [ring.id sheet trestle stone]
    :open-holders {trestle "on" sheet "on"}
    :answers {"where is megs key ring" ring-place
              "where is the sheet" sheet-place
              "what happened to the sheet" sheet-history
              "what does meg want" meg-wish
              "what is on the sheet" sheet-weight
              "what did nia see" nia-memory}
    :village v))

(setv common
  #("watch the sheet with nia"
    "rescue the sheet with nia"
    "make a plan with bina"
    "carry the ring for bina"
    "go to east avenue"
    "tell meg about the sheet"))

(setv walkthroughs
  {"stone-end"
    (+ common
       #("offer the ring to meg"
         "hand the ring to meg"
         "go to gravel cross"
         "suggest the stone to bina"
         "settle the stone with bina"
         "finish the lines beside bina"
         "leave the stone with bina"))
   "ring-end"
    (+ common
       #("ask meg for more time"
         "settle the time with meg"
         "go to gravel cross"
         "bring the answer to bina"
         "settle the ring with bina"
         "hold the far edge with nia"
         "leave the ring with bina"))})

(setv optional-walkthroughs
  {"stone-end"
    (+ common
       #("hear about the key from meg"
         "offer the ring to meg"
         "hand the ring to meg"
         "go to gravel cross"
         "ask bina about the slip"
         "hear the story from nia"
         "hear about the breeze from bina"
         "hear about the lines from nia"
         "suggest the stone to bina"
         "settle the stone with bina"
         "finish the lines beside bina"
         "leave the stone with bina"))})
