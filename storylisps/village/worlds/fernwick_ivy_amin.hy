"An independent trip on Fern Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ivy (v.fact "ivy-amin")
      lena (v.fact "lena-amin")
      hal (v.fact "hal-amin")
      road (v.fact "fern-road")
      home (v.fact "fernwick-21-fern-road")
      crate "ivy-voyage-crate"
      mat "ivy-voyage-mat"
      tray "ivy-voyage-tray"
      boat "ivy-voyage-boat"
      wet "ivy-voyage-wet-patch"
      board "ivy-voyage-board"
      board-near "ivy-voyage-board-near"
      board-far "ivy-voyage-board-far"
      water-near "ivy-voyage-water-near"
      water-far "ivy-voyage-water-far")

(assert (= (get ivy.fields "pronouns") "she"))
(assert (= (get ivy.fields "age") 4))
(assert (in hal.id (ivy.targets "parent")))
(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("ivy-amin" "lena-amin" "hal-amin" "fern-road"
                     "fernwick-21-fern-road"))

(defn boat-place [w]
  (at-item w boat))

(defn tray-place [w]
  (at-item w tray))

(defn board-place [w]
  (at-item w board))

(defn wet-place [w]
  (if (in "tip-tray" w.story)
    (at-item w wet)
    "No water has spilled onto the mat yet."))

(defn ivy-attempt [w]
  (cond
    (in "blow-boat" w.story)
      "Ivy set the boat in the water and blew it to the far end herself."
    (in "slide-boat" w.story)
      "Ivy set the boat on the board and slid it to the far end herself."
    (in "board-start" w.story)
      "Ivy set the boat at the near end of the board. She hasn't sent it along yet."
    (in "water-start" w.story)
      "Ivy set the boat at the near end of the water. She hasn't blown it along yet."
    (in "try-boat" w.story)
      "Ivy turned the boat with one finger, but couldn't free its caught corner."
    True "Ivy hasn't tried to free the boat yet."))

(defn chosen-play [w]
  (cond
    (in "choose-board" w.story)
      (if (in "slide-boat" w.story)
        "Ivy chose the board, and the boat has reached its far end."
        "Ivy chose the board. The choice itself didn't move the boat.")
    (in "choose-water" w.story)
      (if (in "blow-boat" w.story)
        "Ivy chose the water, and the boat has reached its far end."
        "Ivy chose the water. The choice itself didn't move the boat.")
    True "Ivy hasn't chosen the board or the water yet."))

(defn lena-mistake [w]
  (if (in "tip-tray" w.story)
    "Lena lifted the tray to free the corner. Water spilled and the boat fell onto the mat."
    "Lena hasn't lifted the tray yet."))

