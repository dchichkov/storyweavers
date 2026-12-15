"An edge of paper catches under a screen on Cross Piece."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "oded-lowe-pencil")
      oded (v.fact "oded-lowe")
      deniz (v.fact "deniz-lowe")
      femi (v.fact "femi-blake")
      home (v.fact "hazelcross-27-cross-piece")
      street (v.fact "cross-piece")
      road (v.fact "hazel-crescent")
      sheet "oded-screen-sheet"
      screen "oded-screen-screen"
      patch "oded-screen-patch"
      wall "oded-screen-wall"
      board "oded-screen-board"
      tray "oded-screen-tray")

(assert (= (pencil.one "owner") oded.id))
(assert (pencil.allowed? "shift" oded.id))
(assert (= (pencil.attribute "base") "wood"))
(assert (= (get deniz.fields "pronouns") "they"))
(assert (and (= (get home.fields "access") "family")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("oded-lowe-pencil" "oded-lowe" "deniz-lowe"
                     "femi-blake" "hazelcross-27-cross-piece"
                     "cross-piece" "hazel-crescent"))

(defn sheet-place [w]
  (at-item w sheet))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn screen-state [w]
  (if (in "brace-screen" w.story)
    "The screen is against the wall. The paper is no longer under it."
    (if (in "catch-paper" w.story)
      "The screen is still on the paving. The paper has come out from under it."
      "The screen is on the paving, with an edge of paper caught under it.")))

(defn paper-state [w]
  (cond
    (in "tray-place" w.story) "The folded sheet is in the tray."
    (in "fold-sheet" w.story) "The sheet has been folded, but it is still on the patch."
    (in "board-place" w.story) "The sheet is face down on the board."
    (in "catch-paper" w.story) "The sheet is on the patch. A short tear is visible at its edge."
    True "Most of the sheet is under the screen."))

(defn plan-state [w]
  (cond
    (in "choose-board" w.story) "Oded chose the board. He wants the sheet flat, with its face down."
    (in "choose-tray" w.story) "Oded chose the tray. He wants to fold the sheet before putting it there."
    (in "compare-places" w.story) "Oded has heard both ideas, but has not chosen one."
    True "Oded has not chosen where to leave the sheet."))

(defn surprise-state [w]
  (cond
    (in "board-mark" w.story)
      "Oded has marked the back of the sheet. The surprise on its other side is still his to show."
    (in "tray-mark" w.story)
      "Oded has marked the outside of the folded sheet. The surprise inside is still his to show."
    (in "confide" w.story)
      "Oded is making a surprise for Deniz. He has not asked you to tell them what is on the sheet."
    True "Oded has not yet told you what he is making."))

