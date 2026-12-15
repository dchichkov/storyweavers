"A borrowed marker gives Em's sliding sheet two possible resting places."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "dove-parish-hall-tea-nook-location-marker")
      hall (v.fact "dove-parish-hall")
      nook (v.fact "dove-parish-hall-tea-nook")
      street (v.fact "dove-street")
      nell (v.fact "nell-reed")
      em (v.fact "em-daw")
      shelf "sloping-tea-shelf"
      ground "sloping-tea-ground"
      tray "sloping-tea-tray"
      sheet "sloping-tea-sheet")

(assert (= (marker.one "owner") hall.id))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")
             (= (marker.attribute "mark") "none")))
(assert (and (marker.allowed? "lend" nell.id)
             (marker.allowed? "shift" nell.id)))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get em.fields "pronouns") "they")
             (in em.id (nell.targets "neighbor"))))
(assert (and (= (get nook.fields "access") "public")
             (= (get (get nook.slots "shelf") "access") "keeper")
             (= (get (get nook.slots "shelf") "height") "high")
             (= (street.attribute "access") "open")
             (in hall.id (street.targets "buildings"))))

(setv entry-room street.id
      anchor-facts #("dove-parish-hall-tea-nook-location-marker"
                     "dove-parish-hall" "dove-parish-hall-tea-nook"
                     "dove-street" "nell-reed" "em-daw"))

(defn marker-place [w] (at-item w marker.id))
(defn sheet-place [w] (at-item w sheet))
(defn tray-place [w] (at-item w tray))

(defn slip-state [w]
  (cond
    (in "recover-sheet" w.story)
      "Em saw the sheet slide off the tray. You returned it to the tray."
    (in "sheet-slips" w.story)
      "Em saw the sheet slide off the tray. It is on the paving."
    True
      "The sheet is on the tray. Em has not yet seen it slide off."))

(defn choice-state [w]
  (cond
    (in "set-weight" w.story)
      "The marker rests on the sheet as a weight."
    (in "wedge-tray" w.story)
      "The marker rests under one end of the tray as a wedge."
    (in "choose-weight" w.story)
      "Nell and Em chose a weight. The marker has not yet been set down."
    (in "choose-wedge" w.story)
      "Nell and Em chose a wedge. The marker has not yet been set down."
    (in "discuss-uses" w.story)
      "A weight on the sheet and a wedge under the tray are both possible."
    True
      "No use for the marker has been chosen."))

(defn test-state [w]
  (cond
    (in "test-weight" w.story)
      "Em lifted the free edge of the sheet and let it settle under the marker."
    (in "test-wedge" w.story)
      "Em watched the sheet settle against the raised edge of the tilted tray."
    (in "test-tray" w.story)
      "Em tested the tray before either use was chosen. Its low end let the sheet slide."
    True
      "Em has not yet tested the tray with you."))

(defn marker-plan [w]
  (cond
    (in "set-weight" w.story)
      "Nell lent the marker for use as a weight on the sheet."
    (in "wedge-tray" w.story)
      "Nell lent the marker for use under the tray."
    (in "fetch-marker" w.story)
      "Nell brought the marker from the high shelf and is holding it."
    (in "ask-marker" w.story)
      "Nell agreed to fetch the marker; it is still on the shelf."
    True
      "Nell has not yet been asked to fetch the marker."))

