"An arrow, a bottle, and a sheet on Willow Run."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "tara-crow-water-bottle")
      tara (v.fact "tara-crow")
      liv (v.fact "liv-aster")
      vik (v.fact "vik-crow")
      home (v.fact "kingfisher-25-willow-run")
      street (v.fact "willow-run")
      road (v.fact "leat-road")
      sheet "crow-sheet-paper"
      tray "crow-sheet-tray"
      arrow "crow-sheet-arrow")

(assert (and (= (bottle.one "owner") tara.id)
             (bottle.allowed? "lend" tara.id)
             (bottle.allowed? "shift" tara.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "shape") "oval")
             (= (get bottle.fields "slot") "shelf")))
(assert (and (= (get tara.fields "pronouns") "she")
             (= (get liv.fields "pronouns") "she")
             (= (get vik.fields "pronouns") "he")))
(assert (in liv.id (vik.targets "neighbor")))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))
             (= (get home.fields "access") "family")))

(setv entry-room street.id
      anchor-facts #("tara-crow-water-bottle" "tara-crow" "liv-aster"
                     "vik-crow" "kingfisher-25-willow-run"
                     "willow-run" "leat-road"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn arrow-state [w]
  (cond
    (= (.get w.positions arrow) sheet)
      "A tiny arrow is visible on the sheet. It points toward the blank edge."
    (in "smudge" w.story)
      (if (in "read-arrow" w.story)
        "Liv rubbed the arrow out. You read it before that: it pointed toward the blank edge."
        "Liv rubbed the little arrow out before you read which way it pointed.")
    True "The little arrow is not visible yet."))

(defn loan-state [w]
  (cond
    (in "return-bottle" w.story)
      (+ "You returned the bottle to Tara after using it for the fold. " (bottle-place w))
    (in "lend-bottle" w.story)
      (+ "Tara lent her bottle for the sheet. " (bottle-place w))
    (in "fetch-bottle" w.story)
      (+ "Tara brought her bottle outside, but has not lent it yet. " (bottle-place w))
    (in "ask-bottle" w.story)
      "Tara agreed to bring her bottle out and consider the two uses."
    True "Tara has not yet been asked about her bottle."))

(defn plan-state [w]
  (cond
    (in "fold-sheet" w.story)
      "Liv folded the blank edge, and the bottle helped press the crease."
    (in "weight-sheet" w.story)
      (if (= (.get w.positions bottle.id) sheet)
        "You set the bottle on the sheet to hold it against the tray. It is still there."
        "You set the bottle on the sheet as a weight, but it is no longer there.")
    (in "choose-fold" w.story)
      "Liv chose a fold. The sheet has not yet been folded."
    (in "choose-weight" w.story)
      "Liv chose a weight. The bottle has not yet been set on the sheet."
    (in "compare" w.story)
      "Liv is thinking about a weight or a fold; she has not chosen."
    True "Liv has not yet compared the two ways."))

(defn ink-state [w]
  (if (in "smudge" w.story)
    "Liv's damp palm rubbed out the small arrow. The larger writing is still legible."
    "Liv has not rubbed the arrow out."))

(defn pressing-state [w]
  (cond
    (in "weight-sheet" w.story)
      "You have already set the bottle on the sheet."
    (not (in "choose-weight" w.story))
      "Liv has not chosen the bottle as a weight."
    (not (w.carried? bottle.id))
      "You need the bottle in your pack before you can set it on the sheet."
    True "Liv has chosen the weight, and you have the bottle."))

