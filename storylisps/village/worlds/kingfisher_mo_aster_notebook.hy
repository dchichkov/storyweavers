"Mo's paper joke leaves a game with a missing middle."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "mo-aster-notebook")
      mo (v.fact "mo-aster")
      liv (v.fact "liv-aster")
      beni (v.fact "beni-saab")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road"))

(assert (= (notebook.attribute "base") "paper"))
(assert (and (= (notebook.one "owner") mo.id)
             (notebook.allowed? "shift" mo.id)))
(assert (and (= (get mo.fields "pronouns") "they")
             (= (get liv.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")))
(assert (in beni.id (liv.targets "neighbor")))
(assert (and (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")))

(setv entry-room road.id
      anchor-facts #("mo-aster-notebook" "mo-aster" "liv-aster"
                     "beni-saab" "kingfisher-23-leat-road" "leat-road")
      paper "mo-game-paper"
      stand "mo-game-stand"
      stone "mo-game-stone")

(defn paper-place [w] (at-item w paper))
(defn notebook-place [w] (at-item w notebook.id))
(defn stone-place [w] (at-item w stone))

(defn game-middle [w]
  (cond
    (in "read-middle" w.story)
      "Mo found the old middle in their notebook: turn around once."
    (in "fold-corner" w.story)
      "The new middle is to point the folded corner at the sky."
    (in "choose-new" w.story)
      "Mo chose a new game, but the new middle has not been made yet."
    (in "choose-old" w.story)
      "Mo chose to look for the old middle, but has not found it yet."
    (in "try-middle" w.story)
      "Beni tried a tap. Mo said that was not the missing middle."
    True
      "The middle of the game is still missing."))

(defn game-choice [w]
  (cond
    (in "choose-old" w.story)
      "Mo chose to look in their notebook for the old game."
    (in "choose-new" w.story)
      "Mo chose to make a new middle on the paper."
    True
      "Mo has not chosen which game to play."))

(defn beni-mistake [w]
  (cond
    (in "try-middle" w.story)
      "Beni guessed that the middle was a tap. His tap sent the stone off the stand."
    (in "ask-beni" w.story)
      "Beni rubbed the middle of the writing while he tried to turn the paper over."
    True
      "Beni has not yet said what happened to the writing."))

(setv story-type
  (connected-story
    "Mo and the Upside Down Game"
    road.id
    "A sheet of paper slips from Beni's hand and slides across Leat Road. ‘It's blank!’ he says. Mo is trying not to laugh. Liv catches the little stand before it tips; a blue stone rests on top. Mo has brought their small tan notebook outside. Beni wants to play Mo's game, but he can't remember the middle."
    "Help Mo and Beni recover the middle of their game or make a new one."
    {"old-end" #("old-game" "The notebook stays open on the stand at Mo's side.")
     "new-end" #("new-game" "The folded paper stays on the stand at Mo's side.")}
    #(
      (Beat "catch-paper" "catch-paper" mo.id
        "You catch the paper at the edge of the paved road and slip it into your hand. Mo gives a quick smile. ‘I gave Beni the blank side. I thought he'd try to read it upside down.’ Beni looks at his empty hand, then laughs. ‘I did try. I even held it up to the light.’ The writing, if there is any, faces your palm."
        "You caught Mo's paper and are holding it."
        :reveal #(#(paper "pack"))
        :pattern "catch the paper with ?thing")

      (Beat "turn-paper" "turn-paper" mo.id
        "You turn the paper over. Three little spaces run across it. There is a clear hand at one end and a foot at the other; the middle is a gray smear. Mo's smile grows a little less bright. ‘That was our game. First clap, then the middle thing, then tap a foot.’ Beni bends close but keeps his hands away from the paper."
        "The paper shows the ends of the game but not its middle."
        :after #("catch-paper") :carry #(paper)
        :pattern "turn the paper with ?thing")

      (Beat "ask-beni" "ask-beni" beni.id
        "Beni holds out his thumb. A little gray still marks its edge. ‘I thought the paper was blank, so I rubbed it to see if there was a mark. Then I turned it over and saw the pictures. I'm sorry, Mo.’ Mo studies his thumb. ‘I didn't tell you which side to read,’ they say. ‘But I wanted the middle to stay there.’"
        "Beni explained how he rubbed the middle of the writing."
        :after #("turn-paper")
        :pattern "ask ?thing about the gray mark")

      (Beat "try-middle" "try-middle" beni.id
        "‘I know!’ Beni says. He claps, taps the stand with his hand, and taps his foot. His hand sends the blue stone rolling onto the road. Mo shakes their head. ‘No, that was too quick. We all had to wait for the middle.’ Beni looks down at the stone. ‘I was sure it was a tap. I won't guess so fast again.’"
        "Beni's wrong guess knocked the stone onto the road."
        :after #("ask-beni")
        :reveal #(#(stone road.id))
        :pattern "try the middle with ?thing")

      (Beat "ask-liv" "ask-liv" liv.id
        "Liv looks at the smudged space, then at Mo. ‘Do you want the old game back, or do you want to make another one?’ Mo presses the notebook against their coat. ‘I wrote things in here. Maybe the game is in it.’ Liv smiles. ‘Maybe is a good place to start. We can also use the paper for a new middle.’"
        "Liv offered Mo a way to find the old game or make a new one."
        :after #("try-middle")
        :pattern "ask ?thing about the missing middle")

      (Beat "compare-games" "compare-games" mo.id
        "Mo opens the notebook a little, then closes it again. ‘I want to choose,’ they say. ‘If I look in here, we might find what we played before. If we make a new middle, it can be something Beni hasn't tried.’ Beni nods. ‘I like both. This time I'll wait for you to tell me when to move.’"
        "Mo considered finding the old game or making a new one."
        :after #("ask-liv")
        :pattern "compare the games with ?thing")

      (Beat "offer-stand" "offer-stand" liv.id
        "You point to the little stand. Liv steadies its edge with one finger. ‘There's room for the notebook or the paper here,’ she says. Mo looks from one to the other. The paper is in your hand; Mo still holds the notebook. Neither has been put on the stand. Beni takes a step back so Mo can reach it."
        "Liv made space for either the notebook or the paper."
        :after #("compare-games")
        :pattern "offer the stand with ?thing")

      (Beat "choose-old" "choose-old" mo.id
        "‘Let's find the old one,’ Mo says. ‘I liked making everyone wait while I turned.’ They stop, looking surprised at their own words. ‘Or did I turn? I want to see what I wrote.’ Beni keeps his hands at his sides. The notebook is still with Mo, and the paper has not been put on the stand."
        "Mo chose to look for the old middle."
        :after #("offer-stand") :group "game-choice"
        :pattern "choose the old game with ?thing")

      (Beat "set-notebook" "set-notebook" mo.id
        "Mo sets their notebook on the little stand and opens it carefully. The tan cover lies flat against the wood. Liv keeps a hand near the edge of the stand, not on the pages. ‘I can turn them,’ Mo says, and Liv draws her hand back. Beni leans in from the other side, waiting for Mo to find the right page."
        "Mo placed their notebook on the stand."
        :after #("choose-old")
        :reveal #(#(notebook.id stand))
        :pattern "open the notebook with ?thing")

      (Beat "read-middle" "read-middle" mo.id
        "Mo finds a page with a hand, a round arrow, and a foot. ‘Turn around!’ they say. ‘That's why everyone had to wait.’ They trace the arrow with a finger without covering it. Beni turns his head to follow the line. ‘I was tapping the stand when I should have been turning myself.’ Mo leaves the page open for everyone to see."
        "Mo found the old middle: turn around once."
        :after #("set-notebook")
        :pattern "find the arrow with ?thing")

      (Beat "play-old" "play-old" beni.id
        "You clap with Mo and Beni. At Mo's nod, all three of you turn around once, slowly enough to see each other again. Then you tap one foot. Beni stops with a smile. ‘That's the wait I forgot.’ Mo points at the open page. ‘The arrow helped me too. I remembered a bit, but I wasn't sure until I saw it.’"
        "You played the recovered game with Mo and Beni."
        :after #("read-middle")
        :pattern "play the turning game with ?thing")

      (Beat "old-end" "old-end" mo.id
        "Mo rests a finger beside the arrow. ‘Let's leave it open for one more turn,’ they say. Beni claps too soon, catches himself, and waits for Mo's nod. Liv laughs softly. The notebook remains on the stand, open to Mo's page; the old game can be read there while they play it again."
        "Mo left the recovered game open on the stand."
        :after #("play-old")
        :pattern "finish the turning game with ?thing")

      (Beat "choose-new" "choose-new" mo.id
        "‘Let's make one Beni can't remember yet,’ Mo says. Beni gives a low laugh. ‘That sounds fair.’ Mo keeps their notebook in their hand and looks at the paper instead. ‘We can keep the clap and the foot. The middle can be something with the paper.’ They have not folded it or put it down yet."
        "Mo chose to make a new middle."
        :after #("offer-stand") :group "game-choice"
        :pattern "choose a new game with ?thing")

      (Beat "set-paper" "set-paper" mo.id
        "At Mo's invitation, you lay the paper on the stand with its marked side up. The hand and foot are still clear on either side of the gray middle. Mo keeps their notebook close and studies the empty space. ‘We don't have to make the old mark again,’ they say. Beni bends down to see what the paper might do."
        "You placed the paper on the stand for the new game."
        :after #("choose-new") :carry #(paper)
        :reveal #(#(paper stand))
        :pattern "lay the paper on the stand with ?thing")

      (Beat "fold-corner" "fold-corner" mo.id
        "Mo points to a corner. You fold it upward, and it makes a small paper point. ‘Clap, point it at the sky, then tap a foot,’ Mo says. Beni tries pointing his own finger upward. ‘The paper point, Beni!’ Mo says with a laugh. He lowers his hand and looks closely at the fold. The paper stays on the stand."
        "You folded a corner for the new game's middle."
        :after #("set-paper")
        :pattern "fold the corner with ?thing")

      (Beat "play-new" "play-new" beni.id
        "You clap with Mo and Beni. Mo lifts the folded corner toward the sky, and everyone waits until they lower it. Then each of you taps a foot. Beni watches the paper instead of making a quick guess. ‘I can remember that one,’ he says. Mo lifts the corner again. ‘Wait for me!’ Beni holds his foot still."
        "You played the new game with its folded paper point."
        :after #("fold-corner")
        :pattern "play the pointing game with ?thing")

      (Beat "new-end" "new-end" mo.id
        "Mo lets the folded corner rest on the stand. ‘Again, but this time you watch the point,’ they tell Beni. He puts both hands behind his back and looks up at the paper with great care. Liv gives one soft clap and stops, waiting for the others. The folded paper remains on the stand for the next turn."
        "Mo left the folded paper on the stand for another game."
        :after #("play-new")
        :pattern "finish the pointing game with ?thing")

      (Beat "return-stone" "return-stone" liv.id
        "You pick up the blue stone from the road and set it back on the stand. Liv watches it settle. ‘It was Beni's hand that sent it rolling,’ she says, ‘not his foot.’ Beni looks at his hand as if it has a mind of its own. Mo laughs. The little stone now rests near the edge, with room beside it."
        "You returned the blue stone to the stand."
        :after #("try-middle")
        :reveal #(#(stone stand))
        :pattern "return the stone with ?thing")

      (Beat "ask-joke" "ask-joke" beni.id
        "‘I was ready to read anything Mo gave me,’ Beni says. ‘I didn't expect an empty side.’ He holds his hands up as if the paper were still between them. ‘I turned it this way and that. Mo was so quiet I thought they were waiting for a very good answer.’ Mo gives him the quick smile again."
        "Beni described how Mo's blank side led him to believe there was writing on it."
        :after #("turn-paper")
        :pattern "ask ?thing about the joke")

      (Beat "ask-notebook" "ask-notebook" mo.id
        "Mo points to the small tan notebook. ‘It's mine. I brought it from my desk because I wanted to show Liv a picture later.’ They make a little oval with a finger in the air. ‘The edges are round, so it fits in my hand.’ Liv says she is still looking forward to the picture, whenever Mo wants to show her."
        "Mo explained why they brought their notebook outside."
        :after #("catch-paper")
        :pattern "ask ?thing about the notebook")

      (Beat "ask-wait" "ask-wait" liv.id
        "‘I saw Beni tap the stand,’ Liv says. ‘The stone moved before his foot touched the road. Mo was looking for a longer middle, so that quick tap didn't feel right to them.’ She smiles at Beni. ‘You were trying to help.’ He nods. ‘Next time I'll listen for the part Mo wants everyone to wait for.’"
        "Liv described what she saw when Beni tried his guess."
        :after #("try-middle")
        :pattern "ask ?thing what she saw")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {mo.id road.id liv.id road.id beni.id road.id}
    :props {notebook.id mo.id paper road.id stand road.id stone stand}
    :local {paper (Entity "item" "the game paper" #("paper" "game paper")
                    "A sheet of paper with marks on one side.")
            stand (Entity "feature" "the little stand" #("stand")
                    "A low wooden stand with a flat top.")
            stone (Entity "feature" "the blue stone" #("stone" "blue stone")
                    "A small blue stone.")}
    :details {notebook.id "Mo's small tan paper notebook has rounded edges."
              road.id "The paved road bends past the houses. There is room beside the curb for the little stand."
              mo.id "Mo has a quick smile and a warm voice."
              liv.id "Liv watches Mo and Beni with an easy smile."
              beni.id "Beni has a low voice and a quick smile."}
    :aliases {mo.id #("mo") liv.id #("liv") beni.id #("beni")
              notebook.id #("notebook" "mos notebook")}
    :fixtures [notebook.id stand stone]
    :open-holders {stand "on"}
    :answers {"where is the paper" paper-place
              "where is mos notebook" notebook-place
              "where is the stone" stone-place
              "what is the middle" game-middle
              "which game did mo choose" game-choice
              "what did beni do" beni-mistake}
    :village v))

(setv common
  #("catch the paper with mo"
    "where is the paper"
    "turn the paper with mo"
    "ask beni about the gray mark"
    "where is the stone"
    "try the middle with beni"
    "where is the stone"
    "ask liv about the missing middle"
    "compare the games with mo"
    "offer the stand with liv"
    "which game did mo choose"
    "where is mos notebook"
    "where is the paper"
    "what is the middle"))

(setv old-route
  #("choose the old game with mo"
    "which game did mo choose"
    "where is mos notebook"
    "open the notebook with mo"
    "where is mos notebook"
    "find the arrow with mo"
    "what is the middle"
    "play the turning game with beni"
    "finish the turning game with mo"))

(setv new-route
  #("choose a new game with mo"
    "which game did mo choose"
    "where is the paper"
    "lay the paper on the stand with mo"
    "where is the paper"
    "fold the corner with mo"
    "what is the middle"
    "play the pointing game with beni"
    "finish the pointing game with mo"))

(setv walkthroughs
  {"old-end" (+ common old-route)
   "new-end" (+ common new-route)})

(setv optional-common
  (+ common
     #("ask beni about the joke"
       "ask mo about the notebook"
       "ask liv what she saw"
       "where is the stone"
       "return the stone with liv"
       "where is the stone")))

(setv optional-walkthroughs
  {"old-end" (+ optional-common old-route)
   "new-end" (+ optional-common new-route)})
