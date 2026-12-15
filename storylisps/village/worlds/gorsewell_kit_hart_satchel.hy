"Kit and Lou try two ways to find a quiet satchel."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "kit-hart-satchel")
      kit (v.fact "kit-hart")
      lou (v.fact "lou-hart")
      home (v.fact "gorsewell-21-gorse-way")
      street (v.fact "gorse-way")
      road (v.fact "well-steps")
      mat "kit-cue-street-mat"
      tin "kit-cue-tin"
      cloth "kit-cue-cloth"
      spoon "kit-cue-spoon"
      ribbon "kit-cue-ribbon")

(assert (and (= (satchel.one "owner") kit.id)
             (satchel.allowed? "shift" kit.id)
             (satchel.allowed? "take" kit.id)))
(assert (= (get kit.fields "pronouns") "he"))
(assert (= (get lou.fields "pronouns") "they"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("kit-hart-satchel" "kit-hart" "lou-hart"
                     "gorsewell-21-gorse-way" "gorse-way" "well-steps"))

(defn satchel-place [w] (at-item w satchel.id))
(defn tin-place [w] (at-item w tin))
(defn cloth-place [w] (at-item w cloth))
(defn ribbon-place [w] (at-item w ribbon))

(defn tap-state [w]
  (cond
    (in "sound-test" w.story)
      "The spoon made a clear tap on the tin after it was fixed to the satchel."
    (in "uncover" w.story)
      "Lou's first tap was muffled by cloth. The cloth has been lifted; the tin has not yet been tested on the satchel."
    (in "listen" w.story)
      "Lou's first tap was muffled by cloth over the tin."
    True
      "Lou has not tried the tap yet."))

(defn prediction-state [w]
  (cond
    (in "sight-test" w.story)
      "The plain satchel was hard to pick out in the first test. Kit later noticed the ribbon on it."
    (in "turn-test" w.story)
      "The prediction did not work: Lou missed the plain satchel when Kit turned it on the mat."
    (in "predict" w.story)
      "You predicted that Lou would spot the plain satchel from the far end of the mat. It has not been tested yet."
    True
      "No prediction about the satchel has been made yet."))

(defn cue-state [w]
  (cond
    (in "sound-carry" w.story)
      "Kit has the satchel with the tin fixed to it. The ribbon remains on the mat."
    (in "sound-fix" w.story)
      "The tin is fixed to the satchel; Kit has not picked the satchel up yet."
    (in "choose-sound" w.story)
      "Kit chose a sound cue. The tin has not been fixed to the satchel yet."
    (in "sight-ribbon" w.story)
      "The ribbon is on the satchel. The tin remains on the mat."
    (in "choose-sight" w.story)
      "Kit chose a sight cue. The ribbon has not been placed on the satchel yet."
    True
      "Kit has not chosen a cue yet."))

(setv story-type
  (connected-story
    "Kit's Missing Tap"
    street.id
    "A spoon comes down on a little tin, but the familiar tap is almost lost. Kit looks up at Lou. ‘That wasn't it.’ He has his tan satchel in his hand; Lou holds the spoon above a cloth on the tin. A mat lies on the paved street beside them, with a ribbon at one edge. Lou gives the spoon a confused look."
    "Help Kit find a cue for his satchel, and discover what happens when it is tried."
    {"sight-end" #("ribbon-cue" "The ribbon remains on Kit's satchel on the mat.")
     "sound-end" #("tin-cue" "Kit holds his satchel with the little tin fixed to it.")}

    #((Beat "listen" "listen-tap" kit.id
       "Lou taps the cloth-covered tin once more. The spoon makes a small, dull sound, not the bright tap Kit expected. He holds his satchel close and waits, then shakes his head. ‘I nearly missed that.’ Lou looks at the cloth. ‘I thought I could tap through it. I was wrong.’ The spoon is still in their hand."
       "Lou tried the familiar tap, but the cloth muffled it."
       :pattern "listen for the tap with ?thing")

      (Beat "set-satchel" "settle-satchel" kit.id
       "Kit opens his hand and sets his satchel on the mat. Its tan cloth is close in color to the mat, and its gray trim is small. ‘There. Now we can try without me holding it,’ he says. Lou puts the spoon beside the tin. The satchel belongs to Kit, and he has chosen where to set it."
       "Kit set his satchel on the mat."
       :after #("listen")
       :reveal #(#(satchel.id mat) #(spoon mat))
       :pattern "make room for the satchel with ?thing")

      (Beat "predict" "predict-plain" kit.id
       "You predict that Lou will spot the plain satchel from the far end of the mat, even if Kit turns it around. Kit bends to look at its two sides. ‘They look much the same to me,’ he says, but he is willing to try. Lou walks to the far end and waits for Kit to turn it."
       "You predicted that Lou would spot the plain satchel after it was turned."
       :after #("set-satchel")
       :pattern "predict the plain side with ?thing")

      (Beat "turn-test" "test-plain" kit.id
       "Kit turns the satchel on the mat. Lou looks down from the far end, then points at the cloth beside it. ‘There?’ Kit laughs. ‘That's the cloth!’ The satchel is still on the mat, but Lou missed it on the first look. You had expected the plain side to stand out. Lou bends closer and finds it."
       "Lou missed the satchel on the first look after Kit turned it."
       :after #("predict")
       :pattern "test the plain side with ?thing")

      (Beat "uncover" "uncover-tin" lou.id
       "You lift the cloth off the little tin and lay it beside the spoon. A bright rim shows underneath. Lou runs a finger along it. ‘That was my mistake. I left the cloth over it and expected the same sound.’ Kit leans in, but Lou does not tap it yet. The cloth stays on the mat."
       "You moved the cloth from the tin to the mat."
       :after #("turn-test")
       :reveal #(#(cloth mat))
       :pattern "lift the cloth with ?thing")

      (Beat "compare" "compare-cues" kit.id
       "Kit looks from the ribbon to the uncovered tin. ‘The ribbon would show me where the bag is. The tin would make a tap when someone asks me to look.’ Lou nods. ‘You choose. We can try one now.’ Kit wants a cue he can notice, not a new mark drawn on the satchel itself."
       "Kit compared a ribbon to a tap and can choose one."
       :after #("uncover")
       :pattern "compare the cues with ?thing")

      (Beat "choose-sight" "choose-ribbon" kit.id
       "Kit points at the ribbon. ‘I'd like to see it. The tap is nice, but I can look for this myself.’ Lou smiles and holds one end out to you. Kit asks you to loop it around the satchel handle, not tie a tight knot in the cloth. The ribbon and satchel are still where they were."
       "Kit chose the ribbon; nothing has been moved yet."
       :after #("compare") :group "cue-choice"
       :pattern "choose the ribbon with ?thing")

      (Beat "sight-ribbon" "loop-ribbon" kit.id
       "You loop the ribbon around the satchel handle, leaving its two ends hanging on either side. Kit steadies the bag while you work. A pale strip now crosses the tan cloth, and a little end shows from the other side too. Lou holds back a corner of the mat so it doesn't fold over the ribbon."
       "You looped the ribbon around the satchel handle."
       :after #("choose-sight")
       :reveal #(#(ribbon satchel.id))
       :pattern "loop the ribbon with ?thing")

      (Beat "sight-test" "test-ribbon" kit.id
       "Kit turns away while Lou turns the satchel on the mat. Then he looks back. ‘There!’ His finger lands beside the ribbon at once. Lou tries from the far end and finds it too. The ribbon is still looped around the handle. Kit smiles at the small pale end showing against the plain cloth."
       "Kit and Lou noticed the ribbon on the turned satchel."
       :after #("sight-ribbon")
       :pattern "test the ribbon with ?thing")

      (Beat "sight-end" "finish-ribbon" kit.id
       "Kit leaves his satchel on the mat for a moment and looks at it from the far end again. ‘I can find that one,’ he says. Lou moves the spoon away from the edge of the mat and sits beside him. The ribbon hangs from the handle, and the uncovered tin is separate from the satchel."
       "Kit leaves the ribbon on his satchel."
       :after #("sight-test")
       :pattern "finish the ribbon try with ?thing")

      (Beat "choose-sound" "choose-tap" kit.id
       "Kit picks the tin. ‘I like the tap. Can it come with my bag?’ Lou turns the little tin over and shows you a short cord on it. They think it will fit around the handle. Kit agrees to try it there. For now the tin is still on the mat, apart from the satchel."
       "Kit chose the tin; nothing has been moved yet."
       :after #("compare") :group "cue-choice"
       :pattern "choose the tap with ?thing")

      (Beat "sound-fix" "fix-tin" kit.id
       "With Kit holding the handle steady, you pass the short cord on the tin around it and fasten the ends. The tin rests against the outside of the satchel. Lou lifts the spoon, then pauses. ‘Ready to hear it?’ Kit puts a finger against the tin and lets go. The ribbon stays at the edge of the mat."
       "You fixed the tin to the satchel handle."
       :after #("choose-sound")
       :reveal #(#(tin satchel.id))
       :pattern "fix the tin with ?thing")

      (Beat "sound-test" "test-tap" kit.id
       "Kit looks away. You tap the uncovered tin with the spoon, and a clear little sound rings out. Kit turns at once. ‘That's it!’ Lou laughs, then taps it more softly; Kit hears that too. The spoon goes back on the mat. The tin remains fixed to the satchel, and the cloth is still beside the spoon."
       "You tapped the uncovered tin; Kit heard the sound."
       :after #("sound-fix")
       :pattern "test the tap with ?thing")

      (Beat "sound-carry" "carry-satchel" kit.id
       "Kit lifts his satchel by its handle. The little tin comes with it, resting against the cloth. He takes a step and listens; it makes only a faint sound until Lou taps it with a fingertip. ‘I can ask for that tap,’ Kit says. Lou leaves the spoon on the mat and gives him room to hold his bag."
       "Kit picked up his satchel with the tin fixed to it."
       :after #("sound-test")
       :reveal #(#(satchel.id kit.id))
       :pattern "lift the satchel with ?thing")

      (Beat "sound-end" "finish-tap" kit.id
       "Kit holds the satchel at his side and asks Lou for one more tap. Their fingertip makes a small bright sound on the tin. ‘Yes, that one,’ he says. Lou offers him the ribbon too, but he shakes his head for now. It stays on the mat beside the cloth and spoon."
       "Kit keeps his satchel and the tin cue."
       :after #("sound-carry")
       :pattern "finish the tap try with ?thing")

      (Beat "old-tap" "remember-tap" lou.id
       "Lou says they used to tap the little tin to draw Kit's attention to his satchel. ‘He liked the sound, and I liked seeing him turn around so quickly.’ They smile at Kit. ‘Today I thought the spoon would sound the same through the cloth. You heard how small that first sound was.’"
       "Lou described the familiar tap and their mistaken first try."
       :after #("listen")
       :pattern "ask ?thing about the old tap")

      (Beat "kit-wish" "hear-wish" kit.id
       "‘I don't want to keep asking where my bag is,’ Kit says. ‘I want to find it, or hear when Lou is showing it to me.’ He rubs his thumb against his sleeve. ‘And I don't want a big drawing on it. I like the plain sides.’ He grins. ‘Even if Lou missed one.’"
       "Kit explained what he wants from a cue."
       :after #("turn-test")
       :pattern "ask ?thing what he wants")

      (Beat "lou-wish" "hear-lou" lou.id
       "Lou says, ‘I want Kit to have time to look before I step in. I was going to tap again and again, but that first sound wasn't doing much.’ They hold their hands apart. ‘I'd rather ask what he noticed than decide for him.’ Kit nods, then points to his own sleeve as if checking it for a mark."
       "Lou wants to give Kit time to notice."
       :after #("listen")
       :pattern "ask ?thing what they want")

      (Beat "cloth-talk" "discuss-cloth" lou.id
       "Lou picks up a corner of the cloth without moving it from the mat. ‘It was over the tin when I tried the spoon. I didn't think a little cloth would make so much difference.’ They let the corner fall. Kit says the dull sound was there, just not the bright tap he had been waiting for."
       "Lou and Kit described the effect of the cloth on the first tap."
       :after #("uncover")
       :pattern "discuss the cloth with ?thing")

      (Beat "witness" "recall-point" kit.id
       "‘Lou pointed at the cloth,’ Kit says, and laughs again. ‘I saw their finger go past my bag.’ Lou raises a hand. ‘I did. I was sure for a moment.’ Kit says the two plain sides looked alike when he turned the satchel. He is describing that first test, not guessing where anyone would point now."
       "Kit recalled Lou's first look at the turned satchel."
       :after #("turn-test")
       :pattern "ask ?thing about the pointing")

      (Beat "trim-talk" "notice-trim" lou.id
       "Lou describes the gray trim on Kit's satchel. ‘It's there, but from the end of the mat I didn't pick it out in that first try.’ Kit says he likes the trim as it is. Lou agrees that a cue can be something beside or attached to the bag rather than a new drawing on its cloth."
       "Lou described why the trim did not help in the first test."
       :after #("turn-test")
       :pattern "ask ?thing about the trim"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {kit.id street.id lou.id street.id}
    :props {satchel.id kit.id
            mat street.id
            tin mat
            cloth tin
            spoon lou.id
            ribbon mat}
    :local {mat (Entity "feature" "the street mat" #("mat")
                  "A tan mat spread on the paved street.")
            tin (Entity "feature" "the little tin" #("tin")
                  "A little tin with a short cord and a bright rim.")
            cloth (Entity "feature" "the soft cloth" #("cloth")
                    "A soft cloth, large enough to cover the little tin.")
            spoon (Entity "feature" "the small spoon" #("spoon")
                    "A small spoon with a rounded end.")
            ribbon (Entity "feature" "the pale ribbon" #("ribbon")
                     "A pale ribbon long enough to loop around a handle.")}
    :details {satchel.id "Kit's small tan cloth satchel has gray trim and plain sides."}
    :aliases {kit.id #("kit") lou.id #("lou") satchel.id #("satchel")}
    :fixtures [satchel.id mat tin cloth spoon ribbon]
    :open-holders {mat "on" tin "on" satchel.id "on"}
    :answers {"where is kits satchel" satchel-place
              "where is the tin" tin-place
              "where is the cloth" cloth-place
              "where is the ribbon" ribbon-place
              "what happened to the tap" tap-state
              "what happened to the prediction" prediction-state
              "which cue did kit choose" cue-state}
    :village v))

(setv common
  #("listen for the tap with kit"
    "where is kits satchel"
    "make room for the satchel with kit"
    "where is kits satchel"
    "predict the plain side with kit"
    "test the plain side with kit"
    "where is the cloth"
    "lift the cloth with lou"
    "where is the cloth"
    "compare the cues with kit"))

(setv sight-route
  #("choose the ribbon with kit"
    "where is the ribbon"
    "loop the ribbon with kit"
    "where is the ribbon"
    "test the ribbon with kit"
    "finish the ribbon try with kit"))

(setv sound-route
  #("choose the tap with kit"
    "where is the tin"
    "fix the tin with kit"
    "where is the tin"
    "test the tap with kit"
    "where is kits satchel"
    "lift the satchel with kit"
    "where is kits satchel"
    "finish the tap try with kit"))

(setv walkthroughs
  {"sight-end" (+ common sight-route)
   "sound-end" (+ common sound-route)})

(setv optional-walkthroughs
  {"sight-end"
   (+ common
      #("ask lou about the old tap"
        "ask kit what he wants"
        "ask lou what they want"
        "discuss the cloth with lou"
        "ask kit about the pointing"
        "ask lou about the trim"
        "go to well steps"
        "go to gorse way")
      sight-route)
   "sound-end"
   (+ common
      #("ask lou about the old tap"
        "ask kit what he wants"
        "ask lou what they want"
        "discuss the cloth with lou"
        "ask kit about the pointing"
        "ask lou about the trim")
      sound-route)})
