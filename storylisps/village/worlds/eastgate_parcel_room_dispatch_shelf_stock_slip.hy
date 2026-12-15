(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      slip (v.fact "eastgate-parcel-room-dispatch-shelf-stock-slip")
      room (v.fact "eastgate-parcel-room")
      shelf (v.fact "eastgate-parcel-room-dispatch-shelf")
      street (v.fact "east-avenue")
      reem (v.fact "reem-moss")
      enzo (v.fact "enzo-lane"))

(assert (= (get reem.fields "pronouns") "she"))
(assert (= (get enzo.fields "pronouns") "he"))
(assert (and (= (get slip.fields "count") 6)
             (= (slip.attribute "base") "paper")
             (= (slip.one "owner") room.id)
             (slip.allowed? "shift" reem.id)))
(assert (and (= (street.attribute "access") "open")
             (= (room.one "street") street.id)))
(assert (and (= (get shelf.fields "setting") "inside")
             (= (shelf.one "building") room.id)
             (= (slip.one "kept-at") shelf.id)
             (in reem.id (room.targets "stewards"))))

(setv entry-room street.id
      anchor-facts #("eastgate-parcel-room-dispatch-shelf-stock-slip"
                     "eastgate-parcel-room" "eastgate-parcel-room-dispatch-shelf"
                     "east-avenue" "reem-moss" "enzo-lane")
      parcel "parcel-wind-parcel"
      wrapper "parcel-wind-wrapper"
      strip "parcel-wind-strip"
      board "parcel-wind-board"
      tray "parcel-wind-tray"
      patch "parcel-wind-patch")

(defn parcel-place [w] (at-item w parcel))
(defn slip-place [w] (at-item w slip.id))
(defn wrapper-place [w] (at-item w wrapper))

(defn strip-state [w]
  (cond
    (in "read-strip" w.story)
      "The strip said one parcel. A gust carried it into the drain; it is no longer here to inspect."
    (in "lift-wrapper" w.story)
      "The small strip is on the tray. Its words are visible."
    True
      "No strip has been found yet."))

(defn enzo-count [w]
  (cond
    (in "read-strip" w.story)
      "Enzo first counted two ends as two parcels. Later he saw the strip say one parcel before it blew away."
    (in "count-ends" w.story)
      "Enzo counted two ends as two parcels. He has not seen a strip yet."
    True
      "Enzo has not yet explained what he counted."))

(defn plan-state [w]
  (cond
    (in "tray-choice" w.story)
      (+ "Reem chose the tray for the parcel and the board for the slip. "
         (parcel-place w) " " (slip-place w))
    (in "board-choice" w.story)
      (+ "Reem chose the board for the parcel and wants to keep the slip in her hand. "
         (parcel-place w) " " (slip-place w))
    (in "discuss" w.story)
      "Reem has described two places, but has not chosen either."
    True
      "Reem has not yet settled on a place for the parcel."))

