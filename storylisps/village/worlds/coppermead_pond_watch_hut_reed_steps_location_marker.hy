"Two errands at Reed Steps, with rain coming."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "pond-watch-hut-reed-steps-location-marker")
      hut (v.fact "pond-watch-hut")
      steps (v.fact "pond-watch-hut-reed-steps")
      street (v.fact "bell-green")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      shelf "reed-rain-keeper-shelf"
      counter "reed-rain-counter"
      ground "reed-rain-ground"
      tray "reed-rain-tray"
      lid "reed-rain-lid"
      sheet "reed-rain-sheet"
      wet "reed-rain-wet-patch")

(assert (and (= (marker.one "owner") hut.id)
             (= (marker.one "kept-at") steps.id)
             (marker.allowed? "shift" june.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "hue") "blue")))
(assert (and (= (get steps.fields "setting") "outside")
             (= (get steps.fields "access") "public")
             (= (get (get steps.slots "shelf") "access") "keeper")))
(assert (and (in street.id (steps.targets "street"))
             (in june.id (hut.targets "stewards"))
             (= (street.attribute "access") "open")))
(assert (and (= (get june.fields "pronouns") "she")
             (= (get lew.fields "pronouns") "he")))

(setv entry-room street.id
      anchor-facts #("pond-watch-hut-reed-steps-location-marker"
                     "pond-watch-hut" "pond-watch-hut-reed-steps"
                     "bell-green" "june-cope" "lew-cope"))

(defn sheet-place [w]
  (cond
    (in "cover-sheet" w.story)
      "Lew's sheet is on the tray, under its lid. The writing is covered and dry."
    (in "save-sheet" w.story)
      "Lew's sheet is on the tray. Its writing is still uncovered."
    (in "marker-rain" w.story)
      "Lew's sheet is on the ground in the wet patch. Some of its writing has run."
    (in "sheet-falls" w.story)
      "Lew's sheet is on the ground, still dry."
    True "Lew's sheet is on the counter, with one edge lifting in the wind."))

(defn marker-place [w]
  (if (in "shift-marker" w.story)
    "The blue wooden marker is on the public counter at Reed Steps."
    "The blue wooden marker is on the high keeper shelf at Reed Steps."))

(defn rain-state [w]
  (cond
    (in "marker-rain" w.story)
      "Rain has reached the ground. The wet patch has spread under Lew's sheet."
    (in "sheet-rain" w.story)
      "Rain has reached the ground. Lew's sheet is covered on the tray."
    (in "deadline" w.story)
      "The cloud is close, but the ground is still dry."
    True "A dark cloud is coming over the hut; the ground is still dry."))

(defn first-errand [w]
  (cond
    (in "choose-marker" w.story)
      "You chose to get the marker out first."
    (in "choose-sheet" w.story)
      "You chose to shelter Lew's sheet first."
    True "You have not chosen which errand comes first."))

(defn lid-place [w]
  (if (in "cover-sheet" w.story)
    "The lid is over the sheet on the tray."
    "The lid is on the counter, beside the tray."))

(defn june-plan [w]
  (cond
    (in "marker-end" w.story)
      "June has set out the marker. The rain caught Lew's sheet on the ground."
    (in "sheet-end" w.story)
      "June will fetch the marker after the rain. Lew's sheet is covered."
    (in "shift-marker" w.story)
      "June has shifted the marker to the counter."
    (in "choose-sheet" w.story)
      "June is waiting while the sheet is sheltered; she has not shifted the marker."
    True "June wants to set out the marker before the rain."))

