"A welcome that has to change shape on Nettle End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "coppermead-snap-lead")
      mika (v.fact "mika-north")
      jay (v.fact "jay-north")
      zaki (v.fact "zaki-ames")
      snap (v.fact "coppermead-snap")
      street (v.fact "nettle-end")
      pond (v.fact "pond-walk")
      sheet "welcome-scene-sheet"
      board "welcome-scene-board"
      patch "welcome-scene-patch"
      tray "welcome-scene-tray"
      basket "welcome-scene-basket"
      away "welcome-scene-away")

(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.one "owner") mika.id)
             (= (lead.one "used-with") snap.id)))
(assert (and (lead.allowed? "shift" mika.id)
             (lead.allowed? "take" mika.id)))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get jay.fields "pronouns") "they")
             (= (get zaki.fields "pronouns") "he")))
(assert (and (= (get snap.fields "pronouns") "it")
             (= (snap.one "owner") mika.id)))
(assert (and (= (street.attribute "access") "open")
             (in pond.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("coppermead-snap-lead" "mika-north" "jay-north"
                     "zaki-ames" "coppermead-snap" "nettle-end" "pond-walk"))

(defn sheet-place [w] (at-item w sheet))
(defn basket-place [w] (at-item w basket))
(defn lead-place [w] (at-item w lead.id))

(defn mika-place [w]
  (if (in "arrival" w.story)
    "Mika is on Nettle End with Snap."
    "Mika and Snap haven't arrived at the welcome yet."))

(defn path-state [w]
  (if (= (.get w.positions sheet) patch)
    "The welcome sheet is on the path. There is room to lift it from the side."
    "The welcome sheet isn't on the path."))

(defn welcome-state [w]
  (cond
    (in "voice-end" w.story)
      "Jay gave Mika a spoken welcome. Mika has the sheet; Zaki has the basket."
    (in "board-end" w.story)
      "The folded sheet is on the tray, and the bun basket is on the board."
    (in "offer-sheet" w.story)
      "Mika has the sheet. Jay's words are ready, but the welcome hasn't been spoken yet."
    (in "shape-verse" w.story)
      "Jay has found words for a spoken welcome. The sheet is still on the board."
    (in "choose-voice" w.story)
      "Jay chose a spoken welcome. The sheet is still on the board."
    (in "display-basket" w.story)
      "The folded sheet is on the tray, and Zaki has set the basket on the board."
    (in "fold-sheet" w.story)
      "The folded sheet is on the tray. Zaki still has the basket."
    (in "choose-fold" w.story)
      "Jay chose a folded display. The sheet is still on the board."
    (in "compare" w.story)
      "Jay has two ideas: fold the sheet for a display, or make a spoken welcome."
    (in "arrival" w.story)
      "Mika has arrived before the welcome is ready. Jay needs a new plan."
    (in "plan" w.story)
      "Jay wants a surprise welcome for Mika and has asked you to find Zaki."
    True
      "Jay has a welcome sheet, but hasn't explained the plan yet."))

(setv story-type
  (connected-story
    "Jay's Welcome at the Bend"
    street.id
    "A sheet flies off a low board and slides toward the middle of Nettle End. Jay makes a grab for it, misses, and looks at you. ‘That was meant to be a surprise for Mika. Can you help me before it goes any farther?’ A small tray waits beside the board. Footsteps sound on the paving beyond the bend."
    "Help Jay make a welcome for Mika without leaving the sheet in the public path."
    {"board-end" #("folded-welcome"
                   "The folded welcome and the basket make a small display beside the path.")
     "voice-end" #("spoken-welcome"
                   "Mika has the sheet, and Jay's welcome has been spoken aloud.")}

    #((Beat "flight" "catch-flight" jay.id
       "You catch one corner, but the sheet slips between your fingers and settles flat on the path. Jay's glasses flash as they bend to see it. ‘I thought the board would hold it,’ they say. A breeze lifts the edge again. Jay stays at the side rather than chasing it across the paving, and asks you to find a better way to reach it."
       "The sheet blew from the board onto the path."
       :reveal #(#(sheet patch))
       :pattern "catch the flying sheet with ?thing")

      (Beat "spot-gap" "spot-gap" jay.id
       "You and Jay look along the paving. The sheet lies close enough to the side to reach without standing in the middle. Jay points to a clear gap beside the board. ‘There,’ they say, holding out a hand to show you the angle. The paper gives a small rustle, but it hasn't moved from the path yet."
       "Jay found a way to reach the sheet from the side."
       :after #("flight")
       :pattern "spot the clear gap with ?thing")

      (Beat "lift-sheet" "lift-sheet" jay.id
       "You reach from the gap, lift the sheet by two corners, and lay it back on the low board. Jay presses the middle flat with an open hand. The path is clear again. ‘I was going to stretch it out so Mika could see it at once,’ they say. ‘I didn't think a little wind would take it.’"
       "The visitor lifted the sheet onto the board."
       :after #("spot-gap")
       :reveal #(#(sheet board))
       :pattern "lift the sheet with ?thing")

      (Beat "plan" "plan-welcome" jay.id
       "Jay shows you the big blue word on the sheet: WELCOME. They want Mika to find it when they return with Snap. Zaki promised to bring buns, but he is late. ‘I wanted everything ready before Mika got here,’ Jay says. ‘Could you find him on Pond Walk? I'll stay with the sheet so it doesn't fly off again.’"
       "Jay wants to surprise Mika and asks the visitor to find Zaki."
       :after #("lift-sheet")
       :pattern "plan the welcome with ?thing")

      (Beat "call-zaki" "call-zaki" zaki.id
       "Zaki is coming along Pond Walk with a basket against his side. He breaks into a quick smile when you call. ‘The buns took longer than I thought. I hope Jay hasn't been waiting too long.’ He heads around the bend to Nettle End with the basket, asking you to follow. The warm smell of bread stays in the air for a moment."
       "Zaki went to Jay with the basket."
       :after #("plan")
       :reveal #(#(zaki.id street.id))
       :pattern "call ?thing around the bend")

      (Beat "news" "hear-news" zaki.id
       "Zaki lifts the basket a little for Jay to smell. ‘Still warm!’ he says. Then he notices the sheet on the board. He thought Jay had already stretched it across the path, and had planned to come in under it. Jay shakes their head and tells him about the wind. Zaki's smile changes. ‘Then let's find another way to show it.’"
       "Zaki learned that the sheet cannot stay across the path."
       :after #("call-zaki")
       :pattern "hear the bun news from ?thing")

      (Beat "arrival" "watch-arrival" jay.id
       "Boots sound at the bend before anyone has made the display. Mika comes into view with Snap, the gray lead in their hand. Jay's mouth opens, then closes. ‘They're here already!’ Zaki had expected another few minutes. Mika sees Jay and the board, but Jay turns the sheet so the blue word isn't facing them. The surprise needs a different shape now."
       "Mika arrived with Snap and the lead before the welcome was ready."
       :after #("news")
       :reveal #(#(mika.id street.id) #(snap.id street.id))
       :pattern "watch the bend with ?thing")

      (Beat "settle" "settle-snap" mika.id
       "Mika smiles at Jay's very quick turn. ‘Have I come at the wrong time?’ they ask quietly. Snap noses toward the warm basket. Mika keeps hold of the nylon lead and gives Snap room beside them. Jay asks for a moment, and Mika waits at the side with the dog. People can still pass along the paving."
       "Mika waited at the side with Snap and kept the lead."
       :after #("arrival")
       :pattern "make waiting room with ?thing")

      (Beat "compare" "compare-welcomes" jay.id
       "Jay looks from Mika to the sheet. ‘We can't hang it up before they see us now.’ They have two ideas: fold the sheet into a small display beside the buns, or welcome Mika with words and give them the sheet afterward. Zaki likes the smell of his buns doing part of the work. Mika waits, trying not to look."
       "Jay offered a folded display or a spoken welcome."
       :after #("settle")
       :pattern "weigh the welcome ideas with ?thing")

      (Beat "choose-fold" "choose-fold" jay.id
       "‘Let's make it small,’ Jay says when you suggest folding the sheet. They point to the tray beside the board. The blue word could stand up there, with the basket next to it. Zaki holds the buns where they are and Mika keeps their eyes on Snap for another moment. Nothing has been moved for the display yet."
       "Jay chose the folded display."
       :after #("compare") :group "welcome-choice"
       :pattern "choose the folded welcome with ?thing")

      (Beat "fold-sheet" "fold-sheet" jay.id
       "You fold the sheet back and forth, taking care not to crease the blue letters. Jay holds one end while you make a final fold at the bottom. Together you set it on the tray, where the word stands up facing Mika. ‘It fits!’ Jay says. A corner wobbles, then stays. The board beside the tray is clear."
       "The visitor folded the sheet and set it on the tray."
       :after #("choose-fold")
       :reveal #(#(sheet tray))
       :pattern "fold the welcome with ?thing")

      (Beat "display-basket" "display-basket" zaki.id
       "Zaki sets the basket on the board beside the tray. He turns it so the buns can be seen over the rim, and the smell of warm bread reaches Mika. ‘Now that's the sort of welcome I understand,’ he says. Jay checks that the folded word is still standing. Neither the board nor the tray reaches into the path."
       "Zaki set the bun basket on the board."
       :after #("fold-sheet")
       :reveal #(#(basket board))
       :pattern "set out the buns with ?thing")

      (Beat "board-end" "finish-display" jay.id
       "Jay asks Mika to turn around. Mika sees the blue word standing beside the buns and gives a quick smile. ‘You folded all that just for me?’ Jay points to the neat bottom fold. ‘We had help.’ Snap looks at the basket; Mika keeps the lead in hand. Zaki offers a bun, and Jay makes room for Mika beside the display."
       "Mika saw the folded welcome and the basket."
       :after #("display-basket")
       :pattern "show the folded welcome with ?thing")

      (Beat "choose-voice" "choose-voice" jay.id
       "‘Words, then,’ Jay says when you suggest a spoken welcome. ‘I can do words. I just need the right ones.’ They glance at Mika, who is still waiting with Snap. Zaki keeps the basket tucked against his side. The sheet remains on the board; Jay hasn't given it away or changed its shape."
       "Jay chose a spoken welcome."
       :after #("compare") :group "welcome-choice"
       :pattern "choose the spoken welcome with ?thing")

      (Beat "shape-verse" "shape-verse" jay.id
       "You offer Jay a first line: ‘Welcome home, Mika.’ Jay tries it under their breath, then adds, ‘There's a warm bun and a place beside us.’ They laugh. ‘It doesn't have to be a song, does it?’ Zaki shakes his head. Jay says the two lines again, this time without looking down, and remembers both."
       "The visitor helped Jay find words for Mika."
       :after #("choose-voice")
       :pattern "make the welcome words with ?thing")

      (Beat "offer-sheet" "offer-sheet" mika.id
       "Jay asks you to bring the sheet over. You lift it from the board and offer it to Mika, who takes it with their free hand while keeping the lead in the other. They see the blue word and look up at Jay. ‘There's more,’ Jay says. The board is bare, and the sheet is in Mika's hand."
       "The visitor gave the sheet to Mika."
       :after #("shape-verse")
       :reveal #(#(sheet mika.id))
       :pattern "offer the welcome sheet to ?thing")

      (Beat "voice-end" "finish-voice" jay.id
       "Jay takes a breath. ‘Welcome home, Mika. There's a warm bun and a place beside us.’ Their voice comes out clear, and Zaki raises his basket as if it were part of the words. Mika laughs and thanks Jay, still holding the sheet and Snap's lead. ‘I came early,’ they say. ‘This is a lovely thing to come back to.’"
       "Jay spoke the welcome while Mika held the sheet."
       :after #("offer-sheet")
       :pattern "speak the welcome with ?thing")

      (Beat "wind-story" "recall-wind" jay.id
       "Jay makes a little flying motion with one hand. ‘I only turned away for a moment. The corner lifted, and then the whole thing went.’ They smile at their own surprise. ‘I thought it would stay where I left it because the board was flat. Next time I'll pay more attention to the wind, not just the board.’"
       "Jay described how the sheet flew."
       :after #("flight")
       :pattern "ask ?thing about the flying paper")

      (Beat "bun-story" "talk-buns" zaki.id
       "‘I made more buns than I meant to,’ Zaki says. ‘I kept thinking one more would fit on the tray at home. Then I had to wait for that last one to finish baking.’ He laughs at himself. ‘They smell good, though.’ He tells Jay that Mika can have the first choice when the welcome is ready."
       "Zaki explained why the buns made him late."
       :after #("news")
       :pattern "ask ?thing why the buns took time")

      (Beat "lead-story" "talk-lead" mika.id
       "Mika runs a thumb along the gray lead in their hand. ‘It's light, but I have a good grip,’ they say. Snap's ears lift at Zaki's voice. Mika watches the dog and gives it a little space to turn. ‘Snap likes to know where everyone is. I brought the lead for our walk, and I'll keep hold of it.’"
       "Mika described the lead and watched Snap."
       :after #("arrival")
       :pattern "ask ?thing about snaps lead")

      (Beat "surprise-story" "talk-surprise" jay.id
       "‘I like the bit just before someone finds out,’ Jay says. They hold their hands a little way apart. ‘Not a long wait. Just enough time for them to wonder.’ Jay smiles at you. ‘Mika notices things quickly. I thought a big sheet would make them laugh, but perhaps a few words can do that too.’"
       "Jay explained what they like about a surprise."
       :after #("plan")
       :pattern "ask ?thing about surprises"))

    :rooms [street.id pond.id]
    :cast {jay.id street.id zaki.id pond.id mika.id away snap.id away}
    :props {lead.id mika.id sheet board board street.id patch street.id
            tray street.id basket zaki.id away None}
    :local {sheet (Entity "feature" "the welcome sheet" #("sheet")
                          "A broad sheet with WELCOME in blue letters.")
            board (Entity "feature" "the low board" #("board")
                          "A low board set beside the public path.")
            patch (Entity "feature" "the paving patch" #("patch")
                          "A patch of paving within reach of the side.")
            tray (Entity "feature" "the small tray" #("tray")
                         "A small tray beside the low board.")
            basket (Entity "feature" "the bun basket" #("basket")
                           "A basket with warm buns inside.")
            away (Entity "feature" "the way home" #("way home")
                         "The way from Mika's walk back to Nettle End.")}
    :fixtures [lead.id sheet board patch tray basket away]
    :open-holders {board "on" patch "on" tray "on"}
    :aliases {mika.id #("mika") jay.id #("jay") zaki.id #("zaki")
              snap.id #("snap") lead.id #("lead")}
    :answers {"where is the welcome sheet" sheet-place
              "where is the bun basket" basket-place
              "where is snaps lead" lead-place
              "where is mika" mika-place
              "is the path clear" path-state
              "what is the welcome plan" welcome-state}
    :village v))