(setv story-type
  (connected-story
    "Reem and the Two Folded Ends"
    street.id
    "A small parcel begins to slide off a board outside the Eastgate Parcel Room. Enzo catches one end, then stops. ‘Two!’ he says, looking at the folded paper. Reem has a red stock slip in her hand and a worried look on her face. The board tilts toward the curb; a shallow tray stands nearby on East Avenue."
    "Help Reem find out what Enzo counted, then make a place for the parcel and her slip."
    {"tray-end" #("parcel-on-tray" "The parcel rests on the tray, and the red slip is visible on the board.")
     "board-end" #("parcel-on-board" "The parcel rests on the board, while Reem keeps the slip in her hand.")}
    #(
      (Beat "count-ends" "count-folded-ends" enzo.id
        "You point to the sliding parcel before Enzo can reach for the other end. He holds still. ‘I saw two ends and thought there were two parcels,’ he says. ‘Now I can't see where one would stop and the other begin.’ Reem looks from his hand to the curb. ‘Let's get it off that tilted board first,’ she says."
        "Enzo explained why he counted two ends."
        :pattern "question the folded ends with ?thing")

      (Beat "steady" "steady-parcel" reem.id
        "At Reem's nod, you lift the parcel from the tilted board and set it on a clear patch of pavement. The paper gives a little dry rustle. Enzo lets go only when it is down. ‘That's better,’ he says, opening and closing his hand. The white wrapper is still around the parcel, and the board is empty."
        "The visitor moved the parcel from the board to the patch."
        :after #("count-ends") :reveal #(#(parcel patch))
        :pattern "steady the parcel with ?thing")

      (Beat "slip-story" "hear-slip-story" reem.id
        "Reem opens her hand just enough for you to see the small red slip. ‘The shelf count is six,’ she says softly. ‘This is the stock slip, not a label for this parcel. I brought it out while I was checking.’ The slip has a plain face. She keeps hold of it while Enzo looks at the two folded ends."
        "Reem distinguished the stock slip from a parcel label."
        :after #("steady") :pattern "hear about the slip from ?thing")

      (Beat "lift-wrapper" "lift-parcel-wrapper" reem.id
        "You lift the loose edge of the wrapper while Reem steadies the parcel. A narrow paper strip slips out. You catch it against the tray and lay it there, where the light reaches it. Enzo bends close, but keeps his hand back. The wrapper still lies around the parcel; the little strip is separate from it."
        "The visitor found a strip and placed it on the tray."
        :after #("slip-story") :reveal #(#(strip tray))
        :pattern "lift the wrapper with ?thing")

      (Beat "read-strip" "read-paper-strip" enzo.id
        "‘One parcel,’ you read. Enzo sees the same two words and gives a short laugh. Before either of you can press the strip down, a gust takes it across the pavement and through the drain cover. He reaches too late. ‘I wanted to show Reem that,’ he says. She heard you both, but cannot see the strip now."
        "The strip said one parcel, then blew into the drain."
        :after #("lift-wrapper") :reveal #(#(strip None))
        :pattern "read the strip with ?thing")

      (Beat "test-fold" "test-parcel-fold" reem.id
        "Reem follows the wrapper with a finger, from one folded end to the other. The paper goes all the way around the same parcel. ‘I thought Enzo might have seen a second parcel under it,’ she says. ‘I don't think so now.’ Enzo nods. ‘I counted the ends, not what was between them.’ Neither moves the parcel."
        "Reem checked the continuous wrapper and changed her mind."
        :after #("read-strip") :pattern "test the fold with ?thing")

      (Beat "discuss" "weigh-parcel-places" reem.id
        "Reem looks at the empty board and the shallow tray. ‘We can leave the wrapper on and put the parcel on the tray. I could set the slip on the board beside it. Or we can use the board for the parcel, set the wrapper aside, and I'll keep the slip.’ Enzo wants the two papers apart. Reem asks which arrangement you favor."
        "Reem offered two different arrangements."
        :after #("test-fold") :pattern "weigh the places with ?thing")

      (Beat "tray-choice" "choose-tray-plan" reem.id
        "You point to the tray. Reem follows your finger and smiles. ‘All right. The parcel can rest there with its wrapper on, and the slip can go on the board.’ Enzo turns the tray so its broad side faces you. The parcel is still on the pavement and Reem still holds the slip; the choice has not moved either."
        "Reem chose the tray arrangement without moving the parcel or slip."
        :after #("discuss") :group "parcel-place-choice"
        :pattern "choose the tray plan with ?thing")

      (Beat "tray-parcel" "set-parcel-on-tray" enzo.id
        "You and Enzo lift the parcel by its sides and settle it in the shallow tray. Its wrapper stays around it. Enzo lets the tray stop rocking before he takes his hands away. ‘One parcel,’ he says, with a little smile. The patch is clear, though the board still has no slip on it."
        "The visitor and Enzo moved the parcel onto the tray."
        :after #("tray-choice") :reveal #(#(parcel tray))
        :pattern "settle the parcel with ?thing")

      (Beat "tray-slip" "lay-slip-on-board" reem.id
        "Reem places the red stock slip flat on the empty board. Its plain paper is easy to tell from the white wrapper across the tray. She lays it near the middle, away from the tilted edge. ‘I can see both now,’ she says. Enzo looks at the board and then at the parcel, counting with a finger this time."
        "Reem moved the stock slip from her hand to the board."
        :after #("tray-parcel") :reveal #(#(slip.id board))
        :pattern "place the slip with ?thing")

      (Beat "tray-fold" "tuck-tray-fold" enzo.id
        "You tuck the loose edge of the wrapper back around the parcel while Enzo holds the tray steady. It makes a crisp little sound. He starts to say ‘two’ again, then stops and laughs at himself. Reem leaves the red slip where she can see it. The parcel stays on the tray; nothing is hidden under the slip."
        "The wrapper was tucked around the parcel on the tray."
        :after #("tray-slip") :pattern "tuck the loose edge with ?thing")

      (Beat "tray-end" "finish-tray-arrangement" reem.id
        "Reem rests one hand against the board and gives the tray a last look. ‘I can take the slip back when I'm ready,’ she says. Enzo points at the single parcel rather than its ends. ‘And I can stop counting folds.’ The breeze moves his sleeve, but the wrapper stays tucked and the slip remains on the board."
        "The tray arrangement is complete."
        :after #("tray-fold") :pattern "finish the tray arrangement with ?thing")

      (Beat "board-choice" "choose-board-plan" reem.id
        "You point to the board. ‘I'd rather see the parcel without that loose wrapper,’ you say. Reem agrees to keep the red slip in her own hand while you set the wrapper aside. Enzo presses the board level against the pavement. The parcel has not moved yet, and the wrapper still goes around it."
        "Reem chose the board arrangement without moving the parcel or wrapper."
        :after #("discuss") :group "parcel-place-choice"
        :pattern "choose the board plan with ?thing")

      (Beat "board-parcel" "set-parcel-on-board" enzo.id
        "Enzo holds the board level while you lift the parcel onto its middle. The white wrapper comes with it, its loose edge hanging over one side. ‘That's not going to slide toward the curb now,’ he says. He keeps his hand on the board until you have let go. Reem watches with the red slip in her hand."
        "The visitor moved the parcel from the patch to the board."
        :after #("board-choice") :reveal #(#(parcel board))
        :pattern "center the parcel with ?thing")

      (Beat "board-wrapper" "set-wrapper-aside" reem.id
        "You open the wrapper and slide it clear of the parcel. Reem holds the board steady with her free hand while you lay the white paper on the clear patch. Blue string crosses the parcel beneath it. ‘There's the whole thing,’ Enzo says. The red stock slip stays in Reem's other hand, away from the wrapper."
        "The visitor moved the wrapper from the parcel to the patch."
        :after #("board-parcel") :reveal #(#(wrapper patch))
        :pattern "spread the wrapper with ?thing")

      (Beat "board-view" "view-parcel-string" enzo.id
        "Enzo follows the blue string with his eyes. It goes around one parcel, not between two. ‘I was in a great hurry to help that I gave each end a parcel of its own,’ he says. You hold one corner of the board while he looks. Reem keeps the slip in her hand and lets him take his time."
        "Enzo checked the string around the parcel with no wrapper."
        :after #("board-wrapper") :pattern "trace the string with ?thing")

      (Beat "board-end" "finish-board-arrangement" reem.id
        "Reem lifts her hand with the red slip in it. ‘I'll keep this with me for now,’ she says. The parcel sits in the middle of the level board, its blue string visible. The white wrapper lies separately on the patch. Enzo lets go of the board, waits a moment, and is pleased when nothing slides."
        "The board arrangement is complete."
        :after #("board-view") :pattern "finish the board arrangement with ?thing")

      (Beat "ends-memory" "recall-first-count" enzo.id
        "‘I saw one folded end on each side,’ Enzo says. ‘I called them two before I looked between them.’ He makes two small shapes in the air with his fingers, then brings his hands together. ‘I wasn't trying to count the stock on Reem's shelf. I was only looking at the paper in front of me.’"
        "Enzo explained his first count."
        :after #("count-ends") :pattern "ask ?thing about his first count")

      (Beat "shelf-detail" "hear-shelf-detail" reem.id
        "‘The slip belongs with the Dispatch Shelf inside,’ Reem says. ‘I can shift it when I need to work with it. The shelf itself is high, so I brought the slip out rather than asking you to reach for it.’ She speaks of the shelf, not a new count. The soft clock sound comes from the open front of the Parcel Room."
        "Reem explained where the slip is kept and why she brought it out."
        :after #("slip-story") :pattern "ask ?thing about the shelf")

      (Beat "strip-memory" "recall-lost-strip" enzo.id
        "Enzo points toward the drain. ‘I saw one parcel on that strip before it went through the drain cover. Reem heard us read it, but she didn't get a look at it.’ He crouches for a moment, then stands again. ‘I can't see it down there now. The words I remember aren't the strip itself.’"
        "Enzo separated his memory of the strip from what is visible now."
        :after #("read-strip") :pattern "ask ?thing about the lost strip")

      (Beat "six-detail" "hear-count-detail" reem.id
        "‘Six is the count on the stock slip,’ Reem says. ‘Enzo's two was about the ends he saw on this parcel. They're not two counts of the same thing.’ She taps a finger against her palm as she speaks. ‘I don't need to change the shelf count just because we had a puzzle out here.’"
        "Reem distinguished the shelf count from Enzo's first guess."
        :after #("slip-story") :pattern "ask ?thing about the six")
      )
    :rooms [street.id]
    :cast {reem.id street.id enzo.id street.id}
    :props {slip.id reem.id parcel board wrapper parcel strip None
            board street.id tray street.id patch street.id}
    :local {parcel (Entity "feature" "the small parcel" #("parcel")
                     "A small parcel tied with blue string.")
            wrapper (Entity "feature" "the white wrapper" #("wrapper")
                      "White paper with a loose folded edge.")
            strip (Entity "feature" "the paper strip" #("strip")
                    "A narrow strip of paper. It says one parcel.")
            board (Entity "feature" "the low board" #("board")
                    "A low board with enough room for the parcel or the slip.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray beside the board.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of pavement beside the board.")}
    :fixtures [slip.id parcel wrapper strip board tray patch]
    :open-holders {board "on" tray "on" patch "on" parcel "on"}
    :aliases {reem.id #("reem") enzo.id #("enzo") slip.id #("stock slip" "slip")}
    :answers {"where is the parcel" parcel-place
              "where is the stock slip" slip-place
              "where is the wrapper" wrapper-place
              "what happened to the strip" strip-state
              "what did enzo count" enzo-count
              "what did reem choose" plan-state}
    :village v))

(setv q "where is the parcel"
      s "what happened to the strip"
      l "where is the stock slip"
      r "where is the wrapper"
      common #("question the folded ends with enzo"
               "where is the parcel"
               "steady the parcel with reem"
               "where is the parcel"
               "hear about the slip from reem"
               "what happened to the strip"
               "lift the wrapper with reem"
               "what happened to the strip"
               "read the strip with enzo"
               "what happened to the strip"
               "test the fold with reem"
               "weigh the places with reem"))

(setv walkthroughs
  {"tray-end"
    (+ common #("choose the tray plan with reem"
                "where is the parcel"
                "settle the parcel with enzo"
                "where is the parcel"
                "where is the stock slip"
                "place the slip with reem"
                "where is the stock slip"
                "tuck the loose edge with enzo"
                "finish the tray arrangement with reem"))
   "board-end"
    (+ common #("choose the board plan with reem"
                "where is the parcel"
                "center the parcel with enzo"
                "where is the parcel"
                "where is the wrapper"
                "spread the wrapper with reem"
                "where is the wrapper"
                "trace the string with enzo"
                "finish the board arrangement with reem"))})

(setv optional-walkthroughs
  {"board-end"
    (+ common #("ask enzo about his first count"
                "ask reem about the shelf"
                "ask enzo about the lost strip"
                "ask reem about the six"
                "choose the board plan with reem"
                "where is the parcel"
                "center the parcel with enzo"
                "where is the parcel"
                "where is the wrapper"
                "spread the wrapper with reem"
                "where is the wrapper"
                "trace the string with enzo"
                "what did reem choose"
                "finish the board arrangement with reem"))})
