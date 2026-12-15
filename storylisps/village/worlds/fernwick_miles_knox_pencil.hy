"A pencil takes the long way down."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "miles-knox-pencil")
      miles (v.fact "miles-knox")
      beth (v.fact "beth-knox")
      ewan (v.fact "ewan-knox")
      home (v.fact "fernwick-27-bracken-hill")
      road (v.fact "bracken-hill")
      fern (v.fact "fern-road"))

(assert (= (pencil.one "owner") miles.id))
(assert (pencil.allowed? "lend" miles.id))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "shape") "oval")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get ewan.fields "pronouns") "he")
             (in fern.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("miles-knox-pencil" "miles-knox"
                     "fernwick-27-bracken-hill" "beth-knox"
                     "ewan-knox" "bracken-hill" "fern-road")
      board "pencil-slope-board"
      stop-tray "pencil-slope-stop-tray"
      low-tray "pencil-slope-low-tray"
      block "pencil-slope-block"
      rest "pencil-slope-rest")

(defn pencil-place [w]
  (at-item w pencil.id))

(defn block-place [w]
  (at-item w block))

(defn prediction [w]
  (if (in "predict" w.story)
    "Ewan guessed that the oval pencil would stay on the slope. Miles thought it might roll."
    "Ewan hasn't made his guess about the slope yet."))

(defn result [w]
  (cond
    (in "test-open" w.story)
      "The sideways pencil rolled past the open stop and into the low tray."
    (in "test-long" w.story)
      "The pencil stayed on the slope with its length pointing down it."
    (in "trial" w.story)
      "In the first test, the sideways pencil rolled down to the block. The next test hasn't happened yet."
    True
      "The first test hasn't happened yet."))

(defn choice [w]
  (cond
    (in "choose-long" w.story)
      "Beth and Ewan chose to turn the pencil along the slope for the next test."
    (in "choose-open" w.story)
      "Beth and Ewan chose to open the stop and try the sideways pencil again."
    (in "notice" w.story)
      "Two tests are possible: turn the pencil along the slope, or open the stop."
    True
      "They haven't reached the choice of a second test yet."))