(setv story-type
 (connected-story
  "Em's Sheet and the Sloping Tray" street.id
  "A sheet of paper begins creeping across a tray outside Dove Parish Hall. Em reaches for it, but a little puff of air lifts the near corner. Nell hears the tray scrape on the paving and turns. Em needs to read the sheet while keeping both hands free for their bag. The tray has a raised edge, but it is not sitting level."
  "Help Em keep the sheet where they can read it."
  {"weight-end" #("sheet-weighted"
                  "Nell says quietly, ‘The tea is doing the reading today.’")
   "wedge-end" #("tray-wedged"
                 "Nell says quietly, ‘The tea has a very small table now.’")}
  #(
    (Beat "hear-scrape" "hear-scrape" nell.id
     "Nell stops at the scrape. ‘That tray didn't sound happy,’ she says. Em has set a sheet on it to read while they sort the things in their bag. The tray is on the paving outside the hall, with its long edge toward the street. Em catches the corner of the sheet for a moment, then reaches for their bag again."
     "Nell heard the tray scrape and noticed Em's sheet."
     :pattern "hear the scrape with ?thing")

    (Beat "sheet-slips" "sheet-slips" em.id
     "The corner rises. Em tries to catch it with an elbow, but the sheet slides over the low end of the tray and lands on the paving. ‘Oh, I thought that edge would stop it,’ they say. Nell bends toward the paper, then leaves you a clear way to reach it. The sheet has landed face up beside the tray."
     "The sheet slipped from the tray onto the paving."
     :after #("hear-scrape")
     :reveal #(#(sheet ground))
     :pattern "watch the sheet slip with ?thing")

    (Beat "recover-sheet" "recover-sheet" em.id
     "You lift the sheet from the paving and lay it back in the tray. Em holds the tray still while you smooth the paper with your palm. There is a little grit on one corner, but the writing is still clear. ‘Thank you,’ they say. ‘I need to read it, not chase it all the way down Dove Street.’"
     "You returned the sheet to the tray."
     :after #("sheet-slips")
     :reveal #(#(sheet tray))
     :pattern "recover the sheet with ?thing")

    (Beat "notice-slope" "notice-slope" em.id
     "Em puts a fingertip at each end of the tray. One end sits lower on the paving. ‘I put the blame on the air,’ they say, ‘but I gave the sheet a little hill to run down.’ Nell smiles. The raised edge is shallow, and the sheet is already close to it. Em would rather not hold the page throughout their reading."
     "Em noticed that one end of the tray is low."
     :after #("recover-sheet")
     :pattern "notice the slope with ?thing")

    (Beat "ask-marker" "ask-marker" nell.id
     "Nell looks toward the hall. ‘There's a small wooden marker on the Tea Nook shelf. I can bring it out and lend it for a little while.’ Its plain faces won't add writing to Em's sheet. Em is interested, but points at the tray: ‘Will a little thing like that actually help?’ Nell says they can try it together."
     "Nell agreed to fetch and lend the hall's marker."
     :after #("notice-slope")
     :pattern "ask ?thing about the wooden marker")

    (Beat "fetch-marker" "fetch-marker" nell.id
     "Nell goes into the hall and returns with the marker from the high shelf in the Tea Nook. She holds the small gray oval in her palm. Its wooden edge is round, and both faces are plain. ‘It's light,’ Em says, leaning closer. ‘I was expecting something with a handle.’ Nell turns it over without setting it down."
     "Nell brought the marker from the Tea Nook shelf."
     :after #("ask-marker")
     :reveal #(#(marker.id nell.id))
     :pattern "ask ?thing to fetch the marker")

    (Beat "test-tray" "test-tray" em.id
     "Em holds the sheet just above the tray, then lowers it at the high end. They let go for a moment. It slides toward the low lip, and Em catches it before it can go over. ‘There,’ they say. ‘Even without that puff, it wants to move.’ Nell keeps the marker in her hand while you all look at the low end."
     "Em tested the slope and caught the sheet at the lip."
     :after #("fetch-marker")
     :pattern "test the tray with ?thing")

    (Beat "discuss-uses" "discuss-uses" nell.id
     "You point to the sheet, then to the low end of the tray. Nell considers the two places. The marker could sit on the sheet as a weight. Or it could go under the low end, so the sheet settles toward the opposite raised edge. Em wants to see as much writing as possible; Nell wants the little marker to stay where they put it."
     "Nell and Em considered a weight and a wedge."
     :after #("test-tray")
     :pattern "discuss the two uses with ?thing")

    (Beat "choose-weight" "choose-weight" em.id
     "‘Let's try the weight,’ Em says. They point to a blank corner of the sheet, away from the lines they need to read. Nell agrees to lend the marker for that use. She still holds it; nobody has moved it onto the paper yet. Em turns the tray a little with one hand, keeping the sheet inside its edge."
     "Em chose to use the marker as a weight."
     :after #("discuss-uses")
     :group "marker-use"
     :pattern "choose the weight with ?thing")

    (Beat "set-weight" "set-weight" nell.id
     "Nell lends you the marker. You set the actual wooden oval on the blank corner of Em's sheet, and Nell takes her hand away. The gray face is easy to see against the pale paper. Em peers around it. ‘That leaves the lines clear,’ they say, and ease their hand off the edge of the tray."
     "You placed the marker on the sheet."
     :after #("choose-weight")
     :reveal #(#(marker.id sheet))
     :pattern "set the weight with ?thing")

    (Beat "test-weight" "test-weight" em.id
     "Em lifts the free corner of the sheet and lets it fall. The paper settles with a soft sound while the marker stays on its blank corner. Em reads the first line, then the next, with both hands at their bag. ‘I can see it,’ they say. ‘And I haven't had to put a finger on every word.’"
     "Em tested the weighted sheet and read the first lines."
     :after #("set-weight")
     :pattern "test the weight with ?thing")

    (Beat "weight-end" "weight-end" nell.id
     "Em finishes reading the sheet and leaves it on the tray for the moment. The marker remains on its blank corner. Nell watches Em close their bag and gives them a quick smile. She can return the marker to the Tea Nook shelf after Em has finished with the paper. For now, the little gray oval is still doing its new job."
     "The sheet remains on the tray with the marker on it."
     :after #("test-weight")
     :pattern "finish the weighted reading with ?thing")

    (Beat "choose-wedge" "choose-wedge" em.id
     "‘The wedge, please,’ Em says. ‘I'd like the whole page clear.’ Nell agrees to lend the marker for that use and shows you its round edge. She is still holding it; the tray has not been raised yet. Em points out the low end once more, then moves their hands away so you can reach it."
     "Em chose to use the marker as a wedge."
     :after #("discuss-uses")
     :group "marker-use"
     :pattern "choose the wedge with ?thing")

    (Beat "wedge-tray" "wedge-tray" nell.id
     "Nell lends you the marker. You set it on the paving and lift the low end of the tray onto it. The oval is partly visible beneath the edge. The tray now tilts toward its opposite lip, and the sheet settles against that raised side. Em watches the writing come into view. ‘All of it,’ they say, pleased."
     "You set the marker under the low end of the tray."
     :after #("choose-wedge")
     :reveal #(#(marker.id ground) #(tray marker.id))
     :pattern "wedge the tray with ?thing")

    (Beat "test-wedge" "test-wedge" em.id
     "Em lifts the near corner of the sheet and lets it settle again. It slides a little toward the raised lip, not out over the paving. They read down the page without a weight covering any of the lines. Nell crouches to see the gray edge under the tray. ‘Still there,’ she says. Em closes their bag with both hands."
     "Em tested the tilted tray and read the sheet."
     :after #("wedge-tray")
     :pattern "test the wedge with ?thing")

    (Beat "wedge-end" "wedge-end" nell.id
     "Em finishes reading and leaves the sheet against the raised lip for the moment. The tray still rests on the wooden marker. Nell stands beside it while Em closes their bag. She can return the marker to the Tea Nook shelf after Em has finished with the paper. Em gives the little gray edge one last interested look."
     "The sheet remains in the tray, which rests on the marker."
     :after #("test-wedge")
     :pattern "finish the tilted reading with ?thing")

    (Beat "ask-list" "ask-list" em.id
     "‘It's a list for my own errands,’ Em says. ‘I wrote it in a hurry, and now I have to read my own writing.’ They give a bright laugh and trace a line in the air. ‘That one says bread. I know because I remember writing it, not because the letters are helping.’ Nell asks whether bread is first."
     "Em explained why they need to read the sheet."
     :after #("hear-scrape")
     :pattern "ask ?thing about the list")

    (Beat "ask-hall" "ask-hall" nell.id
     "Nell glances at the hall door. ‘The marker belongs to the hall,’ she says. ‘I help look after the place, so I can lend it for this.’ She describes the Tea Nook shelf with a hand held high. Em looks up at the imagined height. ‘I'd need a very long arm,’ they say. Nell's quick smile returns."
     "Nell described the hall marker and its high shelf."
     :after #("hear-scrape")
     :pattern "ask ?thing about the hall")

    (Beat "ask-tray" "ask-tray" em.id
     "Em runs a finger along the raised edge of the tray. ‘I brought this out because I wanted a clear place for the sheet,’ they say. ‘The edge looked enough to me.’ They show you its shallow lip with a thumb. Nell presses her own thumb beside it and says, ‘It's a very polite little edge.’ Em laughs."
     "Em described the shallow edge of the tray."
     :after #("hear-scrape")
     :pattern "ask ?thing about the tray")

    (Beat "ask-slip" "ask-slip" em.id
     "‘I saw the corner lift first,’ Em says. ‘Then I tried to catch it with my elbow. That wasn't my best idea.’ They make a small, awkward movement to show you, without touching the sheet. Nell tries the same movement and nearly bumps her own arm. ‘Mine isn't any better,’ she says. Em's laugh carries along the quiet street."
     "Em described their attempt to catch the sheet."
     :after #("sheet-slips")
     :pattern "ask ?thing about the slip")

    (Beat "read-line" "read-line" em.id
     "Em tells you what they wrote on the first line: bread, then apples. ‘I put the two together because I kept remembering one and not the other,’ they say. Nell suggests drawing a little apple next time. ‘Then I'd spend the afternoon drawing apples,’ Em replies. They make a circle in the air, complete with a very long stem."
     "Em shared the first line of their list."
     :after #("recover-sheet")
     :pattern "read the first line with ?thing")

    (Beat "ask-wood" "ask-wood" nell.id
     "Nell describes the marker as a small, plain wooden oval. ‘There's no picture on either face,’ she says. ‘It's a good shape to hold, though.’ Em cups a hand to show the size they imagine. Nell adjusts the space between their fingers. ‘About that. You wouldn't need both hands for it.’ Em studies their own palm and nods."
     "Nell described the shape and plain faces of the marker."
     :after #("ask-marker")
     :pattern "ask ?thing about the wooden shape")
   )
  :rooms [street.id hall.id nook.id]
  :cast {nell.id street.id em.id street.id}
  :props {marker.id shelf
          shelf nook.id
          ground street.id
          tray ground
          sheet tray}
  :local {shelf (Entity "feature" "the high shelf" #("high shelf" "shelf")
                       "A high shelf in the Tea Nook.")
          ground (Entity "feature" "the paving" #("paving" "ground")
                        "Paving outside Dove Parish Hall.")
          tray (Entity "feature" "the shallow tray" #("tray")
                       "A tray with a shallow raised edge.")
          sheet (Entity "feature" "the errand sheet" #("sheet" "paper")
                        "Em's sheet has a list written on it.")}
  :details {street.id "Dove Street is paved. The hall stands beside the street."
            hall.id "Dove Parish Hall has a wooden front door."
            nook.id "The Tea Nook is a public place inside the hall."}
  :aliases {nell.id #("nell")
            em.id #("em")
            marker.id #("marker" "wooden marker" "tea nook marker")}
  :fixtures [marker.id shelf ground tray sheet]
  :open-holders {shelf "on" ground "on" tray "in" sheet "on" marker.id "on"}
  :answers {"where is the tea nook location marker" marker-place
            "where is the sheet" sheet-place
            "where is the tray" tray-place
            "what happened to the sheet" slip-state
            "what use was chosen" choice-state
            "what did em test" test-state
            "what did nell agree" marker-plan}
  :village v))

