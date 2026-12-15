"An unsteady screen on Elm Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "sami-park-cloth-bag")
      sami (v.fact "sami-park")
      lise (v.fact "lise-clay")
      tao (v.fact "tao-park")
      home (v.fact "maplefold-27-elm-turn")
      street (v.fact "elm-turn")
      road (v.fact "maple-drive")
      tray "sami-screen-tray"
      patch "sami-screen-patch"
      rest "sami-screen-rest"
      screen "sami-screen-paper")

(assert (= (bag.one "owner") sami.id))
(assert (and (= (bag.attribute "base") "cloth")
             (bag.allowed? "shift" sami.id)
             (bag.allowed? "lend" sami.id)))
(assert (= #((get sami.fields "pronouns")
             (get lise.fields "pronouns")
             (get tao.fields "pronouns"))
           #("he" "she" "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("sami-park-cloth-bag" "sami-park" "lise-clay"
                     "tao-park" "maplefold-27-elm-turn" "elm-turn"
                     "maple-drive"))

(defn bag-place [w]
  (at-item w bag.id))

(defn screen-place [w]
  (at-item w screen))

(defn screen-history [w]
  (cond
    (in "recover-screen" w.story)
      (+ "The breeze moved the screen off the tray. You and Lise recovered it. "
         (screen-place w))
    (in "test-screen" w.story)
      (+ "The breeze moved the screen off the tray. " (screen-place w))
    (in "set-screen" w.story)
      (+ "Lise set the screen on the tray. It has not been tested yet. "
         (screen-place w))
    True "Lise has not set the screen on the tray yet."))

(defn shared-information [w]
  (if (in "share-size" w.story)
      "Sami told Lise the bag is light and needs a level place. He did not tell her what is inside."
      "Sami has not yet told Lise what she needs to know about the bag."))

(defn prediction [w]
  (cond
    (in "test-screen" w.story)
      "You predicted the screen would stay on the tray. It slid onto the patch instead."
    (in "predict-still" w.story)
      "You predicted the screen would stay on the tray. It has not been tested yet."
    True "You have not made a prediction about the screen."))

(defn plan-state [w]
  (cond
    (in "pass-bag" w.story)
      (+ "Sami passed the closed bag to Lise. " (bag-place w))
    (in "place-bag" w.story)
      (+ "Sami placed the closed bag on the tray. " (bag-place w))
    (in "choose-hand" w.story)
      "Sami chose to pass the bag to Lise, but he has not passed it yet."
    (in "choose-tray" w.story)
      "Sami chose the tray, but he has not placed the bag on it yet."
    (in "weigh-plans" w.story)
      "Sami is thinking about Lise's hand or the tray. He has not chosen either."
    True "Sami has not yet considered the two plans."))

