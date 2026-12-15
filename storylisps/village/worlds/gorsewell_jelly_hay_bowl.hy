"An outdoor pause for Jelly's hay bowl."

(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])

(setv v (Village)
      bowl (v.fact "gorsewell-jelly-hay-bowl")
      eva (v.fact "eva-piper")
      ott (v.fact "ott-piper")
      jelly (v.fact "gorsewell-jelly")
      home (v.fact "gorsewell-27-whitepath")
      street (v.fact "whitepath")
      board "jelly-pause-board"
      sheet "jelly-pause-sheet"
      hay "jelly-pause-hay")

(assert (= (bowl.attribute "base") "clay"))
(assert (= (bowl.one "owner") eva.id))
(assert (bowl.allowed? "lend" eva.id))
(assert (= (get home.fields "access") "family"))
(assert (= (jelly.one "owner") eva.id))

(setv entry-room street.id
      anchor-facts #("gorsewell-jelly-hay-bowl" "eva-piper" "ott-piper"
                     "gorsewell-jelly" "gorsewell-27-whitepath" "whitepath"))

(defn bowl-place [w]
  (at-item w bowl.id))

(defn hay-place [w]
  (at-item w hay))

(defn spill-story [w]
  (if (in "notice-fold" w.story)
    "Ott saw the folded edge catch under the bowl. Eva had thought the breeze did it; the bowl tipped when she lifted it. The hay fell onto the sheet, not onto the paving."
    "Eva saw the hay fall onto the sheet. She thinks the breeze caught it, but Ott wants you to look at the folded edge before anyone gathers it."))

(defn fold-story [w]
  (if (in "notice-fold" w.story)
    "The fold was caught under the round edge of the bowl before Eva lifted it. Ott saw the bowl tip as the fold came up; that observation changed her next move."
    "Ott points to a fold in the sheet. He wants someone to look closely before deciding what made the hay fall."))

(defn permission-story [w]
  (if (in "lend-bowl" w.story)
    "Eva agreed to lend you her bowl for this outdoor pause. She placed it on the board for you to pick up; she did not give it away."
    "Eva owns the bowl. She has not yet agreed to lend it, and she is holding it herself."))

(defn plan-story [w]
  (cond
    (in "filled-end" w.story)
      "The hay went into the bowl, and Eva accepted the bowl for the return indoors."
    (in "separate-end" w.story)
      "The bowl is resting on the board, with the hay separate on the sheet."
    (in "offer-bowl" w.story)
      "Eva has accepted the filled bowl. Ott has not yet given his last word on the plan."
    (in "gather-hay" w.story)
      "The hay was gathered into the bowl. The plan is to offer the bowl to Eva."
    (in "rest-bowl" w.story)
      "The bowl was set on the board. The hay was left separate on the sheet."
    (in "choose-filled" w.story)
      "You chose to gather the hay into the bowl and offer it to Eva. Choosing did not move either thing."
    (in "choose-separate" w.story)
      "You chose to leave the hay on the sheet and rest the bowl on the board. Choosing did not move either thing."
    (in "weigh-plans" w.story)
      "Eva offered two plans: keep bowl and hay separate outside for a little longer, or gather the hay into the bowl and return it to her."
    True
      "No plan has been chosen. Eva wants to understand the slip before the bowl goes back indoors."))

(defn ott-wish [w]
  (if (in "notice-fold" w.story)
    "Ott wanted the fallen hay to stay together, and he wanted his observation about the fold to be heard. He saw the tip before anyone began the new plan."
    "Ott wants the fallen hay to stay together. He also thinks the fold matters, though he has not yet shown you what he saw."))

(defn eva-wish [w]
  (if (in "lend-bowl" w.story)
    "Eva wanted to understand the slip and lend the bowl only after the fold was noticed. She agreed to either of the two plans, rather than having Ott guess for her."
    "Eva wants to understand why the bowl tipped before she moves the hay. She is willing to consider a pause outside; she has not yet lent her bowl."))

(defn jelly-place [w]
  "Jelly is indoors at home, not on the street. Eva brought its bowl outside; the visitor is not asked to enter the family home or handle Jelly.")

(defn board-story [w]
  (+ "The board is a level outdoor support. The sheet rests on it, with a clear place beside the sheet for the bowl. "
     (at-item w bowl.id)))

(defn sheet-story [w]
  (+ (if (in "notice-fold" w.story)
       "The folded edge caught the bowl earlier; Ott pointed it out before the new plan. "
       "One edge of the sheet is folded, and Ott is looking at it. ")
     (at-item w hay)))

