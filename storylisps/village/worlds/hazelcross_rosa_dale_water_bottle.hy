"A strip that went around a bottle becomes two very different rests."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "rosa-dale-water-bottle")
      rosa (v.fact "rosa-dale")
      femi (v.fact "femi-blake")
      inez (v.fact "inez-vega")
      home (v.fact "hazelcross-31-clock-lane")
      street (v.fact "clock-lane")
      tray "rosa-measure-tray"
      mat "rosa-measure-mat"
      card "rosa-measure-card")

(assert (= (bottle.one "owner") rosa.id))
(assert (and (= (bottle.attribute "base") "steel")
             (bottle.allowed? "shift" rosa.id)))
(assert (and (= (get rosa.fields "pronouns") "she")
             (= (get femi.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (in femi.id (rosa.targets "neighbor"))
             (in inez.id (rosa.targets "neighbor"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("rosa-dale-water-bottle" "rosa-dale" "femi-blake"
                     "inez-vega" "hazelcross-31-clock-lane" "clock-lane"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn card-place [w]
  (at-item w card))

(defn measure-answer [w]
  (cond
    (in "compare-width" w.story)
      "The strip went twenty four centimeters around the bottle. Across its narrow side, the bottle measures eight centimeters. Those are different measurements."
    (in "repeat-wrap" w.story)
      "The strip reached twenty four centimeters around the bottle. No one has measured straight across it yet."
    (in "test-mark" w.story)
      "The twenty four centimeter space was much wider than the bottle. Femi has not yet repeated the measurement."
    True
      "Femi said the bottle was twenty four centimeters wide. Rosa wants to see how he got that number."))

(defn reach-answer [w]
  (cond
    (in "test-reach" w.story)
      "Inez found it easier to reach the bottle on its side than to lift it straight up. She was trying it on the tray, before any rest was made."
    (in "turn-bottle" w.story)
      "The bottle has been turned on the tray, but Inez has not tried reaching it yet."
    True
      "Inez has not tried either way of reaching the bottle."))

(defn choice-answer [w]
  (cond
    (in "wide-end" w.story)
      "Rosa chose the wide resting place. The bottle is on its side on the mat, beside the card lip."
    (in "wide-place" w.story)
      "Rosa chose the wide resting place and laid the bottle on its side on the mat."
    (in "wide-fold" w.story)
      "Rosa chose the wide resting place. The card lip is on the mat; the bottle is still on the tray."
    (in "choose-wide" w.story)
      "Rosa chose the wide resting place. Nothing moved when she chose it."
    (in "close-end" w.story)
      "Rosa chose the close rest. The bottle stands on the folded card on the tray."
    (in "close-place" w.story)
      "Rosa chose the close rest and stood the bottle on the folded card."
    (in "close-fold" w.story)
      "Rosa chose the close rest. The card is folded on the tray; the bottle is still beside it."
    (in "choose-close" w.story)
      "Rosa chose the close rest. Nothing moved when she chose it."
    True
      "Rosa has not chosen a rest."))

(defn card-answer [w]
  (cond
    (in "wide-fold" w.story)
      "The card is folded into a low lip on the mat."
    (in "close-fold" w.story)
      "The card is folded into a close rest on the tray."
    (in "compare-width" w.story)
      "The card is flat on the tray, with marks for the two measurements."
    (in "repeat-wrap" w.story)
      "The card is around the bottle, showing the longer measurement."
    True
      "The card is flat on the tray. Femi has marked twenty four centimeters on it."))

(setv story-type
  (connected-story
    "Rosa and the Twenty Four Centimeter Bottle"
    street.id
    "Femi holds a strip of card beside Rosa's bottle and says, ‘Twenty four centimeters wide.’ Rosa looks from the strip to the bottle in her hand. ‘Then my hand must be enormous.’ Inez laughs, but Femi's pencil is still held over the card. A tray and a mat wait on the pavement. Rosa wants a place to rest her bottle while she works outside."
    "Find out what Femi measured, then help Rosa make a rest for her bottle."
    {"close-end" #("close-rest" "The bottle stands in its close card rest on the tray.")
     "wide-end" #("wide-rest" "The bottle lies on the mat beside the low card lip.")}

    #((Beat "test-mark" "test-mark" femi.id
        "Femi sets the marked card on the tray. Rosa places her bottle between the two marks and keeps a hand near it. There is so much room on either side that Inez can fit her hand in the gap. ‘That's not a bottle width,’ Femi says. His first plan for a close rest has failed before he has folded anything. Rosa leaves the bottle on the tray."
        "The marked space was much too wide; Rosa placed the bottle on the tray."
        :reveal #(#(bottle.id tray))
        :pattern "test the long mark with ?thing")

      (Beat "repeat-wrap" "repeat-wrap" femi.id
        "You help Femi take the card around the bottle, just as he did before. Its end reaches the twenty four centimeter mark. ‘I went all the way round,’ he says, looking at the card. ‘Then I wrote down wide.’ Rosa steadies the bottle while he lets go. The strip stays around it, with the mark showing where the end meets it."
        "Femi reproduced the measurement around the bottle."
        :after #("test-mark")
        :reveal #(#(card bottle.id))
        :pattern "repeat the wrap with ?thing")

      (Beat "compare-width" "compare-width" femi.id
        "You lift the strip clear and lay it flat. Femi sets one edge of the bottle against a mark and looks straight across its narrow side. ‘Eight centimeters,’ he says. He adds a short pencil line there. Inez puts a finger on each mark: eight across, twenty four around. ‘Your number was real,’ she says. ‘Your name for it wasn't.’"
        "The narrow width measured eight centimeters; the card is flat again."
        :after #("repeat-wrap")
        :reveal #(#(card tray))
        :pattern "measure across with ?thing")

      (Beat "turn-bottle" "turn-bottle" rosa.id
        "Rosa turns the bottle onto its side on the tray. Its dull tan surface gives a soft scrape against the wood. She rolls it a little and stops it with her palm before it reaches the edge. ‘I can stand it up, or I can lay it down,’ she says. ‘I'd like to be able to get at it without chasing it along the pavement.’"
        "Rosa turned the bottle on its side and stopped it on the tray."
        :after #("compare-width")
        :pattern "turn the bottle with ?thing")

      (Beat "test-reach" "test-reach" inez.id
        "Inez reaches for the bottle while Rosa steadies it. She tries lifting it upright, then asks Rosa to lay it down again. ‘On its side I can slide my hand under it,’ she says. ‘That feels easier to me.’ She doesn't claim it will feel the same to Rosa. Femi watches the bottle roll a little and makes a small lip with his finger."
        "Inez tried both reaches and preferred the bottle on its side."
        :after #("turn-bottle")
        :pattern "try the reach with ?thing")

      (Beat "try-card" "try-card" femi.id
        "Femi bends the ends of the card gently and opens them again. The strip will stand with two close sides around a bottle, or its long edge can be folded into a low lip. ‘A close rest takes less room,’ he says. ‘The long one gives you space to reach from the side.’ He leaves the card flat while Rosa considers both."
        "Femi showed two possible folds and left the card flat."
        :after #("test-reach")
        :pattern "try the folds with ?thing")

      (Beat "compare-plans" "compare-plans" rosa.id
        "Rosa points first to the tray and then to the mat. ‘A close rest on the tray would keep the bottle standing. A lip on the mat would leave it lying down, with room for my hand.’ Inez prefers the second. Femi likes the neat fit of the first. Rosa asks you to help her choose, but neither has been made yet."
        "Rosa considered a close upright rest and a wide sideways rest."
        :after #("try-card")
        :pattern "compare the rests with ?thing")

      (Beat "choose-close" "choose-close" rosa.id
        "‘Let's make the close one,’ Rosa says. She wants the bottle standing where she can see it beside her work. Femi puts his finger at the eight centimeter mark, pleased to have a use for the smaller number. Inez asks for a look when it is ready. The card is still flat and the bottle is still on the tray."
        "Rosa chose the close rest without moving either object."
        :after #("compare-plans") :group "rest-choice"
        :pattern "choose the close rest with ?thing")

      (Beat "close-fold" "close-fold" femi.id
        "You hold the card while Femi folds its sides up at the close marks. He presses each crease with his thumb, then lets the little rest stand on the tray. The space between the sides is eight centimeters. Rosa keeps the bottle beside it for now. ‘That looks more like it,’ Femi says, though he waits for the bottle before calling it a fit."
        "The card is folded into a close rest on the tray."
        :after #("choose-close")
        :reveal #(#(card tray))
        :pattern "fold the close rest with ?thing")

      (Beat "close-place" "close-place" rosa.id
        "Rosa lifts her bottle and stands it on the card between the folded sides. The sides touch without forcing the bottle. Femi lets out a breath and smiles. Inez reaches toward the top, then withdraws her hand so Rosa can try first. Rosa lifts the bottle straight up and sets it back in the same place; the close sides hold it there."
        "Rosa stood the bottle on the folded card."
        :after #("close-fold")
        :reveal #(#(bottle.id card))
        :pattern "stand the bottle with ?thing")

      (Beat "close-end" "close-end" inez.id
        "Inez tries the upright reach once Rosa offers. She can lift the bottle, though she has to bring her hand down from above the close sides. ‘Not my favorite reach,’ she says, ‘but it stays where you put it.’ Rosa sets the bottle back in the rest. Femi taps the eight centimeter mark and leaves the longer mark visible beside it."
        "The bottle remains standing in the close rest."
        :after #("close-place")
        :pattern "finish the close rest with ?thing")

      (Beat "choose-wide" "choose-wide" rosa.id
        "Rosa looks at the long mark again. ‘Let's use that extra length,’ she says. She wants the bottle on its side, with room to reach under it. Inez nods at once; Femi studies the mat and begins to smile. The card remains flat on the tray, and Rosa hasn't moved the bottle. Choosing the wide rest has not made it yet."
        "Rosa chose the wide rest without moving either object."
        :after #("compare-plans") :group "rest-choice"
        :pattern "choose the wide rest with ?thing")

      (Beat "wide-fold" "wide-fold" femi.id
        "You hold the strip while Femi folds one long edge into a low lip. Together you place it along the far edge of the mat. The rest of the mat is open, leaving room for a hand beside a bottle lying down. Rosa keeps her bottle on the tray. Femi runs a finger along the crease. ‘The big number wasn't useless after all.’"
        "The folded card lip is on the mat; the bottle remains on the tray."
        :after #("choose-wide")
        :reveal #(#(card mat))
        :pattern "fold the wide lip with ?thing")

      (Beat "wide-place" "wide-place" rosa.id
        "Rosa carries her bottle from the tray and lays it on its side on the mat, next to the card lip. She gives it a gentle roll. It meets the lip and stops; she can still slip her fingers underneath from the open side. Inez crouches for a closer look. Femi keeps his hands off while Rosa tries it again."
        "Rosa laid the bottle on the mat beside the card lip."
        :after #("wide-fold")
        :reveal #(#(bottle.id mat))
        :pattern "lay the bottle beside the lip with ?thing")

      (Beat "wide-end" "wide-end" inez.id
        "With Rosa's agreement, Inez slides her fingers under the bottle and lifts it from the open side. ‘That's the reach I wanted to show you.’ Rosa takes it back and lays it beside the lip again. The mat takes more space than the close rest would have, but the bottle can be reached without lifting a hand over high sides."
        "The bottle remains on its side beside the low lip."
        :after #("wide-place")
        :pattern "finish the wide rest with ?thing")

      (Beat "ask-wrap" "ask-wrap" femi.id
        "Femi rubs his pencil mark with a thumb, then stops before it disappears. ‘I was thinking about getting a strip all the way around. When I said width, I didn't look at what I had done.’ He smiles at Rosa. ‘You were right about your hand.’ The mark can stay: it tells them how long the wrap was."
        "Femi explained how he named the wrap measurement."
        :after #("repeat-wrap")
        :pattern "ask ?thing about the wrap")

      (Beat "ask-width" "ask-width" femi.id
        "‘The bottle isn't round like a ball,’ Femi says. ‘We measured across the narrow side, not every way across it.’ He holds his hands apart to show the direction they used. ‘Eight is useful for this fold, but I wouldn't call it the size of every side.’ Rosa nods and asks him to keep both marks clear."
        "Femi explained which direction the eight centimeter measurement used."
        :after #("compare-width")
        :pattern "ask ?thing about the eight mark")

      (Beat "ask-reach" "ask-reach" inez.id
        "Inez shows you the way she slid her fingers under the bottle during the earlier try on the tray. ‘I don't mind a wide space if it lets my hand in,’ she says. She holds her fingers apart, then relaxes them. ‘Rosa may want something else. It is her bottle, and she knows where she wants to use it.’"
        "Inez described the reach she tried earlier."
        :after #("test-reach")
        :pattern "ask ?thing about her reach")

      (Beat "ask-drink" "ask-drink" rosa.id
        "Rosa touches the top of the bottle. ‘It's for a drink. There's no water in it now; I brought it out so we could make a place for it.’ She likes the firm grip and the round edge. ‘I'll fill it when I need it. For now, I'd rather test the rest with the bottle I actually use.’"
        "Rosa explained why she brought her empty bottle outside."
        :after #("test-mark")
        :pattern "ask ?thing about her bottle")

      (Beat "ask-card" "ask-card" inez.id
        "Inez looks at the pencil lines. ‘I like that both are still there. I can see how the long one happened, even though it wasn't the width.’ She traces a line in the air rather than rubbing the card. ‘A low edge can stop a little roll and still leave a hand room. A close side does a different job.’"
        "Inez compared the work of a low edge and a close side."
        :after #("try-card")
        :pattern "ask ?thing about the card")

      (Beat "ask-work" "ask-work" rosa.id
        "‘I visit the fitting shop on this lane,’ Rosa says. ‘I like a thing I can try with my own hands before I decide where it belongs.’ She glances at Femi and Inez. ‘You two notice different things. That's useful, even when you don't want the same answer.’ Femi raises his pencil; Inez asks him not to measure her hand."
        "Rosa described what she values in trying a fit."
        :after #("compare-plans")
        :pattern "ask ?thing about trying a fit"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {rosa.id street.id femi.id street.id inez.id street.id}
    :props {bottle.id rosa.id tray street.id mat street.id card tray}
    :local {tray (Entity "feature" "the wooden tray" #("tray")
                   "A wooden tray stands on the pavement.")
            mat (Entity "feature" "the flat mat" #("mat")
                  "A flat mat lies on the pavement beside the tray.")
            card (Entity "feature" "the card strip" #("card" "strip")
                   "A long strip of card has pencil marks at eight and twenty four centimeters.")}
    :details {bottle.id "Rosa's tan bottle is neither large nor small. It has a dull surface, a firm grip and a steel base."}
    :aliases {rosa.id #("rosa") femi.id #("femi") inez.id #("inez")
              bottle.id #("bottle" "water bottle")}
    :fixtures [bottle.id tray mat card]
    :open-holders {tray "on" mat "on" card "on" bottle.id "on"}
    :answers {"where is rosas water bottle" bottle-place
              "where is the card strip" card-place
              "what did femi measure" measure-answer
              "what did inez find" reach-answer
              "what has rosa chosen" choice-answer
              "what shape is the card" card-answer}
    :village v))

(setv common
  #("test the long mark with femi"
    "where is rosas water bottle"
    "where is the card strip"
    "what did femi measure"
    "repeat the wrap with femi"
    "where is rosas water bottle"
    "where is the card strip"
    "what did femi measure"
    "measure across with femi"
    "where is rosas water bottle"
    "where is the card strip"
    "what did femi measure"
    "turn the bottle with rosa"
    "where is rosas water bottle"
    "try the reach with inez"
    "what did inez find"
    "try the folds with femi"
    "compare the rests with rosa"))

(setv close-route
  #("what has rosa chosen"
    "choose the close rest with rosa"
    "what has rosa chosen"
    "what shape is the card"
    "fold the close rest with femi"
    "what shape is the card"
    "where is rosas water bottle"
    "stand the bottle with rosa"
    "where is rosas water bottle"
    "finish the close rest with inez"))

(setv wide-route
  #("what has rosa chosen"
    "choose the wide rest with rosa"
    "what has rosa chosen"
    "where is the card strip"
    "fold the wide lip with femi"
    "where is the card strip"
    "where is rosas water bottle"
    "lay the bottle beside the lip with rosa"
    "where is rosas water bottle"
    "finish the wide rest with inez"))

(setv walkthroughs
  {"close-end" (+ common close-route)
   "wide-end" (+ common wide-route)})

(setv optional-walkthroughs
  {"wide-end"
   (+ #("test the long mark with femi"
        "where is rosas water bottle"
        "ask rosa about her bottle"
        "where is the card strip"
        "repeat the wrap with femi"
        "where is the card strip"
        "ask femi about the wrap"
        "measure across with femi"
        "where is the card strip"
        "ask femi about the eight mark"
        "turn the bottle with rosa"
        "try the reach with inez"
        "ask inez about her reach"
        "try the folds with femi"
        "ask inez about the card"
        "compare the rests with rosa"
        "ask rosa about trying a fit")
      wide-route)})
