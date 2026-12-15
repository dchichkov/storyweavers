(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "meadow-weather-hut-wind-dial-location-marker")
      hut (v.fact "meadow-weather-hut")
      dial (v.fact "meadow-weather-hut-wind-dial")
      road (v.fact "primrose-road")
      bend (v.fact "rose-bend")
      will (v.fact "will-day")
      tari (v.fact "tari-day")
      abel (v.fact "abel-nunn")
      sheet "wind-memory-sheet"
      tray "wind-memory-tray"
      board "wind-memory-board"
      ledge "wind-memory-ledge")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")
             (= (marker.attribute "hue") "cream")))
(assert (and (= (marker.one "owner") hut.id)
             (= (marker.one "kept-at") dial.id)
             (marker.allowed? "shift" will.id)))
(assert (and (= (get hut.fields "access") "staff")
             (= (get dial.fields "access") "staff")
             (= (get dial.fields "setting") "inside")))
(assert (and (= (road.attribute "access") "open")
             (in bend.id (road.targets "joins"))
             (in road.id (bend.targets "joins"))))
(assert (and (= (get will.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "he")
             (= (get abel.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("meadow-weather-hut-wind-dial-location-marker"
                     "meadow-weather-hut"
                     "meadow-weather-hut-wind-dial"
                     "primrose-road"
                     "rose-bend"
                     "will-day"
                     "tari-day"
                     "abel-nunn"))

(defn sketch-place [w]
  (at-item w sheet))

(defn marker-place [w]
  (at-item w marker.id))

(defn sketch-evidence [w]
  (if (in "unfold-sketch" w.story)
    "The sketch has a blue square beside an oval with no color. It does not say what the square is."
    "The folded sketch has not yet been opened."))

(defn memory-state [w]
  (cond
    (in "compare-marker" w.story)
      "Tari first remembered a blue marker. The marker he has now seen is a cream oval; he no longer takes the blue square as proof."
    (in "tari-memory" w.story)
      "Tari remembers a blue marker, but has not yet compared that memory with the marker."
    True
      "Tari has not yet told you what he remembers."))

(defn choice-state [w]
  (cond
    (in "choose-marker" w.story)
      "You chose to show Abel the marker and tell him about its shape."
    (in "choose-sketch" w.story)
      "You chose to show Abel the sketch and tell him about the blue square."
    True
      "You have not chosen what to show Abel."))

(defn abel-view [w]
  (cond
    (in "marker-show" w.story)
      "Abel has seen the cream marker on the ledge."
    (in "sketch-show" w.story)
      "Abel has seen the blue square and the oval on the drawing board."
    (in "set-marker" w.story)
      "The marker is visible on the tray, but you have not yet shown Abel either part of the story."
    (in "bring-marker" w.story)
      "Will has the marker. You have not yet shown Abel either part of the story."
    True
      "You have not yet shown Abel either part of the story."))

(setv story-type
  (connected-story
    "The Blue Square on Tari's Sketch"
    road.id
    "Tari makes a grab for a sheet of paper, but it slides over the paving toward your boot. Will catches one corner with his foot and misses the other. ‘That's the afternoon I meant,’ Tari says. ‘The marker was blue.’ Will shakes his head. Abel waits beside a little drawing board, pencil ready."
    "Catch the sketch, test the two memories, and decide what to show Abel."
    {"marker-end" #("marker-shown" "The cream marker remains on the ledge beside Abel's drawing board.")
     "sketch-end" #("sketch-shown" "Tari's sketch remains open on Abel's drawing board.")}
    #(
      (Beat "catch-sketch" "catch-sketch" tari.id
        "You pin the sheet with your hand before it can slide past. Tari lifts his foot and you smooth the paper onto a shallow tray beside the road. It stays folded, with a corner sticking up. ‘Good catch,’ he says. ‘I made that sketch after the afternoon Will and I are trying to remember. Don't let me tell it all before you've seen it.’"
        "You caught the sketch and placed it on the tray."
        :reveal #(#(sheet tray))
        :pattern "catch the sketch with ?thing")

      (Beat "tari-memory" "tari-memory" tari.id
        "Tari holds up a finger. ‘I remember a blue marker. Will brought it out, and I drew it while the light changed.’ He looks pleased until Will makes a small sound. ‘All right, I remember blue near the marker. I thought it was the marker itself.’ Tari wants Abel to draw the afternoon, not just a little piece of wood."
        "Tari described his memory of blue near the marker."
        :after #("catch-sketch")
        :pattern "hear the blue memory from ?thing")

      (Beat "will-memory" "will-memory" will.id
        "Will rubs his thumb against his sleeve. ‘I remember a cream oval, with no picture on it. I remember bringing it outside, too.’ He smiles at Tari. ‘I'm not saying there wasn't blue. I'm saying I can't see it on the marker in my head.’ He would like Abel to draw the shape he remembers, even if the rest stays uncertain."
        "Will described his memory of a cream oval."
        :after #("tari-memory")
        :pattern "hear the oval memory from ?thing")

      (Beat "unfold-sketch" "unfold-sketch" tari.id
        "You lift the folded corner and open the sheet on the tray. A blue square sits beside an oval drawn with a thin line. The oval has no color in it. Tari leans close enough for his hair to fall forward. ‘There! Blue,’ he says, then stops. The square and the oval are separate. He has written no names beside either shape."
        "The sketch showed a blue square and a separate oval with no color."
        :after #("will-memory")
        :pattern "open the sketch with ?thing")

      (Beat "compare-shapes" "compare-shapes" tari.id
        "You trace the air above the two shapes without touching the paper. The blue square has four corners; the oval has none. Tari turns his head sideways. ‘I was so sure that square was the marker. Perhaps I drew something beside it instead.’ He cannot remember what the square was. Will suggests comparing the oval with the marker itself."
        "Tari noticed that the blue square and the oval are separate."
        :after #("unfold-sketch")
        :pattern "compare the shapes with ?thing")

      (Beat "request-marker" "request-marker" will.id
        "Will listens to your request and nods toward the weather hut. ‘I can bring the marker out for a little while. Let me handle it; it's kept at the Wind Dial inside.’ Tari moves the tray into a clear space on the paving. Will has agreed to fetch the marker, but he has not gone for it yet."
        "Will agreed to bring the marker out himself."
        :after #("compare-shapes")
        :pattern "request the marker from ?thing")

      (Beat "bring-marker" "bring-marker" will.id
        "Will goes into the hut and returns with the light wooden marker in his hand. He holds it close while he comes back to the tray. Tari tries to see around his shoulder, then laughs and steps aside. ‘I can wait another moment.’ Will says he will set it down where everyone can see its face, without covering the sketch."
        "Will brought the actual Wind Dial marker outside."
        :after #("request-marker")
        :reveal #(#(marker.id will.id))
        :pattern "invite ?thing to bring the marker")

      (Beat "set-marker" "set-marker" will.id
        "Will sets the marker on the tray beside the open sketch. The cream wood is oval, with a round edge and a plain face. There is no blue square on it. Tari bends over the tray. ‘Well, that's awkward for my memory,’ he says. Will gives him room to look rather than turning the marker over for him."
        "Will placed the marker on the tray beside the sketch."
        :after #("bring-marker")
        :reveal #(#(marker.id tray))
        :pattern "invite ?thing to set out the marker")

      (Beat "compare-marker" "compare-marker" tari.id
        "You point from the oval on the sketch to the oval on the tray. Tari follows your finger, then looks at the blue square again. ‘I joined two things in my head,’ he says. ‘The square isn't the oval I drew.’ The marker is cream now; the sketch alone cannot prove exactly what color he saw that afternoon. Will nods without claiming otherwise."
        "Tari changed his mind about what the blue square proves."
        :after #("set-marker")
        :pattern "compare the marker with ?thing")

      (Beat "choose-marker" "choose-marker" tari.id
        "You suggest showing Abel the marker and telling him about its oval shape. Tari looks at the blue square for another moment, then agrees. ‘He can draw what he sees, and I can tell him I remembered blue nearby.’ Will offers to move the marker to the ledge. For now it is still on the tray beside the sketch."
        "You chose to show Abel the marker; it has not moved yet."
        :after #("compare-marker")
        :group "telling-choice"
        :pattern "choose the marker with ?thing")

      (Beat "move-marker" "move-marker" will.id
        "Will lifts the marker by its round edge and sets it on the low ledge beside Abel's drawing board. Its cream face is clear against the darker wood. He leaves the sketch on the tray, where Tari can still see both shapes. ‘There,’ Will says. ‘Abel can get a good look without my hand in the way.’"
        "Will moved the marker from the tray to the ledge."
        :after #("choose-marker")
        :reveal #(#(marker.id ledge))
        :pattern "invite ?thing to move the marker")

      (Beat "marker-show" "marker-show" abel.id
        "You point out the marker on the ledge. Abel draws a slow oval on his board and leaves its middle plain. ‘No corners,’ he says, with a quick smile. You tell him Will remembers a cream oval from that afternoon. Tari adds that he remembers blue nearby, although he no longer knows whether it was the marker."
        "Abel saw the marker and heard the oval memory."
        :after #("move-marker")
        :pattern "show the oval to ?thing")

      (Beat "marker-end" "marker-end" abel.id
        "Abel lifts his pencil from the board. ‘I'll leave a little space beside it,’ he says. ‘If either of you remembers what was blue, tell me then.’ Tari tries to fit his thumb over the oval Abel has drawn and finds it too small. Will laughs. The actual marker stays on the ledge, its face visible in the soft light."
        "Abel kept space beside his drawing of the marker."
        :after #("marker-show")
        :pattern "finish the oval drawing with ?thing")

      (Beat "choose-sketch" "choose-sketch" tari.id
        "You suggest showing Abel the sketch and telling him about the blue square. Tari grins. ‘That bit I can actually point to. I just can't give it a name.’ Will agrees to leave the marker on the tray. The sketch is still there too; nobody has moved either object as a result of the choice."
        "You chose to show Abel the sketch; it has not moved yet."
        :after #("compare-marker")
        :group "telling-choice"
        :pattern "choose the sketch with ?thing")

      (Beat "move-sketch" "move-sketch" tari.id
        "You lift the open sketch from the tray and lay it flat on Abel's drawing board. Tari holds one corner while you smooth the old fold. The blue square and the oval face upward. Will leaves the cream marker on the tray. Abel brings his pencil close to the paper, careful not to make a mark on Tari's drawing."
        "You moved the sketch from the tray to the drawing board."
        :after #("choose-sketch")
        :reveal #(#(sheet board))
        :pattern "place the sketch with ?thing")

      (Beat "sketch-show" "sketch-show" abel.id
        "You point to the blue square, then to the separate oval. Abel follows the gap between them with the end of his pencil. ‘Two shapes,’ he says. You tell him Tari remembered blue near the marker, but cannot now name the blue thing. Tari adds that he had first thought the square was the marker itself."
        "Abel saw the separate shapes and heard Tari's blue memory."
        :after #("move-sketch")
        :pattern "show the blue square to ?thing")

      (Beat "sketch-end" "sketch-end" abel.id
        "Abel turns his pencil over and taps the board beside the sketch. ‘I'll draw the square beside the oval, just as you did,’ he tells Tari. ‘I won't put a name on it yet.’ Tari smiles at the little gap between the shapes. The open sketch remains on the board, and the cream marker stays on the tray."
        "Abel decided to draw both shapes without naming the square."
        :after #("sketch-show")
        :pattern "finish the blue drawing with ?thing")

      (Beat "abel-wish" "abel-wish" abel.id
        "Abel taps his pencil against the edge of his drawing board. ‘I'd like one small thing I can draw,’ he says. ‘It needn't tell me everything that happened.’ He has a quiet way of waiting after a question, as if there is room for an answer to arrive slowly. Tari promises him an afternoon; Will raises an eyebrow."
        "Abel asked for one small thing to draw."
        :pattern "ask ?thing what he wants")

      (Beat "tari-light" "tari-light" tari.id
        "‘I remember the light changing,’ Tari says. ‘First I could see my pencil line, then I had to turn the paper toward the window.’ He spreads his fingers. ‘That doesn't tell us what was blue. It's only the part I remember about making the sketch.’ Will says he remembers Tari turning the paper, though not which way the light went."
        "Tari described the light he remembered while drawing."
        :after #("unfold-sketch")
        :pattern "ask ?thing about the light")

      (Beat "will-wood" "will-wood" will.id
        "Will holds out a hand, palm up, to show how the small marker fits. ‘It's light wood, and the edge is round. I can carry it without getting splinters in my hand.’ He doesn't claim that the feel of it can tell them what Tari saw that afternoon. ‘The shape is easier for me to remember than the light.’"
        "Will described the feel and shape of the marker."
        :after #("bring-marker")
        :pattern "ask ?thing about the wood")

      (Beat "tari-pencil" "tari-pencil" tari.id
        "Tari pretends to draw on his palm. ‘I made the oval with one line, then went back for the blue pencil. I thought I'd remember what each part meant without writing it down.’ He gives a short laugh. ‘That was a fine plan for the same afternoon.’ He cannot now name the blue square just from the order he drew it."
        "Tari recalled drawing the oval before using the blue pencil."
        :after #("unfold-sketch")
        :pattern "ask ?thing about the pencil")
      )
    :rooms [road.id bend.id hut.id dial.id]
    :closed [hut.id dial.id]
    :cast {will.id road.id tari.id road.id abel.id road.id}
    :props {marker.id dial.id sheet road.id tray road.id board road.id ledge road.id}
    :local {sheet (Entity "feature" "Tari's sketch" #("sketch" "sheet")
                          "A sheet of paper with a fold across the middle.")
            tray (Entity "feature" "the shallow tray" #("tray")
                         "A shallow tray beside the public road.")
            board (Entity "feature" "the drawing board" #("board")
                          "Abel's drawing board has a flat surface.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                          "A low wooden ledge beside the drawing board.")}
    :fixtures [marker.id sheet tray board ledge]
    :open-holders {tray "on" board "on" ledge "on"}
    :aliases {will.id #("will") tari.id #("tari") abel.id #("abel")
              marker.id #("marker" "wind dial marker")}
    :answers {"where is the sketch" sketch-place
              "where is the marker" marker-place
              "what did the sketch show" sketch-evidence
              "what did tari remember" memory-state
              "what did they choose" choice-state
              "what can abel see" abel-view}
    :village v))

(setv common
  #("ask abel what he wants"
    "where is the sketch"
    "where is the marker"
    "catch the sketch with tari"
    "where is the sketch"
    "hear the blue memory from tari"
    "hear the oval memory from will"
    "what did the sketch show"
    "open the sketch with tari"
    "what did the sketch show"
    "compare the shapes with tari"
    "request the marker from will"
    "where is the marker"
    "invite will to bring the marker"
    "where is the marker"
    "where is the marker"
    "invite will to set out the marker"
    "where is the marker"
    "compare the marker with tari"))

(setv walkthroughs
  {"marker-end"
    (+ common
      #("what did they choose"
        "choose the marker with tari"
        "what did they choose"
        "where is the marker"
        "invite will to move the marker"
        "where is the marker"
        "show the oval to abel"
        "finish the oval drawing with abel"))
   "sketch-end"
    (+ common
      #("what did they choose"
        "choose the sketch with tari"
        "what did they choose"
        "where is the sketch"
        "place the sketch with tari"
        "where is the sketch"
        "show the blue square to abel"
        "finish the blue drawing with abel"))})

(setv optional-walkthroughs
  {"marker-end"
    (+ common
      #("go to rose bend"
        "go to primrose road"
        "ask tari about the light"
        "ask will about the wood"
        "ask tari about the pencil"
        "choose the marker with tari"
        "invite will to move the marker"
        "show the oval to abel"
        "finish the oval drawing with abel"))
   "sketch-end"
    (+ common
      #("ask tari about the pencil"
        "ask tari about the light"
        "ask will about the wood"
        "choose the sketch with tari"
        "place the sketch with tari"
        "show the blue square to abel"
        "finish the blue drawing with abel"))})
