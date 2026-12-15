"A reply that has to cross Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "pond-watch-hut-water-gauge-location-marker")
      hut (v.fact "pond-watch-hut")
      gauge (v.fact "pond-watch-hut-water-gauge")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      street (v.fact "bell-green")
      road (v.fact "copper-way")
      street-access (street.attribute "access")
      june-pronouns (get june.fields "pronouns")
      lew-pronouns (get lew.fields "pronouns")
      shelf "pond-reply-keeper-shelf"
      tray "pond-reply-tray"
      grate "pond-reply-grate"
      stand "pond-reply-stand"
      sheet "pond-reply-question-sheet"
      board "pond-reply-board"
      note "pond-reply-note")

(assert (and (= (marker.one "owner") hut.id)
             (= (marker.one "kept-at") gauge.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (get marker.fields "slot") "shelf")))
(assert (and (marker.allowed? "shift" june.id)
             (marker.allowed? "lend" june.id)))
(assert (and (= (get gauge.fields "access") "public")
             (= (get (get gauge.slots "shelf") "access") "keeper")))
(assert (and (= street-access "open")
             (= june-pronouns "she") (= lew-pronouns "he")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("pond-watch-hut-water-gauge-location-marker"
                     "pond-watch-hut" "pond-watch-hut-water-gauge"
                     "june-cope" "lew-cope" "bell-green" "copper-way"))

(defn marker-place [w]
  (at-item w marker.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn reply-place [w]
  (cond
    (in "carry-reply" w.story) (at-item w note)
    (in "show-reply" w.story) (at-item w board)
    True "Lew has not yet given a reply to June's question."))

(defn lew-heard [w]
  (cond
    (in "read-question" w.story)
      "Lew read the question from the sheet before it slipped into the grate."
    (in "tell-question" w.story)
      "The visitor brought June's question to Lew at Copper Way."
    (in "call-across" w.story)
      "Lew did not hear the question in the earlier clatter."
    True "June has not yet tried to call the question across the road."))

(defn june-plan [w]
  (cond
    (in "choose-display" w.story)
      "June chose the tray and the written question. Choosing did not move the marker."
    (in "choose-walk" w.story)
      "June chose to send the visitor to Lew with the question. Choosing did not move the marker."
    True "June has not yet chosen how to get the question to Lew."))

(defn waiting-place [w]
  (cond
    (or (in "show-reply" w.story) (in "carry-reply" w.story))
      "Lew agreed to wait at the Water Gauge for a short time, then go to the Reed Steps."
    True "Lew has not yet given his answer about where he will wait."))

(setv story-type
  (connected-story
    "June and the Sheet in the Grate"
    street.id
    "A cart rattles over the paving just as June calls to Lew. He is at the end of Copper Way, and his answer is lost in the clatter. June has a folded sheet in her hand and a small tray by the curb. She wants to meet Lew at the Water Gauge, but he had hoped to wait outside. The visitor can help them get a real answer across."
    "Help June get Lew's answer, and see what happens to the Water Gauge marker."
    {"display-end" #("reply-by-display" "The marker remains on the tray. The wet question sheet remains in the grate.")
     "walk-end" #("reply-by-walking" "June has the reply, and the marker is back on its shelf.")}

    #((Beat "call-across" "call-across" june.id
       "June cups a hand beside her mouth. You call with her: ‘Can you wait at the Water Gauge?’ A cart rattles across the paving, and Lew turns with one hand at his ear. He calls something back, but the wheels take that too. June lowers her arm. ‘He knows we're here,’ she says, ‘but I don't know what he said.’ Nothing has changed hands."
       "The first call failed in the clatter."
       :pattern "call across with ?thing")

      (Beat "sort-question" "sort-question" june.id
       "June unfolds one corner of her sheet. ‘I want to meet him at the Water Gauge first. He wanted the Reed Steps, where there's air.’ She doesn't want a wave mistaken for an answer. ‘Please ask whether he'll wait inside for a short time. After that we can go outside together.’ At the junction Lew watches, but can't make out her quiet voice."
       "June gave the visitor a question for Lew."
       :after #("call-across") :pattern "ask ?thing what she needs")

      (Beat "fetch-marker" "fetch-marker" june.id
       "June goes into the hut and returns with the little cream marker from the high keeper shelf at the Water Gauge. Its gray edge is smooth in her hand; both faces are plain. ‘I can shift this,’ she says. ‘It may help him know which place I mean.’ She holds it up, but Lew is still too far away to read a question from it."
       "June shifted the marker from its shelf into her hand."
       :after #("sort-question") :reveal #(#(marker.id june.id))
       :pattern "ask ?thing to fetch the marker")

      (Beat "weigh-routes" "weigh-routes" june.id
       "June sets the folded sheet against her sleeve without letting go. ‘We could write the question large and use the tray. The marker could hold the sheet while Lew reads it.’ You suggest walking to him instead. She smiles. ‘That would take longer, but he could give you an answer in his own words.’ The marker stays in her hand while you consider."
       "June and the visitor considered a display or a walk."
       :after #("fetch-marker") :pattern "weigh the routes with ?thing")

      (Beat "choose-display" "choose-display" june.id
       "You choose the tray. June nods toward the junction, where Lew is watching for a sign from her. ‘I'll write it large. Please help me see whether he can read it from there.’ She keeps the marker in one hand and the folded sheet in the other. The tray is still empty; choosing the display has not put anything on it."
       "June chose the display; both objects remain in her hands."
       :after #("weigh-routes") :group "reply-route"
       :pattern "choose the display with ?thing")

      (Beat "set-marker" "set-marker" june.id
       "June places the cream marker on the near edge of the tray. Its plain face catches the soft light, and the gray trim makes its outline easy to see. ‘That means the Water Gauge to me,’ she says, ‘but he needs the words as well.’ The marker is no longer in her hand. The sheet remains folded against her sleeve."
       "June moved the marker onto the tray."
       :after #("choose-display") :reveal #(#(marker.id tray))
       :pattern "settle the marker with ?thing")

      (Beat "set-sheet" "set-sheet" june.id
       "June writes in large letters: ‘WAIT AT WATER GAUGE FOR A SHORT TIME?’ She slides one corner of the sheet under the marker, leaving most of the words open to the junction. ‘There,’ she says. ‘I think the corner will hold.’ You can see the question from the curb. June asks you to find out what Lew can actually read."
       "June placed the written sheet on the tray."
       :after #("set-marker") :reveal #(#(sheet tray))
       :pattern "raise the question with ?thing")

      (Beat "read-question" "read-question" lew.id
       "At the junction, Lew shades his eyes. ‘Wait at Water Gauge for a short time?’ he reads. ‘Yes, I can do that.’ Before you can answer, a breeze lifts the sheet. Its corner slips out from under the marker, and the sheet slides into the wet grate. Lew's face tightens. ‘June thought that little corner would hold. I saw the question first, though.’"
       "Lew read the question; the sheet slipped into the grate."
       :after #("set-sheet") :reveal #(#(sheet grate))
       :pattern "read the question with ?thing")

      (Beat "show-reply" "show-reply" lew.id
       "Lew writes ‘YES, THEN THE STEPS’ on his small board and sets it on the low stand beside him. The letters face Bell Green. ‘I don't want her to think yes means all afternoon,’ he says. You read the whole answer aloud to him, and he nods. The board stays on the stand, where it can be seen from the junction."
       "Lew displayed his full answer on the board."
       :after #("read-question") :reveal #(#(board stand))
       :pattern "show the answer with ?thing")

      (Beat "display-end" "display-end" june.id
       "You tell June what Lew wrote: yes for a short time, then the steps. She looks toward the junction and gives him a quick wave. ‘Good. I'll meet him inside first.’ Her eyes drop to the grate. The wet sheet is caught below the bars, and the writing has run. She leaves it there for now; the marker remains on the tray."
       "June received Lew's displayed answer."
       :after #("show-reply") :pattern "bring the displayed answer to ?thing")

      (Beat "choose-walk" "choose-walk" june.id
       "You offer to walk to Lew rather than depend on a sheet he may not be able to read. June folds the paper again. ‘Tell him I only need a short wait inside,’ she says. ‘And please bring back what he actually says.’ She still holds the marker. Neither it nor the sheet has moved because of the choice."
       "June chose to send the visitor to Lew."
       :after #("weigh-routes") :group "reply-route"
       :pattern "choose the walk with ?thing")

      (Beat "tell-question" "tell-question" lew.id
       "You find Lew at the Copper Way junction and give him June's question without raising your voice. He looks toward the hut. ‘I thought she wanted me inside for the whole afternoon,’ he says. ‘A short wait is different.’ He wants to go to the Reed Steps afterward, where the air is better. He asks you to wait while he writes that down."
       "Lew heard the question and understood the short wait."
       :after #("choose-walk") :pattern "carry the question to ?thing")

      (Beat "carry-reply" "carry-reply" lew.id
       "Lew writes a short reply and folds it once. ‘Yes for a short time, then the steps. Don't leave out the last bit.’ He gives the note to you rather than calling over the road. His board stays in his hand. You have the note now; June has not yet seen it or moved the marker from her own hand."
       "Lew gave the visitor his reply note."
       :after #("tell-question") :reveal #(#(note "pack"))
       :pattern "receive the reply from ?thing")

      (Beat "deliver-reply" "deliver-reply" june.id
       "You give Lew's folded note to June. She opens it beside the tray, reads the last line twice, and smiles. ‘The steps afterward. I can do that.’ The clatter has passed, but she keeps the note in her hand instead of trying another call. The marker is still in her other hand, and the question sheet is still with her."
       "June received Lew's note."
       :after #("carry-reply") :carry #(note)
       :reveal #(#(note june.id))
       :pattern "deliver the reply to ?thing")

      (Beat "return-marker" "return-marker" june.id
       "June takes the marker back into the hut. You wait outside while she returns it to the high keeper shelf at the Water Gauge. When she comes back, she brushes a little dust from her sleeve. ‘We didn't need to leave it out after all,’ she says. The folded reply stays in her hand, ready for her to show Lew if she has missed a word."
       "June returned the marker to its shelf."
       :after #("deliver-reply") :reveal #(#(marker.id shelf))
       :pattern "return the marker with ?thing")

      (Beat "walk-end" "walk-end" june.id
       "June looks along Bell Green toward Lew. ‘A short time inside, then the steps,’ she says, holding up his note. She starts toward the junction to meet him. The tray is empty, and her question sheet is still folded. The walk took the visitor across the junction and back, but Lew's own words reached her without being swallowed by the wheels."
       "June can meet Lew with his written reply."
       :after #("return-marker") :pattern "finish the walk with ?thing")

      (Beat "shelf-story" "shelf-story" june.id
       "June describes the shelf she went to earlier. ‘It's high, and it's for the keeper's things. The marker was there at the Water Gauge when I went in.’ She holds her hand above her shoulder to show you. ‘It's so light that I nearly missed it against the shelf.’ She laughs quietly at herself, then looks toward the junction again."
       "June described where she found the marker."
       :after #("fetch-marker") :pattern "ask ?thing about the shelf")

      (Beat "paper-story" "paper-story" june.id
       "June says she brought the sheet for a note, not because she expected to make a sign. ‘I folded it small enough for my pocket. Big writing will take nearly the whole side.’ She shows you with two fingers how wide the letters would need to be. ‘Lew's eyes are good, but that's a long way for little words.’"
       "June explained why the writing needed to be large."
       :after #("sort-question") :pattern "ask ?thing about the paper")

      (Beat "steps-story" "steps-story" lew.id
       "Lew points in the direction of the hut. ‘I like the Reed Steps because I can wait outside and watch the light on the stone. The Water Gauge is inside.’ He pushes his glasses up with one finger. ‘I don't mind going in for a little while. I just want June to know why I asked about the steps.’"
       "Lew explained why he likes the steps."
       :after #("call-across") :pattern "ask ?thing about the steps")

      (Beat "noise-story" "noise-story" lew.id
       "Lew gives a small laugh when you ask about the first call. ‘I saw June's hand go up. Then the wheels went over the paving, and all I got was a noise.’ He tried to call back, but he couldn't tell whether she heard him. ‘I didn't want her to think a wave meant yes to a question I hadn't heard.’"
       "Lew described the call he missed earlier."
       :after #("call-across") :pattern "ask ?thing about the noise")

      (Beat "trace-curb" "trace-curb" grate
       "You follow the curb with your eyes to the metal grate. The bars are close together, with a dark space below and damp at the bottom. June's tray stands a little way back from it. From here you can see how a loose sheet might slide along the paving. At the junction a wheel clicks over a stone, then the sound is gone."
       "The visitor noticed the grate beside the curb."
       :after #("call-across") :pattern "trace the curb to ?thing"))

    :rooms [street.id road.id gauge.id]
    :cast {june.id street.id lew.id road.id}
    :props {marker.id shelf
            shelf gauge.id
            tray street.id
            grate street.id
            stand road.id
            sheet june.id
            board lew.id
            note None}
    :local {shelf (Entity "feature" "keeper shelf" #("shelf")
                    "The high shelf at the Water Gauge is for the keeper's things.")
            tray (Entity "feature" "small tray" #("tray")
                    "A small tray stands back from the curb.")
            grate (Entity "feature" "road grate" #("grate")
                     "Close metal bars cover the drain beside the curb.")
            stand (Entity "feature" "low stand" #("stand")
                     "A low stand faces Bell Green at the junction.")
            sheet (Entity "feature" "question sheet" #("sheet" "paper")
                     "A single sheet of paper, folded small.")
            board (Entity "feature" "reply board" #("board")
                     "Lew's small board has room for a few large words.")
            note (Entity "item" "reply note" #("note")
                   "A small folded note from Lew.")}
    :fixtures [marker.id shelf tray grate stand sheet board]
    :open-holders {tray "on" grate "in" stand "on"}
    :aliases {june.id #("june") lew.id #("lew")
              marker.id #("marker" "water gauge marker")}
    :answers {"where is the marker" marker-place
              "where is the question sheet" sheet-place
              "where is lews reply" reply-place
              "what did lew hear" lew-heard
              "what did june choose" june-plan
              "where will lew wait" waiting-place}
    :village v))

(setv common
  #("call across with june"
    "what did lew hear"
    "ask june what she needs"
    "where is the marker"
    "ask june to fetch the marker"
    "where is the marker"
    "weigh the routes with june"))

(setv walkthroughs
  {"display-end"
   (+ common
      #("choose the display with june"
        "what did june choose"
        "where is the marker"
        "settle the marker with june"
        "where is the marker"
        "where is the question sheet"
        "raise the question with june"
        "where is the question sheet"
        "go to copper way"
        "what did lew hear"
        "where is the question sheet"
        "read the question with lew"
        "what did lew hear"
        "where is the question sheet"
        "where is lews reply"
        "show the answer with lew"
        "where is lews reply"
        "where will lew wait"
        "go to bell green"
        "bring the displayed answer to june"))
   "walk-end"
   (+ common
      #("choose the walk with june"
        "what did june choose"
        "go to copper way"
        "carry the question to lew"
        "where is lews reply"
        "receive the reply from lew"
        "where is lews reply"
        "where will lew wait"
        "go to bell green"
        "deliver the reply to june"
        "where is lews reply"
        "where is the marker"
        "return the marker with june"
        "where is the marker"
        "finish the walk with june"))})

(setv optional-walkthroughs
  {"display-end"
   (+ common
      #("ask june about the shelf"
        "ask june about the paper"
        "trace the curb to grate"
        "choose the display with june"
        "settle the marker with june"
        "raise the question with june"
        "go to copper way"
        "ask lew about the steps"
        "ask lew about the noise"
        "read the question with lew"
        "show the answer with lew"
        "go to bell green"
        "bring the displayed answer to june"))
   "walk-end"
   (+ common
      #("ask june about the paper"
        "trace the curb to grate"
        "choose the walk with june"
        "go to copper way"
        "ask lew about the noise"
        "carry the question to lew"
        "receive the reply from lew"
        "ask lew about the steps"
        "go to bell green"
        "deliver the reply to june"
        "return the marker with june"
        "ask june about the shelf"
        "finish the walk with june"))})
