"A surprise with room for a brush."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "northmere-knot-brush")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      pavel (v.fact "pavel-cruz")
      knot (v.fact "northmere-knot")
      home (v.fact "northmere-23-mirror-turn")
      road (v.fact "mirror-turn")
      tray "knot-surprise-tray"
      mat "knot-surprise-mat"
      band "knot-surprise-band"
      sleeve "knot-surprise-sleeve")

(assert (and (= (brush.one "owner") bryn.id)
             (= (brush.one "used-with") knot.id)))
(assert (brush.allowed? "shift" bryn.id))
(assert (= (brush.attribute "base") "wood"))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get bryn.fields "pronouns") "they")
             (in bryn.id (nell.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("northmere-knot-brush" "bryn-lake" "nell-lake"
                     "northmere-23-mirror-turn" "northmere-knot"
                     "mirror-turn" "pavel-cruz"))

(defn brush-place [w]
  (at-item w brush.id))

(defn band-place [w]
  (at-item w band))

(defn sleeve-place [w]
  (at-item w sleeve))

(defn surprise-state [w]
  (cond
    (in "show-fitted" w.story)
      "Nell has shown Bryn her sleeve on Knot's brush."
    (in "show-separate" w.story)
      "Nell has shown Bryn her sleeve beside the brush."
    (in "fit-sleeve" w.story)
      "Nell has fitted the sleeve over the brush. Bryn has not looked yet."
    (in "lay-sleeve" w.story)
      "Nell has laid the sleeve on the mat. Bryn has not looked yet."
    (in "band-fall" w.story)
      "Nell is making a sleeve for Knot's brush. She wants Bryn to see it when it is ready."
    True
      "Nell is keeping something for Bryn out of sight."))

(defn promise-state [w]
  (cond
    (in "fetch-brush" w.story)
      "Nell remembered asking Bryn before anyone moved the brush. Bryn agreed and fetched it themselves."
    (in "ask-bryn" w.story)
      "Bryn agreed to fetch their brush. They have not fetched it yet."
    (in "remember-promise" w.story)
      "Nell remembered that she promised to ask Bryn before moving their brush."
    True
      "Nell has not yet said what she remembers about the brush."))

(defn measure-state [w]
  (cond
    (in "compare-band" w.story)
      "Pavel saw that the paper band was too narrow for the brush. He did not put the band on it."
    (in "ask-pavel" w.story)
      "Pavel guessed a width for the paper band. He has not compared it with the brush yet."
    True
      "Pavel has not yet explained the paper band."))

(setv story-type
  (connected-story
    "The Sleeve That Wouldn't Fit"
    road.id
    "On Mirror Turn, a paper ring slips from Nell's hand and glides toward a tray. ‘Oh, no,’ she says, reaching for it. Pavel stands beside her. A little way off, Bryn has their back turned, looking down the street. Nell presses her other hand against her pocket and gives you a quick, worried look."
    "Help Nell keep her surprise until it is ready, and find a way to show it to Bryn."

    {"show-fitted" #("sleeve-on-brush"
                     "Bryn can see Nell's sleeve on the brush, resting on the tray.")
     "show-separate" #("sleeve-beside-brush"
                       "Bryn holds the brush while Nell's sleeve rests on the mat.")}

    #((Beat "band-fall" "notice-flutter" nell.id
       "You call Nell's attention to the ring. It lands on the tray with a dry little tap, too fast for her to catch. ‘It's only the paper,’ she says, then lowers her voice. She is making a cloth sleeve for Knot's brush as a surprise for Bryn. Pavel has been helping her guess the size."
       "Nell dropped the paper band and told you about her surprise."
       :reveal #(#(band tray))
       :pattern "ask ?thing about the flutter")

      (Beat "ask-pavel" "hear-guess" pavel.id
       "Pavel holds his hands apart above the tray. ‘I thought the brush would be about this wide,’ he says. Nell made the paper band from his guess before making the cloth sleeve. ‘I should have asked to see the brush first.’ He needs to compare them, but he does not want Bryn to see the surprise early."
       "Pavel explained his guess and wants a comparison."
       :after #("band-fall")
       :pattern "ask ?thing about the paper")

      (Beat "remember-promise" "remember-asking" nell.id
       "Nell's finger stops just short of the paper. ‘I promised I'd ask Bryn before moving their brush,’ she says. ‘Even for a surprise.’ She wants you to ask with her, without telling Bryn what she has made. Pavel nods. He can help with the size, but the brush belongs to Bryn."
       "Nell remembered her promise to ask before moving Bryn's brush."
       :after #("ask-pavel")
       :pattern "ask ?thing about her promise")

      (Beat "ask-bryn" "request-brush" bryn.id
       "You and Nell ask Bryn if they will bring Knot's brush outside for a size check. Nell keeps one hand over her pocket. Bryn smiles. ‘A size check with a secret? All right. I'll fetch my brush, and I won't ask what you're making yet.’ They have agreed, but the brush is still indoors."
       "Bryn agreed to fetch their brush without asking about the surprise."
       :after #("remember-promise")
       :pattern "ask ?thing for the brush")

      (Beat "fetch-brush" "fetch-owned-brush" bryn.id
       "Bryn goes to the house and returns with Knot's brush in their hand. Its blue wooden back is plain and its edge is round. ‘Here it is,’ they say, keeping hold of it. Nell turns her pocket away from them. Pavel bends toward the paper band on the tray, ready to compare."
       "Bryn fetched their brush and holds it."
       :after #("ask-bryn")
       :reveal #(#(brush.id bryn.id))
       :pattern "ask ?thing to fetch the brush")

      (Beat "compare-band" "compare-paper" pavel.id
       "Bryn holds the brush where Pavel can see it. He looks from its broad oval back to the paper ring on the tray. ‘Oh. My guess was too small.’ He does not try to force the paper over the brush. Nell makes a face, then pulls at her sleeve. ‘I left extra cloth,’ she says."
       "Pavel saw that his paper band was too narrow."
       :after #("fetch-brush")
       :pattern "ask ?thing to compare the paper")

      (Beat "discuss-ways" "weigh-surprise" nell.id
       "Nell whispers that the extra cloth can open wider. ‘I could fit it on the brush while Bryn looks away. Then they can see it all at once.’ Or she could open the sleeve on the mat and let Bryn hold the brush beside it. Pavel says either way will show whether the opening is wide enough."
       "Nell offered two ways to prepare her surprise."
       :after #("compare-band")
       :pattern "discuss the surprise with ?thing")

      (Beat "choose-fitted" "choose-fitting" nell.id
       "Nell likes the thought of the sleeve already on the brush when Bryn turns around. ‘Like a coat,’ she whispers. Bryn agrees to look down the street while she works. They are still holding the brush; Nell points to the tray as the place where she would like them to set it."
       "Nell chose to fit the sleeve before showing Bryn."
       :after #("discuss-ways")
       :group "surprise-choice"
       :pattern "choose the fitted surprise with ?thing")

      (Beat "set-brush" "set-brush-out" bryn.id
       "At your request, Bryn places Knot's brush on the tray beside the paper band. They turn their face toward the bend in the street. ‘Tell me when,’ they say. Nell waits until their back is turned, then takes her hand from her pocket. The brush is on the tray, not in Bryn's hand."
       "Bryn placed the brush on the tray and looked away."
       :after #("choose-fitted")
       :reveal #(#(brush.id tray))
       :pattern "ask ?thing to set out the brush")

      (Beat "fit-sleeve" "fit-cloth" nell.id
       "Nell opens the extra fold in her blue cloth sleeve. With Pavel holding the edge of the tray steady, she eases the sleeve over the back of the brush. This opening fits where the paper band would not. ‘Don't turn yet,’ she calls. A corner of cloth sticks up; she smooths it with one finger."
       "Nell fitted her sleeve over the brush on the tray."
       :after #("set-brush")
       :reveal #(#(sleeve brush.id))
       :pattern "fit the sleeve with ?thing")

      (Beat "show-fitted" "show-fitted-gift" nell.id
       "‘Now!’ Nell says. Bryn turns and sees the blue sleeve on Knot's brush. They lean close to look at Nell's work. ‘You made a coat for it.’ Nell grins. ‘With a bigger opening than Pavel said.’ Pavel puts a hand over his eyes, then laughs. The brush and its sleeve remain on the tray."
       "Nell showed Bryn the sleeve fitted on the brush."
       :after #("fit-sleeve")
       :pattern "show the fitted gift with ?thing")

      (Beat "choose-separate" "choose-opening" nell.id
       "Nell chooses to open the sleeve on the mat instead of fitting it first. ‘Bryn can hold the brush up next to it,’ she says. She wants them to see her sewing as well as the size. Bryn agrees to keep looking away for the moment. Nothing has been moved by the choice."
       "Nell chose to show the open sleeve beside the brush."
       :after #("discuss-ways")
       :group "surprise-choice"
       :pattern "choose the open surprise with ?thing")

      (Beat "lay-sleeve" "lay-cloth" nell.id
       "Nell takes the folded sleeve from her pocket and lays it on the mat. She opens the extra fold so the mouth is wider than Pavel's paper band. The blue cloth lies flat, with its opening toward the tray. Bryn keeps hold of the brush and looks down the street while Nell works."
       "Nell opened her sleeve on the mat."
       :after #("choose-separate")
       :reveal #(#(sleeve mat))
       :pattern "open the sleeve with ?thing")

      (Beat "check-opening" "check-cloth-width" pavel.id
       "Pavel looks at the open cloth, then at the brush Bryn is holding. ‘That extra fold gives it more room,’ he says. Nell traces the opening with a finger. Pavel keeps his hands to himself; he does not try to slide the sleeve over the brush. Nell decides the two are ready to show together."
       "Pavel compared the open sleeve with the held brush."
       :after #("lay-sleeve")
       :pattern "check the open cloth with ?thing")

      (Beat "show-separate" "show-open-gift" nell.id
       "‘You can look now,’ Nell says. Bryn turns, still holding the brush, and sees the blue sleeve spread on the mat. They hold the brush beside the opening so they can see its size. ‘You made this for Knot's brush?’ Nell nods. ‘And I left room.’ The sleeve stays on the mat."
       "Nell showed Bryn the open sleeve beside the brush."
       :after #("check-opening")
       :pattern "show the open gift with ?thing")

      (Beat "ask-about-guess" "hear-mistake" pavel.id
       "Pavel taps his own forehead. ‘I remembered a smaller brush and thought I knew. When Bryn held this one up, I could see my paper band was too narrow.’ He smiles at Nell. ‘Your extra fold was a good idea.’ He is talking about the comparison he saw, not saying the cloth is on the brush."
       "Pavel recalled how he discovered his mistake."
       :after #("compare-band")
       :pattern "ask ?thing about his guess")

      (Beat "ask-about-gift" "hear-gift-plan" nell.id
       "Nell says she chose blue cloth because she liked it with the brush. ‘I wanted Bryn to find out when I was ready, not while I was making it.’ She shows you the small stitches on her cuff to explain how she practiced. Her voice drops again. ‘I nearly told them when the paper fell.’"
       "Nell explained why she wanted to keep the gift a surprise."
       :after #("discuss-ways")
       :pattern "ask ?thing about her gift"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {bryn.id road.id nell.id road.id pavel.id road.id}
    :props {brush.id home.id
            tray road.id mat road.id band nell.id sleeve nell.id}
    :local {tray (Entity "feature" "the work tray" #("tray")
                    "A small tray beside the public path.")
            mat (Entity "feature" "the cloth mat" #("mat")
                   "A flat cloth mat beside the tray.")
            band (Entity "feature" "the paper band" #("band" "paper ring")
                    "A narrow ring of paper.")
            sleeve (Entity "feature" "Nell's cloth sleeve" #("sleeve" "cloth sleeve")
                      "A blue cloth sleeve with an extra fold at its opening.")}
    :fixtures [brush.id tray mat band sleeve]
    :open-holders {tray "on" mat "on" brush.id "on"}
    :aliases {bryn.id #("bryn") nell.id #("nell") pavel.id #("pavel")
              brush.id #("brush" "knots brush")}
    :answers {"where is knots brush" brush-place
              "where is the paper band" band-place
              "where is the sleeve" sleeve-place
              "what is the surprise" surprise-state
              "what did nell promise" promise-state
              "what did pavel find" measure-state}
    :village v))

(setv common
  #("ask nell about the flutter"
    "ask pavel about the paper"
    "ask nell about her promise"
    "ask bryn for the brush"
    "ask bryn to fetch the brush"
    "ask pavel to compare the paper"
    "discuss the surprise with nell"))

(setv walkthroughs
  {"show-fitted"
   (+ common #("choose the fitted surprise with nell"
               "ask bryn to set out the brush"
               "fit the sleeve with nell"
               "show the fitted gift with nell"))
   "show-separate"
   (+ common #("choose the open surprise with nell"
               "open the sleeve with nell"
               "check the open cloth with pavel"
               "show the open gift with nell"))})

(setv optional-walkthroughs
  {"show-fitted"
   (+ common #("ask pavel about his guess"
               "ask nell about her gift"
               "choose the fitted surprise with nell"
               "ask bryn to set out the brush"
               "fit the sleeve with nell"
               "show the fitted gift with nell"))
   "show-separate"
   (+ common #("choose the open surprise with nell"
               "open the sleeve with nell"
               "check the open cloth with pavel"
               "ask pavel about his guess"
               "ask nell about her gift"
               "show the open gift with nell"))})