(setv story-type
  (connected-story
    "Tara's Bottle and the Lost Arrow"
    street.id
    "A sheet of paper snaps in the air on Willow Run. Liv catches one corner; the rest flies toward Vik's face. Tara laughs, then sees Liv's worried look. The sheet has words for a class, and Liv wants to keep them readable while she takes it along the street. A shallow tray stands nearby, but the breeze keeps lifting the paper."
    "Help Liv keep her sheet readable, with Tara's permission for any use of her bottle."
    {"weight-end" #("bottle-weight"
      "The sheet stays spread on the tray under Tara's bottle. Liv can read it there.")
     "fold-end" #("pressed-fold"
      "Liv carries the folded sheet, and Tara has her bottle back.")}
    #(
      (Beat "catch-edge" "steady-edge" liv.id
        "You catch the other corner before the sheet reaches Vik. Liv slides the paper onto the shallow tray, and for a moment it lies flat. ‘Thank you! I need those words for my class,’ she says. A tiny arrow near one edge is visible in the soft light. Tara holds the tray steady while Vik gets the paper clear of his face."
        "The sheet is on the tray, with its little arrow visible."
        :reveal #(#(sheet tray) #(arrow sheet))
        :pattern "steady the sheet with ?thing")

      (Beat "read-arrow" "read-arrow" arrow
        "You lean close. The tiny arrow points toward the blank edge of the sheet, away from the larger writing. Liv has drawn it as a reminder of where a fold can go without hiding the words. The mark is faint, but the direction is clear while the paper lies flat. You can remember it even if the mark is lost."
        "You read the arrow while it was visible."
        :after #("catch-edge")
        :pattern "read ?thing closely")

      (Beat "smudge" "smudge-arrow" liv.id
        "Liv presses the rising corner with her palm. ‘There, that should do it.’ Her hand is damp from her water bottle, and when she lifts it the little arrow has gone into a gray smear. She looks at her palm. ‘Oh. I thought my hand was dry.’ The larger words are still clear, but the corner lifts again."
        "Liv's damp palm rubbed out the arrow."
        :after #("catch-edge") :reveal #(#(arrow None))
        :pattern "help ?thing settle the corner")

      (Beat "vik-saw" "recall-flutter" vik.id
        "Vik rubs his nose and smiles. ‘That paper nearly gave me a new pair of glasses.’ He saw it rise and saw you catch the corner with Liv. He couldn't read the little mark from where he stood. ‘I can hold the tray steady if you need a hand,’ he adds. His voice is low, but his smile is broad."
        "Vik described the earlier flight of the sheet."
        :after #("catch-edge")
        :pattern "ask ?thing what flew")

      (Beat "liv-purpose" "hear-purpose" liv.id
        "Liv explains that the large words are for an activity with her class. ‘I want to read them without having to guess what a fold has covered,’ she says. She has left a blank edge for a crease. ‘A sheet can be flat, or it can be easy to carry. Today I'd like one of those things, if nothing else.’"
        "Liv explained why the writing matters to her."
        :after #("catch-edge")
        :pattern "ask ?thing about the writing")

      (Beat "ask-bottle" "suggest-bottle" tara.id
        "Tara watches the sheet lift again. ‘My bottle has a steel base,’ she says. ‘It's small, but it might help.’ You suggest using it either to hold the paper down or to press a fold. Tara likes trying a new use for it. ‘I'll bring it out first. It's mine, so please let me decide before you use it.’"
        "Tara agreed to bring her bottle outside."
        :after #("smudge")
        :pattern "suggest the bottle to ?thing")

      (Beat "fetch-bottle" "fetch-bottle" tara.id
        "Tara goes home and returns with her cream bottle. She holds it up by the neck; the dull surface catches little light. ‘It was on my shelf,’ she says. ‘The base is steel, and the sides are smooth.’ Vik steadies the tray as a corner of paper taps against it. Tara keeps the bottle in her hand while Liv considers it."
        "Tara brought her bottle from home and holds it."
        :after #("ask-bottle") :reveal #(#(bottle.id tara.id))
        :pattern "ask ?thing to fetch the bottle")

      (Beat "compare" "compare-ways" liv.id
        "Liv looks from the bottle to the sheet. ‘Set it on top, and I can read the whole page here,’ she says. ‘Or use it to press a fold, and I can carry the page in my hand.’ Tara turns the bottle over so Liv can see its base. Neither plan has moved the paper or the bottle yet."
        "Liv compared a bottle weight with a pressed fold."
        :after #("fetch-bottle")
        :pattern "compare the ways with ?thing")

      (Beat "lend-bottle" "lend-bottle" tara.id
        "‘You may use it for the sheet,’ Tara says. She puts the bottle into your hands. It is light, with an oval shape and a round edge. ‘Please give it back when Liv is done, unless she needs it to hold the page for a little while.’ You put it in your pack until Liv has chosen what she wants."
        "Tara lent her bottle for this use."
        :after #("compare") :reveal #(#(bottle.id "pack"))
        :pattern "ask ?thing to lend the bottle")

      (Beat "tell-arrow" "tell-arrow" liv.id
        "You tell Liv what you read before the arrow was rubbed out: it pointed toward the blank edge. She holds her hands apart to mark the direction and nods. ‘Yes, that was the edge I meant to fold. Thank you for catching the mark while we could still see it.’ Vik repeats the direction softly, fixing it in his memory too."
        "You told Liv the direction of her lost arrow."
        :after #("read-arrow" "smudge")
        :pattern "tell ?thing about the arrow")

      (Beat "choose-weight" "choose-weight" liv.id
        "‘Let's keep it flat for now,’ Liv says. She wants to read the page once more before she carries it. Tara agrees that her bottle can stand on the paper while Liv reads. Vik points to a clear patch near the middle of the sheet. You still have the bottle; nobody has placed it on the paper yet."
        "Liv chose to use the bottle as a weight."
        :after #("compare" "lend-bottle") :group "sheet-choice"
        :pattern "choose the weight with ?thing")

      (Beat "weight-sheet" "weight-sheet" tara.id
        "You take the bottle from your pack and set its steel base on the sheet. Vik lets go of the tray. The corner lifts, then settles; the bottle holds the middle without covering the words Liv wants to read. Tara gives the bottle a gentle touch. ‘It usually comes out for a drink,’ she says. ‘Today it's holding a page.’"
        "You set Tara's bottle on the sheet."
        :after #("choose-weight") :carry #(bottle.id)
        :reveal #(#(bottle.id sheet))
        :pattern "settle the bottle with ?thing")

      (Beat "weight-reading" "weight-reading" liv.id
        "Liv bends over the tray and reads a line aloud. The breeze moves her hair as she follows the next line with one finger and laughs at a word she nearly missed. ‘I can see it all from here,’ she says. Tara waits beside her, pleased that her bottle has found another job. Vik listens with his head on one side."
        "Liv read the sheet after the bottle was set on it."
        :after #("weight-sheet")
        :pattern "read the held page with ?thing")

      (Beat "weight-end" "finish-weight" tara.id
        "Tara agrees to leave her bottle on the sheet while Liv finishes reading. Liv will call her when she is ready to lift it, and Tara can take it back then. Vik rests a hand on the edge of the tray. ‘A much quieter place for the paper than my face,’ he says. Tara laughs, and Liv reads another line."
        "Tara left her bottle holding the page for Liv."
        :after #("weight-reading")
        :reveal #(#(bottle.id sheet))
        :pattern "finish the flat page with ?thing")

      (Beat "choose-fold" "choose-fold" liv.id
        "Liv looks along the sheet until she finds the edge without writing. ‘I'd rather carry it,’ she says. ‘I'll fold this blank edge, and you can press it with the bottle.’ Tara agrees to that use. The sheet is still spread on the tray, and the bottle is still with you. Liv puts her fingertips beside the edge she means to fold."
        "Liv chose to fold the blank edge."
        :after #("compare" "lend-bottle") :group "sheet-choice"
        :pattern "choose the fold with ?thing")

      (Beat "fold-sheet" "fold-sheet" liv.id
        "Liv folds the blank edge along the line she intended. You take the bottle from your pack and roll its smooth side along the fold, pressing a crisp crease. Liv lifts the sheet and holds it in her hand. She opens it just enough to see that the writing is clear. ‘That's easier to carry,’ she says. You keep the bottle."
        "Liv holds the folded sheet; you pressed its crease with the bottle."
        :after #("choose-fold") :carry #(bottle.id)
        :reveal #(#(sheet liv.id))
        :pattern "press the fold with ?thing")

      (Beat "return-bottle" "return-bottle" tara.id
        "You hand the bottle back to Tara. She turns it once in her hand, then gives the side a quick wipe with her sleeve. ‘I never thought of it as a tool for rolling,’ she says. Liv holds the folded sheet clear of the breeze and reads a few words from its open edge. Vik lets go of the empty tray."
        "You returned the bottle to Tara."
        :after #("fold-sheet") :carry #(bottle.id)
        :reveal #(#(bottle.id tara.id))
        :pattern "return the bottle to ?thing")

      (Beat "fold-end" "finish-fold" liv.id
        "Liv takes a few steps with the folded sheet in her hand, then comes back to show you that the crease has stayed. ‘I can carry it like this and open it when I need the rest,’ she says. Tara holds her bottle close, and Vik lifts the empty tray. The breeze has nothing left to catch."
        "Liv kept the pressed sheet in her hand."
        :after #("return-bottle")
        :pattern "finish the folded page with ?thing")

      (Beat "vik-neighbor" "hear-neighbor" vik.id
        "‘Liv is our neighbour,’ Vik says, with a nod toward Tara. ‘I'm glad we were here when that sheet took off.’ He taps the side of the tray. ‘I spend a lot of time with papers, but I don't usually have to catch one with my nose.’ Tara says his nose was a useful warning. He makes a bow to her."
        "Vik spoke about his neighbour and the flying sheet."
        :after #("catch-edge")
        :pattern "ask ?thing about the catch")

      (Beat "tara-bottle" "hear-bottle" tara.id
        "Tara describes her bottle with a quick smile. ‘It's cream, and the base is steel. I keep it ready for a drink.’ She likes that it fits her hand, and she doesn't want to lose it. ‘A new use is fine with me,’ she says, ‘as long as I know where it is afterward.’ She glances at Liv's tray."
        "Tara described her bottle and her wish to keep it."
        :after #("fetch-bottle")
        :pattern "ask ?thing about her bottle")

      (Beat "liv-smear" "hear-smear" liv.id
        "Liv looks at her palm and makes a face. ‘I was so sure it was dry. I pressed first and found out afterward.’ She is glad the larger writing stayed legible. ‘Next time I want to look at my hand before I use it on a little mark.’ Vik offers her a corner of his sleeve, and she wipes her palm."
        "Liv described her mistake with the damp palm."
        :after #("smudge")
        :pattern "ask ?thing about the smear")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {tara.id street.id liv.id street.id vik.id street.id}
    :props {bottle.id home.id sheet liv.id tray street.id arrow None}
    :local {sheet (Entity "feature" "the class sheet" #("sheet" "paper")
                    "A sheet of paper with writing for Liv's class.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with room for a sheet of paper.")
            arrow (Entity "feature" "the edge arrow" #("arrow")
                    "A tiny arrow points toward the blank edge of the sheet.")}
    :fixtures [sheet tray arrow]
    :open-holders {tray "on" sheet "on"}
    :details {street.id "Willow Run bends past the houses. The paved walk is open, and a light breeze moves along the curb."
              road.id "Leat Road joins Willow Run. The way back is open."
              home.id "Tara's home stands beside Willow Run."
              tara.id "Tara Crow speaks softly and has a quick smile."
              liv.id "Liv Aster has a warm voice and a ready smile."
              vik.id "Vik Crow speaks in a low voice."}
    :aliases {tara.id #("tara") liv.id #("liv") vik.id #("vik")
              bottle.id #("bottle")}
    :answers {"where is the bottle" bottle-place
              "where is the sheet" sheet-place
              "what happened to the arrow" arrow-state
              "what did tara agree" loan-state
              "what is livs plan" plan-state
              "what happened to the ink" ink-state
              "why cant i press the sheet" pressing-state}
    :village v))

