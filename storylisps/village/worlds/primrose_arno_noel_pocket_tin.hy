"Arno's paper and two places under the eaves."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "arno-noel-pocket-tin")
      arno (v.fact "arno-noel")
      sacha (v.fact "sacha-noel")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      shop (v.fact "primrose-cake-shop")
      strip "arno-rain-strip"
      curb "arno-rain-curb"
      edge "arno-rain-edge"
      crate "arno-rain-crate"
      board "arno-rain-board"
      mat "arno-rain-mat"
      tray "arno-rain-tray"
      paper "arno-rain-paper")

(assert (and (= (tin.one "owner") arno.id)
             (tin.allowed? "shift" arno.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")))
(assert (and (= (get arno.fields "pronouns") "he")
             (= (get sacha.fields "pronouns") "they")
             (= (get home.fields "access") "family")))
(assert (and (= (road.attribute "access") "open")
             (in shop.id (road.targets "buildings"))))
(assert (in sacha.id (shop.targets "stewards")))

(setv entry-room road.id
      anchor-facts #("arno-noel-pocket-tin" "arno-noel" "sacha-noel"
                     "primrose-21-primrose-road" "primrose-road"
                     "primrose-cake-shop"))

(defn tin-place [w]
  (at-item w tin.id))

(defn paper-state [w]
  (cond
    (in "trace-line" w.story)
      (if (= (.get w.positions paper) tray)
        "You followed the narrow blue line. It turns left at the fold, and the paper is still on the tray."
        "You followed the narrow blue line before Arno closed the tin. It turned left at the fold.")
    (= (.get w.positions paper) tray)
      "The paper is on the tray. You can inspect the small blue mark while it is there."
    (in "close-tin" w.story)
      "Arno tucked the paper inside the closed tin before you followed the mark."
    True
      "You have not seen the paper's small mark yet."))

(defn board-place [w]
  (at-item w board))

(defn tray-place [w]
  (at-item w tray))

(defn shelter-state [w]
  (cond
    (in "slide-board" w.story)
      (if (in "spread-mat" w.story)
        "The board is off the middle of the sheltered strip, and the mat is spread there."
        "The board is off the middle of the sheltered strip. The mat is still by the curb.")
    True
      "The board lies across the middle of the sheltered strip."))

(defn arno-plan [w]
  (cond
    (in "tin-to-crate" w.story)
      "Arno set his closed tin on the crate under the eaves."
    (in "tin-to-pocket" w.story)
      "Arno picked up his closed tin and slipped it into his pocket."
    (in "choose-crate" w.story)
      "Arno has agreed to set the tin on the crate, but has not moved it there yet."
    (in "choose-pocket" w.story)
      "Arno has agreed to carry the tin, but has not picked it up from the tray yet."
    (in "close-tin" w.story)
      "Arno has closed the tin and left it on the tray. He has not chosen where it will stay."
    True
      "Arno has not yet chosen where to keep the tin during the rain."))

(setv story-type
 (connected-story
  "Arno's Blue Line in the Rain"
  road.id
  "A fat drop hits Arno's open hand. Then rain taps the tin roof of the cake shop, and he and Sacha hurry toward its low eaves. A board lies across the sheltered strip. A folded mat and a tray wait by the curb; Arno holds a small tan tin close to his coat. ‘My paper!’ he says. Sacha looks at the narrow dry space. ‘First, let's make room for two.’"
  "Make room under the eaves and help Arno protect the paper in his tin."
  {"crate-end" #("tin-on-crate"
                  "The rain continues beyond the eaves. Arno's tin rests on the crate, and there is room on the mat for him and Sacha.")
   "pocket-end" #("tin-in-pocket"
                   "The rain continues beyond the board. Arno keeps his tin in his pocket, and he and Sacha have room on the mat.")}
  #(
    (Beat "call-arno" "call-arno" arno.id
      "‘Arno, this way!’ you call. He turns, his brown curls already dotted with rain, and holds the oval tin against his coat. Sacha stands beside him, looking at the board across the dry strip. ‘I want to show you what's in here,’ Arno says softly. ‘I want both of us out of the rain,’ Sacha answers. The board has not moved yet."
      "Arno and Sacha named different things they need."
      :pattern "call ?thing toward the eaves")

    (Beat "slide-board" "slide-board" board
      "You catch the end of the board and slide it off the sheltered strip onto the curb. Its edge makes a long, low scrape against the paving. Sacha lifts a boot clear and smiles. ‘That's better. There's a place for both of us now, if we keep the middle open.’ Arno watches the board settle. The folded mat is still by the curb."
      "The board moved from the strip to the curb."
      :after #("call-arno")
      :reveal #(#(board curb))
      :pattern "slide aside ?thing")

    (Beat "spread-mat" "spread-mat" sacha.id
      "Sacha picks up the folded mat from beside the curb and spreads it on the cleared strip. One corner curls up; they press it flat with a boot. ‘Here, Arno. We can stand side by side.’ He steps onto the mat with them, still holding his tin. Rain runs off the roof just beyond their toes and darkens the road."
      "Sacha spread the mat on the sheltered strip."
      :after #("slide-board")
      :reveal #(#(mat strip))
      :pattern "invite ?thing beneath the eaves")

    (Beat "steady-tray" "steady-tray" tray
      "You lift the shallow tray from the curb and set it beside the mat, still under the eaves. It rocks on a bit of uneven paving, so you turn it until it sits flat. Arno holds his tin above it and looks up at you. ‘If I open it, the tray can catch my paper,’ he says. Sacha makes room for his elbow."
      "The tray moved from the curb to the sheltered strip."
      :after #("spread-mat")
      :reveal #(#(tray strip))
      :pattern "steady ?thing under the eaves")

    (Beat "ask-tin" "ask-tin" arno.id
      "Arno rubs a thumb over the plain tan lid. ‘It's mine. I keep a folded paper in it, and I want to show you the line I drew.’ He holds the light tin firmly in his left hand. Sacha points to the tray. ‘Open it over that, then. I'll keep this side of the mat clear for you.’ Arno nods."
      "Arno offered to show the paper from his own tin."
      :after #("steady-tray")
      :pattern "ask ?thing about the tin")

    (Beat "open-tin" "open-tin" arno.id
      "Arno lifts the lid and tips the tin toward you. He thought the folded paper would stay against the bottom, but it slides out onto the tray. A tiny blue mark shows on one fold. ‘Oh! I didn't mean to drop it,’ he says. Sacha reaches toward it, then waits. The paper lies uncovered; the rain has not reached it."
      "Arno's paper slipped from the tin onto the tray."
      :after #("ask-tin")
      :reveal #(#(paper tray))
      :pattern "open the tin with ?thing")

    (Beat "trace-line" "trace-line" paper
      "You lean close without lifting the paper. The narrow blue line turns left at the fold; there are no words beside it. Arno follows the line with his eyes. ‘That's where I want the next fold,’ he says. ‘I drew it small so it wouldn't show on the outside.’ A drop lands on the paving beyond the tray."
      "You saw the blue line turn left at the fold."
      :after #("open-tin")
      :pattern "trace the blue line on ?thing")

    (Beat "close-tin" "close-tin" arno.id
      "Arno pinches the dry edge of the paper and folds it back into the tin. He closes the lid and sets the tin on the tray. The small mark is hidden inside now. ‘I was sure the paper would stay put,’ he says. ‘It didn't.’ Sacha offers him a dry corner of their sleeve to wipe the outside of the lid."
      "Arno tucked the paper into the tin and closed it."
      :after #("open-tin")
      :reveal #(#(paper tin.id) #(tin.id tray))
      :pattern "close the tin with ?thing")

    (Beat "weigh-space" "weigh-space" sacha.id
      "Sacha points to a small crate at the dry edge of the strip. ‘The tin could sit there while we wait. Then we could move the tray out of our way.’ Arno touches his deep pocket. ‘Or I could carry it, and we could stand the board at the edge to catch some rain.’ They look to you. Neither has moved the tin yet."
      "Sacha and Arno offered two ways to make more room."
      :after #("close-tin")
      :pattern "weigh the space with ?thing")

    (Beat "choose-crate" "choose-crate" arno.id
      "‘The crate,’ you suggest. Arno looks at its dry top and agrees. ‘I can still see my tin there,’ he says. Sacha offers to clear the tray once Arno has moved it. For the moment the tin remains closed on the tray, and the tray remains beside the mat. Arno reaches toward the tin but waits for you to make room."
      "Arno chose the crate; the tin is still on the tray."
      :after #("weigh-space") :group "rain-choice"
      :pattern "choose the crate with ?thing")

    (Beat "tin-to-crate" "tin-to-crate" arno.id
      "You hold the tray steady while Arno lifts his closed tin and sets it on the dry crate. He turns its plain lid upward and takes his hand away. It stays there, a small tan oval against the wood. ‘Now I can see it,’ he says. The folded paper remains inside. The tray is empty beside the mat."
      "Arno moved the tin from the tray to the crate."
      :after #("choose-crate")
      :reveal #(#(tin.id crate))
      :pattern "settle the tin on the crate with ?thing")

    (Beat "tray-to-curb" "tray-to-curb" tray
      "You lift the empty tray and carry it to the curb, beside the board. There is more room at the edge of the mat now. Sacha stretches one foot into the space and laughs. ‘My boot was nearly on yours, Arno.’ He checks the crate with a quick glance; his tin is still there, out of the rain."
      "The empty tray moved from the strip to the curb."
      :after #("tin-to-crate")
      :reveal #(#(tray curb))
      :pattern "clear the empty ?thing")

    (Beat "crate-end" "crate-end" sacha.id
      "Sacha draws Arno closer as a gust sends rain across the paving. The crate stays just under the eaves, with the tin on top. Arno points at the wet board by the curb. ‘I'm glad the paper isn't there.’ Sacha grins. ‘And I'm glad my feet have somewhere to go.’ You stand with them and listen to the roof."
      "Arno's tin remains on the crate while the two shelter."
      :after #("tray-to-curb")
      :pattern "wait beside the crate with ?thing")

    (Beat "choose-pocket" "choose-pocket" arno.id
      "‘Carry it,’ you suggest. Arno presses his pocket with one hand and smiles. ‘Then I won't have to watch the crate.’ Sacha looks toward the board by the curb and offers to help set it at the edge of the strip. Arno has not picked up the tin yet; it remains closed on the tray beside the mat."
      "Arno chose his pocket; the tin is still on the tray."
      :after #("weigh-space") :group "rain-choice"
      :pattern "choose the pocket with ?thing")

    (Beat "tin-to-pocket" "tin-to-pocket" arno.id
      "Arno lifts the closed tin from the tray and slides it into his deep pocket. He pats the outside of his coat and takes a careful step; the tin stays with him. ‘I can feel it here,’ he says. The paper is hidden inside the tin. Sacha picks up one end of the board and waits for you at the other."
      "Arno moved the tin from the tray into his pocket."
      :after #("choose-pocket")
      :reveal #(#(tin.id arno.id))
      :pattern "pocket the tin with ?thing")

    (Beat "raise-board" "raise-board" board
      "You take the free end of the board while Sacha lifts the other. Together you stand it at the outer edge of the sheltered strip, with its bottom against the curb. It catches some of the rain falling at an angle without crossing the mat. Arno peers around it, then steps back. ‘It's like a little wall,’ he says. His tin stays in his pocket."
      "The board moved from the curb to the edge of the strip."
      :after #("tin-to-pocket")
      :reveal #(#(board edge))
      :pattern "raise the edge of ?thing")

    (Beat "pocket-end" "pocket-end" sacha.id
      "A gust rattles the board, and Sacha puts a boot against its bottom. Arno stands beside them on the mat, one hand resting on his pocket. ‘I can show you the paper another time,’ he says. Sacha looks along the dry strip and makes space for you too. Beyond the board, rain makes the paving shine."
      "Arno carries the tin while the board shelters the mat."
      :after #("raise-board")
      :pattern "wait behind the board with ?thing")

    (Beat "rain-talk" "rain-talk" sacha.id
      "Sacha holds out a hand beyond the eaves. Drops gather on their fingers. ‘That came down quickly,’ they say. ‘I thought we'd have time to get along the road first.’ They shake their hand and listen to the roof for a moment. ‘Arno likes to show what he's made as soon as he can. Waiting is the hard part.’"
      "Sacha spoke about the sudden rain and Arno's wish."
      :after #("call-arno")
      :pattern "ask ?thing about the rain")

    (Beat "fold-talk" "fold-talk" arno.id
      "‘The line was for me,’ Arno says. ‘I wanted to remember which way to fold that corner. I drew it before I put the paper in my tin.’ He makes a small left turn in the air with his finger. ‘It's not a word or a map. It's just the part I thought I might forget.’"
      "Arno explained the line you saw."
      :after #("trace-line")
      :pattern "ask ?thing about the fold")

    (Beat "slip-talk" "slip-talk" sacha.id
      "‘I saw the paper slide when Arno tipped the tin,’ Sacha says. ‘For a moment I thought it would go right past the tray.’ They show you the short distance with their hands. ‘It stopped on the tray instead. I nearly made a grab for it, but Arno was close enough to deal with his own paper.’"
      "Sacha described seeing the paper slip onto the tray."
      :after #("open-tin")
      :pattern "ask ?thing about the slip")

    (Beat "space-talk" "space-talk" arno.id
      "Arno holds his arms a little way from his sides, then pulls them in. ‘When the tray was beside us, I had to watch my elbow,’ he says. ‘The crate is easy to see, but my pocket goes wherever I do.’ He looks at Sacha and adds, ‘I don't mind waiting, as long as we both fit.’"
      "Arno explained what mattered to him about the space."
      :after #("weigh-space")
      :pattern "ask ?thing about the space")
   )
  :rooms [road.id home.id shop.id]
  :closed [home.id]
  :cast {arno.id road.id sacha.id road.id}
  :props {tin.id arno.id
          strip road.id curb road.id edge road.id crate road.id
          board strip mat curb tray curb paper None}
  :local {strip (Entity "feature" "the sheltered strip" #("strip" "eaves")
                   "A narrow strip of paving under the cake shop eaves.")
          curb (Entity "feature" "the curb" #("curb")
                  "The curb is beyond the dry strip.")
          edge (Entity "feature" "the outer edge" #("edge")
                  "The outer edge of the sheltered strip meets the curb.")
          crate (Entity "feature" "the small crate" #("crate")
                   "A small wooden crate stands at the dry edge of the strip.")
          board (Entity "feature" "the rain board" #("board")
                   "A long, light board, broad enough to catch some rain.")
          mat (Entity "feature" "the folded mat" #("mat")
                 "A small mat with a corner that likes to curl.")
          tray (Entity "feature" "the shallow tray" #("tray")
                  "A shallow tray with a low rim.")
          paper (Entity "feature" "the folded paper" #("paper")
                   "A narrow blue line turns left at a fold. There are no words beside it.")}
  :details {road.id "Primrose Road runs past the cake shop. Rain taps on its low tin roof."
            shop.id "The cake shop has low eaves above the public road."
            tin.id "Arno's small, oval tin is tan with a plain, dull lid."}
  :aliases {arno.id #("arno") sacha.id #("sacha")
            tin.id #("tin" "pocket tin")}
  :fixtures [tin.id strip curb edge crate board mat tray paper]
  :open-holders {strip "on" curb "on" edge "on" crate "on" tray "on"}
  :answers {"where is arnos tin" tin-place
            "what is on the paper" paper-state
            "where is the board" board-place
            "where is the tray" tray-place
            "is there room under the eaves" shelter-state
            "what did arno choose" arno-plan}
  :village v))

