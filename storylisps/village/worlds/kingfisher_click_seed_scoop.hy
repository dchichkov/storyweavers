"Zora, Eli and Vik make a return trick on Dock End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "kingfisher-click-seed-scoop")
      zora (v.fact "zora-fay")
      eli (v.fact "eli-fay")
      vik (v.fact "vik-crow")
      click (v.fact "kingfisher-click")
      home (v.fact "kingfisher-27-dock-end")
      road (v.fact "dock-end")
      tray "click-trick-tray"
      board "click-trick-board"
      stool "click-trick-stool"
      card "click-trick-card"
      finch "click-trick-paper-finch")

(assert (= (scoop.attribute "base") "tin"))
(assert (= (scoop.one "owner") zora.id))
(assert (scoop.allowed? "shift" zora.id))
(assert (= (get eli.fields "pronouns") "he"))
(assert (= (home.one "street") road.id))

(setv entry-room road.id
      anchor-facts #("kingfisher-click-seed-scoop" "zora-fay" "eli-fay"
                     "vik-crow" "kingfisher-click" "kingfisher-27-dock-end"
                     "dock-end"))

(defn scoop-place [w]
  (at-item w scoop.id))

(defn finch-place [w]
  (cond
    (and (= (.get w.positions finch) tray)
         (= (.get w.positions scoop.id) tray))
      "The paper finch is hidden under the scoop on the tray."
    True (at-item w finch)))

(defn card-place [w]
  (at-item w card))

(defn zora-reason [w]
  (cond
    (in "change-mind" w.story)
      "Zora saw Vik's invitation and heard that Eli wanted him to answer the game. She agreed to a quiet return trick."
    (in "read-card" w.story)
      "The invitation is on the board, but Zora hasn't heard what you found in it yet."
    True
      "Zora isn't ready to agree to a return trick. She wants to know how Eli feels about the mistake."))

(defn vik-plan [w]
  (cond
    (in "choose-cover" w.story)
      "Vik chose to hide the paper finch under the scoop and let Eli find it."
    (in "choose-perch" w.story)
      "Vik chose to give the paper finch a high perch and send it across to the board."
    (in "make-plan" w.story)
      "Vik has two ideas: a hidden finch or a finch on a perch. He hasn't chosen one yet."
    True
      "Vik hasn't made a return plan yet."))

(defn sound-story [w]
  (if (in "call-zora" w.story)
    "Zora heard the tin scoop tap and thought Click might be outside. She then saw Click through the window."
    "Zora has heard a tap, but hasn't yet told you what she thought it was."))