(setv common
  #("steady the sheet with liv"
    "where is the sheet"
    "what happened to the arrow"
    "read edge arrow closely"
    "help liv settle the corner"
    "what happened to the arrow"
    "why cant i press the sheet"
    "suggest the bottle to tara"
    "where is the bottle"
    "ask tara to fetch the bottle"
    "where is the bottle"
    "compare the ways with liv"
    "ask tara to lend the bottle"
    "where is the bottle"))

(setv unread-common
  #("steady the sheet with liv"
    "what happened to the arrow"
    "why cant i press the sheet"
    "help liv settle the corner"
    "what happened to the arrow"
    "suggest the bottle to tara"
    "ask tara to fetch the bottle"
    "compare the ways with liv"
    "ask tara to lend the bottle"))

(setv walkthroughs
  {"weight-end"
    (+ common
      #("choose the weight with liv"
        "what is livs plan"
        "where is the bottle"
        "settle the bottle with tara"
        "where is the bottle"
        "where is the sheet"
        "what is livs plan"
        "read the held page with liv"
        "finish the flat page with tara"))
   "fold-end"
    (+ common
      #("tell liv about the arrow"
        "choose the fold with liv"
        "what is livs plan"
        "where is the sheet"
        "press the fold with liv"
        "where is the sheet"
        "where is the bottle"
        "what is livs plan"
        "return the bottle to tara"
        "where is the bottle"
        "finish the folded page with liv"))})

(setv optional-walkthroughs
  {"weight-end"
    (+ common
      #("go to leat road"
        "go to willow run"
        "ask vik what flew"
        "ask liv about the writing"
        "ask vik about the catch"
        "ask tara about her bottle"
        "ask liv about the smear"
        "tell liv about the arrow"
        "choose the weight with liv"
        "where is the bottle"
        "settle the bottle with tara"
        "where is the bottle"
        "read the held page with liv"
        "finish the flat page with tara"))
   "fold-end"
    (+ unread-common
      #("ask vik what flew"
        "ask liv about the writing"
        "ask vik about the catch"
        "ask tara about her bottle"
        "ask liv about the smear"
        "choose the fold with liv"
        "where is the sheet"
        "press the fold with liv"
        "where is the sheet"
        "return the bottle to tara"
        "where is the bottle"
        "finish the folded page with liv"))})
