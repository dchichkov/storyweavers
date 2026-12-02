"The Height of the Picture, a Hazelcross drawing made to be read from more than one height."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      pio (village.fact "pio-kish")
      aki (village.fact "aki-kish")
      hana (village.fact "hana-kish")
      lowe-home (village.fact "hazelcross-27-cross-piece")
      deniz (village.fact "deniz-lowe")
      oded (village.fact "oded-lowe")
      blake-home (village.fact "hazelcross-29-hazel-crescent")
      femi (village.fact "femi-blake")
      dale-home (village.fact "hazelcross-31-clock-lane")
      rosa (village.fact "rosa-dale")
      paddock (. (village.one (pio.one "home") "street") id)
      cross (village.one lowe-home.id "street")
      hazel (village.one blake-home.id "street")
      clock (village.one dale-home.id "street")
      panel "kish-garden-picture"
      stand "lowe-picture-stand"
      low-rest "lowe-low-drawing-rest"
      high-rest "lowe-upper-picture-rest"
      front-mark "lowe-viewing-mark"
      chalk "kish-green-chalk"
      pointer "oded-picture-pointer"
      roots "oded-chalk-roots")

(assert (= pio.id (aki.one "parent") (hana.one "parent")))
(assert (in hana.id (aki.targets "sibling")))
(assert (= [6 13 16] (lfor person [oded aki hana] (get person.fields "age"))))
(assert (= deniz.id (oded.one "parent")))
(assert (in deniz.id (pio.targets "neighbor")))
(assert (in femi.id (deniz.targets "neighbor")))
(assert (in rosa.id (femi.targets "neighbor")))
(for [[home residents] [[lowe-home [deniz oded]] [blake-home [femi]] [dale-home [rosa]]]
      resident residents]
  (assert (= home.id (resident.one "home")))
  (assert (in resident.id (home.targets "residents")))
  (assert (= "family" (get home.fields "access"))))
(for [[road next-road] [[(village.fact paddock) cross] [cross hazel] [hazel clock]]]
  (assert (in next-road.id (road.targets "joins"))))

(defn picture-answer [world]
  (cond
    (= (.get world.positions panel) high-rest)
      "Hana kept the whole drawing upright. Oded and Rosa led a picture talk from the viewing mark."
    (= (.get world.positions roots) panel)
      "Oded and Rosa added chalk roots by hand, with the picture resting low enough to draw on."
    True "Aki and Hana are still trying both ways to show the picture."))

