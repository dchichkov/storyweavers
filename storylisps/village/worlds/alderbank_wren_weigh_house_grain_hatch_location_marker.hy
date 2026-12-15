"An impossible nine beside the Grain Hatch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "wren-weigh-house-grain-hatch-location-marker")
      house (v.fact "wren-weigh-house")
      hatch (v.fact "wren-weigh-house-grain-hatch")
      close (v.fact "alder-close")
      lane (v.fact "wren-lane")
      ada (v.fact "ada-firth")
      morgan (v.fact "morgan-dill"))

(assert (= (marker.one "owner") house.id))
(assert (= (marker.one "kept-at") hatch.id))
(assert (and (= (marker.attribute "base") "wood")
             (marker.allowed? "shift" ada.id)))
(assert (and (= (get house.fields "access") "staff")
             (= (get hatch.fields "access") "staff")))
(assert (and (= (close.attribute "access") "open")
             (in lane.id (close.targets "joins"))
             (= (get ada.fields "pronouns") "she")
             (= (get morgan.fields "pronouns") "they")))

(setv entry-room close.id
      anchor-facts #("wren-weigh-house-grain-hatch-location-marker"
                     "wren-weigh-house" "wren-weigh-house-grain-hatch"
                     "alder-close" "wren-lane" "ada-firth" "morgan-dill")
      tray "hatch-nine-tray"
      board "hatch-nine-board"
      sample "hatch-nine-sample"
      strip "hatch-nine-strip"
      offcut "hatch-nine-offcut"
      sleeve "hatch-nine-sleeve")

(defn marker-place [w]
  (at-item w marker.id))

(defn strip-state [w]
  (+ (cond
       (in "cut-strip" w.story)
       "The strip has been cut; its short end is separate. It can no longer be used as the whole strip."
       (in "repeat-reading" w.story)
       "The strip is still whole. Its first printed number is five, not zero."
       True
       "The strip is whole; its printed numbers begin at five.")
     " " (at-item w strip)))

(defn measurement-state [w]
  (cond
    (in "measure-marker" w.story)
    "The marker reached from five to nine on the strip: a width of four. The earlier sample reached the same two marks."
    (in "compare-ends" w.story)
    "The sample reached from five to nine. The distance between those marks is four, not nine. The marker has not yet been measured."
    (in "repeat-reading" w.story)
    "The sample reaches the nine, but its other end is at five. No one has worked out the distance yet."
    True
    "Morgan read nine at one end of the sample. The other end has not yet been checked."))

(defn plan-state [w]
  (cond
    (in "finish-cut" w.story)
    "The cut strip and the marker are on the board; the short end of the strip is on the tray."
    (in "seat-marker" w.story)
    "The marker sits beside the cut strip on the board."
    (in "mount-strip" w.story)
    "The cut strip is on the board. The marker is still on the tray."
    (in "cut-strip" w.story)
    "Morgan has cut the strip; the pieces are on the tray. The marker has not been moved."
    (in "choose-cut" w.story)
    "Morgan chose a cut guide. Nothing was moved by that choice."
    (in "finish-fold" w.story)
    "The marker is in the folded sleeve on the tray. The whole strip is on the board."
    (in "park-strip" w.story)
    "The marker is in the sleeve on the tray, and the whole strip is on the board."
    (in "sleeve-marker" w.story)
    "The marker is in the folded sleeve on the tray. The strip has not been moved to the board."
    (in "fold-sleeve" w.story)
    "The sleeve is folded, but the marker is still beside it on the tray."
    (in "choose-fold" w.story)
    "Ada chose a folded sleeve. Nothing was moved by that choice."
    (in "weigh-choices" w.story)
    "The cut guide and the folded sleeve are both possible; neither has been chosen."
    True
    "No plan for a guide or sleeve has been chosen."))

(defn sample-place [w]
  (at-item w sample))