(setv story-type
  (connected-story
    "The Pencil Takes the Long Way"
    road.id
    "A little wooden block goes into a tray on Bracken Hill with a clack. Beth has set a sloping board beside it, and Miles is watching the empty board as if it has just asked him a question. Ewan is on Fern Road. Beth calls, ‘Will an oval pencil roll down this?’ Miles gives a quick smile. ‘I think it might.’"
    "Bring the three guesses together and help test what the pencil does."
    {"end-long" #("lengthwise" "The pencil remains on the board, pointing down the slope.")
     "end-open" #("past-the-stop" "The pencil rests in the low tray beyond the open stop.")}
    #((Beat "hail" "hear-miles" miles.id
        "Miles looks at the board, then at the block in the tray. ‘My pencil has an oval shape,’ he says softly. ‘I thought that might make a difference. Beth wants to see it, and Ewan likes a good guess.’ He points toward Fern Road. ‘Could you ask him to join us before I fetch it?’"
        "Miles wants Ewan to join the test."
        :pattern "hear ?thing about the pencil")

      (Beat "invite" "invite-ewan" ewan.id
        "Ewan is on Fern Road, looking back toward the junction. ‘An oval pencil on a slope?’ He pushes his glasses up. ‘I know what I think, but I won't tell you until I can see the board.’ He heads for Bracken Hill, where Beth is waiting. You can meet him there."
        "Ewan went to the board on Bracken Hill."
        :after #("hail")
        :reveal #(#(ewan.id road.id))
        :pattern "invite ?thing to the slope")

      (Beat "fetch-pencil" "request-pencil" miles.id
        "Miles goes home for his pencil and returns to the street with it in his hand. The gray wood has a plain, dull face. ‘It's mine,’ he says. ‘I'll set it down for the test, but I'd like to handle it myself.’ Ewan leans close to see its oval shape without taking it."
        "Miles brought his pencil outside and holds it."
        :after #("invite")
        :reveal #(#(pencil.id miles.id))
        :pattern "ask ?thing to fetch the pencil")

      (Beat "set-board" "arrange-board" beth.id
        "Beth points to the top of the board. At her request, Miles lays the pencil across the slope, with its length going from side to side. The board runs down to a stop tray; a block stands at the far edge, with a second tray beyond it. ‘Let's see before we change anything,’ Beth says."
        "Miles placed the pencil sideways at the top of the board."
        :after #("fetch-pencil")
        :reveal #(#(pencil.id board))
        :pattern "arrange the slope with ?thing")

      (Beat "predict" "ask-prediction" ewan.id
        "Ewan studies the pencil from the side. ‘It isn't round. I think it'll stay where it is,’ he says. Miles thinks the curved sides will let it roll. Beth wants to know which way the pencil is pointing as well as where it ends up. She waits for you to ask for the first test."
        "Ewan predicted that the pencil would stay; Miles thought it might roll."
        :after #("set-board")
        :pattern "ask ?thing for a prediction")

      (Beat "trial" "try-slope" beth.id
        "Beth lets go of the board. The pencil turns on its curved side, rolls down, and stops against the block in the first tray. Ewan blinks. ‘I was wrong about that one.’ Miles smiles but leaves the pencil where it stopped. The low tray beyond the block is still empty."
        "The sideways pencil rolled down to the block."
        :after #("predict")
        :reveal #(#(pencil.id stop-tray))
        :pattern "try the slope with ?thing")

      (Beat "notice" "compare-tests" beth.id
        "Beth points along the board, then past the block. ‘We could turn the pencil so its length points down the slope. Or we could leave it sideways and open the stop to see how far it goes.’ Ewan wants to try both ideas, but Miles has time for one more test. The pencil stays against the block while you choose."
        "Beth offered two different second tests."
        :after #("trial")
        :pattern "compare the tests with ?thing")

      (Beat "choose-long" "choose-length" ewan.id
        "‘Turn it along the slope,’ Ewan says when you point out that test. ‘I want to see if the direction matters more than the shape.’ Beth agrees to keep the block in place. Miles looks from the tray to the top of the board, but hasn't moved the pencil yet."
        "They chose the lengthwise test."
        :after #("notice") :group "second-test"
        :pattern "choose the lengthwise test with ?thing")

      (Beat "set-long" "align-pencil" miles.id
        "Miles lifts his pencil from the stop tray and lays it at the top of the board again. This time its length points down the slope. He lets go carefully. Beth watches its lower end; Ewan crouches to look along its side. The block is still at the edge of the stop tray."
        "Miles placed the pencil lengthwise on the board."
        :after #("choose-long")
        :reveal #(#(pencil.id board))
        :pattern "align the pencil with ?thing")

      (Beat "test-long" "watch-length" beth.id
        "Beth lets the board stand just as it did before. The pencil stays where Miles set it, pointing down the slope. Ewan waits another moment, then looks at the stop tray. ‘Nothing came down.’ Beth nods. ‘It rolled across its length before. This time its length is along the slope.’ Miles leaves it in place."
        "The lengthwise pencil stayed on the board."
        :after #("set-long")
        :pattern "watch the lengthwise test with ?thing")

      (Beat "end-long" "finish-length" ewan.id
        "Ewan looks from the pencil to the block. ‘I got the first one wrong, but turning it did change what happened.’ Miles says he can take his pencil home after they finish talking. For now it remains on the board, where everyone can see the direction he gave it."
        "The lengthwise pencil remains visible on the board."
        :after #("test-long")
        :pattern "finish the lengthwise test with ?thing")

      (Beat "choose-open" "choose-passage" ewan.id
        "‘Open the stop,’ Ewan says when you point toward the low tray. ‘I want to know where it goes if the block isn't there.’ Beth agrees to keep the pencil sideways for this test. Miles waits beside the tray. Neither the block nor the pencil has moved yet."
        "They chose to open the stop for a sideways test."
        :after #("notice") :group "second-test"
        :pattern "choose the open test with ?thing")

      (Beat "lift-stop" "shift-block" beth.id
        "Beth lifts the small block away from the edge of the stop tray and sets it on a clear patch beside the board. There is now a way from the first tray into the lower one. Miles keeps his hands away until she is done. His pencil is still in the first tray."
        "Beth moved the block onto the clear patch."
        :after #("choose-open")
        :reveal #(#(block rest))
        :pattern "lift the block with ?thing")

      (Beat "set-cross" "reset-pencil" miles.id
        "Miles picks his pencil up from the stop tray and returns it to the top of the board. He lays it across the slope, just as he did for the first test. Ewan checks the open way beyond the first tray. ‘Now we'll see the part the block stopped,’ he says."
        "Miles returned the sideways pencil to the top of the board."
        :after #("lift-stop")
        :reveal #(#(pencil.id board))
        :pattern "reset the sideways pencil with ?thing")

      (Beat "test-open" "watch-passage" beth.id
        "Beth lets go of the board. The pencil rolls down, crosses the first tray, and continues into the low tray. It turns once more before coming to rest. Ewan laughs. ‘It had farther to go!’ Miles looks at the block on the patch, then at his pencil in the low tray."
        "The sideways pencil rolled through to the low tray."
        :after #("set-cross")
        :reveal #(#(pencil.id low-tray))
        :pattern "watch the open test with ?thing")

      (Beat "end-open" "finish-passage" ewan.id
        "Ewan points out the empty edge of the first tray and the pencil in the lower one. ‘The block stopped it before,’ he says. Beth likes that they can see both the open way and where the pencil ended. Miles will take it home afterward; for now he leaves it in the low tray."
        "The pencil remains visible in the low tray."
        :after #("test-open")
        :pattern "finish the open test with ?thing")

      (Beat "ewan-detail" "hear-ewan" ewan.id
        "Ewan says he likes guessing before he sees an answer. ‘If I wait until afterward, I can always say I knew it.’ He grins at Miles. ‘You can tell me I was wrong. Just tell me what you saw as well.’ Miles says that sounds fair, and Ewan adjusts his glasses."
        "Ewan explained why he likes to guess first."
        :after #("invite")
        :pattern "hear ?thing about guessing")

      (Beat "beth-detail" "hear-beth" beth.id
        "Beth holds her hands across an imaginary slope. ‘In the first test the length of the pencil ran across the board, and the block stopped it in the first tray.’ She turns one hand to point down the slope. ‘That direction is different. So is a clear way past the block. I'd rather change one thing at a time.’"
        "Beth described the first test and the two possible changes."
        :after #("notice")
        :pattern "hear ?thing about the difference"))
    :rooms [road.id fern.id home.id]
    :closed [home.id]
    :cast {miles.id road.id beth.id road.id ewan.id fern.id}
    :props {pencil.id home.id
            board road.id
            stop-tray road.id
            low-tray road.id
            block stop-tray
            rest road.id}
    :local {board (Entity "feature" "the sloping board" #("board" "slope")
                   "A narrow board slopes down toward the first tray.")
            stop-tray (Entity "feature" "the stop tray" #("stop tray" "first tray")
                       "A shallow tray at the foot of the board leads toward the low tray.")
            low-tray (Entity "feature" "the low tray" #("low tray")
                      "A shallow tray beyond the stop tray.")
            block (Entity "feature" "the wooden block" #("block")
                   "A small wooden block can stop the pencil at the edge of the first tray.")
            rest (Entity "feature" "the clear patch" #("patch")
                  "A clear patch beside the board.")}
    :fixtures [pencil.id board stop-tray low-tray block rest]
    :open-holders {board "on" stop-tray "in" low-tray "in" rest "on"}
    :aliases {miles.id #("miles") beth.id #("beth") ewan.id #("ewan")
              pencil.id #("pencil")}
    :answers {"where is miles pencil" pencil-place
              "where is the block" block-place
              "what did ewan predict" prediction
              "what happened to the pencil" result
              "which test did they choose" choice}
    :village v))

(setv common
  #("hear miles about the pencil"
    "go to fern road"
    "invite ewan to the slope"
    "go to bracken hill"
    "ask miles to fetch the pencil"
    "arrange the slope with beth"
    "ask ewan for a prediction"
    "try the slope with beth"
    "compare the tests with beth"))

(setv long-route
  #("choose the lengthwise test with ewan"
    "align the pencil with miles"
    "watch the lengthwise test with beth"
    "finish the lengthwise test with ewan"))

(setv open-route
  #("choose the open test with ewan"
    "lift the block with beth"
    "reset the sideways pencil with miles"
    "watch the open test with beth"
    "finish the open test with ewan"))

(defn with-questions [commands]
  (sum (gfor command commands
         #("where is miles pencil" command "where is miles pencil"))
       #()))

(setv walkthroughs
  {"end-long" (with-questions (+ common long-route))
   "end-open" (with-questions (+ common open-route))})

(setv optional-walkthroughs
  {"end-long"
   (with-questions
     (+ common
        #("hear ewan about guessing" "hear beth about the difference")
        long-route))
   "end-open"
   (with-questions
     (+ common
        #("hear ewan about guessing" "hear beth about the difference")
        open-route))})