(setv common
 #("call arno toward the eaves"
   "where is the board"
   "slide aside board"
   "where is the board"
   "is there room under the eaves"
   "invite sacha noel beneath the eaves"
   "is there room under the eaves"
   "where is the tray"
   "steady tray under the eaves"
   "where is the tray"
   "ask arno noel about the tin"
   "where is arnos tin"
   "what is on the paper"
   "open the tin with arno"
   "what is on the paper"
   "trace the blue line on paper"
   "what is on the paper"
   "close the tin with arno"
   "where is arnos tin"
   "what is on the paper"
   "weigh the space with sacha"))

(setv crate-route
 #("what did arno choose"
   "choose the crate with arno"
   "what did arno choose"
   "where is arnos tin"
   "settle the tin on the crate with arno"
   "where is arnos tin"
   "what did arno choose"
   "where is the tray"
   "clear the empty tray"
   "where is the tray"
   "wait beside the crate with sacha"))

(setv pocket-route
 #("what did arno choose"
   "choose the pocket with arno"
   "what did arno choose"
   "where is arnos tin"
   "pocket the tin with arno"
   "where is arnos tin"
   "what did arno choose"
   "where is the board"
   "raise the edge of board"
   "where is the board"
   "wait behind the board with sacha"))

(setv walkthroughs
 {"crate-end" (+ common crate-route)
  "pocket-end" (+ common pocket-route)})

(setv optional-walkthroughs
 {"crate-end"
   (+ common
      #("ask sacha about the rain"
        "ask arno about the fold"
        "ask sacha about the slip"
        "ask arno about the space")
      crate-route)
  "pocket-end"
   (+ common
      #("ask sacha about the rain"
        "ask arno about the fold"
        "ask sacha about the slip"
        "ask arno about the space")
      pocket-route)})