(setv story-type
  (connected-story
    "Ada and the Nine on the Strip" close.id
    "‘Nine?’ Ada holds her fingers apart. The small card on the tray is not nearly nine fingers wide. Morgan has just read it against a paper strip, and now they are looking at the number again. The tray is on Alder Close, outside the Wren Weigh House. Ada wants to make a place for the Grain Hatch marker while she checks it. Morgan wants to know why their familiar way of measuring has given an answer so unusual."
    "Find the source of the nine, then help Ada and Morgan make a place for the marker."
    {"finish-cut" #("cut-guide" "The marker rests beside the short guide. The rest of the strip is separate on the tray.")
     "finish-fold" #("folded-sleeve" "The marker rests in its folded sleeve. The whole strip remains on the board.")}
    #(
      (Beat "point-reading" "point-reading" morgan.id
        "Morgan taps the nine with one finger. ‘I saw the end there and said nine. I was so sure that I didn't even look at the other end.’ Ada holds the little card up against her hand. ‘It looks about as wide as the hatch marker. Nine of anything this small still sounds wrong.’ Morgan sets the card back beside the strip and asks you to try the reading yourself."
        "Morgan identified the number they read."
        :pattern "point out the reading to ?thing")

      (Beat "repeat-reading" "repeat-reading" strip
        "You line up the card with the first printed mark on the strip. Its far edge meets nine, just as Morgan said. Ada leans close enough for her shadow to cross the tray. ‘There it is. Nine.’ Then she points to the near edge. The strip doesn't start at zero: the first number on it is five. Morgan lets out a short breath and looks again."
        "The repeated reading put the card between five and nine."
        :after #("point-reading")
        :pattern "repeat the reading with ?thing")

      (Beat "compare-ends" "compare-ends" morgan.id
        "You ask Morgan to count the spaces between the two ends, rather than read only the far number. ‘Five to six, seven, eight, nine. Four.’ They smile at Ada. ‘I gave you the number at the end, not the width.’ Ada laughs. ‘I was ready to make something more than twice as wide as I needed.’ The strip is still whole, and the card is still on the tray."
        "Morgan found a width of four between the marks."
        :after #("repeat-reading")
        :pattern "compare the ends with ?thing")

      (Beat "ask-marker" "ask-marker" ada.id
        "Ada points toward the weigh house. ‘The Grain Hatch marker is a little wooden tag, cream with a gray edge. Its faces are plain. I want somewhere to set it while I look it over, without writing on it.’ She glances at the card. ‘If it's about this width, perhaps we can use what we've learned. I'll bring the marker out; the hatch itself is inside.’"
        "Ada wants a place for the plain wooden marker."
        :after #("compare-ends")
        :pattern "ask ?thing about the hatch marker")

      (Beat "bring-marker" "bring-marker" ada.id
        "Ada goes into the weigh house and returns with the marker in her hand. The oval is small and light, with a smooth cream face and a gray edge. She turns it once in the soft light, then closes her fingers around it. ‘I can shift this one,’ she says. ‘Let's keep the face plain.’ Morgan clears a little space on the tray for her."
        "Ada brought the marker out from the Grain Hatch."
        :after #("ask-marker")
        :reveal #(#(marker.id ada.id))
        :pattern "invite ?thing to bring the marker")

      (Beat "lay-marker" "lay-marker" ada.id
        "Ada opens her hand and sets the marker on the tray, beside the sample card. For a moment the two almost hide each other: one is oval, one has straight corners, but their widths look close. Morgan bends to see the edges. ‘Close isn't a number,’ they say, softly. Ada moves her hand away, leaving the marker where you can compare it with the strip."
        "Ada placed the marker on the tray."
        :after #("bring-marker")
        :reveal #(#(marker.id tray))
        :pattern "lay out the marker with ?thing")

      (Beat "measure-marker" "measure-marker" marker.id
        "You place the widest part of the marker in line with the five on the strip. The opposite edge reaches nine. Morgan starts to say the old answer, stops, and counts the spaces aloud instead. Four. Ada puts her finger next to the five so they can both see where the count began. ‘The card was a good guess,’ she says. ‘The nine wasn't.’ Neither face of the marker has been marked."
        "The marker measured four between five and nine."
        :after #("lay-marker")
        :pattern "measure ?thing against the strip")

      (Beat "weigh-choices" "weigh-choices" ada.id
        "Ada wants a place that will hold the marker while she checks it. Morgan offers to cut the useful length from the strip and set it on the board as a guide. The cut would leave a short end and spoil the whole strip for a longer measurement. Ada suggests folding a paper sleeve instead; the marker could sit in it, and the strip would stay whole. Both wait for your choice."
        "Ada and Morgan offered a cut guide and a folded sleeve."
        :after #("measure-marker")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-cut" "choose-cut" morgan.id
        "You choose Morgan's cut guide. They put a finger on the five and another on the nine, keeping the two marks in sight. ‘A short guide will be quick to use,’ they say. Ada nods, but asks to keep the loose end as well. No one has cut the strip yet, and the marker remains on the tray. Morgan waits for you to show where the cut should go."
        "The cut guide was chosen; nothing moved."
        :after #("weigh-choices") :group "hatch-plan"
        :pattern "choose a cut guide with ?thing")

      (Beat "cut-strip" "cut-strip" morgan.id
        "You point just beyond the nine, and Morgan cuts the paper strip there. The useful section still shows five through nine; the short end falls onto the tray. Morgan reaches for it with a quick ‘Oh.’ They had expected to keep a longer strip too, but the end left over is too short for that. Ada keeps it on the tray rather than letting it blow away."
        "Morgan cut the strip, leaving a short separate end."
        :after #("choose-cut")
        :reveal #(#(offcut tray))
        :pattern "cut the strip with ?thing")

      (Beat "mount-strip" "mount-strip" morgan.id
        "Morgan moves the cut strip onto the board and presses it flat. You hold one end while they line the printed marks up with the board's edge. The five and nine remain visible, with the four spaces between them. ‘This will do for this width,’ Morgan says. They look back at the small end on the tray. ‘I'll need another strip for anything longer.’"
        "Morgan placed the cut strip on the board."
        :after #("cut-strip")
        :reveal #(#(strip board))
        :pattern "mount the strip with ?thing")

      (Beat "seat-marker" "seat-marker" marker.id
        "You lift the marker from the tray and place it on the board beside the cut strip, its widest part between the five and the nine. The curved ends stop within the two marks. Ada runs a finger along the board beside it, not across the cream face. ‘That's the place I wanted,’ she says. The short paper end is still on the tray, separate from the guide."
        "The marker was placed beside the cut guide."
        :after #("mount-strip")
        :reveal #(#(marker.id board))
        :pattern "seat ?thing in the guide")

      (Beat "finish-cut" "finish-cut" morgan.id
        "Morgan looks from the marker to the two ends of the guide. ‘Four spaces, even though the last number says nine.’ Ada smiles and checks the plain face in the light. The marker stays on the board while she looks. Morgan picks up the short paper end, turns it over, then sets it back on the tray. ‘I can still use that for a note.’"
        "The marker remains on the board beside the cut guide."
        :after #("seat-marker")
        :pattern "finish the cut guide with ?thing")

      (Beat "choose-fold" "choose-fold" ada.id
        "You choose Ada's folded sleeve. She draws the spare paper toward her but doesn't fold it yet. ‘It won't give us a printed guide,’ she says, ‘but it can hold the marker while I look at it.’ Morgan likes keeping the whole strip for another measurement. Ada points to the clear side of the tray; the marker and the strip are still where they were."
        "The folded sleeve was chosen; nothing moved."
        :after #("weigh-choices") :group "hatch-plan"
        :pattern "choose a folded sleeve with ?thing")

      (Beat "fold-sleeve" "fold-sleeve" ada.id
        "Ada folds the spare paper up at each side, making a shallow sleeve on the tray. You hold a corner while she presses the second fold with her thumb. She tests the space between the folds against the four spaces on the strip, then opens the middle a little wider for the oval ends. ‘There. I haven't put the marker in yet.’ Morgan keeps the strip flat."
        "Ada folded the paper sleeve on the tray."
        :after #("choose-fold")
        :pattern "fold the sleeve with ?thing")

      (Beat "sleeve-marker" "sleeve-marker" marker.id
        "You lift the marker and slip it into the folded sleeve. Its cream face remains visible between the paper sides, and its gray edge rests against one fold. Ada watches without touching it. ‘I can see both ends,’ she says. Morgan checks that the paper isn't folded over the face. The sleeve stays on the tray, and the strip is still beside it."
        "The marker was placed in the sleeve on the tray."
        :after #("fold-sleeve")
        :reveal #(#(marker.id sleeve))
        :pattern "slip ?thing into the sleeve")

      (Beat "park-strip" "park-strip" ada.id
        "Ada lifts the whole strip from the tray and lays it on the board, away from the folded sleeve. She keeps the printed side up. Morgan reaches across to straighten the end, then stops and asks her first. ‘Please,’ she says, and they line it up along the board. The marker stays in its paper sleeve, where its plain face can still be seen."
        "Ada moved the whole strip to the board."
        :after #("sleeve-marker")
        :reveal #(#(strip board))
        :pattern "park the strip with ?thing")

      (Beat "finish-fold" "finish-fold" ada.id
        "Ada bends over the sleeve and turns the tray a little toward the light. The marker stays inside, its face open to view. ‘This will hold it while I check,’ she says. Morgan points to the whole strip on the board. ‘And next time I'll start by looking at both ends.’ Ada laughs. ‘I'll listen for the spaces, not just the last number.’"
        "The marker in its sleeve remains on the tray."
        :after #("park-strip")
        :pattern "finish the folded sleeve with ?thing")

      (Beat "slide-sample" "slide-sample" sample
        "You slide the sample card from the tray onto the board. Morgan sets it straight with one corner near the edge. ‘Now we can see how much room the marker needs without the card getting in the way.’ The card is still available for comparison; moving it hasn't changed the strip or the marker. Ada follows the card with her eyes and leaves the tray clear."
        "The sample card was moved to the board."
        :after #("compare-ends")
        :reveal #(#(sample board))
        :pattern "slide ?thing aside")

      (Beat "first-reading" "first-reading" morgan.id
        "Morgan holds up a finger. ‘I did see nine. That part was true. I didn't notice that the near end was at five, and I called the number a width.’ They smile at Ada. ‘You didn't have to take my word for it.’ Ada says the card looked wrong in her hand, but she needed the two ends on the strip to show her why."
        "Morgan described the earlier reading and its mistake."
        :after #("compare-ends")
        :pattern "ask ?thing about the first reading")

      (Beat "plain-face" "plain-face" ada.id
        "Ada holds her hand above the tray, leaving room for you to see. ‘The faces of the marker are plain. I don't want to write the measurement on the wood just to remember it for today.’ Morgan suggests keeping the number on paper instead. Ada likes that: a paper guide or sleeve can be changed without changing the marker. She looks at its rounded edge and smiles."
        "Ada wants the faces of the marker left plain."
        :after #("lay-marker")
        :pattern "ask ?thing about the plain face")
    )
    :rooms [close.id lane.id house.id hatch.id]
    :closed [house.id hatch.id]
    :cast {ada.id close.id morgan.id close.id}
    :props {marker.id hatch.id
            tray close.id
            board close.id
            sample tray
            strip tray
            offcut None
            sleeve tray}
    :local {
      tray (Entity "feature" "the shallow tray" #("tray")
        "A shallow tray with room for small things.")
      board (Entity "feature" "the wooden board" #("board" "guide")
        "A flat wooden board set beside the tray.")
      sample (Entity "feature" "the sample card" #("sample" "card")
        "A small card with straight edges.")
      strip (Entity "feature" "the paper strip" #("strip")
        "A paper strip with printed numbers beginning at five.")
      offcut (Entity "feature" "the short paper end" #("short end" "offcut")
        "A short end of the paper strip.")
      sleeve (Entity "feature" "the paper sleeve" #("sleeve")
        "Spare paper for a small sleeve.")
    }
    :details {marker.id "A small, light wooden oval with a cream face and a gray edge. Its faces are plain."}
    :aliases {ada.id #("ada") morgan.id #("morgan")
              marker.id #("hatch marker" "marker")}
    :fixtures [marker.id tray board sample strip offcut sleeve]
    :open-holders {tray "on" board "on" sleeve "in"}
    :answers {
      "where is the hatch marker" marker-place
      "what is left of the strip" strip-state
      "what did the measurement show" measurement-state
      "what has been chosen" plan-state
      "where is the sample card" sample-place}
    :village v))

(setv status #("where is the hatch marker?" "what is left of the strip?"
               "what has been chosen?")
      beginning (+ #("point out the reading to morgan"
                    "repeat the reading with the strip"
                    "compare the ends with morgan")
                   status)
      common (+ beginning
                #("ask ada about the hatch marker"
                  "invite ada to bring the marker")
                status
                #("lay out the marker with ada")
                status
                #("measure the hatch marker against the strip"
                  "what did the measurement show?"
                  "weigh the choices with ada")
                status)
      cut-route (+ #("choose a cut guide with morgan")
                   status
                   #("cut the strip with morgan")
                   status
                   #("mount the strip with morgan")
                   status
                   #("seat the hatch marker in the guide")
                   status
                   #("finish the cut guide with morgan"))
      fold-route (+ #("choose a folded sleeve with ada")
                    status
                    #("fold the sleeve with ada")
                    status
                    #("slip the hatch marker into the sleeve")
                    status
                    #("park the strip with ada")
                    status
                    #("finish the folded sleeve with ada"))
      longer (+ beginning
                #("go to wren lane"
                  "go to alder close"
                  "slide the sample aside"
                  "where is the sample card?"
                  "ask morgan about the first reading"
                  "ask ada about the hatch marker"
                  "invite ada to bring the marker")
                status
                #("lay out the marker with ada")
                status
                #("ask ada about the plain face"
                  "measure the hatch marker against the strip"
                  "what did the measurement show?"
                  "weigh the choices with ada")
                status))

(setv walkthroughs
  {"finish-cut" (+ common cut-route)
   "finish-fold" (+ common fold-route)}
  optional-walkthroughs
  {"finish-cut" (+ longer cut-route)
   "finish-fold" (+ longer fold-route)})