(setv story-type
 (connected-story
  "Oded and the Paper Under the Screen"
  street.id
  "A screen lands with a clack on Cross Piece. An edge of paper sticks out from under it, and Oded catches his breath. Femi has one hand on the screen and is already reaching for the paper. Oded grips his red pencil. Around the turn on Hazel Crescent, Deniz is waiting; from there they cannot see the paper on the paving."
  "Help Oded get his paper clear and choose where to leave it before speaking to Deniz."
  {"board-end" #("paper-on-board"
                 "The sheet stays face down on the board while Deniz waits around the turn.")
   "tray-end" #("paper-in-tray"
                "The folded sheet stays in the tray while Deniz waits around the turn.")}
  #(
   (Beat "catch-paper" "catch-paper" oded.id
    "You call to Oded as Femi pulls at the paper. Femi thinks it will slide free, but the edge catches and tears with a soft sound. He stops at once. Together you and Oded take the loose edge, and Femi lifts the screen just enough for you to draw the sheet onto a clear patch. Oded looks at the tear. ‘Oh. I wanted it to be smooth.’"
    "Femi's first pull made a tear in the edge; the sheet came out onto the patch."
    :reveal #(#(sheet patch))
    :pattern "catch the paper with ?thing")

   (Beat "confide" "confide" oded.id
    "Oded turns his back to the bend and speaks very quietly. ‘It's for Deniz. I was going to show them later, all at once.’ He keeps his hand over the face of the paper. ‘Please don't tell them what I drew.’ He glances at the tear, then at his pencil. ‘I can still use it. I just don't want the whole thing to blow away.’"
    "Oded wants to keep his drawing a surprise for Deniz."
    :after #("catch-paper")
    :pattern "hear the secret from ?thing")

   (Beat "find-tear" "find-tear" femi.id
    "Femi crouches beside the patch without touching the sheet. ‘That was my fault,’ he says. ‘I thought a quick pull would do it.’ He points to the short tear at the edge. It has not reached the middle. Oded lets out a breath. Femi asks where he may touch the paper if it needs moving; he cannot tell which face Oded wants hidden."
    "Femi found the edge tear and asked where to touch."
    :after #("confide")
    :pattern "show the torn edge to ?thing")

   (Beat "mark-edge" "mark-edge" oded.id
    "Oded turns a corner of the paper over himself. With his red pencil he makes a little line on the back, close to the torn edge. ‘This is the side Femi can see,’ he says. He sets the pencil on the clear patch, away from the paper, so that he can use both hands. The mark does not show what is on the other face."
    "Oded marked the back and set his pencil on the patch."
    :after #("find-tear")
    :reveal #(#(pencil.id patch))
    :pattern "mark the safe side with ?thing")

   (Beat "explain-edge" "explain-edge" femi.id
    "You point out the red line to Femi. ‘That side up, and hold the edge away from the tear,’ you say. Femi nods. ‘That's enough for me. I don't need to see the drawing.’ He sets his hands on the paving instead of reaching across the sheet. Oded watches him, then takes his own hand off the corner."
    "Femi learned which side and edge he can handle."
    :after #("mark-edge")
    :pattern "explain the red line to ?thing")

   (Beat "brace-screen" "brace-screen" screen
    "You lift the light screen with Femi and lean it against the wall. It gives a dry scrape, then stays there. The clear patch is no longer crowded by its edge. Oded can reach his sheet without the screen coming down on it again. Femi tests the screen with a fingertip and says, ‘Now we can think about the paper, not just the thing on top of it.’"
    "The screen was moved from the paving to the wall."
    :after #("explain-edge")
    :reveal #(#(screen wall))
    :pattern "brace ?thing against the wall")

   (Beat "compare-places" "compare-places" femi.id
    "Femi points to a board and a shallow tray beside the wall. ‘The board would keep it flat. The tray would keep the edges together if you fold it.’ Oded looks from one to the other. ‘Flat is nice,’ he says, ‘but the tray has sides.’ Femi waits for him to choose. Neither of them moves the sheet while Oded is thinking."
    "Femi offered a flat board or a tray for the folded sheet."
    :after #("brace-screen")
    :pattern "weigh the two places with ?thing")

   (Beat "choose-board" "choose-board" oded.id
    "Oded points to the board. ‘Flat, please. I don't want another line across it.’ He asks for the drawing to face down so that Deniz will not see it before he is ready. Femi puts a hand by the board, but leaves the sheet on the patch. ‘Tell me when,’ he says. Oded looks at you and nods toward the unmarked edge."
    "Oded chose the board; the sheet remains on the patch."
    :after #("compare-places") :group "paper-place"
    :pattern "choose the flat board with ?thing")

   (Beat "board-place" "board-place" oded.id
    "You and Oded take the unmarked corners. Femi supports the middle without covering the red line, and together you turn the sheet face down on the board. The torn edge lies clear of the side. Oded runs one finger beside it, not over it. ‘That looks better,’ he says. The patch is empty of paper, although his pencil is still there."
    "The sheet was moved face down onto the board."
    :after #("choose-board")
    :reveal #(#(sheet board))
    :pattern "lay the sheet flat with ?thing")

   (Beat "board-mark" "board-mark" oded.id
    "Oded picks up his pencil from the patch and adds a small red arrow to the back of the sheet. It points away from the torn edge. ‘That shows me which way to lift it,’ he says. He keeps the pencil in his hand. Femi smiles. ‘A mark I can understand without seeing the other side. I like that.’"
    "Oded took his pencil and marked the back of the sheet."
    :after #("board-place")
    :reveal #(#(pencil.id oded.id))
    :pattern "add the back arrow with ?thing")

   (Beat "board-ready" "board-ready" femi.id
    "Femi puts his palm beside the board and leaves a gap at the torn edge. He does not lift the sheet again. ‘I can stay here while you speak to Deniz,’ he says. Oded tests the other end of the board with one finger; it does not tip. He asks you to tell Deniz that their hands will be useful later, without telling them why."
    "Femi agreed to watch the flat sheet while the visitor speaks to Deniz."
    :after #("board-mark")
    :pattern "settle the board with ?thing")

   (Beat "board-end" "board-end" deniz.id
    "You find Deniz around the turn and tell them Oded would like their hands later. You do not describe the drawing. Deniz looks curious, then smiles. ‘My hands are ready. The rest of me can wait.’ They look toward Cross Piece, but the turn keeps the board out of sight. ‘Tell Oded I won't come round until he asks.’"
    "Deniz agreed to wait for Oded's invitation."
    :after #("board-ready")
    :pattern "invite patience from ?thing")

   (Beat "choose-tray" "choose-tray" oded.id
    "Oded points to the tray. ‘I'd rather have sides around it. I'll fold it myself so the drawing is inside.’ Femi moves his hands away from the paper and gives him room. The sheet is still on the patch; choosing the tray has not put it there. Oded looks at the torn edge and asks you to hold the other corner steady."
    "Oded chose the tray; the sheet remains on the patch."
    :after #("compare-places") :group "paper-place"
    :pattern "choose the sided tray with ?thing")

   (Beat "fold-sheet" "fold-sheet" oded.id
    "You hold the corner Oded indicates. He brings the far edge over, keeping the drawing inside, and makes one gentle fold. The torn edge does not catch. ‘There,’ he says, pressing the fold with his palm. Femi holds the tray close to the patch but does not touch the sheet. The folded paper is still where Oded made the fold."
    "Oded folded the sheet on the patch."
    :after #("choose-tray")
    :pattern "steady the corner for ?thing")

   (Beat "tray-place" "tray-place" oded.id
    "Oded lifts one end of the folded sheet and you lift the other. Together you lower it into the shallow tray. The sides stand above the paper, and the torn edge is inside rather than hanging out. Femi sets the tray down beside the board. Oded gives it a little push; the paper stays in place. His pencil is still on the patch."
    "The folded sheet was moved into the tray."
    :after #("fold-sheet")
    :reveal #(#(sheet tray))
    :pattern "lower the folded sheet with ?thing")

   (Beat "tray-mark" "tray-mark" oded.id
    "Oded picks up his pencil from the patch and draws a little red arrow on the outside of the folded paper. It points to the edge he wants to open first. ‘I can find it without turning the whole thing over,’ he says. Femi peers at the arrow, not into the fold. Oded keeps the pencil in his hand."
    "Oded took his pencil and marked the outside of the folded sheet."
    :after #("tray-place")
    :reveal #(#(pencil.id oded.id))
    :pattern "add the fold arrow with ?thing")

   (Beat "tray-ready" "tray-ready" femi.id
    "Femi places his hand beside the tray. ‘I'll stay with this while you find Deniz,’ he says. Oded checks that the folded edge is below the side of the tray, then leaves it alone. ‘Tell them I need their hands later,’ he says to you. ‘Not what for.’ Femi gives a small nod and looks away from the opening in the fold."
    "Femi agreed to watch the tray while the visitor speaks to Deniz."
    :after #("tray-mark")
    :pattern "settle the tray with ?thing")

   (Beat "tray-end" "tray-end" deniz.id
    "You find Deniz around the turn and tell them Oded would like their hands later. You do not describe the drawing. Deniz looks down at their hands. ‘Both of them? That sounds like a good job.’ They laugh, then stay where they are. The turn keeps the tray out of sight. ‘I'll wait here until Oded calls me,’ they say."
    "Deniz agreed to wait for Oded's invitation."
    :after #("tray-ready")
    :pattern "offer a mystery to ?thing")

   (Beat "drawing-idea" "drawing-idea" oded.id
    "Oded says he began the drawing because he wanted Deniz to have something made just for them. He will not say more aloud, even though Deniz is around the turn. ‘The best bit is seeing their face,’ he whispers. He gives you a quick smile. ‘You can help with the paper without knowing every bit of it. Femi can too.’"
    "Oded explained why he wants to keep the drawing hidden."
    :after #("confide")
    :pattern "ask ?thing about the surprise")

   (Beat "tear-memory" "tear-memory" sheet
    "You look closely at the torn edge. The tear is short, with a thin white line where the paper came apart. Oded says, ‘It made a bigger sound than I thought a little tear could make.’ Femi remembers pulling before he knew where the edge was caught. He does not suggest pulling again. The drawing itself remains Oded's to show."
    "The short tear records Femi's mistaken pull."
    :after #("find-tear")
    :pattern "study the tear on ?thing")

   (Beat "screen-memory" "screen-memory" femi.id
    "Femi rubs his fingers together. ‘When the screen was on the paper, I could see an edge but not what was holding it. I thought the paper was free.’ He gives a little shake of his head. ‘Next time I'll look before I pull.’ Oded says the sound of the tear made him jump. Femi answers, ‘Me too.’"
    "Femi described why his first pull went wrong."
    :after #("brace-screen")
    :pattern "ask ?thing about the first pull")

   (Beat "place-advice" "place-advice" femi.id
    "Femi holds his hands apart as though measuring a sheet. ‘A flat board gives the paper room, but it doesn't have sides. A tray has sides, though a large sheet may need a fold to fit.’ He lets his hands fall. ‘Those are the bits I know. Oded can decide which matters more to him.’ Oded listens without giving away his drawing."
    "Femi explained the difference between the two supports."
    :after #("compare-places")
    :pattern "ask ?thing about the supports")

   (Beat "deniz-wish" "deniz-wish" deniz.id
    "Deniz stands at the turn, where the sound of steps comes round from Cross Piece. ‘Oded asked me to wait a little,’ they say. ‘I like a surprise, though waiting can be hard.’ They hold their hands behind their back and look up the road. ‘If he needs help, I'd rather he told me what he needs than watched me guess wrong.’"
    "Deniz is willing to wait and wants to know how to help."
    :pattern "ask ?thing about waiting")
   )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {oded.id street.id femi.id street.id deniz.id road.id}
  :props {pencil.id oded.id
          sheet screen
          screen street.id
          patch street.id
          wall street.id
          board street.id
          tray street.id}
  :local {sheet (Entity "feature" "Oded's sheet" #("sheet" "paper")
                        "A sheet of paper belonging to Oded.")
          screen (Entity "feature" "the light screen" #("screen")
                         "A light screen with a broad lower edge.")
          patch (Entity "feature" "the clear patch" #("patch")
                        "A clear patch of paving.")
          wall (Entity "feature" "the wall" #("wall")
                       "A wall beside the public way.")
          board (Entity "feature" "the flat board" #("board")
                        "A flat board with room for a sheet of paper.")
          tray (Entity "feature" "the shallow tray" #("tray")
                       "A shallow tray with low sides.")}
  :details {street.id "The paving of Cross Piece curves toward Hazel Crescent. A wall stands beside a clear patch."
            road.id "Hazel Crescent meets Cross Piece at a turn. The wall and the bend limit the view back."
            pencil.id "Oded's small red wooden pencil has a gray trim and a plain surface with no shine."}
  :aliases {oded.id #("oded")
            deniz.id #("deniz")
            femi.id #("femi")
            pencil.id #("pencil")}
  :fixtures [pencil.id sheet screen patch wall board tray]
  :open-holders {patch "on" wall "on" board "on" tray "in"}
  :answers {"where is the sheet" sheet-place
            "where is the pencil" pencil-place
            "where is the screen" screen-state
            "what happened to the paper" paper-state
            "what did oded choose" plan-state
            "what is the surprise" surprise-state}
  :village v))