(setv common
 #("hear the scrape with nell"
   "where is the sheet"
   "watch the sheet slip with em"
   "where is the sheet"
   "recover the sheet with em"
   "where is the sheet"
   "notice the slope with em"
   "ask nell about the wooden marker"
   "where is the tea nook location marker"
   "ask nell to fetch the marker"
   "where is the tea nook location marker"
   "test the tray with em"
   "discuss the two uses with nell"))

(setv walkthroughs
 {"weight-end"
  (+ common
     #("choose the weight with em"
       "where is the tea nook location marker"
       "set the weight with nell"
       "where is the tea nook location marker"
       "test the weight with em"
       "finish the weighted reading with nell"))
  "wedge-end"
  (+ common
     #("choose the wedge with em"
       "where is the tea nook location marker"
       "where is the tray"
       "wedge the tray with nell"
       "where is the tea nook location marker"
       "where is the tray"
       "test the wedge with em"
       "finish the tilted reading with nell"))})

(setv optional-walkthroughs
 {"weight-end"
  (+ common
     #("ask em about the list"
       "ask nell about the hall"
       "ask em about the tray"
       "ask em about the slip"
       "read the first line with em"
       "ask nell about the wooden shape"
       "choose the weight with em"
       "where is the tea nook location marker"
       "set the weight with nell"
       "where is the tea nook location marker"
       "what use was chosen"
       "test the weight with em"
       "what did em test"
       "finish the weighted reading with nell"))
  "wedge-end"
  (+ common
     #("ask em about the list"
       "ask nell about the hall"
       "ask em about the tray"
       "ask em about the slip"
       "read the first line with em"
       "ask nell about the wooden shape"
       "choose the wedge with em"
       "where is the tea nook location marker"
       "where is the tray"
       "wedge the tray with nell"
       "where is the tea nook location marker"
       "where is the tray"
       "what use was chosen"
       "test the wedge with em"
       "what did em test"
       "finish the tilted reading with nell"))})
