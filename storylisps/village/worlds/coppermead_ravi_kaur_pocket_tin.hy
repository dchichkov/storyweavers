"A sudden shower, a small tin, and a crate in the wrong place."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "ravi-kaur-pocket-tin")
      ravi (v.fact "ravi-kaur")
      zaki (v.fact "zaki-ames")
      home (v.fact "coppermead-21-copper-way")
      cafe (v.fact "bell-green-cafe")
      road (v.fact "copper-way")
      shelter "tin-rain-shelter"
      crate "tin-rain-crate"
      bench "tin-rain-bench"
      patch "tin-rain-patch"
      tray "tin-rain-tray"
      lid "tin-rain-lid"
      sheet "tin-rain-sheet")

(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")
             (= (tin.attribute "loan") "ask")))
(assert (and (= (tin.one "owner") ravi.id)
             (tin.allowed? "shift" ravi.id)))
(assert (and (= (get ravi.fields "pronouns") "he")
             (= (get zaki.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (tin.one "kept-at") home.id)))
(assert (and (= (get cafe.fields "access") "public")
             (= (road.attribute "access") "open")
             (= (cafe.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("ravi-kaur-pocket-tin" "ravi-kaur" "zaki-ames"
                     "coppermead-21-copper-way" "bell-green-cafe" "copper-way"))

(defn tin-place [w]
  (at-item w tin.id))

(defn sheet-place [w]
  (cond
    (not (in "open-tin" w.story))
      "Ravi has not shown the sheet in his tin yet."
    (in "close-tin" w.story)
      "The thin sheet is inside Ravi's closed tin."
    True
      "The thin sheet is visible inside Ravi's open tin."))

(defn crate-place [w]
  (at-item w crate))

(defn crate-state [w]
  (cond
    (in "lay-crate" w.story)
      "The folded crate is on the bench under the canvas."
    (in "fold-crate" w.story)
      "The crate is folded flat under the canvas, but it has not been moved onto the bench."
    (in "slide-crate" w.story)
      "The crate is on the clear patch outside the canvas."
    (in "tip-crate" w.story)
      "The crate is tipped toward the patch, but it is still under the canvas."
    True
      "The crate stands under the canvas."))

(defn plan-state [w]
  (cond
    (in "choose-slide" w.story)
      "You chose to slide the crate out to the patch."
    (in "choose-fold" w.story)
      "You chose to fold the crate and lay it on the bench."
    (in "weigh-room" w.story)
      "Zaki suggested sliding the crate; Ravi suggested folding it. You have not chosen."
    True
      "No way of moving the crate has been chosen."))

(defn shelter-state [w]
  (cond
    (or (in "slide-end" w.story) (in "fold-end" w.story))
      "Ravi and Zaki are together under the canvas."
    (or (in "slide-tray" w.story) (in "fold-tray" w.story))
      "The tray and closed tin are under the canvas. Ravi and Zaki have not yet settled there."
    True
      "The tray is outside the canvas. Ravi and Zaki have not yet settled under it."))

(setv story-type
  (connected-story
    "Ravi's Tin and the Crooked Crate"
    road.id
    "A hard drop of rain lands on Ravi's nose. Then a whole sheet of rain comes down on Copper Way, and Zaki's empty cardboard crate slips sideways under a little canvas shelter. Ravi holds a small cream tin against his coat. The shelter would keep Ravi and Zaki dry, but the crate and a bench take up the room. Zaki reaches for the crate, then stops. ‘That was my mistake,’ he says. ‘I thought it would fit.’"
    "Make room under the canvas for Ravi and Zaki while keeping the thin sheet in Ravi's tin dry."
    {"slide-end" #("crate-on-patch" "The crate stands on the patch, and Ravi and Zaki have room under the canvas.")
     "fold-end" #("crate-on-bench" "The folded crate lies on the bench, and Ravi and Zaki have room under the canvas.")}
    #(
      (Beat "hail-ravi" "hail-ravi" ravi.id
        "Ravi wipes a drop from his wire glasses with his sleeve. ‘There is a very thin sheet in here,’ he says, holding up his cream tin. ‘I want to show Zaki a mark on it, not wash the mark away.’ He smiles at the rain. ‘I also want us both under that canvas. At the moment I can see room for one shoulder and a crate.’"
        "Ravi wants to protect his sheet and share the shelter."
        :pattern "hail ?thing under the canvas")

      (Beat "hear-zaki" "hear-zaki" zaki.id
        "Zaki looks at the crate and gives a short laugh. ‘I pushed it in when the rain started. I thought an empty crate would leave plenty of room.’ He steps beside it and finds that his other foot is still in the rain. ‘No. I made a dry place for a box.’ He wants the crate kept for use again, rather than left to go soft."
        "Zaki discovered that his crate blocks the shelter."
        :after #("hail-ravi")
        :pattern "hear ?thing on the crate")

      (Beat "open-tin" "open-tin" ravi.id
        "Ravi sets his oval tin on a small tray just outside the canvas, where Zaki can see it. He lifts off the lid and sets it beside the tin. Inside is a thin sheet with a little dark mark. The tin has a faint smell of wood. Ravi holds his coat over the tray while the rain taps the canvas above them."
        "Ravi set down and opened his tin."
        :after #("hear-zaki")
        :reveal #(#(tin.id tray) #(lid tray))
        :pattern "ask ?thing to open the tin")

      (Beat "study-sheet" "study-sheet" sheet
        "You lean close without lifting the sheet. The mark is a small circle, so faint that it nearly disappears when a shadow falls across it. Zaki bends to see. ‘There! I thought you said a square.’ Ravi shakes his head. ‘That is why I brought it to show you.’ A drop hits the edge of the tray; Ravi moves his sleeve over it."
        "You showed Zaki the faint circle without lifting the sheet."
        :after #("open-tin")
        :pattern "study ?thing in the tin")

      (Beat "close-tin" "close-tin" ravi.id
        "Ravi fits the lid back on the tin and presses around its rounded edge. The sheet disappears from view inside. ‘That can wait until the rain has stopped,’ he says. Zaki holds the edge of the tray while Ravi takes his hand away. They leave the closed tin on the tray; the tray is still just outside the canvas."
        "Ravi closed his tin over the sheet."
        :after #("study-sheet")
        :reveal #(#(lid tin.id))
        :pattern "ask ?thing to close the tin")

      (Beat "weigh-room" "weigh-room" zaki.id
        "Zaki points to a clear patch beside the path. ‘We can tip the crate and slide it out there. It will be in the rain, but I can bring it in later.’ Ravi touches a crease in its side. ‘Or fold it flat and lay it on the bench. That keeps it dry, though the bench won't be a seat.’ Neither man moves the crate yet."
        "Zaki and Ravi offered different ways to make room."
        :after #("close-tin")
        :pattern "weigh the room with ?thing")

      (Beat "choose-slide" "choose-slide" zaki.id
        "‘Let's slide it out,’ you say. Zaki looks at the clear patch and nods. ‘I'll keep the far edge from catching. You can tip this side toward me first.’ Ravi keeps an eye on the tray. The crate is still standing under the canvas; choosing the patch has not shifted it. Rain makes a quick, uneven sound on the canvas."
        "You chose to slide the crate to the patch."
        :after #("weigh-room")
        :group "crate-choice"
        :pattern "try sliding with ?thing")

      (Beat "tip-crate" "tip-crate" crate
        "You take the near edge and tip the empty crate toward the path. Zaki steadies the other side with both hands. One corner catches on the paving, and he lifts it just enough to free it. ‘Now it will slide,’ he says. The crate is tilted but still under the canvas. Ravi moves his sleeve over the tray as a gust brings rain near."
        "You tipped the crate without moving it out."
        :after #("choose-slide")
        :pattern "tip ?thing toward the path")

      (Beat "slide-crate" "slide-crate" crate
        "You push the tipped crate while Zaki guides its far edge. It scrapes across the paving and comes to rest on the clear patch. He lets it stand there, rain leaving spots on its side. Under the canvas there is a long space beside the bench. ‘That's enough for two pairs of feet,’ Zaki says, setting his own feet in the space to show you."
        "You and Zaki slid the crate onto the patch."
        :after #("tip-crate")
        :reveal #(#(crate patch))
        :pattern "slide ?thing to the patch")

      (Beat "slide-tray" "slide-tray" zaki.id
        "Zaki holds the canvas edge up while you carry the small tray into the cleared space. Ravi's closed tin stays on the tray, with the thin sheet inside it. You set the tray down where it will not be under anyone's feet. Zaki lets the canvas fall again. Outside, the crate takes another dark spot of rain, but its sides still stand."
        "You moved the tray and closed tin under the canvas."
        :after #("slide-crate")
        :reveal #(#(tray shelter))
        :pattern "shelter the tray with ?thing")

      (Beat "slide-end" "slide-end" zaki.id
        "Ravi steps under the canvas beside Zaki, and both turn to face the rain. Their shoulders fit with a little space between them. Zaki watches a drop run down the crate on the patch. ‘I know what I'll be fetching when this stops,’ he says. Ravi grins. ‘And now you know the mark is round.’ The closed tin rests on its tray beside them."
        "Ravi and Zaki settled under the canvas."
        :after #("slide-tray")
        :reveal #(#(ravi.id shelter) #(zaki.id shelter))
        :pattern "settle beside ?thing")

      (Beat "choose-fold" "choose-fold" ravi.id
        "‘Let's fold it,’ you say. Ravi points to the lines already pressed into the cardboard. ‘It will go flat along those, I think.’ Zaki looks at the bench. ‘All right. I can stand, and the crate can stay dry.’ The crate is still standing where Zaki left it. Ravi asks you to start at the open top, where the sides can move."
        "You chose to fold the crate and use the bench."
        :after #("weigh-room")
        :group "crate-choice"
        :pattern "try folding with ?thing")

      (Beat "fold-crate" "fold-crate" crate
        "You press the two short sides inward along their old creases. At first the bottom holds the crate open; then Zaki lifts one corner and the sides come together with a soft crackle. You smooth the cardboard flat. ‘It takes a good deal less room that way,’ Ravi says. The folded crate is still on the paving under the canvas."
        "You folded the crate flat under the canvas."
        :after #("choose-fold")
        :pattern "fold ?thing along the creases")

      (Beat "lay-crate" "lay-crate" crate
        "You lift the folded crate and lay it flat on the bench. Zaki presses a corner that wants to rise, then leaves it alone. There is now a clear space on the paving beside the bench. Ravi puts one boot there and turns, testing the room without knocking the cardboard. ‘Two people can stand here,’ he says. ‘The bench will have to wait.’"
        "You laid the folded crate on the bench."
        :after #("fold-crate")
        :reveal #(#(crate bench))
        :pattern "lay ?thing on the bench")

      (Beat "fold-tray" "fold-tray" ravi.id
        "Ravi lifts the tray with you and guides it into the space beside the bench. His closed tin stays on the tray, its lid firmly in place over the sheet. Zaki holds the canvas edge out of the way. You set the tray down clear of the standing space. A little rain runs off the canvas, but the folded cardboard stays dry on the bench."
        "You and Ravi moved the tray and closed tin under the canvas."
        :after #("lay-crate")
        :reveal #(#(tray shelter))
        :pattern "set the tray inside with ?thing")

      (Beat "fold-end" "fold-end" ravi.id
        "Ravi steps under the canvas beside Zaki. Zaki glances at the flat crate on the bench and taps one of its creases. ‘I can open it again when I need it,’ he says. Ravi looks out at the rain. ‘And I can show you the circle again when the light is better.’ For now they stand together, with the tin on its tray beside them."
        "Ravi and Zaki settled beside the folded crate."
        :after #("fold-tray")
        :reveal #(#(ravi.id shelter) #(zaki.id shelter))
        :pattern "stand with ?thing beneath the canvas")

      (Beat "rain-talk" "rain-talk" zaki.id
        "‘It came down all at once,’ Zaki says. ‘I heard it on the canvas before I felt it on my neck.’ He laughs at the thought of his first rush to move the crate. ‘I was looking at the top of the shelter, not at the space underneath. A dry roof is no use to me if I can't get under it.’"
        "Zaki described the sudden rain and his mistake."
        :after #("hear-zaki")
        :pattern "ask ?thing about the rain")

      (Beat "tin-talk" "tin-talk" ravi.id
        "Ravi says the small tin is his; he normally keeps it on a shelf at home. ‘I brought it out because the lid fits, and because it sits well in my hand.’ Its plain cream surface has a gray edge. He gives you a quick smile. ‘I don't mind showing you what's inside, but please let me handle the tin.’"
        "Ravi described his tin and kept its handling in his own hands."
        :after #("hail-ravi")
        :pattern "ask ?thing about the tin")

      (Beat "sheet-talk" "sheet-talk" ravi.id
        "‘I made that circle very lightly,’ Ravi says. ‘Zaki heard me talking about the sheet and thought I had made a square.’ He holds a finger and thumb close together to show how small the mark is. ‘I wanted him to see it for himself. A darker mark would be easier to see, but it would not be the same one.’"
        "Ravi explained why the faint circle mattered."
        :after #("study-sheet")
        :pattern "ask ?thing about the circle")

      (Beat "bench-talk" "bench-talk" zaki.id
        "Zaki looks toward the bench. ‘It's a useful place to rest something flat,’ he says. ‘Not a very wide place to sit two people, though.’ He holds his hands apart to show the width. ‘I'd rather stand with Ravi than have one of us sitting dry while the other gets wet. The bench can be a seat again another time.’"
        "Zaki explained what he would give up to share the shelter."
        :after #("hear-zaki")
        :pattern "ask ?thing about the bench")

      (Beat "ways-talk" "ways-talk" ravi.id
        "Ravi traces a line in the air with one finger. ‘Sliding needs a clear way across the paving. Folding needs the sides to meet along their creases.’ He glances at Zaki. ‘I like the tin on the tray, with its lid on while it travels.’ Zaki nods. ‘And I'd like to be able to use my crate again.’"
        "Ravi described the different movements the two plans need."
        :after #("weigh-room")
        :pattern "ask ?thing about the two ways")
    )
    :rooms [road.id cafe.id home.id]
    :closed [home.id]
    :cast {ravi.id road.id zaki.id road.id}
    :props {tin.id ravi.id
            shelter road.id
            crate shelter
            bench shelter
            patch road.id
            tray road.id
            lid tin.id
            sheet tin.id}
    :local
      {shelter (Entity "feature" "the canvas shelter" #("canvas" "shelter")
                 "A small canvas shelter stands beside the public path.")
       crate (Entity "feature" "the crate" #("cardboard crate" "box")
               "An empty cardboard crate has creases along its sides.")
       bench (Entity "feature" "the bench" #("bench")
               "A narrow bench stands under the canvas.")
       patch (Entity "feature" "the clear patch" #("patch")
               "A clear patch of paving lies beside the path.")
       tray (Entity "feature" "the small tray" #("tray")
              "A small tray has a raised edge.")
       lid (Entity "feature" "the tin lid" #("lid")
             "The cream lid fits Ravi's oval tin.")
       sheet (Entity "feature" "the thin sheet" #("sheet" "paper")
               "A thin sheet has a faint little circle.")}
    :fixtures [tin.id shelter crate bench patch tray lid sheet]
    :open-holders {shelter "in" bench "on" patch "on" tray "on" tin.id "in"}
    :holder-covers {tin.id lid}
    :aliases {ravi.id #("ravi") zaki.id #("zaki") tin.id #("ravi tin" "pocket tin")}
    :details {tin.id "Ravi's small cream tin is oval, with a plain face and a gray edge."}
    :answers {"where is ravis tin" tin-place
              "where is the sheet" sheet-place
              "where is the crate" crate-place
              "what happened to the crate" crate-state
              "what is the plan" plan-state
              "who is under the canvas" shelter-state}
    :village v))

(setv common
  #("hail ravi under the canvas"
    "hear zaki on the crate"
    "ask ravi to open the tin"
    "study the thin sheet in the tin"
    "ask ravi to close the tin"
    "weigh the room with zaki"))

(setv slide-route
  #("try sliding with zaki"
    "tip the crate toward the path"
    "slide the crate to the patch"
    "shelter the tray with zaki"
    "settle beside zaki"))

(setv fold-route
  #("try folding with ravi"
    "fold the crate along the creases"
    "lay the crate on the bench"
    "set the tray inside with ravi"
    "stand with ravi beneath the canvas"))

(setv walkthroughs
  {"slide-end" (+ common slide-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"slide-end"
     (+ common
        #("ask zaki about the rain"
          "ask ravi about the tin"
          "ask ravi about the circle"
          "ask zaki about the bench"
          "ask ravi about the two ways")
        slide-route)
   "fold-end"
     (+ common
        #("ask zaki about the rain"
          "ask ravi about the tin"
          "ask ravi about the circle"
          "ask zaki about the bench"
          "ask ravi about the two ways")
        fold-route)})