(setv story-type
  (connected-story
    "The Finch Under the Scoop"
    road.id
    "A tin tap rings out on Dock End. Zora turns so quickly that her hair swings over her shoulder. ‘Click?’ she calls, looking along the curb. Eli stands beside a tray with both hands behind his back. Vik has stopped a few steps away. Zora holds Click's seed scoop; Eli looks at Vik, then at Zora, and his smile goes."
    "Find out who Eli meant to surprise, then help Vik make a return trick."
    {"cover-end" #("finch-found" "Eli has found the paper finch on the tray, and the scoop rests on the stool.")
     "perch-end" #("finch-landed" "The paper finch rests on the board, and the scoop remains on the tray.")}
    #(
      (Beat "call-zora" "call-zora" zora.id
        "‘I thought that was Click outside,’ Zora says. She goes to the wide window and looks in, then comes back with a breath and a quick smile. ‘There you are, little bird.’ Click is inside. The tap came when the scoop in her hand touched the tray. Eli's shoulders drop, but he still keeps his hands behind him."
        "Zora saw Click inside after mistaking the tap for a sign that it was out."
        :pattern "call ?thing back")

      (Beat "hear-eli" "hear-eli" eli.id
        "Eli speaks in a low voice. ‘The surprise was for Vik, not Mum. I made a paper finch. He was meant to see it when I called him over.’ He looks at Zora. ‘I didn't want you to think Click was out.’ Zora says she knows he didn't mean that. Eli keeps his paper finch behind his back."
        "Eli explained that his paper finch was meant to surprise Vik."
        :after #("call-zora") :pattern "hear ?thing out")

      (Beat "hear-vik" "hear-vik" vik.id
        "Vik bends to see Eli's face. ‘I missed the whole thing,’ he says. ‘That doesn't seem like much of a return for a surprise.’ Eli gives him a small smile. Vik would like to make a trick for Eli in return, but Zora shakes her head. ‘Not until I know he still wants to play,’ she says. Vik agrees to wait."
        "Vik offered a return trick, and Zora wanted to know what Eli wanted."
        :after #("hear-eli") :pattern "invite ?thing to answer")

      (Beat "set-scoop" "set-scoop" zora.id
        "Zora sets Click's scoop on the small tray. Its round edge makes a softer sound this time. ‘I brought it out to wipe it,’ she says. ‘The light is better here.’ She turns it so the plain back is on top. Vik keeps his hands at his sides. Eli leans forward to see the scoop but doesn't touch it."
        "Zora placed the scoop on the tray."
        :after #("hear-vik") :reveal #(#(scoop.id tray))
        :pattern "ask ?thing to set the scoop")

      (Beat "show-card" "show-card" eli.id
        "Eli brings a folded card from behind his back, keeping the paper finch in his other hand. ‘Vik gave me this before,’ he says. ‘I thought it meant he wanted a game.’ He opens the card and lays it on the little board beside the tray. The writing faces up. Zora watches Eli rather than reading over your shoulder."
        "Eli placed Vik's open card on the board."
        :after #("set-scoop") :reveal #(#(card board))
        :pattern "ask ?thing to show the card")

      (Beat "read-card" "read-card" board
        "The card says, ‘Eli, make me a surprise. Then I'll make one for you. Vik.’ Below the words is a small drawing of two eyes looking in different directions. Eli points to it and laughs. ‘That's how Vik looks when he can't find his pencil.’ Vik pats his pocket and says he knows exactly where it is today."
        "The card showed that Vik had invited a game of exchanged surprises."
        :after #("show-card") :pattern "read the card on ?thing")

      (Beat "change-mind" "change-mind" zora.id
        "You tell Zora what the card says. Eli adds, ‘I still want Vik's surprise. I just don't want you to be worried again.’ Zora looks from the card to her boy. ‘Then I've changed my mind,’ she says. ‘You two had a game in mind before I heard that tap. Let's make the next surprise a quiet one.’"
        "Zora agreed after learning about Vik's invitation and Eli's wish to continue."
        :after #("read-card") :pattern "tell ?thing about the invitation")

      (Beat "lend-shift" "lend-shift" zora.id
        "Zora touches the scoop's firm handle. ‘You may shift my scoop for the game,’ she tells you. ‘It belongs to Click's things, so I'll take it back afterward.’ She shows you its plain oval bowl and its round edge. Vik studies the tray and the low stool. Eli watches him and tries not to ask what he is thinking."
        "Zora allowed the visitor to shift her scoop for the game."
        :after #("change-mind") :pattern "ask ?thing to lend a hand")

      (Beat "make-plan" "make-plan" vik.id
        "Vik holds up two fingers. ‘I could hide the paper finch under the scoop and let Eli lift the cover. Or I could give it a perch on the scoop and send it across to the board.’ Eli closes his eyes for a moment. ‘Choose for me,’ he says, and grins. Vik asks which idea you would help him make."
        "Vik offered a hidden finch or a finch sent from a perch."
        :after #("lend-shift") :pattern "help ?thing plan the return")

      (Beat "choose-cover" "choose-cover" vik.id
        "‘The hiding game,’ you say. Vik nods and asks Eli to turn toward Zora for a moment. ‘No looking until I say so.’ Eli puts his hands over his eyes, with a small gap between his fingers. Zora laughs and offers him her hand instead. Nothing has moved yet; Vik waits for you to help set the trick."
        "Vik chose the hiding game; the scoop and paper finch have not moved."
        :after #("make-plan") :group "return-choice"
        :pattern "choose the hiding game with ?thing")

      (Beat "hide-finch" "hide-finch" vik.id
        "Vik receives the paper finch from Eli and sets it on the tray. With Zora's agreement, you lift the scoop just enough for him to place the finch beneath its bowl, then lower the scoop over it. Its handle points toward Eli. Vik checks the edge from his side. ‘I can't see so much as a tail,’ he whispers."
        "The paper finch is hidden under the scoop on the tray."
        :after #("choose-cover") :reveal #(#(finch tray))
        :pattern "hide the finch with ?thing")

      (Beat "uncover-finch" "uncover-finch" vik.id
        "Vik asks Eli to open his eyes and guess what is under the scoop. ‘A seed?’ Eli says. ‘A whole bird?’ Vik lets you lift the scoop by its handle. You set it on the stool, and the paper finch appears on the tray. Eli's mouth opens. ‘It came back!’ he says, and gives Vik a happy look."
        "The visitor moved the scoop to the stool, revealing the finch on the tray."
        :after #("hide-finch") :reveal #(#(scoop.id stool))
        :pattern "uncover the finch with ?thing")

      (Beat "cover-end" "cover-end" eli.id
        "Eli bends close to his paper finch without taking it from the tray. ‘I knew you would make something,’ he tells Vik, ‘but I didn't know you could use my bird.’ Vik gives a bow. Zora reaches toward the stool, then waits; Eli is still looking. A faint chirp comes from inside, and all three turn toward the window."
        "Eli found the paper finch, and the scoop remains on the stool."
        :after #("uncover-finch") :pattern "finish the hiding game with ?thing")

      (Beat "choose-perch" "choose-perch" vik.id
        "‘The perch,’ you say. Vik's eyes follow the line from the scoop to the board. ‘A very short flight,’ he says. Eli turns to Zora and covers his eyes while Vik works out where the finch should land. The scoop is still on the tray, and the paper finch is still in Eli's hand. Vik asks him to pass it over."
        "Vik chose the perch game; nothing has moved yet."
        :after #("make-plan") :group "return-choice"
        :pattern "choose the perch game with ?thing")

      (Beat "perch-finch" "perch-finch" vik.id
        "Eli passes Vik the paper finch without looking. Vik sets it on the back of the scoop, where its folded feet hold for a moment. You steady the tray with one hand. ‘A finch on a tin hill,’ Vik says quietly. Zora moves beside Eli so he can turn and see both the scoop and the board when Vik is ready."
        "Vik placed the paper finch on the scoop."
        :after #("choose-perch") :reveal #(#(finch scoop.id))
        :pattern "perch the finch with ?thing")

      (Beat "send-finch" "send-finch" vik.id
        "Vik tells Eli to look. You give the paper finch a gentle push from the scoop; it slides onto the board beside the open card. Eli follows it with his finger but doesn't touch it. ‘It didn't fly,’ he says. Vik nods. ‘I said a short flight. It chose the easy way.’ Eli laughs, and Zora does too."
        "The visitor moved the paper finch from the scoop to the board."
        :after #("perch-finch") :reveal #(#(finch board))
        :pattern "send the finch with ?thing")

      (Beat "perch-end" "perch-end" eli.id
        "Eli looks at his finch beside Vik's card. ‘It knows where the game started,’ he says. Vik gives the board a little bow. Zora curls a finger around the scoop's handle but leaves it on the tray while Eli looks at his landing. From inside comes a faint chirp. Eli answers with a whisper, and Vik copies him."
        "The paper finch remains on the board and the scoop on the tray."
        :after #("send-finch") :pattern "finish the perch game with ?thing")

      (Beat "about-click" "about-click" zora.id
        "‘Click eats seed,’ Zora says. ‘That's what the scoop is for. I know the sound it makes when it touches tin, but just now I heard the tap before I looked at my hand.’ She smiles at the mistake. ‘I saw Click through the window afterward. A familiar sound can take you a funny way when you hear it out of place.’"
        "Zora explained why the tap caught her attention."
        :after #("call-zora") :pattern "ask ?thing about click")

      (Beat "about-paper" "about-paper" eli.id
        "Eli shows you how he folded the paper finch by pressing his fingers together like two wings. ‘The tail took three tries,’ he says. ‘The first one was too heavy, and the second one looked like a hat.’ He grins at Vik. ‘I kept the third one. I wanted you to find it before I told you what it was.’"
        "Eli described making the paper finch for Vik."
        :after #("hear-eli") :pattern "ask ?thing about the paper")

      (Beat "about-tap" "about-tap" vik.id
        "‘I heard the tap too,’ Vik says, ‘but I was looking at Eli, not at the scoop.’ He holds up his hands with the palms out. ‘I saw Zora turn. I didn't see what touched the tray until she told us.’ He gives Eli a quick smile. ‘If I had been looking the other way, perhaps your finch would have caught me first.’"
        "Vik distinguished what he heard from what he saw."
        :after #("hear-vik") :pattern "ask ?thing about the tap")

      (Beat "about-card" "about-card" eli.id
        "Eli points to Vik's drawing on the card. ‘I kept this because I didn't want to forget my turn,’ he says. ‘Vik said a surprise could be small. I thought a paper bird was small enough to hide, but big enough to see.’ Vik squints at the two eyes he drew. ‘They look more like yours than mine,’ he says."
        "Eli explained why he kept Vik's invitation."
        :after #("read-card") :pattern "ask ?thing about the drawing")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {zora.id road.id eli.id road.id vik.id road.id click.id home.id}
    :props {scoop.id zora.id tray road.id board road.id stool road.id
            card eli.id finch eli.id}
    :local {
      tray (Entity "feature" "the small tray" #("tray")
             "A small tray beside the public path.")
      board (Entity "feature" "the little board" #("board")
              "A little board with a flat top.")
      stool (Entity "feature" "the low stool" #("stool")
              "A low stool beside the tray.")
      card (Entity "feature" "Vik's card" #("card")
             "A folded card with writing and a drawing inside.")
      finch (Entity "feature" "the paper finch" #("paper finch" "finch")
              "A small paper finch with folded wings and a tail.")}
    :fixtures [scoop.id tray board stool card finch]
    :open-holders {tray "on" board "on" stool "on" scoop.id "on"}
    :holder-covers {tray scoop.id}
    :aliases {zora.id #("zora") eli.id #("eli") vik.id #("vik")
              scoop.id #("scoop") click.id #("click")}
    :answers {
      "where is the scoop" scoop-place
      "where is the paper finch" finch-place
      "where is the card" card-place
      "why did zora change her mind" zora-reason
      "what is viks plan" vik-plan
      "what did zora hear" sound-story}
    :village v))

(setv common
  #("call zora back"
    "where is the scoop"
    "hear eli out"
    "invite vik to answer"
    "ask zora to set the scoop"
    "where is the scoop"
    "ask eli to show the card"
    "read the card on board"
    "tell zora about the invitation"
    "ask zora to lend a hand"
    "help vik plan the return"))

(setv walkthroughs
  {"cover-end"
   (+ common
      #("choose the hiding game with vik"
        "where is the paper finch"
        "hide the finch with vik"
        "where is the paper finch"
        "uncover the finch with vik"
        "where is the paper finch"
        "finish the hiding game with eli"))
   "perch-end"
   (+ common
      #("choose the perch game with vik"
        "where is the paper finch"
        "perch the finch with vik"
        "where is the paper finch"
        "send the finch with vik"
        "where is the paper finch"
        "finish the perch game with eli"))})

(setv optional-walkthroughs
  {"cover-end"
   (+ common
      #("ask zora about click"
        "ask eli about the paper"
        "ask vik about the tap"
        "ask eli about the drawing"
        "choose the hiding game with vik"
        "hide the finch with vik"
        "uncover the finch with vik"
        "finish the hiding game with eli"))})