(setv common
 #("catch the paper with oded"
   "hear the secret from oded"
   "show the torn edge to femi"
   "mark the safe side with oded"
   "explain the red line to femi"
   "brace screen against the wall"
   "weigh the two places with femi"))

(setv board-route
 #("choose the flat board with oded"
   "lay the sheet flat with oded"
   "add the back arrow with oded"
   "settle the board with femi"
   "go to hazel crescent"
   "invite patience from deniz"))

(setv tray-route
 #("choose the sided tray with oded"
   "steady the corner for oded"
   "lower the folded sheet with oded"
   "add the fold arrow with oded"
   "settle the tray with femi"
   "go to hazel crescent"
   "offer a mystery to deniz"))

(setv walkthroughs
 {"board-end" (+ common board-route)
  "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
 {"board-end"
  (+ common
     #("ask oded about the surprise"
       "study the tear on sheet"
       "ask femi about the first pull"
       "ask femi about the supports"
       "choose the flat board with oded"
       "lay the sheet flat with oded"
       "add the back arrow with oded"
       "settle the board with femi"
       "go to hazel crescent"
       "ask deniz about waiting"
       "invite patience from deniz"))
  "tray-end"
  (+ common
     #("ask oded about the surprise"
       "study the tear on sheet"
       "ask femi about the first pull"
       "ask femi about the supports"
       "choose the sided tray with oded"
       "steady the corner for oded"
       "lower the folded sheet with oded"
       "add the fold arrow with oded"
       "settle the tray with femi"
       "go to hazel crescent"
       "ask deniz about waiting"
       "offer a mystery to deniz"))})