(setv HeightOfPicture
  (connected-story
    "The Height of the Picture" paddock
    "You are Aki Kish. Your sister Hana has drawn Rosa's tallest bean plant so big that both of you had to carry the paper out of the house. Deniz has offered you part of the front path at 27 Cross Piece to show it. Oded says he wants to add the part of the plant Hana hasn't drawn. Hana says she hasn't left a lot of room."
    "Find out what people can see at different heights. Help Oded and Hana agree how people will take part."
    {"finish-picture-talk" #("the-bean-from-the-path" "Oded holds the pointer at the line he could see from the ground. Rosa names something she remembers there, and the people at the gate look again.")
     "finish-root-drawing" #("the-roots-by-hand" "Oded leaves a dusty print near one root. Hana bends down to draw around it so the two lines can keep going.")}
    #((Beat "checked-path-width" "plan-picture-path" pio.id
         "Pio takes hold of a corner of Hana's sheet. “People need to get past this with bags in both hands,” he says. He tells you to stand inside Deniz's gate before you try it upright. Hana rolls the lower edge loose so the drawing will fit under one arm."
         "Pio asked the children to keep the gate and the pavement clear."
         :reveal #(#(panel "pack")) :pattern "ask ?thing where the picture can go")
      (Beat "heard-hana" "check-drawing" hana.id
         "Hana unrolls the sheet a little. The bean pods sit close to the top and there is a broad chalk line for the soil at the bottom. “I drew it the way it stood last summer. It matters that people can see the top and bottom at once. I wouldn't hang it where the fence cuts it in half.”"
         "Hana wants the finished picture to read as one plant, top to bottom."
         :after #("checked-path-width") :carry #(panel) :pattern "ask ?thing what has to stay in view")
      (Beat "tried-two-heights" "test-picture-height" deniz.id
         "Deniz takes you through the gate at 27 Cross Piece and holds the picture so Hana can see it from the pavement. Oded stands where his feet are dry. The top leaf is clear to him, but he can't reach the soil line with the chalk. When Deniz tips the sheet low, Oded can draw from one end to the other. From the pavement, Hana can see only its upper corner."
         "The upright picture reads well from the path. The low picture lets Oded reach the soil line."
         :after #("heard-hana") :carry #(panel)
         :reveal #(#(chalk "pack") #(hana.id cross.id)) :pattern "test the two picture heights with ?thing")
      (Beat "heard-oded" "ask-missing-part" oded.id
         "Oded shows you a dusty thumb. “I want it to have what pulls the water up.” He smudges a little dash into his palm as if it's already under the soil. “If I'm outside the gate, I want to show it to people before they walk off. I can start at the dark line.”"
         "Oded wants either to draw roots or to lead people through the picture from where he can see it."
         :after #("tried-two-heights") :pattern "ask ?thing what the picture needs")
      (Beat "borrowed-stand" "ask-support" femi.id
         "At 29 Hazel Crescent, Femi looks at where the paper curls. He has one light frame to lend. It can hold the drawing up inside the gate, or go across a low pair of supports within the path. He hands you a short pointer for the upright version. “Use whichever lets the people who are actually there do something.”"
         "Femi lent a frame for the two positions and a pointer for the upright picture."
         :after #("heard-oded")
         :reveal #(#(stand "pack") #(pointer "pack")) :pattern "ask ?thing for a picture support")
      (Beat "heard-rosa" "ask-root-memory" rosa.id
         "At 31 Clock Lane, Rosa taps a small bean root that has come out with an old stem in her hand. “Put it down low and I'll show Oded where the hair roots start. If you hang it, ask him to point where he thinks they are. From the path I can tell people what they'd feel if they put a hand in the soil.” She comes back to the gate with you."
         "Rosa agreed to help Oded either add roots by hand or tell visitors where to picture them."
         :after #("borrowed-stand") :reveal #(#(rosa.id cross.id)) :pattern "ask ?thing how to show the roots")
      (Beat "set-upright" "prepare-upright" deniz.id
         "You and Deniz set Femi's frame upright inside the gate. Hana clips her sheet where you can see the bean from soil to pods at once. You give Oded the short pointer and go out to stand beside him on the chalk mark. He points from there, with both feet on the ground."
         "The board is upright for people on the path. Oded has the pointer."
         :after #("heard-rosa") :group "picture-height" :carry #(panel stand pointer)
         :reveal #(#(stand high-rest) #(panel high-rest) #(pointer oded.id))
         :pattern "set the picture upright with ?thing")
      (Beat "finish-picture-talk" "follow-pointer" front-mark
         "Oded traces the soil line with the pointer without touching the paper. Then he points at the empty part beside the frame. “Here, only underground,” he tells the people standing next to you. Rosa tells how the roots hang together when you lift a bean. Hana can still see how tall she drew it, and Oded takes the next person through it."
         "Oded and Rosa led a standing picture talk. Hana's drawing stayed intact."
         :after #("set-upright") :pattern "follow the pointer from ?thing")
      (Beat "set-low" "prepare-low" deniz.id
         "You ask Deniz to set the frame low along one side of their path, clear of the gate. Hana lays her sheet sideways and shows Oded where he can start. You hand him the chalk. He can rest his wrist on the frame and reach below the soil line without standing on anything."
         "The drawing rests at a working height. Oded has the chalk."
         :after #("heard-rosa") :group "picture-height" :carry #(panel stand chalk)
         :reveal #(#(stand low-rest) #(panel low-rest) #(chalk oded.id))
         :pattern "set the picture low with ?thing")
      (Beat "finish-root-drawing" "draw-roots" low-rest
         "Rosa lays the old root beside Oded's hand. He draws the thick part first. Hana holds the paper while he adds the few thin lines Rosa shows him, then draws one beside his. From the pavement you would miss those lines. Come through the open gate and you can see which way he decided the roots would go."
         "Oded and Rosa worked at the low frame and Hana added to the shared drawing."
         :after #("set-low") :reveal #(#(roots panel)) :pattern "add the chalk roots at ?thing"))
    :rooms [paddock cross.id hazel.id clock.id lowe-home.id blake-home.id dale-home.id]
    :cast {pio.id paddock hana.id paddock deniz.id cross.id oded.id cross.id femi.id hazel.id rosa.id clock.id}
    :props {panel None stand None chalk None pointer None roots None front-mark cross.id low-rest cross.id high-rest cross.id}
    :local {panel (Entity "item" "the bean picture" #("picture") "A tall bean plant, with room under its chalk soil line.")
            stand (Entity "item" "Femi's frame" #("frame") "A light frame Femi can lend for either position.")
            chalk (Entity "item" "the green chalk" #("chalk") "A short piece that leaves a broad dusty line.")
            pointer (Entity "item" "the short pointer" #("pointer") "Long enough to indicate a part of the picture without leaning in.")
            roots (Entity "feature" "Oded's chalk roots" #("chalk roots") "One thick line and several thin ones under the chalk soil.")
            front-mark (Entity "feature" "the viewing mark" #("mark") "A clear standing spot where the entire upright picture is visible.")
            low-rest (Entity "feature" "the low drawing rest" #("low rest") "A support long enough for the picture to lie sideways.")
            high-rest (Entity "feature" "the upper picture rest" #("upper rest") "A position inside the gate where the sheet can sit upright.")}
    :aliases {pio.id #("pio") hana.id #("hana") deniz.id #("deniz") oded.id #("oded") femi.id #("femi") rosa.id #("rosa")}
    :closed [lowe-home.id blake-home.id dale-home.id]
    :open-holders {low-rest "on" high-rest "on" panel "on"}
    :answers {"who took part in the picture" picture-answer
              "where is the picture" (fn [world] (at-item world panel))
              "who has the pointer" (fn [world] (at-item world pointer))
              "who has the chalk" (fn [world] (at-item world chalk))
              "are the roots drawn" (fn [world]
                (if (= (.get world.positions roots) panel)
                  "Oded's chalk roots are part of the picture."
                  "Oded has left the original drawing as it was."))
              "where is rosa" (fn [world] (at-item world rosa.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check HeightOfPicture
    {"finish-picture-talk" [["Who took part in the picture?" "Oded and Rosa led a picture talk"]
                            ["Where is the picture?" "on the upper picture rest"]
                            ["Who has the pointer?" "Oded Lowe has"]
                            ["Who has the chalk?" "You're carrying"]
                            ["Are the roots drawn?" "left the original drawing as it was"]
                            ["Where is Rosa?" "at Cross Piece"]]
     "finish-root-drawing" [["Who took part in the picture?" "Oded and Rosa added chalk roots by hand"]
                            ["Where is the picture?" "on the low drawing rest"]
                            ["Who has the pointer?" "You're carrying"]
                            ["Who has the chalk?" "Oded Lowe has"]
                            ["Are the roots drawn?" "part of the picture"]
                            ["Where is Rosa?" "at Cross Piece"]]}))
