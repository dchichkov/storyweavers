"A single dry board for two errands."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "gorsewell-21-gorse-way")
      road (v.fact "gorse-way")
      lou (v.fact "lou-hart")
      kit (v.fact "kit-hart")
      usha (v.fact "usha-patel")
      pump (v.fact "gorse-pump-house")
      patch "gorse-deadline-patch"
      tray "gorse-deadline-tray"
      board "gorse-deadline-board"
      picture "gorse-deadline-picture"
      bread "gorse-deadline-bread"
      smear "gorse-deadline-smear")

(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get kit.fields "pronouns") "he")
             (= (get usha.fields "pronouns") "she")))
(assert (and (in kit.id (home.targets "residents"))
             (in lou.id (kit.targets "parent"))))
(assert (= (road.attribute "access") "open"))
(assert (and (pump.allowed? "manage" lou.id)
             (in usha.id (lou.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("gorsewell-21-gorse-way" "gorse-way" "lou-hart"
                     "kit-hart" "usha-patel" "gorse-pump-house"))

(defn picture-place [w]
  (setv place (.get w.positions picture)
        board-place (.get w.positions board))
  (cond
    (and (= place board) (= board-place usha.id))
      "The picture is on the board in Usha's hands."
    (and (= place board) (= board-place "pack"))
      "The picture is on the board you're carrying."
    (= place board) "The picture is on the board."
    (= place patch) "The picture is on the pavement patch."
    True (at-item w picture)))

(defn bread-place [w]
  (cond
    (= (.get w.positions bread) tray) "The wrapped bread is on the tray."
    (= (.get w.positions bread) picture) "The wrapped bread is on the picture."
    (= (.get w.positions bread) "pack") "You're carrying the wrapped bread."
    (= (.get w.positions bread) usha.id) "Usha has the wrapped bread."
    True (at-item w bread)))

(defn errands-place [w]
  (+ (picture-place w) " " (bread-place w)))

(defn first-errand [w]
  (cond
    (.get w.story "choose-picture")
      "The picture was chosen to go first. The bread can go on Usha's next trip."
    (.get w.story "choose-bread")
      "The bread was chosen to go first. The picture can go on Usha's next trip."
    True "Neither errand has been chosen to go first."))

(defn paint-state [w]
  (if (.get w.story "rest-bread")
    "The bread wrapper pressed a pink smear across Kit's picture."
    "Kit's pink paint was still wet when he tested it. There is no wrapper smear on the picture."))

(defn board-state [w]
  (at-item w board))

(defn deadline-state [w]
  (cond
    (.get w.story "picture-end")
      "Usha is ready to take the picture before the bell; the bread must wait for her next trip."
    (.get w.story "bread-end")
      "Usha is ready to take the bread before the bell; the picture must wait for her next trip."
    (.get w.story "give-board")
      "Usha has the picture. The bread is still waiting for her next trip."
    (.get w.story "give-bread")
      "Usha has the bread. The picture is still waiting for her next trip."
    True
      "Usha has time to take one errand before the bell and return for the other afterward."))

(setv story-type
  (connected-story
    "Kit's Pink Edge"
    road.id
    "A sheet of paper glides out of Kit's hands and lands on the pavement outside 21 Gorse Way. Its pink edge is still wet. Beside it, a wrapped loaf waits on a tray. Usha is on her way to school with one hand free, and the bell is close. Lou catches the tray before it tips. ‘One trip now, one after the bell,’ Usha says. Kit looks from the bread to his picture."
    "Help Lou, Kit and Usha decide which errand goes before the bell, then get it ready for Usha."
    {"picture-end" #("picture-first" "Usha sets off ready to take the picture first. The wrapped bread waits on the tray for her return.")
     "bread-end" #("bread-first" "Usha sets off ready to take the bread first. Kit's marked picture waits on the pavement for her return.")}
    #(
      (Beat "news" "catch-news" lou.id
        "Lou steadies the tray with a boot and lets out a breath. ‘The bread is for school. Kit's picture is for his class, too. Usha offered to take them, but her other hand is full and the bell is nearly due.’ They point to a thin board beside the pavement. ‘We can get one ready in time. Will you help us choose which?’"
        "Lou explained why only one errand can go before the bell."
        :pattern "catch the news from ?thing")

      (Beat "wet-edge" "test-edge" kit.id
        "Kit crouches beside the picture. ‘I thought that side was dry,’ he says, and touches a corner with one fingertip. Pink comes away on his finger. He draws his hand back before it reaches the picture again. ‘Oh. I only painted it a little while ago.’ The paper stays on the pavement; the test has not moved it."
        "Kit discovered that the pink edge was still wet."
        :after #("news") :pattern "test the pink edge with ?thing")

      (Beat "board-plan" "study-board" lou.id
        "Lou turns a hand above the board without lifting it. ‘It's flat enough for the picture. You could slide the paper onto it, carry the board, and give the whole thing to Usha.’ They glance at the loaf. ‘Or the wrapped bread can go by itself. There isn't time for Usha to take one, come back, and get the other before the bell.’"
        "Lou described how the board could carry the picture."
        :after #("wet-edge") :pattern "study the board with ?thing")

      (Beat "bell" "count-time" usha.id
        "Usha shifts the bag in her other hand. ‘I'm going past the school now,’ she says. ‘I can carry the board or the loaf, not both with this bag. I'll come back for whichever stays.’ Her low voice is quick but clear. Kit asks whether the bell has gone already. ‘Not yet,’ she says. ‘There is time to get one ready.’"
        "Usha offered a first trip and a later return."
        :after #("board-plan") :pattern "count the time with ?thing")

      (Beat "weigh" "weigh-errands" kit.id
        "Kit studies the wrapped loaf, then his picture. ‘The class can see my picture later,’ he says quietly. ‘But I wanted it there when we start.’ Lou says the bread can wait for Usha's return, too, though it will miss the start. Kit looks at you. ‘You can choose. I'll help with whichever goes first.’ Nothing has been moved for either trip yet."
        "Kit described what he wanted and left the choice to the visitor."
        :after #("bell") :pattern "weigh the errands with ?thing")

      (Beat "choose-picture" "choose-picture" kit.id
        "You choose the picture for the first trip. Kit's shoulders lift. ‘The board, then,’ he says. Lou points out the dry side of the paper where you can start sliding it. Usha makes room in her free hand, but does not take anything yet. The picture is still on the pavement, and the wrapped bread remains on its tray."
        "The picture was chosen; neither errand moved."
        :after #("weigh") :group "first-trip" :pattern "choose the picture with ?thing")

      (Beat "slide-picture" "slide-picture" picture
        "You ease the dry edge of the paper up and slide the board underneath. Kit holds his breath until the last corner clears the pavement. The pink paint stays on top, away from your fingers. ‘There,’ he says, so softly that Lou leans down to hear. The picture now rests on the board; the bread has not left its tray."
        "The picture moved from the pavement onto the board."
        :after #("choose-picture") :reveal #(#(picture board))
        :pattern "slide ?thing onto the board")

      (Beat "lift-board" "lift-board" board
        "You lift the board with both hands, keeping it level. The paper shifts a little, and Kit points to the corner before it can slide over the edge. You steady it with a finger on the dry part. ‘That's my best tree,’ he says, showing Lou a green shape near the middle. The picture travels with the board; Usha waits beside you."
        "The visitor lifted the board with the picture on it."
        :after #("slide-picture") :reveal #(#(board "pack"))
        :pattern "lift ?thing level")

      (Beat "give-board" "give-board" usha.id
        "You offer Usha the board. She takes its edge in her free hand and brings it close against her bag, keeping the picture on top. Kit watches the pink paint rather than her face. ‘I can keep it level,’ she tells him. The board and picture are now with Usha. On the tray, the wrapped bread is still waiting."
        "Usha took the board and the picture."
        :after #("lift-board") :carry #(board) :reveal #(#(board usha.id))
        :pattern "offer the board to ?thing")

      (Beat "picture-end" "finish-picture" kit.id
        "Kit holds his pink fingertip up for Lou to see. ‘I nearly put the bread on that,’ he says. Lou grins. ‘And now you know why the board was useful.’ Usha turns toward the school with the board in hand. Kit stays by the tray with Lou; the loaf can go when Usha comes back after the bell."
        "The picture went first; the bread waits on the tray."
        :after #("give-board") :pattern "send the picture with ?thing")

      (Beat "choose-bread" "choose-bread" kit.id
        "You choose the bread for the first trip. Kit looks down at his picture, then nods. ‘They can see mine later,’ he says. Usha reaches for her bag strap, leaving her other hand ready for the loaf. Lou asks Kit to make a little room beside the tray. For now the bread is still on the tray and the picture is still on the pavement."
        "The bread was chosen; neither errand moved."
        :after #("weigh") :group "first-trip" :pattern "choose the bread with ?thing")

      (Beat "rest-bread" "rest-bread" kit.id
        "Kit reaches to make room and lifts the wrapped loaf from the tray. ‘Just here for a second,’ he says, setting it on the picture. He has forgotten the wet pink edge. When he sees the wrapper touch it, his face falls. A pink smear spreads across the paper. The loaf rests on the picture, and the mark remains visible beside it."
        "Kit set the loaf on the picture and made a pink smear."
        :after #("choose-bread") :reveal #(#(bread picture) #(smear picture))
        :pattern "make room with ?thing")

      (Beat "lift-bread" "lift-bread" bread
        "You lift the wrapped loaf from the picture by the dry part of its wrapper. A little pink stays on the wrapper and a wider smear stays on the paper. Kit reaches toward the mark, then stops. ‘I knew it was wet,’ he says. Lou kneels beside him. ‘You found out before; it was easy to forget in a hurry.’"
        "The visitor lifted the bread; the smear stayed on the picture."
        :after #("rest-bread") :reveal #(#(bread "pack"))
        :pattern "lift ?thing by the wrapper")

      (Beat "give-bread" "give-bread" usha.id
        "You pass the loaf to Usha. She takes it in her free hand and turns the marked part of the wrapper upward. ‘The bread is still wrapped,’ she says. Kit points to the picture on the pavement. Usha bends to see the pink smear. ‘I'll come back for it after the bell. Your class can see the tree as well as the mark.’"
        "Usha took the wrapped bread; the marked picture stayed behind."
        :after #("lift-bread") :carry #(bread) :reveal #(#(bread usha.id))
        :pattern "offer the loaf to ?thing")

      (Beat "bread-end" "finish-bread" kit.id
        "Kit looks at the smear for a long moment. ‘The tree is still there,’ he says, and traces its shape in the air without touching the paper. Lou sits beside him on the low curb. Usha turns toward the school with the loaf. The picture stays on the pavement for her later trip, with the pink mark where the wrapper pressed it."
        "The bread went first; the marked picture waits on the pavement."
        :after #("give-bread") :pattern "send the bread with ?thing")

      (Beat "tree-story" "hear-tree" kit.id
        "‘I drew the tree from outside our home,’ Kit says. ‘The pink isn't blossom. It's the sky behind it.’ He makes a wide shape with both hands, then laughs at himself. ‘Lou said a sky doesn't have to be blue. I used the pink because I had a lot left.’ He tells you this without touching the paper again."
        "Kit explained the tree and the pink sky."
        :after #("wet-edge") :pattern "hear the tree story from ?thing")

      (Beat "home-story" "hear-home" lou.id
        "Lou glances toward the blue trim of 21 Gorse Way. ‘Kit wanted the tree and the house in one picture. He tried it from the front path, but the tree was too big for his paper.’ They spread their hands to show you. ‘So he kept the tree and left the house out. I think that was a good change.’"
        "Lou described Kit's earlier choice of view."
        :after #("news") :pattern "hear the home story from ?thing")

      (Beat "bread-story" "hear-bread" usha.id
        "‘I wrapped the loaf before I came out,’ Usha says. ‘It was still warm, so I left a little room in the paper. The school asked for bread today, and I said I'd bring it.’ She smiles at Kit. ‘A late loaf is still a loaf. I would rather it arrived at the start, but I can make the second trip.’"
        "Usha explained why she hoped to bring the bread first."
        :after #("bell") :pattern "hear the loaf story from ?thing")

      (Beat "bell-story" "hear-bell" kit.id
        "Kit makes a small ringing sound, then stops and looks up at Lou. ‘The bell means we start, not that the door vanishes,’ he says. ‘My class can look at the picture later if they have to.’ He rubs the pink fingertip against his thumb and finds the color is still there. ‘I would like them to see it at the start, though.’"
        "Kit explained why the start of class matters to him."
        :after #("bell") :pattern "hear the bell story from ?thing")

      (Beat "pump-story" "hear-pump" lou.id
        "Lou points along Gorse Way toward the pump house. ‘I look after that place, too. Sometimes a job there waits while I do another one first.’ They shake their head. ‘That doesn't make this choice easy for Kit. His picture is his, and the class is expecting it.’ Kit gives Lou a quick smile and looks back at you."
        "Lou connected the choice to their work without choosing for Kit."
        :after #("weigh") :pattern "hear the pump story from ?thing")

      (Beat "return-story" "hear-return" usha.id
        "Usha looks toward the way she will go. ‘I'll come back here after the bell for the other thing,’ she says. ‘I know where Lou and Kit are waiting.’ She gives Kit a quick smile. ‘You don't have to run after me with it.’ Kit asks if she knows the way to his class. ‘I do,’ she says. ‘You showed me.’"
        "Usha explained her return and recalled Kit showing her the way."
        :after #("weigh") :pattern "hear the return plan from ?thing")
      )
    :rooms [road.id home.id pump.id]
    :closed [home.id pump.id]
    :cast {lou.id road.id kit.id road.id usha.id road.id}
    :props {patch road.id tray road.id board road.id picture patch bread tray smear None}
    :local {
      patch (Entity "feature" "pavement patch" #("patch")
              "A clear patch of pavement outside 21 Gorse Way.")
      tray (Entity "feature" "bread tray" #("tray")
             "A shallow tray beside the pavement.")
      board (Entity "feature" "dry board" #("board")
              "A thin, flat board, large enough for Kit's picture.")
      picture (Entity "item" "school picture" #("picture")
                "Kit's picture has a green tree and a pink sky.")
      bread (Entity "item" "wrapped bread" #("bread" "loaf")
              "A loaf in a loose paper wrapper.")
      smear (Entity "feature" "pink smear" #("smear")
              "Pink paint pressed across the picture by the bread wrapper.")}
    :fixtures [patch tray board picture bread smear]
    :open-holders {patch "on" tray "on" board "on" picture "on"}
    :aliases {lou.id #("lou") kit.id #("kit") usha.id #("usha")}
    :answers {"where are the errands" errands-place
              "where is the picture" picture-place
              "where is the bread" bread-place
              "where is the board" board-state
              "which errand goes first" first-errand
              "what happened to the paint" paint-state
              "what can wait" deadline-state}
    :village v))

(setv common
  #("catch the news from lou"
    "test the pink edge with kit"
    "study the board with lou"
    "count the time with usha"
    "weigh the errands with kit"))

(setv picture-route
  #("choose the picture with kit"
    "where are the errands"
    "slide picture onto the board"
    "where are the errands"
    "lift board level"
    "where are the errands"
    "offer the board to usha"
    "where are the errands"
    "send the picture with kit"))

(setv bread-route
  #("choose the bread with kit"
    "where are the errands"
    "make room with kit"
    "where are the errands"
    "lift bread by the wrapper"
    "where are the errands"
    "offer the loaf to usha"
    "where are the errands"
    "send the bread with kit"))

(setv extra
  #("hear the tree story from kit"
    "hear the home story from lou"
    "hear the loaf story from usha"
    "hear the bell story from kit"
    "hear the pump story from lou"
    "hear the return plan from usha"))

(setv walkthroughs
  {"picture-end" (+ common picture-route)
   "bread-end" (+ common bread-route)})

(setv optional-walkthroughs
  {"picture-end" (+ common extra picture-route)
   "bread-end" (+ common extra bread-route)})