(setv common-start
  #("catch the flying sheet with jay"
    "where is the welcome sheet"
    "is the path clear"
    "spot the clear gap with jay"
    "where is the welcome sheet"
    "lift the sheet with jay"
    "where is the welcome sheet"
    "is the path clear"
    "plan the welcome with jay"))

(setv common-arrival
  #("go to pond walk"
    "where is the bun basket"
    "call zaki around the bend"
    "go to nettle end"
    "hear the bun news from zaki"
    "where is mika"
    "where is snaps lead"
    "watch the bend with jay"
    "where is mika"
    "where is snaps lead"
    "make waiting room with mika"
    "weigh the welcome ideas with jay"
    "what is the welcome plan"))

(setv common (+ common-start common-arrival))

(setv board-route
  #("choose the folded welcome with jay"
    "where is the welcome sheet"
    "what is the welcome plan"
    "fold the welcome with jay"
    "where is the welcome sheet"
    "what is the welcome plan"
    "where is the bun basket"
    "set out the buns with zaki"
    "where is the bun basket"
    "what is the welcome plan"
    "show the folded welcome with jay"))

(setv voice-route
  #("choose the spoken welcome with jay"
    "what is the welcome plan"
    "make the welcome words with jay"
    "where is the welcome sheet"
    "offer the welcome sheet to mika"
    "where is the welcome sheet"
    "what is the welcome plan"
    "speak the welcome with jay"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "voice-end" (+ common voice-route)})

(setv optional-walkthroughs
  {"board-end"
   (+ common-start
      #("ask jay about the flying paper"
        "ask jay about surprises")
      common-arrival
      #("ask zaki why the buns took time"
        "ask mika about snaps lead")
      board-route)})