(defn bowl-history [w]
  (+ "Jelly's bowl is a small, light clay bowl with a round edge. It is Eva's, and she normally keeps it at home on the feeding mat. "
     (if (in "lend-bowl" w.story)
       "She has lent it for this pause. "
       "She has not lent it yet. ")
     (at-item w bowl.id)))

(defn sight-story [w]
  (if (in "notice-fold" w.story)
    "Ott saw the folded sheet lift the edge of the bowl when Eva picked it up. That is what he saw then; ask where the bowl and hay are to check their positions now."
    "Ott says he saw the bowl catch on something. He is ready to show you the folded edge."))

(defn next-story [w]
  (cond
    (or (in "filled-end" w.story) (in "separate-end" w.story))
      "The chosen pause is complete. The bowl and hay remain where the chosen actions left them."
    (in "offer-bowl" w.story)
      "Eva has the bowl; Ott can give his last word."
    (in "smooth-sheet" w.story)
      "The separate arrangement is ready for Eva to acknowledge."
    (in "rest-bowl" w.story)
      "Ott can press the edge of the sheet while the hay stays separate from the bowl."
    (in "gather-hay" w.story)
      "You can offer the filled bowl to Eva."
    (in "choose-filled" w.story)
      "The filled plan still needs a physical move: gather the hay into the bowl."
    (in "choose-separate" w.story)
      "The separate plan still needs a physical move: rest the bowl on the board."
    (in "lend-bowl" w.story)
      "Eva has lent the bowl. Pick it up, then choose which plan to carry out."
    (in "weigh-plans" w.story)
      "Ask Eva to lend the bowl before picking it up or choosing a plan."
    (in "notice-fold" w.story)
      "Eva can discuss the two plans with you before she lends the bowl."
    True
      "Ott can show you the folded edge before anyone makes another move."))