(setv story-type
 (connected-story
  "Ivy and the Boat That Wouldn't Sail"
  road.id
  "A paper boat noses up against the edge of a tray, and the whole tray begins to tip. Ivy catches the crate beneath it with both hands. ‘Not my boat!’ she cries. Lena reaches for the tray; Hal reaches for the other side. They are on the public path on Fern Road, with a mat and a short board beside them."
  "Help Ivy find a way to play with her boat on her own."
  {"board-end" #("boat-on-board" "The boat rests at the far end of the board, ready for another turn.")
   "water-end" #("boat-on-water" "The boat floats at the far end of the tray, ready for another turn.")}
  #(
    (Beat "steady-tray" "steady-tray" hal.id
     "Hal catches one side of the tray and you catch the other. Together you lift it off the crate and settle it on the mat. The boat rocks in the shallow water but stays in the tray. Ivy lets go of the crate. ‘I nearly had it,’ she says. Hal smiles. ‘You had the crate. We had the tray.’"
     "The tray is on the mat instead of the crate."
     :reveal #(#(tray mat))
     :pattern "steady the tray beside ?thing")

    (Beat "ivy-wish" "ivy-wish" ivy.id
     "Ivy crouches by the tray, her boots close together. ‘I want to make it go by myself,’ she says. ‘Not you doing the boat and me watching.’ She points at the paper corner caught under the edge. Lena has been ready to reach in, but draws back her hand. Hal waits with his hands on his knees."
     "Ivy wants to make the boat move herself."
     :after #("steady-tray")
     :pattern "ask ?thing what she wants")

    (Beat "try-boat" "try-boat" ivy.id
     "Ivy reaches across the rim and nudges the boat with one finger. It turns a little, making a tiny ripple, but the caught corner holds. She tries again from the other side and has to stretch; the corner still won't come free. ‘I can turn it,’ she says, ‘but it won't go.’ Lena leans closer to see."
     "Ivy turned the boat but couldn't free its corner."
     :after #("ivy-wish")
     :pattern "watch ?thing try the boat")

    (Beat "tip-tray" "tip-tray" lena.id
     "‘I'll lift this end. Then it'll come out,’ Lena says. She lifts the tray before Ivy can answer. The corner slips free, but water runs over the rim and the boat falls onto the mat. Lena sets the tray back down. A wet patch spreads beside the boat. ‘Oh,’ she says, looking at her wet fingers."
     "Lena freed the boat by tipping the tray, and water ran onto the mat."
     :after #("try-boat")
     :reveal #(#(boat mat) #(wet mat))
     :pattern "watch ?thing lift the tray")

    (Beat "notice-spill" "notice-spill" hal.id
     "You point out the water spreading across the mat. Hal touches the dry edge with one finger, then looks at the boat. ‘There's still water in the tray,’ he says. ‘And the other side of the mat is dry enough for the board.’ Lena starts to reach for the boat again. Ivy puts a hand up. ‘Wait. I want to choose.’"
     "Hal noticed the wet patch and the two places Ivy could use."
     :after #("tip-tray")
     :pattern "show the wet patch to ?thing")

    (Beat "discuss-play" "discuss-play" ivy.id
     "Ivy studies the boat on the mat. Its point is still up, though one side is damp. ‘I could slide it on the board,’ she says. ‘Or put it back in the water and blow it.’ Lena likes the water because it looks more like a boat trip. Ivy asks you which place she should try; she hasn't moved the boat."
     "Ivy considered the board and the water."
     :after #("notice-spill")
     :pattern "consider the two places with ?thing")

    (Beat "choose-board" "choose-board" ivy.id
     "You suggest the board. Ivy looks at its smooth top, then nods. ‘A land boat! I can make it go with my finger.’ Lena gives the idea a doubtful look, but Ivy points to the dry side of the mat. She wants the board close to her there. The boat remains where it fell; nobody has picked it up."
     "Ivy chose the board without moving the boat."
     :after #("discuss-play") :group "play-choice"
     :pattern "choose the board with ?thing")

    (Beat "place-board" "place-board" board
     "You lift the short board and set it on the dry side of the mat, with both ends close to Ivy. It lies flat instead of rocking. Ivy presses one end and watches the other. Nothing jumps. ‘That's good,’ she says. The boat is still beside the wet patch, where she can reach it without stretching across the tray."
     "The board is on the dry side of the mat."
     :after #("choose-board")
     :reveal #(#(board mat))
     :pattern "shift ?thing onto the mat")

    (Beat "board-start" "board-start" ivy.id
     "Ivy picks up the paper boat by its dry point. The damp side bends, so she changes her grip and sets it at the near end of the board. She takes her hand away and the boat stays upright. Lena opens her mouth, then closes it. Ivy grins at her. ‘It can stand on land too.’"
     "Ivy placed the boat at the near end of the board."
     :after #("place-board")
     :reveal #(#(boat board-near))
     :pattern "watch ?thing set the boat on the board")

    (Beat "slide-boat" "slide-boat" ivy.id
     "Ivy puts one finger behind the boat and gives it a slow push. It slides along the board with a soft scrape, turns a little, and reaches the far end. She lifts her finger before it goes over. ‘I stopped it!’ she says. Lena crouches at the end and watches without touching either the boat or the board."
     "Ivy slid the boat to the far end of the board."
     :after #("board-start")
     :reveal #(#(boat board-far))
     :pattern "invite ?thing to slide the boat")

    (Beat "board-end" "board-end" ivy.id
     "Ivy walks her fingers back along the board, ready to bring the boat home on another turn. Lena offers to be the person waiting at the far end; this time she keeps her hands behind her back. Hal watches the still boat for a moment. ‘That's my kind of race,’ he says softly. ‘Plenty of sitting down.’"
     "The boat remains at the far end of the board."
     :after #("slide-boat")
     :pattern "finish the board game with ?thing")

    (Beat "choose-water" "choose-water" ivy.id
     "You suggest trying the water again. Ivy peers into the tray. ‘I'll blow it, not push it,’ she says. Lena likes that plan and offers to make a wind too, but Ivy shakes her head. One wind is enough for now. She points to a clear patch of paving for the tray. The boat is still on the mat."
     "Ivy chose the water without moving the boat."
     :after #("discuss-play") :group "play-choice"
     :pattern "choose the water with ?thing")

    (Beat "place-tray" "place-tray" tray
     "You lift the tray carefully from the mat and set it on the paving beside Ivy. The water rocks from end to end, then settles. There is room for Ivy to sit by the near end and look along the surface. Lena watches the rim this time, keeping her hands in her lap. The paper boat is still on the mat."
     "The tray is on the paving beside Ivy."
     :after #("choose-water")
     :reveal #(#(tray road.id))
     :pattern "shift ?thing onto the paving")

    (Beat "water-start" "water-start" ivy.id
     "Ivy picks up the boat by its point and carries it the short way to the tray. She sets it in the water at the near end, clear of the rim, and takes her hand away. It floats, though the damp side sits a little lower. ‘Stay there until I'm ready,’ she tells it. Lena puts a hand over her mouth."
     "Ivy placed the boat at the near end of the water."
     :after #("place-tray")
     :reveal #(#(boat water-near))
     :pattern "watch ?thing set the boat in the water")

    (Beat "blow-boat" "blow-boat" ivy.id
     "Ivy takes a breath and blows across the water. The boat turns instead of going straight. She moves her face to one side and tries again; this time the little boat drifts to the far end. She sits up, her face round. Lena gives one quiet clap. ‘Your wind found the way,’ she says, and Ivy laughs."
     "Ivy blew the boat to the far end of the water."
     :after #("water-start")
     :reveal #(#(boat water-far))
     :pattern "invite ?thing to blow the boat")

    (Beat "water-end" "water-end" ivy.id
     "Ivy watches the boat rest at the far end. She wants to bring it back for another trip, but first she takes a long breath and lets it out without blowing. Lena offers to wait at the other end. Hal sits beside the tray and says softly, ‘I hope the boat doesn't ask me to swim.’"
     "The boat remains at the far end of the water."
     :after #("blow-boat")
     :pattern "finish the water game with ?thing")

    (Beat "hal-crate" "hal-crate" hal.id
     "Hal taps the empty crate with a boot. ‘I thought the tray would sit there while we got ready,’ he says. ‘I didn't see it move until Ivy caught the crate.’ He looks down at her. Ivy makes a face at the crate and says it has unsteady ideas. Hal asks if it has any good ones. ‘Not yet,’ she says."
     "Hal remembered Ivy catching the crate."
     :after #("steady-tray")
     :pattern "ask ?thing about the crate")

    (Beat "ivy-finger" "ivy-finger" ivy.id
     "Ivy holds up the finger she used on the boat. ‘It went round,’ she says, drawing a circle in the air. ‘The corner stayed there, though.’ She tries making the circle with her other hand and gets the two going in different directions. Lena copies her and laughs when her own hands meet in the middle."
     "Ivy described turning the caught boat."
     :after #("try-boat")
     :pattern "ask ?thing about her finger")

    (Beat "lena-lift" "lena-lift" lena.id
     "Lena rubs her wet fingers on her trouser legs. ‘I saw the corner stuck and thought a lift would help. I didn't think about the water coming too.’ She raises her shoulders slightly. ‘The corner did come out, but not the way I wanted.’ Ivy says the boat came out as well. Lena says, ‘Yes. I saw that part.’"
     "Lena recognized the result of lifting the tray."
     :after #("tip-tray")
     :pattern "ask ?thing about her lift")

    (Beat "ivy-point" "ivy-point" ivy.id
     "Ivy points to the boat's sharp end. ‘That's the front,’ she says. ‘It goes first, even on land.’ She makes a little boat shape with her hands and sends it past your knee. Then she turns her hands around and tries going backward. ‘That can be the way home,’ she decides. Lena makes a quiet boat noise."
     "Ivy gave the boat a front and a way home."
     :after #("discuss-play")
     :pattern "ask ?thing about the point")

    (Beat "lena-race" "lena-race" lena.id
     "‘I wanted a race,’ Lena says, making two little boats with her hands. One sails past the other, then both stop at her knee. ‘But we only have one boat, and Ivy wants her own turn.’ She considers the two hands again. ‘I can race the boat with my finger. I might even let it win.’"
     "Lena found a way to join in without taking Ivy's turn."
     :after #("discuss-play")
     :pattern "ask ?thing about a race")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {ivy.id road.id lena.id road.id hal.id road.id}
  :props {crate road.id mat road.id tray crate boat tray wet None
          board road.id board-near board board-far board
          water-near tray water-far tray}
  :local {
    crate (Entity "feature" "the low crate" #("crate")
                  "A low wooden crate, wide enough for the tray.")
    mat (Entity "feature" "the mat" #("mat")
                "A broad mat on the paving, with room beside the tray.")
    tray (Entity "feature" "the water tray" #("tray")
                 "A shallow tray with water and a low rim.")
    boat (Entity "feature" "the paper boat" #("boat")
                 "A small paper boat with a pointed end.")
    wet (Entity "feature" "the wet patch" #("wet patch")
                "Water has spread over this part of the mat.")
    board (Entity "feature" "the short board" #("board")
                  "A short board with a smooth top and two ends.")
    board-near (Entity "feature" "the near end of the board" #("near board end")
                       "The end of the board nearest Ivy.")
    board-far (Entity "feature" "the far end of the board" #("far board end")
                      "The end of the board away from Ivy.")
    water-near (Entity "feature" "the near end of the water" #("near water end")
                       "The water at the near end of the tray.")
    water-far (Entity "feature" "the far end of the water" #("far water end")
                      "The water at the far end of the tray.")}
  :fixtures [crate mat tray boat wet board board-near board-far water-near water-far]
  :open-holders {crate "on" mat "on" tray "in" board "on"
                 board-near "on" board-far "on"
                 water-near "in" water-far "in"}
  :aliases {ivy.id #("ivy") lena.id #("lena") hal.id #("hal")}
  :answers {"where is the boat" boat-place
            "where is the tray" tray-place
            "where is the board" board-place
            "where is the spilled water" wet-place
            "what can ivy do" ivy-attempt
            "what did ivy choose" chosen-play
            "what did lena do" lena-mistake}
  :village v))

(setv common
  #("steady the tray beside hal"
    "where is the tray"
    "ask ivy what she wants"
    "what can ivy do"
    "watch ivy try the boat"
    "what can ivy do"
    "where is the boat"
    "what did lena do"
    "watch lena lift the tray"
    "where is the boat"
    "where is the spilled water"
    "what did lena do"
    "show the wet patch to hal"
    "consider the two places with ivy"
    "what did ivy choose"))

(setv board-route
  #("choose the board with ivy"
    "what did ivy choose"
    "where is the boat"
    "where is the board"
    "shift board onto the mat"
    "where is the board"
    "where is the boat"
    "watch ivy set the boat on the board"
    "where is the boat"
    "what can ivy do"
    "invite ivy to slide the boat"
    "where is the boat"
    "what can ivy do"
    "finish the board game with ivy"))

(setv water-route
  #("choose the water with ivy"
    "what did ivy choose"
    "where is the boat"
    "where is the tray"
    "shift tray onto the paving"
    "where is the tray"
    "where is the boat"
    "watch ivy set the boat in the water"
    "where is the boat"
    "what can ivy do"
    "invite ivy to blow the boat"
    "where is the boat"
    "what can ivy do"
    "finish the water game with ivy"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "water-end" (+ common water-route)})

(setv optional-common
  #("steady the tray beside hal"
    "ask hal about the crate"
    "where is the tray"
    "ask ivy what she wants"
    "what can ivy do"
    "watch ivy try the boat"
    "ask ivy about her finger"
    "where is the boat"
    "watch lena lift the tray"
    "ask lena about her lift"
    "where is the spilled water"
    "show the wet patch to hal"
    "consider the two places with ivy"
    "ask ivy about the point"
    "ask lena about a race"
    "what did ivy choose"))

(setv optional-walkthroughs
  {"board-end" (+ optional-common board-route)
   "water-end" (+ optional-common water-route)})