(setv story-type
  (connected-story
    "June and Lew's Blue Marker"
    street.id
    "A sheet jumps at Lew's face as he tries to hold it against the counter at Reed Steps. June catches one corner, but the other flaps over his glasses. Beyond the hut, a dark cloud moves across the sky. June wants the blue location marker out for a visit; Lew wants his route sheet dry. The first drops are close."
    "Help June and Lew decide which errand to finish before the rain."
    {"marker-end" #("marker-first" "The marker is out, and Lew's wet sheet remains on the ground.")
     "sheet-end" #("sheet-first" "The sheet is covered, and the marker remains on its shelf.")}
    #(
      (Beat "warn" "warn-sheet" june.id
        "‘That corner!’ you say. June catches it between finger and thumb, and the paper stops flapping against Lew's glasses. For a moment all three of you can read the lines he drew. Then a gust lifts the other side. June looks from the paper to the high shelf. ‘We need a hand here before we do anything else.’"
        "June caught one corner while the other lifted."
        :pattern "warn ?thing about the sheet")

      (Beat "sheet-falls" "catch-sheet" lew.id
        "You reach for the lifting edge. Lew lets go, thinking June has the whole sheet, but she only has the corner. The paper twists free and lands on the dry stone beside the counter. ‘Oh. I thought you had it,’ he says. June shakes her head. The sheet lies face up, just beyond the edge of a small tray."
        "Lew let go too soon, and the sheet fell."
        :after #("warn") :reveal #(#(sheet ground))
        :pattern "catch the sheet with ?thing")

      (Beat "deadline" "watch-cloud" june.id
        "June looks up. The cloud has covered the bright strip above the hut, and the first drops are close. ‘I wanted the marker on the counter before our visitor comes,’ she says. Lew points at his sheet. ‘And I wanted the route to be readable when they get here.’ Neither job is done; both want it done before the rain reaches them."
        "June and Lew named the two jobs and their deadline."
        :after #("sheet-falls") :pattern "watch the cloud with ?thing")

      (Beat "marker-info" "discuss-marker" june.id
        "June points to the keeper shelf. ‘The blue oval is the Reed Steps marker. It's plain wood, not a sign with writing on it. I can shift it from the high shelf to the counter.’ She is the hut's steward and has permission to move it. The shelf is out of ordinary reach, and she asks you to leave the marker to her."
        "June explained the marker and offered to shift it herself."
        :after #("deadline") :pattern "ask ?thing about the blue marker")

      (Beat "compare" "weigh-errands" lew.id
        "Lew sets the empty tray square on the counter and touches its loose lid. ‘The sheet will fit under this. I can cover it if you get it off the ground.’ June looks at the shelf again. She can fetch the marker, but the two jobs will take longer than the cloud will wait. Lew says, ‘You choose. We'll do that one first.’"
        "Lew showed how to shelter the sheet and asked for a choice."
        :after #("marker-info") :pattern "weigh the errands with ?thing")

      (Beat "choose-marker" "choose-marker" june.id
        "‘The marker first,’ you say. June nods toward the shelf, but doesn't move yet. Lew looks down at his sheet and presses his lips together. ‘Then it may get wet,’ he says. ‘I still want to see what's left of it afterward.’ The tray and lid remain on the counter; the paper remains on the stone."
        "The visitor chose the marker first; nothing moved yet."
        :after #("compare") :group "first-errand"
        :pattern "choose the marker with ?thing")

      (Beat "shift-marker" "shift-marker" june.id
        "June reaches the high keeper shelf and brings down the small blue oval. She sets the actual wooden marker on the public counter, beside the tray. Its plain face catches the soft light without a shine. ‘There,’ she says, stepping back so you and Lew can see it. The sheet is still on the ground, and the cloud has nearly reached the hut."
        "June shifted the marker from its shelf to the counter."
        :after #("choose-marker") :reveal #(#(marker.id counter))
        :pattern "ask ?thing to set the marker")

      (Beat "turn-marker" "turn-marker" june.id
        "At your suggestion, June turns the oval so its long edge lies along the counter. It stays beside the tray. Lew leans close: the blue face has no arrow or letters, only a smooth, plain surface. ‘I was looking for a picture,’ he admits. June smiles. ‘It's the place we put it that tells us what it is.’"
        "June turned the marker on the counter."
        :after #("shift-marker") :pattern "turn the marker with ?thing")

      (Beat "marker-rain" "wait-marker-rain" lew.id
        "A cold drop hits the stone beside Lew's boot. Then several more hit the sheet, and a dark patch spreads under it. Lew starts forward but stops when the paper sticks to the stone. ‘I should have held that corner,’ he says, watching a blue line soften. The marker stays on the counter; the tray is still empty."
        "Rain reached the sheet on the ground."
        :after #("turn-marker") :reveal #(#(wet ground))
        :pattern "watch the rain reach the sheet with ?thing")

      (Beat "read-wet" "read-wet" lew.id
        "You crouch beside Lew and follow the lines without lifting the wet paper. One turn is still clear; the next has run into a blue blur. ‘That was the bit I wanted to show,’ he says. He doesn't pretend he can read it now. He points instead to the part he can see, leaving the sheet where it lies."
        "Lew found that one turn on his wet sheet had run."
        :after #("marker-rain") :pattern "read the wet sheet with ?thing")

      (Beat "marker-end" "finish-marker" june.id
        "June studies the oval on the counter, then the sheet below, with its lines partly a blur. ‘I can show where the marker belongs,’ she says. Lew points out the one turn he can still read and asks for time to draw the other again later. June gives him the empty tray for that. For now the marker stays visible, and the wet sheet stays on the stone."
        "The marker remains out; the wet sheet remains on the ground."
        :after #("read-wet") :pattern "finish at the marker with ?thing")

      (Beat "choose-sheet" "choose-sheet" lew.id
        "‘The sheet first,’ you say. Lew lets out a breath and looks at the tray. June glances toward the high shelf. ‘Then the marker will have to wait,’ she says. She doesn't fetch it yet, and you haven't lifted the paper. Lew holds the loose lid ready while the first edge of the cloud passes over the hut."
        "The visitor chose the sheet first; nothing moved yet."
        :after #("compare") :group "first-errand"
        :pattern "choose the sheet with ?thing")

      (Beat "save-sheet" "save-sheet" lew.id
        "You lift the sheet by two corners and lay it face up on the tray. The lines are still sharp. Lew keeps a hand close while you ease the last corner flat; he doesn't let go of the lid this time. ‘I can see the turn,’ he says. The paper is off the ground but remains open to the sky."
        "The visitor moved the dry sheet from the ground to the tray."
        :after #("choose-sheet") :reveal #(#(sheet tray))
        :pattern "lift the sheet with ?thing")

      (Beat "cover-sheet" "cover-sheet" lew.id
        "Lew lowers the lid over the sheet and rests it on the tray. The writing disappears beneath it. He presses the lid once at each end, then takes his hands away; it stays in place. ‘Now the wind can have the top, not my drawing.’ June watches the cloud instead of reaching for the shelf. There isn't time for both errands."
        "Lew covered the sheet with the lid."
        :after #("save-sheet") :reveal #(#(lid tray))
        :pattern "cover the sheet with ?thing")

      (Beat "sheet-rain" "wait-sheet-rain" june.id
        "The first drops strike the stone, leaving round dark spots that join into a wet patch. June holds out her hand and feels the rain. On the counter, the lid covers Lew's sheet; the blue marker is still on the high shelf. ‘It can wait until this passes,’ she says. Lew listens to the quick tapping and keeps his hand beside the tray."
        "Rain reached the ground while the sheet was covered."
        :after #("cover-sheet") :reveal #(#(wet ground))
        :pattern "watch the rain reach the ground with ?thing")

      (Beat "empty-counter" "show-empty-counter" lew.id
        "Lew points to the clear space beside the tray. ‘That's where June meant to put the marker.’ He looks up toward the shelf, then back at the covered sheet. ‘I can show the route when the rain stops, but I can't show the marker here yet.’ June nods; she leaves the lid in place and the shelf untouched."
        "Lew noticed the counter space for the marker was still empty."
        :after #("sheet-rain") :pattern "show the empty space with ?thing")

      (Beat "sheet-end" "finish-sheet" lew.id
        "Lew puts a finger on the edge of the lid, then leaves it closed as another drop taps the counter. ‘I'll show the route when it's dry enough to open this,’ he says. June waits beside him. She plans to fetch the marker after the rain; until then the blue oval stays on the shelf and the covered sheet stays on the tray."
        "The sheet remains covered; the marker remains on its shelf."
        :after #("empty-counter") :pattern "finish by the covered sheet with ?thing")

      (Beat "shelf-detail" "ask-shelf" june.id
        "June describes the high shelf as she remembers it before the choice: the small blue marker was kept there, above the public counter. ‘I know where to reach for it,’ she says. The shelf belongs to the hut's keeper space, not to the visitor's errands. She has been clear that she will handle the marker herself."
        "June described the keeper shelf for the marker."
        :after #("marker-info") :pattern "ask ?thing about the shelf")

      (Beat "sheet-detail" "ask-drawing" lew.id
        "Lew describes his drawing from before it fell. ‘The line bends by the pond, then comes back toward the hut. I made that second turn small because I thought I knew it already.’ He taps his glasses. ‘That was not a good way to show it to someone else.’ His account is about what he drew, not a claim about what can be read now."
        "Lew described the route he drew before the sheet fell."
        :after #("compare") :pattern "ask ?thing about the drawing")

      (Beat "fall-detail" "ask-fall" june.id
        "‘I had one corner, not the whole sheet,’ June says of the moment Lew let go. She spreads finger and thumb to show the small bit she caught. ‘I thought he knew. He thought I had more.’ She gives a quick smile toward him. ‘Next time I'll say which corner I've got before either of us lets go.’"
        "June explained what she held when the sheet fell."
        :after #("sheet-falls") :pattern "ask ?thing about the fall")

      (Beat "tray-detail" "ask-tray" lew.id
        "Lew runs a finger along the edge of the counter, away from the tray. ‘I brought the tray and lid for the sheet,’ he says. ‘I meant to put it away after showing the route, but I left the lid beside it while I was pointing.’ He looks at June. ‘I didn't think the wind would get the first look.’"
        "Lew explained why he brought the tray and lid."
        :after #("compare") :pattern "ask ?thing about the tray")
    )
    :rooms [street.id]
    :cast {june.id street.id lew.id street.id}
    :props {marker.id shelf
            shelf street.id counter street.id ground street.id
            tray counter lid counter sheet counter wet None}
    :local
      {shelf (Entity "feature" "the high keeper shelf" #("keeper shelf")
                     "A high shelf at Reed Steps, kept for the hut's keeper.")
       counter (Entity "feature" "the public counter" #("counter")
                       "The public counter at Reed Steps has room for the tray and the small marker.")
       ground (Entity "feature" "the stone ground" #("ground" "stone")
                      "The stone beside the counter is open to the sky.")
       tray (Entity "feature" "the small tray" #("tray")
                    "A shallow tray Lew brought for his route sheet.")
       lid (Entity "feature" "the tray lid" #("lid")
                   "A light lid large enough to cover the tray.")
       sheet (Entity "feature" "Lew's route sheet" #("sheet" "route sheet")
                     "Lew drew a route in blue on this sheet.")
       wet (Entity "feature" "the wet patch" #("wet patch")
                   "Drops have joined into a dark patch on the stone.")}
    :fixtures [marker.id shelf counter ground tray lid sheet wet]
    :open-holders {counter "on" ground "on" tray "on"}
    :holder-covers {tray lid}
    :aliases {june.id #("june") lew.id #("lew") marker.id #("marker" "blue marker")}
    :answers {"where is the sheet" sheet-place
              "where is the marker" marker-place
              "where is the rain" rain-state
              "which errand is first" first-errand
              "where is the lid" lid-place
              "what is june doing" june-plan}
    :village v))

(setv common
  #("warn june about the sheet"
    "where is the sheet"
    "catch the sheet with lew"
    "where is the sheet"
    "watch the cloud with june"
    "ask june about the blue marker"
    "weigh the errands with lew"
    "which errand is first"))

(setv walkthroughs
  {"marker-end"
    (+ common
       #("choose the marker with june"
         "which errand is first"
         "where is the marker"
         "ask june to set the marker"
         "where is the marker"
         "turn the marker with june"
         "where is the rain"
         "where is the sheet"
         "watch the rain reach the sheet with lew"
         "where is the rain"
         "where is the sheet"
         "read the wet sheet with lew"
         "finish at the marker with june"))
   "sheet-end"
    (+ common
       #("choose the sheet with lew"
         "which errand is first"
         "where is the sheet"
         "lift the sheet with lew"
         "where is the sheet"
         "where is the lid"
         "cover the sheet with lew"
         "where is the sheet"
         "where is the lid"
         "where is the rain"
         "watch the rain reach the ground with june"
         "where is the rain"
         "where is the marker"
         "show the empty space with lew"
         "finish by the covered sheet with lew"))})

(setv optional-walkthroughs
  {"marker-end"
    (+ common
       #("ask june about the shelf"
         "ask lew about the drawing"
         "ask june about the fall"
         "ask lew about the tray"
         "choose the marker with june"
         "where is the marker"
         "ask june to set the marker"
         "where is the marker"
         "turn the marker with june"
         "where is the sheet"
         "watch the rain reach the sheet with lew"
         "where is the sheet"
         "read the wet sheet with lew"
         "finish at the marker with june"))
   "sheet-end"
    (+ common
       #("choose the sheet with lew"
         "where is the sheet"
         "lift the sheet with lew"
         "where is the sheet"
         "where is the lid"
         "cover the sheet with lew"
         "where is the lid"
         "watch the rain reach the ground with june"
         "ask june about the shelf"
         "ask lew about the drawing"
         "ask june about the fall"
         "ask lew about the tray"
         "show the empty space with lew"
         "finish by the covered sheet with lew"))})
