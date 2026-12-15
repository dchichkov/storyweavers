"Ray and Tom settle a chalk contest on Maple Drive."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "ray-soto-chalk-box")
      ray (v.fact "ray-soto")
      tom (v.fact "tom-soto")
      home (v.fact "maplefold-21-maple-drive")
      street (v.fact "maple-drive"))

(assert (= (box.one "owner") ray.id))
(assert (box.allowed? "lend" ray.id))
(assert (= (box.attribute "base") "card"))
(assert (and (= (get ray.fields "pronouns") "he")
             (= (get tom.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("ray-soto-chalk-box" "ray-soto" "tom-soto"
                     "maplefold-21-maple-drive" "maple-drive")
      practice "chalk-contest-practice-sheet"
      final-sheet "chalk-contest-final-sheet"
      chalk "chalk-contest-lent-chalk"
      ray-dots "chalk-contest-ray-dots"
      tom-dots "chalk-contest-tom-dots"
      ray-circles "chalk-contest-ray-circles"
      tom-circles "chalk-contest-tom-circles")

(defn box-place [w]
  (at-item w box.id))

(defn chalk-place [w]
  (at-item w chalk))

(defn practice-count [w]
  (cond
    (in "recount" w.story)
      "Tom has counted the practice dots: four for Ray and three for Tom. His first count was of circles, not dots."
    (in "point" w.story)
      "Ray has pointed out the dots inside his circle. Tom has not yet counted both sides again."
    True
      "Tom called the practice score one to three. Ray's side has four dots in one circle; Tom's has one dot in each of three circles."))

(defn chosen-rule [w]
  (cond
    (in "choose-dots" w.story)
      "The final round will count dots, not circles."
    (in "choose-circles" w.story)
      "The final round will count circles, not dots."
    (in "agree" w.story)
      "Ray and Tom have agreed to count either dots or circles, but they have not chosen which."
    True
      "The players have not yet agreed on a rule for the final round."))

(defn prediction [w]
  (cond
    (in "predict-dots" w.story)
      "You predicted that Ray would win the dot round."
    (in "predict-circles" w.story)
      "You predicted that Tom would win the circle round."
    True
      "You have not predicted a winner for the final round."))

(defn final-state [w]
  (cond
    (in "draw-dots" w.story)
      "The final sheet has Ray's six small dots and Tom's four broad dots. Both sets remain visible."
    (in "draw-circles" w.story)
      "The final sheet has Ray's two small circles and Tom's three broad circles. Both sets remain visible."
    True
      "The final sheet is blank."))

(defn result [w]
  (cond
    (in "count-dots" w.story)
      "Ray won the dot round, six to four. Your prediction was right."
    (in "count-circles" w.story)
      "Tom won the circle round, three to two. Your prediction was right."
    (or (in "draw-dots" w.story) (in "draw-circles" w.story))
      "The marks are on the sheet, but the players have not counted the final score together."
    True
      "The final round has not been counted."))

(setv story-type
  (connected-story
    "Ray's Four Dots"
    street.id
    "‘One to three. I win!’ Tom taps a sheet on the pavement. Ray looks at him, then points at the four dots inside his single circle. Tom has counted circles in a contest he thought was about dots. Ray holds his small red chalk box under one arm. Beside the practice sheet is a blank sheet for the final round."
    "Help Ray and Tom agree on what to count, predict a winner, and play the final round."
    {"dots-end" #("dots-finished" "The six small dots and four broad dots stay on the final sheet.")
     "circles-end" #("circles-finished" "The two small circles and three broad circles stay on the final sheet.")}
    #(
      (Beat "point" "point-dots" ray.id
        "You point to the little marks inside Ray's circle. He crouches beside you, his red-brown braid falling forward. ‘Four,’ he says in a low voice, touching the paper beside each dot without rubbing it. Tom's smile stops halfway. His three circles have a dot each. Ray looks up. ‘Were we counting the dots, or the rings around them?’"
        "Ray pointed out the four dots inside his practice circle."
        :pattern "point out the dots to ?thing")

      (Beat "recount" "recount-practice" tom.id
        "Tom crouches too. ‘I said one because I saw one circle,’ he admits. He counts Ray's dots aloud, then his own: four and three. ‘I was so pleased with my three that I counted the wrong things.’ Ray grins, but doesn't claim the whole contest. ‘We still have a final round,’ he says. Tom nods and leaves the practice sheet where it is."
        "Tom found that his first score counted circles rather than dots."
        :after #("point")
        :pattern "recount the practice with ?thing")

      (Beat "separate" "separate-marks" ray.id
        "Ray runs a finger in the air around his practice circle. ‘This is one ring. These are four dots.’ He holds up four fingers, then folds three down. Tom points to his own three rings and says, ‘And I have three of each.’ The two look at the blank sheet. The same picture can give them different numbers, depending on what they count."
        "Ray showed the difference between a circle and the dots inside it."
        :after #("recount")
        :pattern "separate the marks with ?thing")

      (Beat "agree" "agree-options" tom.id
        "Tom wants a quick round with broad circles. Ray wants to make lots of tiny dots. ‘We could count either,’ Tom says, ‘but let's say which before we draw.’ Ray agrees. Each will make marks of the chosen kind, and the higher count wins; equal counts mean a tie. They invite you to choose the kind. Neither touches the blank sheet yet."
        "The players agreed on two possible rules and a tie."
        :after #("separate")
        :pattern "settle the options with ?thing")

      (Beat "lend" "lend-chalk" ray.id
        "Ray opens his red box and picks out a piece of chalk. The little card box smells a little of wood; gray trim runs around its rounded edge. ‘You can draw for us,’ he says, placing the chalk in your hand. He keeps the box under his arm. Tom smooths the air above the blank sheet, stopping short of touching it. ‘Now choose what we'll count.’"
        "Ray lent a piece of chalk and kept his box."
        :after #("agree")
        :reveal #(#(chalk "pack"))
        :pattern "borrow chalk from ?thing")

      (Beat "choose-dots" "choose-dot-rule" ray.id
        "‘Dots,’ you say. Ray's face lights up. Tom holds his thumb and finger close together. ‘Tiny ones, then? I can make broad ones so we can tell our sides apart.’ Ray agrees: every separate dot counts once, whatever its size. The chalk is still in your hand and the final sheet is blank. Tom asks you to guess who will get more before either player calls out a number."
        "The players chose to count separate dots."
        :after #("lend")
        :group "final-rule"
        :pattern "choose dots with ?thing")

      (Beat "predict-dots" "predict-ray" ray.id
        "You predict that Ray will make more dots. Ray presses his lips together, trying not to smile. ‘I haven't told you my number,’ he says. Tom gives a short laugh. ‘Nor have I. Let's see if you guessed right.’ Each will ask you for a number of dots, and you will make them on that player's side. Neither has named the number yet."
        "You predicted that Ray would win the dot round."
        :after #("choose-dots")
        :pattern "predict ray with ?thing")

      (Beat "draw-dots" "draw-dot-round" ray.id
        "Ray asks for six tiny dots. You tap them onto his side, counting softly as the chalk leaves a tiny white mark each time. Tom asks for four broad dots. You press a little harder on his side, making four round marks. Ray leans close but doesn't count Tom's aloud. ‘I think I know,’ he says. Tom asks you to count both sides together."
        "You drew six dots for Ray and four for Tom."
        :after #("predict-dots")
        :carry #(chalk)
        :reveal #(#(ray-dots final-sheet) #(tom-dots final-sheet))
        :pattern "draw the dot round with ?thing")

      (Beat "count-dots" "count-dot-round" tom.id
        "You count Ray's dots one by one: six. Tom counts his broad dots: four. He starts to say ‘one’ when he sees Ray's close group, then catches himself and points at each separate mark. ‘Six to four. Ray wins, and you guessed it.’ Ray gives a quiet shout. The tiny dots and broad dots stay on their own sides of the sheet."
        "Ray won the dot round by six dots to four."
        :after #("draw-dots")
        :pattern "count the dot round with ?thing")

      (Beat "dots-end" "finish-dot-round" ray.id
        "Ray bends over the sheet, careful not to put a sleeve on the dots. ‘Six looked like one little patch from up there,’ he says, standing again. Tom offers him a hand; Ray shakes it, then points at the broad dots with a broad smile. ‘Those were easier to count.’ Tom laughs. ‘Next time I'll look at each mark before I call the score.’"
        "Ray and Tom finished the dot round."
        :after #("count-dots")
        :pattern "finish the dot round with ?thing")

      (Beat "choose-circles" "choose-circle-rule" tom.id
        "‘Circles,’ you say. Tom draws a circle in the air with one finger. Ray considers it, then nods. ‘I'll ask for little ones. Yours can be broad.’ They agree that each complete ring counts once, whatever its size. The chalk is still in your hand and the final sheet is blank. Ray asks you to guess who will get more before either player calls out a number."
        "The players chose to count complete circles."
        :after #("lend")
        :group "final-rule"
        :pattern "choose circles with ?thing")

      (Beat "predict-circles" "predict-tom" tom.id
        "You predict that Tom will make more circles. His forehead creases. ‘You haven't heard my number yet.’ Ray gives Tom a sideways look. ‘Or mine. I might ask for a hundred.’ Tom laughs. ‘We'd need a bigger sheet.’ Each player will ask you for a number of circles, and you will draw them on that player's side. They keep their numbers to themselves for now."
        "You predicted that Tom would win the circle round."
        :after #("choose-circles")
        :pattern "predict tom with ?thing")

      (Beat "draw-circles" "draw-circle-round" tom.id
        "Ray asks for two small circles. You draw each ring on his side, joining the chalk line at the end. Tom asks for three broad circles. The chalk scrapes over the paper as you draw them on his side, leaving room between the rings. Ray bends to see whether all the lines join. Tom holds back his count until you can all see."
        "You drew two circles for Ray and three for Tom."
        :after #("predict-circles")
        :carry #(chalk)
        :reveal #(#(ray-circles final-sheet) #(tom-circles final-sheet))
        :pattern "draw the circle round with ?thing")

      (Beat "count-circles" "count-circle-round" ray.id
        "Ray points to each of his small rings. ‘Two.’ Tom points to his broad ones. ‘Three.’ Ray checks the ends of the lines and finds each circle closed. ‘Three to two. Tom wins, and you guessed it.’ Tom raises both hands, then lowers them with a broad smile. The small and broad circles remain side by side on the final sheet."
        "Tom won the circle round by three circles to two."
        :after #("draw-circles")
        :pattern "count the circle round with ?thing")

      (Beat "circles-end" "finish-circle-round" tom.id
        "Tom offers Ray a hand, and Ray shakes it. ‘I nearly did ask for a hundred,’ Ray says. Tom looks at the space left on the paper. ‘We'd still be drawing.’ Ray stands back and compares the small rings with the broad ones. Tom does the same, keeping his boots clear of the sheet. A breeze lifts one corner, then lets it fall."
        "Ray and Tom finished the circle round."
        :after #("count-circles")
        :pattern "finish the circle round with ?thing")

      (Beat "box-detail" "hear-box-story" ray.id
        "Ray turns the little red box in his hand. Its plain face has no picture, and its rounded edge fits his fingers. ‘I brought it from our shelf,’ he says. ‘I like the sound the chalk makes when I open it, just a little rattle.’ He tips his head toward Tom. ‘He always knows when I'm going to draw before he sees me.’"
        "Ray described bringing his chalk box outside."
        :after #("point")
        :pattern "hear the box story from ?thing")

      (Beat "first-score" "ask-first-score" tom.id
        "Tom points back to the practice sheet. ‘I saw three rings on my side and one on Ray's, and I called that the score before I looked inside them.’ He smiles at Ray as if to apologize. ‘You were talking about dots. I was pleased with myself and didn't listen.’ Ray says he is glad Tom counted again, even if the first shout was funny."
        "Tom explained why he called the wrong practice score."
        :after #("recount")
        :pattern "ask ?thing about the first score")

      (Beat "practice-detail" "hear-practice-plan" ray.id
        "Ray shows you the practice sheet again without moving it. ‘I put four dots close together because I wanted them to fit in one ring.’ He points to Tom's side. ‘Tom gave each dot its own ring. I thought that looked good, but I didn't think the rings were part of our score.’ Tom smiles at the paper. ‘I did like making them.’"
        "Ray described how the practice marks were made."
        :after #("recount")
        :pattern "hear the practice plan from ?thing")

      (Beat "tie-detail" "ask-tie" tom.id
        "‘If the counts are equal, it's a tie,’ Tom says. ‘We don't have to make up a winner.’ Ray suggests another round another day, with room for even bigger rings. Tom stretches his arms as wide as he can, then brings them in when Ray points at the size of the paper. ‘All right. Perhaps not quite that big.’"
        "Tom explained what an equal count would mean."
        :after #("agree")
        :pattern "ask ?thing about a tie")

      (Beat "loan-detail" "hear-loan" ray.id
        "‘I lent you one piece for the round,’ Ray says. He rests his hand on the little box under his arm. ‘The box is mine, and I wanted to keep hold of it.’ Tom says the chalk has already made the practice sheet look bright. Ray studies the white marks and agrees, though he says the small dots took more care than he expected."
        "Ray explained the chalk loan and kept his box."
        :after #("lend")
        :pattern "hear about the loan from ?thing")

      (Beat "count-detail" "hear-counting" tom.id
        "Tom holds up a finger. ‘One mark at a time. That's what I should have done with the practice dots.’ He points near the old sheet without touching it. ‘I can see why a ring catches my eye first. It's bigger. But if we say dots, a ring isn't a dot.’ Ray makes a small circle with his thumb and finger and nods."
        "Tom described counting one mark at a time."
        :after #("separate")
        :pattern "hear about counting from ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ray.id street.id tom.id street.id}
    :props {box.id ray.id
            practice street.id
            final-sheet street.id
            chalk ray.id
            ray-dots None
            tom-dots None
            ray-circles None
            tom-circles None}
    :local {
      practice (Entity "feature" "practice sheet" #("practice")
        "Ray's side has four dots inside one circle. Tom's side has three circles, each with one dot.")
      final-sheet (Entity "feature" "final sheet" #("final paper")
        "A sheet with a side for each player.")
      chalk (Entity "item" "lent chalk" #("chalk" "piece of chalk")
        "A small piece of white chalk lent by Ray.")
      ray-dots (Entity "feature" "Ray dot marks" #("ray dots")
        "Six small white dots on Ray's side of the final sheet.")
      tom-dots (Entity "feature" "Tom dot marks" #("tom dots")
        "Four broad white dots on Tom's side of the final sheet.")
      ray-circles (Entity "feature" "Ray circle marks" #("ray circles")
        "Two small white circles on Ray's side of the final sheet.")
      tom-circles (Entity "feature" "Tom circle marks" #("tom circles")
        "Three broad white circles on Tom's side of the final sheet.")}
    :fixtures [box.id practice final-sheet ray-dots tom-dots ray-circles tom-circles]
    :open-holders {practice "on" final-sheet "on"}
    :aliases {ray.id #("ray") tom.id #("tom") box.id #("chalk box" "box")}
    :answers {
      "where is rays chalk box" box-place
      "where is the chalk" chalk-place
      "what happened in practice" practice-count
      "what is the final rule" chosen-rule
      "what did i predict" prediction
      "what is on the final sheet" final-state
      "who won the final round" result}
    :village v))

(setv common
  #("point out the dots to ray"
    "what happened in practice"
    "recount the practice with tom"
    "what happened in practice"
    "separate the marks with ray"
    "what is the final rule"
    "settle the options with tom"
    "what is the final rule"
    "where is the chalk"
    "borrow chalk from ray"
    "where is the chalk"))

(setv walkthroughs
  {"dots-end"
    (+ common
      #("what is the final rule"
        "choose dots with ray"
        "what is the final rule"
        "what did i predict"
        "predict ray with ray"
        "what did i predict"
        "what is on the final sheet"
        "draw the dot round with ray"
        "what is on the final sheet"
        "who won the final round"
        "count the dot round with tom"
        "who won the final round"
        "finish the dot round with ray"))
   "circles-end"
    (+ common
      #("what is the final rule"
        "choose circles with tom"
        "what is the final rule"
        "what did i predict"
        "predict tom with tom"
        "what did i predict"
        "what is on the final sheet"
        "draw the circle round with tom"
        "what is on the final sheet"
        "who won the final round"
        "count the circle round with ray"
        "who won the final round"
        "finish the circle round with tom"))})

(setv optional-walkthroughs
  {"dots-end"
    (+ common
      #("hear the box story from ray"
        "ask tom about the first score"
        "hear the practice plan from ray"
        "ask tom about a tie"
        "hear about the loan from ray"
        "hear about counting from tom"
        "choose dots with ray"
        "predict ray with ray"
        "draw the dot round with ray"
        "count the dot round with tom"
        "finish the dot round with ray"))})
