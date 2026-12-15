"A green oval gives Gita an idea for Kim."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "northmere-31-mirror-turn-doormat")
      home (v.fact "northmere-31-mirror-turn")
      road (v.fact "mirror-turn")
      lane (v.fact "northmere-lane")
      gita (v.fact "gita-sen")
      kim (v.fact "kim-ross")
      pavel (v.fact "pavel-cruz")
      screen "turn-trick-screen"
      stand "turn-trick-stand"
      oval "turn-trick-oval"
      patch "turn-trick-patch"
      board "turn-trick-board"
      arrow "turn-trick-arrow"
      cloth "turn-trick-cloth")

(assert (and (= (mat.attribute "base") "coir")
             (not (mat.allowed? "shift" gita.id))))
(assert (= (mat.one "owner") home.id))
(assert (and (= (get home.fields "access") "family")
             (in gita.id (home.targets "residents"))))
(assert (and (= (get gita.fields "pronouns") "she")
             (= (get kim.fields "pronouns") "they")
             (= (get pavel.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (in lane.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("northmere-31-mirror-turn-doormat"
                     "northmere-31-mirror-turn" "mirror-turn" "northmere-lane"
                     "gita-sen" "kim-ross" "pavel-cruz"))

(defn oval-place [w] (at-item w oval))
(defn arrow-place [w] (at-item w arrow))
(defn cloth-place [w] (at-item w cloth))
(defn mat-place [w] (at-item w mat.id))

(defn return-plan [w]
  (cond
    (in "patch-end" w.story)
      "Kim found the green oval and the arrow on the patch."
    (in "board-end" w.story)
      "Kim lifted the cloth and found the green oval on the board."
    (in "cover-oval" w.story)
      "The green oval is under the cloth on the board. Kim has not guessed yet."
    (in "mark-patch" w.story)
      "The green oval and the arrow are on the patch. Kim has not turned around yet."
    (in "slide-board" w.story)
      "The green oval is on the board. The cloth has not been placed over it."
    (in "slide-patch" w.story)
      "The green oval is on the patch. The arrow has not been placed beside it."
    (in "choose-patch" w.story)
      "Gita chose the patch with you. The green oval has not moved yet."
    (in "choose-board" w.story)
      "Gita chose the board with you. The green oval has not moved yet."
    (in "design" w.story)
      "Gita wants Kim to guess where the green oval is. She is thinking about the patch and the board."
    True
      "Gita has not yet designed a return trick."))

(defn kim-saw [w]
  (cond
    (in "patch-end" w.story)
      "Kim turned and saw the arrow beside the green oval on the patch."
    (in "board-end" w.story)
      "Kim lifted the cloth and saw the green oval on the board."
    (in "invite" w.story)
      "Kim saw Gita start toward the green shape earlier. They agreed to turn away for her return game."
    True
      "Kim saw Gita start toward the green shape. They meant the first trick for Pavel."))

(defn gita-saw [w]
  (if (in "sightline" w.story)
    "At first Gita saw part of a green oval past the screen. From nearer the stand she saw paper, not her mat."
    "Gita saw a green shape from a distance and called it her mat. She has not yet tried the view beside the screen."))

(setv story-type
  (connected-story
    "Gita's Green Oval"
    road.id
    "‘My mat!’ Gita says, taking a quick step toward a green oval on a stand. Kim's hand flies to their mouth. Pavel, who was meant to see the little trick first, stops beside a folding screen and lets out a surprised laugh. From the far side of the screen the oval looks much larger than it is. Gita stands on the public street, looking from the shape to Kim."
    "Find out what Gita saw, then help her give Kim a return trick."
    {"patch-end" #("arrow-on-the-patch" "The green oval and the arrow remain together on the patch.")
     "board-end" #("oval-under-the-cloth" "The green oval remains on the board; Gita has the cloth.")}
    #(
      (Beat "steady" "steady-gita" gita.id
        "Gita stops before she reaches the stand. ‘For a moment I thought someone had brought my doormat out here,’ she says. Then she sees the thin edge of the green shape and laughs at herself. ‘That's paper, isn't it? Kim, what have you been doing?’ Her voice is warm, but she keeps one eye on the oval until Kim answers."
        "Gita noticed that the green shape was paper."
        :pattern "steady ?thing")

      (Beat "first-trick" "hear-first-trick" kim.id
        "Kim rubs their hands together. ‘I cut a green oval to make Pavel think a mat had got into the street. I thought you'd know yours at once, Gita.’ Pavel points at the screen. ‘I hadn't even got that far.’ Kim looks at Gita. ‘Sorry. I meant to make him stop and look, not make you hurry over.’"
        "Kim explained whom they meant to surprise."
        :after #("steady") :pattern "ask ?thing about the green shape")

      (Beat "sightline" "test-sightline" screen
        "You walk a few steps back beside the screen and look along its edge. It hides the bottom of the stand; the green paper is far enough away to look like a much bigger oval. Near the stand the thin paper edge is clear. ‘Oh,’ Kim says. ‘I was standing near it when I decided what you'd see.’"
        "The screen and distance made the paper hard to judge."
        :after #("first-trick") :pattern "test the view beside ?thing")

      (Beat "mat-story" "hear-mat-story" gita.id
        "‘Mine is coir, green and plain, with a gray edge,’ Gita says. ‘I saw it on the floor at home before I came out. From back there I couldn't see what this one was made of.’ She makes an oval with her hands, then holds her fingers a little apart. ‘And mine is rather thicker than that piece of paper.’"
        "Gita described her mat and what she had seen earlier."
        :after #("sightline") :pattern "ask ?thing about her mat")

      (Beat "invite" "invite-return" kim.id
        "‘Will you let me have a turn?’ Gita asks. Kim smiles. ‘If I know a trick is coming, I can still be surprised by it.’ They agree to face away while Gita and you set one up, and to turn back when called. Pavel offers to stand by the screen. ‘I'll keep my mouth shut,’ he says, pressing his lips together."
        "Kim agreed to a return game and turned away."
        :after #("mat-story") :pattern "invite ?thing to a return game")

      (Beat "design" "design-return" gita.id
        "Gita studies the paper oval, then the clear patch and the little board. ‘Kim made me think one thing was somewhere it wasn't,’ she says. ‘Let's make them guess where this one is.’ She has an arrow and a cloth in her hands. ‘You can help me set it up. I won't move my real mat for a joke.’"
        "Gita designed a guessing game with the paper oval."
        :after #("invite") :pattern "design a return with ?thing")

      (Beat "compare-places" "compare-places" pavel.id
        "Pavel points to the patch near the screen. ‘An arrow there could send Kim's eyes down before they see the oval.’ Then he points to the board. ‘Or the cloth could cover it. They'd have to decide whether anything was underneath.’ Gita likes both. She asks you to choose one with her; the paper is still on the stand."
        "Pavel compared the patch and the covered board."
        :after #("design") :pattern "compare the places with ?thing")

      (Beat "choose-patch" "choose-patch" gita.id
        "‘The patch,’ Gita says when you point to it. ‘Let's make Kim follow the arrow with their eyes.’ She holds the paper arrow ready and watches Kim, who is still facing away. Pavel keeps his place beside the screen, trying not to laugh. The green oval remains on the stand; Gita waits for you to move it."
        "Gita chose the patch; the oval stayed on the stand."
        :after #("compare-places") :group "return-choice"
        :pattern "choose the patch with ?thing")

      (Beat "slide-patch" "slide-patch" oval
        "You lift the thin green oval from the stand and lay it on the clear patch. Its paper edge makes a soft sound against the paving. The screen no longer hides the shape from anyone looking down at the patch, but Kim is still facing the other way. Gita holds up the arrow. ‘A little to one side of it, I think.’"
        "The green oval moved from the stand to the patch."
        :after #("choose-patch") :reveal #(#(oval patch))
        :pattern "slide ?thing to the patch")

      (Beat "mark-patch" "mark-patch" gita.id
        "Gita gives you the paper arrow, and you lay it beside the green oval with its point toward the shape. Pavel bends to see both pieces. ‘From here it points straight at it,’ he says. Gita grins. ‘Good. Kim will see an arrow first and have to follow it.’ Kim waits with their back to the little arrangement."
        "The arrow moved from Gita's hand to the patch."
        :after #("slide-patch") :reveal #(#(arrow patch))
        :pattern "set the arrow with ?thing")

      (Beat "patch-end" "show-patch" kim.id
        "‘Your turn,’ Gita calls. Kim turns and looks at the empty stand. Then they notice the arrow on the patch and follow its point to the green oval. ‘You sent me looking for the mat again!’ they say. Gita laughs. ‘Only the paper one.’ Pavel finally lets his laugh out. The arrow and oval stay side by side."
        "Kim found the oval by following the arrow."
        :after #("mark-patch") :pattern "show the patch to ?thing")

      (Beat "choose-board" "choose-board" gita.id
        "‘The board,’ Gita says when you point to it. She holds up the cloth. ‘Kim can see the cover, but not what is under it. Let's see what they guess before they lift it.’ Pavel takes a step to the side to give you room. The green oval is still on the stand; Gita leaves it there for you to move."
        "Gita chose the board; the oval stayed on the stand."
        :after #("compare-places") :group "return-choice"
        :pattern "choose the board with ?thing")

      (Beat "slide-board" "slide-board" oval
        "You lift the green oval from the stand and lay it flat on the little board. It nearly fills the board's top. Gita holds the cloth above it for a moment to judge the size, without letting it fall. ‘That will cover the edges,’ she says. Kim is still turned away, and Pavel watches from beside the screen."
        "The green oval moved from the stand to the board."
        :after #("choose-board") :reveal #(#(oval board))
        :pattern "slide ?thing to the board")

      (Beat "cover-oval" "cover-oval" gita.id
        "Gita hands you the cloth. You spread it over the board, and the green oval disappears beneath it. Only the soft rise of the cloth shows where something might be. ‘Or where nothing might be,’ Pavel says. Gita puts a finger to her lips with a smile. Kim cannot tell from the covered board what is underneath it."
        "The cloth moved onto the board and covered the oval."
        :after #("slide-board") :reveal #(#(cloth board))
        :pattern "cover the board with ?thing")

      (Beat "board-end" "uncover-board" kim.id
        "Gita calls Kim back. They look at the covered board and say, ‘Nothing underneath. You want me to think there's something.’ At Gita's nod, Kim lifts the cloth and passes it to her. The green oval is on the board. ‘You got me,’ they say. Gita gives Pavel a pleased look, and he laughs out loud."
        "Kim guessed wrong and uncovered the oval."
        :after #("cover-oval") :reveal #(#(cloth gita.id))
        :pattern "uncover the board with ?thing")

      (Beat "path-talk" "hear-path-talk" pavel.id
        "Pavel taps the side of the screen. ‘I brought this out to shade a little patch while I waited. I don't want it across the whole path.’ He shows you the clear way around its end. ‘It's funny how it changes a view. Stand here and you can see the stand; step back and the screen takes away its bottom.’"
        "Pavel described the clear way around the screen."
        :after #("steady") :pattern "ask ?thing about the path")

      (Beat "kim-memory" "hear-kim-memory" kim.id
        "‘I picked Pavel because he was coming past the screen,’ Kim says. ‘I thought he'd stop and ask why there was a mat on a stand.’ They make a small face. ‘I didn't think about who might see it first. Gita was farther back than I was, and I never tried looking from there.’ Their fingers trace an oval in the air."
        "Kim recalled how they planned the first surprise."
        :after #("first-trick") :pattern "ask ?thing about the first surprise")

      (Beat "porch-memory" "hear-porch-memory" gita.id
        "‘I had just come from my front path,’ Gita says. ‘The deep porch was behind me, and the screen was between me and part of the stand. I saw green and an oval edge before I saw paper.’ She opens her hands. ‘I didn't see the real mat move. I only thought it had when I saw that shape.’"
        "Gita separated what she saw from what she guessed."
        :after #("mat-story") :pattern "ask ?thing about the porch")

      (Beat "arrow-talk" "hear-arrow-talk" pavel.id
        "Pavel holds a finger out like an arrow. ‘A point can make your eye travel before you know where it's going,’ he says. ‘I use little arrows in my own notes when I want to find a place again.’ He turns his finger toward his boot and then toward the sky. ‘Same hand, different place to look.’"
        "Pavel described how an arrow can guide the eye."
        :after #("compare-places") :pattern "ask ?thing about the arrow")

      (Beat "waiting-talk" "hear-waiting-talk" gita.id
        "‘Knowing there will be a trick is not the same as knowing the trick,’ Gita says. ‘Kim agreed to play, and I like that they can still make a guess.’ She smiles at the thought. ‘I don't need them to believe anything for long. Just long enough to say what they think, and then we can all see.’"
        "Gita explained what she liked about Kim's agreement."
        :after #("design") :pattern "ask ?thing about the game")

      (Beat "guess-talk" "hear-guess-talk" kim.id
        "Kim says, ‘I like a guess I can test with my own eyes. If I'm wrong, I'd rather see why than have everyone keep me wondering.’ They give Gita a quick smile. ‘She has a good eye for a joke. I should have known that when I put the green paper on the stand in the first place.’"
        "Kim described the kind of guess they enjoy."
        :after #("invite") :pattern "ask ?thing about guessing")
    )
    :rooms [road.id lane.id home.id]
    :closed [home.id]
    :cast {gita.id road.id kim.id road.id pavel.id road.id}
    :props {mat.id home.id
            screen road.id stand road.id oval stand
            patch road.id board road.id arrow gita.id cloth gita.id}
    :local {
      screen (Entity "feature" "folding screen" #("screen")
        "A folding screen stands at the side of the path. There is room to walk around it.")
      stand (Entity "feature" "small stand" #("stand")
        "A small stand with a flat top.")
      oval (Entity "feature" "green oval" #("oval" "paper oval")
        "A thin oval cut from green paper.")
      patch (Entity "feature" "clear patch" #("patch")
        "A clear patch of paving near the screen.")
      board (Entity "feature" "little board" #("board")
        "A little board with a flat top.")
      arrow (Entity "feature" "paper arrow" #("arrow")
        "A paper arrow with a pointed end.")
      cloth (Entity "feature" "soft cloth" #("cloth")
        "A soft cloth large enough to cover the little board.")}
    :details {road.id "Mirror Turn bends past Gita's front path. A folding screen stands to one side of the public way."
              lane.id "Northmere Lane joins Mirror Turn."
              home.id "Gita's home stands off Mirror Turn."
              mat.id "A green, plain coir mat with a gray edge."}
    :aliases {gita.id #("gita") kim.id #("kim") pavel.id #("pavel")
              mat.id #("doormat" "mat")}
    :fixtures [mat.id screen stand oval patch board arrow cloth]
    :open-holders {stand "on" patch "on" board "on"}
    :holder-covers {board cloth}
    :answers {"where is the green oval" oval-place
              "where is the paper arrow" arrow-place
              "where is the soft cloth" cloth-place
              "where is the doormat" mat-place
              "what is gita planning" return-plan
              "what did kim see" kim-saw
              "what did gita see" gita-saw}
    :village v))

(setv common
  #("steady gita"
    "where is the green oval"
    "ask kim about the green shape"
    "test the view beside screen"
    "ask gita about her mat"
    "invite kim to a return game"
    "design a return with gita"
    "compare the places with pavel"))

(setv walkthroughs
  {"patch-end"
    (+ common
       #("where is the green oval"
         "choose the patch with gita"
         "where is the green oval"
         "slide green oval to the patch"
         "where is the green oval"
         "where is the paper arrow"
         "set the arrow with gita"
         "where is the paper arrow"
         "show the patch to kim"))
   "board-end"
    (+ common
       #("where is the green oval"
         "choose the board with gita"
         "where is the green oval"
         "slide green oval to the board"
         "where is the green oval"
         "where is the soft cloth"
         "cover the board with gita"
         "where is the green oval"
         "where is the soft cloth"
         "uncover the board with kim"))})

(setv optional-walkthroughs
  {"patch-end"
    (+ common
       #("ask pavel about the path"
         "ask kim about the first surprise"
         "ask gita about the porch"
         "ask pavel about the arrow"
         "ask gita about the game"
         "ask kim about guessing"
         "where is the green oval"
         "choose the patch with gita"
         "where is the green oval"
         "slide green oval to the patch"
         "where is the green oval"
         "where is the paper arrow"
         "set the arrow with gita"
         "where is the paper arrow"
         "what is gita planning"
         "show the patch to kim"))
   "board-end"
    (+ common
       #("ask pavel about the path"
         "ask kim about the first surprise"
         "ask gita about the porch"
         "ask pavel about the arrow"
         "ask gita about the game"
         "ask kim about guessing"
         "where is the green oval"
         "choose the board with gita"
         "where is the green oval"
         "slide green oval to the board"
         "where is the green oval"
         "where is the soft cloth"
         "cover the board with gita"
         "where is the green oval"
         "where is the soft cloth"
         "what is gita planning"
         "uncover the board with kim"))})