(setv story-type
  (connected-story
    "Sami and the Runaway Screen"
    street.id
    "A folded paper screen slides across a low tray on Elm Turn. Lise catches it before it reaches the edge. Sami stands nearby with his small tan cloth bag held close. ‘That was only a little breeze,’ Lise says. Sami looks toward the bend, then lowers his voice. He wants help without giving away a surprise."
    "Help Sami give Lise enough information, test the screen, and settle his bag without giving away the surprise."
    {"hand-end" #("bag-with-lise" "Lise holds Sami's closed bag while he has his hands free.")
     "tray-end" #("bag-on-tray" "Sami's closed bag rests on the tray beside the raised screen.")}
    #((Beat "notice-trouble" "notice-trouble" sami.id
       "Sami waits until Lise bends to catch the paper. Then he leans close and whispers, ‘There's a little wooden top for Tao in my bag. He doesn't know about it. Please don't say what it is aloud.’ His quick smile disappears as the paper shifts again. ‘I need both hands free for a moment, and I don't want the bag tipped over.’"
       "Sami told the visitor about the surprise and his need for free hands."
       :pattern "notice the trouble with ?thing")
      (Beat "offer-help" "offer-help" lise.id
       "You offer Lise a hand with the folded screen. She holds its two sides together and studies the low tray. ‘I'm trying to make a little shelter from the breeze,’ she says. ‘Sami wants somewhere for his bag, but I can't tell how much room it needs if he won't tell me anything.’ She taps the tray with one finger and waits."
       "Lise needs enough information to help with the bag."
       :after #("notice-trouble")
       :pattern "offer a hand to ?thing")
      (Beat "share-size" "share-size" sami.id
       "You suggest telling Lise about the bag rather than its contents. Sami nods. ‘It's small and light,’ he says to her. ‘I'd like it kept level and closed.’ Lise measures a space on the tray with her hands. ‘That I can work with. You can keep the rest to yourself.’ Sami loosens his grip a little, though the bag stays in his hand."
       "Sami gave Lise useful information without naming the surprise."
       :after #("offer-help")
       :pattern "share the useful size with ?thing")
      (Beat "set-screen" "set-screen" lise.id
       "Lise sets the folded paper screen on the tray. Its lower edge rests flat for a moment. ‘This might be enough to give the bag a little shelter,’ she says. Sami keeps his bag close while she takes her hands away. The paper makes a faint dry sound against the tray. Lise does not put the bag down or ask for it yet."
       "Lise set the folded screen on the tray."
       :after #("share-size")
       :reveal #(#(screen tray))
       :pattern "set the screen with ?thing")
      (Beat "predict-still" "predict-still" sami.id
       "You look at the folded edge and predict that the screen will stay on the tray. Sami squints at it. ‘I thought so too,’ he says, ‘but we haven't let it stand for long.’ Lise keeps her hands clear of the paper. The breeze is light; the screen looks still for a breath, then one corner gives a small twitch."
       "The visitor predicted that the screen would stay on the tray."
       :after #("set-screen")
       :pattern "predict the screen will stay with ?thing")
      (Beat "test-screen" "test-screen" lise.id
       "Lise waits with her hands beside the tray. A breath of air gets under the folded edge. The screen slides, turns, and drops onto the clear patch beside the curb. ‘Oh,’ she says. ‘I thought the fold would hold it.’ Sami has kept the bag in his hand, so it does not follow the paper. Your prediction was wrong, and so was Lise's guess."
       "The screen slid off the tray onto the patch."
       :after #("predict-still")
       :reveal #(#(screen patch))
       :pattern "test the screen with ?thing")
      (Beat "recover-screen" "recover-screen" lise.id
       "You reach the fallen paper before it can move again. Lise catches the other edge, and together you lay it flat on the tray. A crease across one corner shows where it turned as it fell. ‘I shouldn't have trusted the fold by itself,’ she says. Sami watches your hands. His bag remains closed and has not been on the tray."
       "The visitor and Lise returned the screen to the tray."
       :after #("test-screen")
       :reveal #(#(screen tray))
       :pattern "recover the screen with ?thing")
      (Beat "weigh-plans" "weigh-plans" sami.id
       "Sami bends the fingers of his free hand. Lise offers to hold the closed bag while he uses both hands. Or he could set it on the low tray, and she could raise the screen on its little rest beside it. ‘The rest will hold the paper, not the bag,’ she says. Sami looks at you. Neither plan has moved his bag yet."
       "Sami considered Lise's hand and the tray."
       :after #("recover-screen")
       :pattern "weigh the two plans with ?thing")

      (Beat "choose-hand" "choose-hand" sami.id
       "‘Your hand, please,’ Sami says to Lise. ‘I can trust you not to open it, and I want it close while I sort out my coat.’ Lise holds out an empty hand but does not reach for the bag. Sami still has it. You make room between them, and Lise says she is ready whenever he wants to pass it over."
       "Sami chose Lise's hand; he still holds the bag."
       :after #("weigh-plans") :group "bag-plan"
       :pattern "choose the hand plan with ?thing")
      (Beat "pass-bag" "pass-bag" sami.id
       "Sami passes his cloth bag to Lise by its firm handles. She takes the weight and holds it level, keeping the opening closed. The tan cloth settles against her coat. ‘Light, just as you said,’ she says, without trying to see inside. Sami lets go only when she has both handles. He now has both hands free; Lise has the actual bag."
       "Sami passed his closed bag to Lise."
       :after #("choose-hand")
       :reveal #(#(bag.id lise.id))
       :pattern "pass the bag with ?thing")
      (Beat "hand-grip" "hand-grip" lise.id
       "Lise adjusts her grip on the handles without opening the bag. Sami uses both hands to straighten his coat, then gives a little laugh, glad to have his cuff free. ‘One cuff was tucked right up my sleeve,’ he says. Lise keeps the bag against her side. You can still see the folded screen on the tray, with its creased corner turned toward the curb."
       "Lise kept the bag level while Sami used both hands."
       :after #("pass-bag")
       :pattern "check the grip with ?thing")
      (Beat "hand-end" "hand-end" sami.id
       "Sami smooths the last fold in his sleeve. ‘Thank you. Tao can still have his surprise, and I can still use my hands.’ Lise gives him a low laugh. ‘I know the bag is light. That's quite enough for my part.’ She holds the closed bag by its handles. The paper screen remains flat on the tray, away from the edge."
       "Lise holds the bag and the screen remains on the tray."
       :after #("hand-grip")
       :pattern "finish the hand plan with ?thing")

      (Beat "choose-tray" "choose-tray" sami.id
       "Sami looks at the tray, then at the little rest beside it. ‘Let's use that,’ he says. ‘I'd like Lise to have her hands free too.’ Lise points to the middle of the tray, clear of the folded paper. Sami keeps the bag in his hand while you make room. Choosing the tray has not put anything on it yet."
       "Sami chose the tray; he still holds the bag."
       :after #("weigh-plans") :group "bag-plan"
       :pattern "choose the tray plan with ?thing")
      (Beat "place-bag" "place-bag" sami.id
       "Sami lowers his closed cloth bag onto the middle of the tray. He lets the handles settle on top and takes his hand away. The bag stays level beside the folded paper. Lise watches the tray instead of reaching inside. ‘There's room for both for the moment,’ she says. Sami opens and closes his free hands, pleased to have them back."
       "Sami placed his closed bag on the tray."
       :after #("choose-tray")
       :reveal #(#(bag.id tray))
       :pattern "place the bag with ?thing")
      (Beat "raise-screen" "raise-screen" lise.id
       "You lift the folded paper by its creased corner while Lise steadies the little rest. Together you set the screen against it beside the tray. This time the paper stays upright without resting against the bag. Lise takes her hand away slowly. ‘Better than a loose fold,’ she says. Sami uses both hands to pull a tucked cuff out of his sleeve."
       "The visitor and Lise raised the screen on its rest."
       :after #("place-bag")
       :reveal #(#(screen rest))
       :pattern "raise the screen with ?thing")
      (Beat "tray-end" "tray-end" sami.id
       "Sami smooths his cuff and looks down at the tray. His closed bag is in the middle, and the paper screen stands on its rest beside it. ‘Tao won't hear it from me,’ Lise says with a smile. ‘I don't even know what it is.’ Sami laughs. ‘That's just what I wanted.’ He leaves the bag on the tray for the moment."
       "The closed bag rests on the tray beside the raised screen."
       :after #("raise-screen")
       :pattern "finish the tray plan with ?thing")

      (Beat "why-surprise" "why-surprise" sami.id
       "Sami speaks quietly while Lise looks at the paper. ‘Tao likes to find out how things move. I saw the little top and thought he might enjoy trying it himself.’ He smiles at the thought, then glances toward the bend. ‘I don't know when he'll come along. I'd rather let him find it when I'm ready to give it to him.’"
       "Sami explained why he wants to keep Tao's surprise."
       :after #("notice-trouble")
       :pattern "ask ?thing about the surprise")
      (Beat "lise-measure" "lise-measure" lise.id
       "Lise holds her hands apart, then brings them closer. ‘At the woodshop I often need a size before I can make anything fit. I don't always need to know what the space is for.’ She gives you a quick smile. ‘A small bag and a level place tell me more than a long story about something Sami wants to keep secret.’"
       "Lise explained why the bag's size helped her."
       :after #("share-size")
       :pattern "ask ?thing about the size")
      (Beat "fold-memory" "fold-memory" lise.id
       "Lise points out the crease in the paper. ‘I saw the corner lift first. I thought the fold was wide enough, and I didn't put a hand near it until it was already sliding.’ She rubs a finger along the crease. ‘Next time I'll look at how the edge meets its support, not just at how still the top looks.’"
       "Lise recalled how the screen began to slide."
       :after #("recover-screen")
       :pattern "ask ?thing about the sliding corner")
      (Beat "sami-witness" "sami-witness" sami.id
       "‘I saw the paper move before I saw where it landed,’ Sami says. ‘For a moment I thought it might take the tray with it. Then I heard it touch the ground.’ He makes a little sliding motion with one hand and smiles at how afraid he was. ‘The tray was heavier than the paper. It stayed where it was.’"
       "Sami described what he saw when the screen fell."
       :after #("test-screen")
       :pattern "ask ?thing what he saw")
      (Beat "rest-detail" "rest-detail" lise.id
       "Lise touches the small rest beside the tray. ‘It gives the folded paper something to lean against. I brought it out with the tray, but I tried the fold alone first.’ She looks at the creased corner and gives a short laugh. ‘That was a quick answer to my question. A rest can't keep a bag closed, though; that's a different job.’"
       "Lise explained the screen rest and its purpose."
       :after #("recover-screen")
       :pattern "ask ?thing about the rest"))
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {sami.id street.id lise.id street.id}
    :props {bag.id sami.id tray street.id patch street.id
            rest street.id screen lise.id}
    :local {tray (Entity "feature" "the low tray" #("tray")
                    "Lise's low tray has a flat middle and a small raised edge.")
            patch (Entity "feature" "the clear patch" #("patch")
                     "A clear patch of paving beside the curb.")
            rest (Entity "feature" "the screen rest" #("rest")
                    "A little rest beside the tray can support folded paper.")
            screen (Entity "feature" "the folded screen" #("screen" "paper")
                      "A folded paper screen, light enough to shift in a breeze.")}
    :fixtures [bag.id tray patch rest screen]
    :open-holders {tray "on" patch "on" rest "on"}
    :details {street.id "Elm Turn bends past the houses. A low tray and a little paper rest stand beside a clear patch of paving."
              road.id "Maple Drive joins Elm Turn. The open street leads back toward the bend."}
    :aliases {sami.id #("sami") lise.id #("lise")
              bag.id #("cloth bag" "bag")}
    :answers {"where is samis bag" bag-place
              "where is the screen" screen-place
              "what happened to the screen" screen-history
              "what does lise know" shared-information
              "what did i predict" prediction
              "what is samis plan" plan-state}
    :village v))

(setv common #("notice the trouble with sami"
               "offer a hand to lise"
               "share the useful size with sami"
               "set the screen with lise"
               "predict the screen will stay with sami"
               "test the screen with lise"
               "recover the screen with lise"
               "weigh the two plans with sami")
      hand-route #("choose the hand plan with sami"
                   "pass the bag with sami"
                   "check the grip with lise"
                   "finish the hand plan with sami")
      tray-route #("choose the tray plan with sami"
                   "place the bag with sami"
                   "raise the screen with lise"
                   "finish the tray plan with sami")
      extra #("ask sami about the surprise"
              "ask lise about the size"
              "ask lise about the sliding corner"
              "ask sami what he saw"
              "ask lise about the rest"
              "go to maple drive"
              "go to elm turn"))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "tray-end" (+ common tray-route)})

(setv optional-walkthroughs
  {"hand-end" (+ common extra hand-route)
   "tray-end" (+ common extra tray-route)})