(setv story-type
  (connected-story
    "The Fold Under Jelly's Bowl" street.id
    "A soft hiss of hay interrupts Eva on Whitepath. She lifts Jelly's small cream bowl, and the hay slips out onto a sheet spread on a low board. ‘The breeze?’ she says. Ott points at a fold trapped under the edge of the bowl. ‘It went up with it,’ he says. Eva holds the bowl; Jelly is indoors. The board and sheet are outside, and the family home remains private."
    "Notice what tipped the bowl, then help Eva and Ott carry out one of two plans for the bowl and hay."
    {"separate-end" #("hay-left-separate"
                       "The bowl rests on the board, and the hay remains on the sheet beside it.")
     "filled-end" #("bowl-returned"
                    "Eva holds the bowl with the gathered hay inside it.")}
    #(
      (Beat "notice-fold" "notice-fold" ott.id
        "Ott crouches beside the board. ‘There! That bit came up.’ He touches the folded edge of the sheet without disturbing the hay. Eva lowers her hand and looks where he points. A crease is caught in the place where the bowl sat. She had said it was the breeze; now she remembers the little lift against her hand."
        "Ott showed Eva the fold that caught the bowl."
        :pattern "notice the fold with ?thing")

      (Beat "weigh-plans" "weigh-plans" eva.id
        "‘I was too quick,’ Eva says, her low voice almost lost under the rustle. ‘We can leave the hay on the sheet and set the bowl beside it, or gather the hay into the bowl and give it back to me.’ Ott likes being able to see the hay. Eva says both plans leave him time to look."
        "Eva offered two distinct plans after seeing the fold."
        :after #("notice-fold") :pattern "consider the plans with ?thing")

      (Beat "lend-bowl" "lend-bowl" eva.id
        "Eva turns the light clay bowl in her hands. ‘You may borrow it for this,’ she says. She sets it on the clear part of the board, beside rather than on the folded sheet. ‘Please give it back when we are done with the outdoor pause.’ Ott watches the round edge settle without catching on anything."
        "Eva lent the bowl and placed it on the board."
        :after #("weigh-plans") :reveal #(#(bowl.id board))
        :pattern "ask ?thing to lend the bowl")

      (Beat "choose-separate" "choose-separate" eva.id
        "You suggest leaving the hay where Ott can see it and resting the bowl beside the sheet. Eva nods. ‘All right. We need not hurry it back together.’ Ott holds his hands above the sheet, pleased to have a little longer. Your choice has not moved the bowl or the hay; the next move is yours."
        "The separate plan was chosen without moving the bowl or hay."
        :after #("lend-bowl") :carry #(bowl.id) :group "hay-plan"
        :pattern "choose the separate plan with ?thing")

      (Beat "rest-bowl" "rest-bowl" board
        "You lower the bowl onto the clear board beside the sheet. Its clay base makes a small, dull sound. Nothing catches under the round edge this time. The hay stays on the sheet, separate from the bowl. Eva leans close enough to see the gap between them, while Ott counts the longer strands with one finger in the air."
        "You placed the bowl on the board, separate from the hay."
        :after #("choose-separate") :carry #(bowl.id)
        :reveal #(#(bowl.id board)) :pattern "rest the bowl on ?thing")

      (Beat "smooth-sheet" "smooth-sheet" ott.id
        "Ott presses the loose folded edge flat with his palm, stopping short of the hay. ‘It was like a little lift,’ he says, raising his hand to show you. The sheet remains on the board, and the hay stays on it. Eva watches his hand rather than reaching across him. The bowl is beside the sheet."
        "Ott flattened the edge while the hay remained on the sheet."
        :after #("rest-bowl") :pattern "smooth the edge with ?thing")

      (Beat "separate-end" "separate-end" eva.id
        "Eva smiles at the space between the bowl and the sheet. ‘We can leave them here for a moment while I talk with Ott,’ she says. Ott points out a particularly long piece of hay without picking it up. The bowl stays on the board and the hay stays on the sheet; Eva will take her bowl back afterward."
        "Eva accepted the separate outdoor arrangement."
        :after #("smooth-sheet") :pattern "finish the separate plan with ?thing")

      (Beat "choose-filled" "choose-filled" eva.id
        "You suggest gathering the hay into the bowl and offering it back to Eva. ‘Yes,’ she says. ‘I can carry it indoors when we have finished here.’ Ott asks to watch the long strands go in together. Eva agrees and waits. The choice itself has not moved the hay or transferred the bowl to her."
        "The filled plan was chosen without moving the bowl or hay."
        :after #("lend-bowl") :carry #(bowl.id) :group "hay-plan"
        :pattern "choose the filled plan with ?thing")

      (Beat "gather-hay" "gather-hay" bowl.id
        "Holding the bowl, you gather the fallen hay from the sheet into it. The dry strands whisper against the clay; a long end bends over the round rim. Ott watches the last few pieces leave the sheet. Eva holds out her hand but does not take the bowl yet. The sheet remains on the board."
        "You moved the hay from the sheet into the bowl."
        :after #("choose-filled") :carry #(bowl.id)
        :reveal #(#(hay bowl.id)) :pattern "gather hay into ?thing")

      (Beat "offer-bowl" "offer-bowl" eva.id
        "You offer the filled bowl to Eva. She takes it in both hands, keeping its edge clear of the sheet. ‘Thank you. I have it,’ she says. Ott watches the long end of hay move with the bowl. Eva holds it close while they stand outside; the visitor no longer carries the bowl."
        "Eva accepted the bowl with the hay inside."
        :after #("gather-hay") :carry #(bowl.id)
        :reveal #(#(bowl.id eva.id)) :pattern "offer the bowl to ?thing")

      (Beat "filled-end" "filled-end" ott.id
        "Ott gives the empty sheet a last look. ‘The long one stayed with the others,’ he says. Eva holds the bowl with its hay and tells him he can walk beside her when she takes it indoors. For now they remain on Whitepath. The sheet stays on the board, and the bowl stays in Eva's hands."
        "Ott saw the gathered hay leave the sheet with Eva's bowl."
        :after #("offer-bowl") :pattern "finish the filled plan with ?thing")

      (Beat "ask-routine" "ask-routine" eva.id
        "Eva explains that Jelly's bowl is kept at home on the feeding mat. She brought it outside for this short pause and was holding it when the hay slipped. ‘I knew it was light,’ she says, ‘but I did not feel the fold soon enough.’ She glances toward the closed home, where Jelly remains indoors."
        "Eva described the usual place of the bowl and the outdoor slip."
        :pattern "ask ?thing about the routine")

      (Beat "ask-observation" "ask-observation" ott.id
        "‘I saw the edge go up first,’ Ott says, lifting one finger. ‘Then the bowl went this way.’ He tips his other hand without touching anything. He is describing the moment of the spill, not saying that the bowl is still in that position. Eva thanks him for showing her the order of the two movements."
        "Ott described the order he saw during the spill."
        :after #("notice-fold") :pattern "ask ?thing what he saw")

      (Beat "ask-breeze" "ask-breeze" eva.id
        "Eva lets out a breath. ‘I said breeze because the hay moved so quickly. Ott saw the sheet lift the edge of the bowl, and that fits what I felt in my hand.’ A strand of her gray hair shifts in the air. She smiles at it. ‘There is a breeze, but that was not the whole story.’"
        "Eva corrected her first guess about the slip."
        :after #("notice-fold") :pattern "ask ?thing about the breeze")

      (Beat "ask-hay" "ask-hay" ott.id
        "Ott holds his hands apart to show the length of his favorite strand. ‘That one is nearly as long as my hand,’ he says. He liked seeing the pieces stay together on the sheet after the spill. He is telling you what he noticed then; he does not claim the hay must stay there forever."
        "Ott described the hay he noticed after the spill."
        :after #("notice-fold") :pattern "ask ?thing about the long strand")

      (Beat "ask-bowl" "ask-bowl" eva.id
        "‘The bowl is clay, and its edge is round,’ Eva says. ‘It is mine to lend, so I wanted to ask for it back when we finish.’ She traces a little oval in the air rather than reaching for it. Ott traces a larger one, then puts his hands behind his back and looks pleased."
        "Eva described her bowl and her plan to have it returned."
        :after #("lend-bowl") :pattern "ask ?thing about the bowl")

      (Beat "ask-jelly" "ask-jelly" ott.id
        "‘Jelly is inside,’ Ott says, looking toward home. ‘It likes hay.’ Eva adds that she brought the bowl out for this pause; neither of them asks you to go inside or fetch the animal. Ott makes a tiny squeak and laughs at his own sound. Eva's answer is a much quieter, rather uneven squeak."
        "Ott and Eva spoke about Jelly, which remains indoors."
        :pattern "ask ?thing about jelly")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {eva.id street.id ott.id street.id}
    :props {bowl.id eva.id board street.id sheet board hay sheet}
    :local {board (Entity "feature" "the low board" #("board")
                    "A level board outside on Whitepath, with a clear space beside the sheet.")
            sheet (Entity "feature" "the hay sheet" #("sheet")
                    "A sheet on the board. One edge was folded when the bowl caught it.")
            hay (Entity "feature" "the fallen hay" #("hay")
                  "A small gathering of dry hay, including one long strand Ott noticed.")}
    :fixtures [board sheet hay]
    :open-holders {board "on" sheet "on" bowl.id "in"}
    :aliases {eva.id #("eva") ott.id #("ott") bowl.id #("bowl" "hay bowl")}
    :answers {"where is jellys hay bowl" bowl-place
              "where is the hay" hay-place
              "what happened to the hay" spill-story
              "what did the fold show" fold-story
              "what has eva allowed" permission-story
              "what is the plan" plan-story
              "what does ott want" ott-wish
              "what does eva want" eva-wish
              "where is jelly" jelly-place
              "what is on the board" board-story
              "what is on the sheet" sheet-story
              "what is special about the bowl" bowl-history
              "what did ott see" sight-story
              "what can happen next" next-story}
    :village v))

(setv common #("notice the fold with ott"
               "consider the plans with eva"
               "ask eva to lend the bowl"
               "take bowl")
      separate-route #("choose the separate plan with eva"
                       "rest the bowl on board"
                       "smooth the edge with ott"
                       "finish the separate plan with eva")
      filled-route #("choose the filled plan with eva"
                     "gather hay into bowl"
                     "offer the bowl to eva"
                     "finish the filled plan with ott")
      walkthroughs {"separate-end" (+ common separate-route)
                    "filled-end" (+ common filled-route)}
      optional-walkthroughs
        {"separate-end"
          (+ #("ask eva about the routine"
               "ask ott about jelly"
               "notice the fold with ott"
               "ask ott what he saw"
               "ask eva about the breeze"
               "ask ott about the long strand"
               "consider the plans with eva"
               "ask eva to lend the bowl"
               "ask eva about the bowl"
               "take bowl")
             separate-route)
         "filled-end"
          (+ #("ask ott about jelly"
               "ask eva about the routine"
               "notice the fold with ott"
               "consider the plans with eva"
               "ask eva to lend the bowl"
               "take bowl"
               "choose the filled plan with eva"
               "gather hay into bowl"
               "offer the bowl to eva"
               "ask ott what he saw"
               "ask eva about the breeze"
               "ask ott about the long strand"
               "ask eva about the bowl")
             #("finish the filled plan with ott"))})

(when (= __name__ "__main__")
  (when (in "--play" sys.argv)
    (play-connected story-type)))
