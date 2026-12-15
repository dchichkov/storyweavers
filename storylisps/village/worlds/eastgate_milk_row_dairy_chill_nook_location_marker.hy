(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "milk-row-dairy-chill-nook-location-marker")
      dairy (v.fact "milk-row-dairy")
      nook (v.fact "milk-row-dairy-chill-nook")
      street (v.fact "milk-row")
      lia (v.fact "lia-kent")
      mel (v.fact "mel-kent")
      paper "stripe-show-paper"
      tray "stripe-show-tray"
      line "stripe-show-line"
      rest "stripe-show-fold-rest"
      shelf "stripe-show-keeper-shelf")

(assert (= (marker.one "owner") dairy.id))
(assert (and (= (marker.attribute "base") "wood")
             (marker.allowed? "shift" lia.id)))
(assert (= (nook.one "building") dairy.id))
(assert (and (= (get lia.fields "pronouns") "she")
             (= (get mel.fields "pronouns") "they")))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("milk-row-dairy-chill-nook-location-marker"
                     "milk-row-dairy" "milk-row-dairy-chill-nook"
                     "milk-row" "lia-kent" "mel-kent"))

(defn paper-place [w]
  (at-item w paper))

(defn marker-place [w]
  (if (= (.get w.positions marker.id) shelf)
    "The marker is on the keeper's high shelf in the Chill Nook. Lia has not brought it out."
    (at-item w marker.id)))

(defn stripe-state [w]
  (cond
    (in "fold-card" w.story)
      "The paper is folded with the plain side outside. The stripes are inside the fold."
    (in "hang-card" w.story)
      "The paper hangs on the little line with its stripes facing out."
    (in "open-card" w.story)
      "Mel opened the paper and set it on the tray with the stripes facing up."
    (in "wrong-fold" w.story)
      "Mel has the folded paper. The plain side is outside; the stripes are inside."
    (in "turn-card" w.story)
      "You turned the paper on the tray. Its stripes face up."
    (in "expose" w.story)
      "The paper is on the tray with its plain side up. The stripes are underneath."
    True
      "Mel has the paper. You cannot inspect the side they are holding against their hand."))

(defn show-plan [w]
  (cond
    (in "fold-end" w.story)
      "The folded paper and the marker make a small show on the tray."
    (in "line-end" w.story)
      "The striped paper and the marker make a small show on the line."
    (in "choose-fold" w.story)
      "Mel chose the fold show. Its paper and marker still need their places."
    (in "choose-line" w.story)
      "Mel chose the line show. Its paper and marker still need their places."
    (in "plan" w.story)
      "Mel has two ideas: stripes facing out on the line, or stripes hidden inside a fold."
    True
      "There is no show plan yet."))

(defn marker-face [w]
  (cond
    (in "line-marker" w.story)
      "Lia set the marker beside the paper on the line. Both faces of the marker are plain."
    (in "fold-marker" w.story)
      "Lia set the marker beside the folded paper on the tray. Both faces of the marker are plain."
    (in "compare-marker" w.story)
      "Lia set the marker on the tray. She turned it and found a plain face on each side."
    (in "fetch-marker" w.story)
      "Lia has the marker. She brought it from the Chill Nook to compare it with Mel's paper."
    True
      "The marker is a plain wooden tag. Lia has not brought it out for the show."))

(defn fold-memory [w]
  (cond
    (in "open-card" w.story)
      "Mel first folded the paper with the stripes inside. They opened it again and found them."
    (in "wrong-fold" w.story)
      "Mel meant to leave the stripes outside, but folded them inside instead."
    True
      "Mel has not yet tried the fold."))

(setv story-type
  (connected-story
    "Mel's Vanishing Stripes"
    street.id
    "On Milk Row, Mel holds up a piece of paper. ‘I've lost every stripe!’ they say. Their quick smile gives the joke away. Lia looks from the paper to Mel, then reaches for an empty tray. A little show line stands beside them, clear of the path. The paper has a plain side as well as a striped one. Mel wants an audience; Lia wants to know how the trick works."
    "Find the missing stripes and help Mel make a little show with the paper and Lia's marker."
    {"line-end" #("stripes-on-line" "The paper and the plain marker stay side by side on the little line.")
     "fold-end" #("stripes-in-fold" "The folded paper and the plain marker stay side by side on the tray.")}
    #(
      (Beat "joke" "challenge-joke" mel.id
        "‘Gone,’ Mel says again, with a very straight face. They hold the paper against their hand, so you cannot inspect the hidden side. Lia gives them a long look. ‘Did they walk away?’ ‘Every last one,’ Mel says, then laughs. They want you to work out the joke rather than have them tell you. Lia slides the empty tray nearer."
        "Mel invited you to find the stripes."
        :pattern "challenge ?thing about the missing stripes")

      (Beat "expose" "set-paper" mel.id
        "At your request, Mel lays the paper on the tray. The side you can see is plain. A corner lifts in the breeze, but Mel presses it down before you can see underneath. ‘There,’ they say. ‘Not a stripe anywhere on top.’ Lia bends closer, her hair slipping over one shoulder. She does not touch the paper. The joke has a direction now."
        "Mel placed the paper plain side up on the tray."
        :after #("joke") :reveal #(#(paper tray))
        :pattern "ask ?thing to set out the paper")

      (Beat "turn-card" "turn-paper" paper
        "You lift one edge and turn the paper over on the tray. Three red stripes come into view, bright against the white paper. Mel gives a small clap. ‘Found them!’ Lia points to the plain side, now underneath. ‘They didn't go anywhere. We were looking at the other side.’ Mel asks you to leave the stripes up for a moment so they can think."
        "You turned the paper; its striped side now faces up."
        :after #("expose")
        :pattern "turn ?thing to find the stripes")

      (Beat "fetch-marker" "fetch-marker" lia.id
        "Lia has an idea. ‘Wait here. I know something else we can turn.’ She goes into the dairy and comes back with the small Chill Nook location marker from its high keeper's shelf. The red wood is smooth in her hand. ‘I'm allowed to shift this,’ she says. ‘It belongs to the dairy. Let's see whether turning it makes anything disappear.’"
        "Lia brought the dairy's marker from its shelf."
        :after #("turn-card") :reveal #(#(marker.id lia.id))
        :pattern "ask ?thing to fetch the marker")

      (Beat "compare-marker" "compare-marker" lia.id
        "Lia sets the little oval marker on the tray beside the striped paper. She turns it over with one finger. First a plain red face, then another plain red face. ‘Oh,’ says Mel. ‘That one's no good for my joke.’ ‘Maybe it's better for a different one,’ Lia says softly. The marker stays on the tray, and Mel studies the two shapes."
        "Lia placed the marker on the tray and compared its two plain faces."
        :after #("fetch-marker") :reveal #(#(marker.id tray))
        :pattern "ask ?thing to compare the marker")

      (Beat "wrong-fold" "try-fold" mel.id
        "Mel picks up the paper. ‘I'll fold it with the stripes outside. Then everyone can see them at once.’ They make a neat fold and hold it up. Only white shows. Mel's smile drops. Lia waits while they turn the folded paper over; that side is white too. ‘I put them inside,’ Mel says. ‘I thought I had the right side out.’"
        "Mel folded the stripes inside by mistake and holds the paper."
        :after #("compare-marker") :reveal #(#(paper mel.id))
        :pattern "invite ?thing to try a fold")

      (Beat "open-card" "open-fold" mel.id
        "‘Open it,’ you suggest. Mel parts the two sides, and the red stripes appear along the middle. They smooth the paper on the tray, striped side up again. ‘I can hide them on purpose next time,’ they say. Lia smiles. ‘Or leave them where we can see them.’ Mel looks between the tray and the little line, no longer looking quite so disappointed."
        "Mel opened the fold and placed the striped paper on the tray."
        :after #("wrong-fold") :reveal #(#(paper tray))
        :pattern "ask ?thing to open the fold")

      (Beat "plan" "plan-show" mel.id
        "Mel points to the little line. ‘We could hang the stripes out and put the plain marker beside them. People could see the difference at once.’ Then they tap the tray. ‘Or we could fold the stripes inside and let people guess what's hidden.’ Lia likes the first idea; Mel likes the second. ‘You found the stripes,’ Mel says. ‘Help me pick.’"
        "Mel offered a line show and a fold show."
        :after #("open-card")
        :pattern "weigh the show ideas with ?thing")

      (Beat "choose-line" "choose-line" mel.id
        "‘The line,’ you say. Mel looks at Lia, who gives a quick smile. ‘All right. We'll let the stripes be seen from the start.’ Mel points to an empty place on the line and asks Lia to keep the marker nearby. Nothing has moved yet: the paper and marker are still on the tray. Mel wants to hang the paper before Lia adds the marker."
        "Mel chose the line show; both objects remain on the tray."
        :after #("plan") :group "show-choice"
        :pattern "choose the line show with ?thing")

      (Beat "hang-card" "hang-paper" mel.id
        "Mel lifts the paper from the tray and hangs it on the little line, stripes facing out. The lower edge flutters once and settles. They step back beside you. From here the red bars look longer than they did on the tray. ‘It isn't a secret now,’ Mel says. ‘But I like how the stripes move when the air does.’ Lia reaches toward the marker."
        "Mel hung the striped paper on the line."
        :after #("choose-line") :reveal #(#(paper line))
        :pattern "hang the paper on the line with ?thing")

      (Beat "line-marker" "set-line-marker" lia.id
        "Lia lifts the marker from the tray and sets it beside the paper on the line. Its red oval sits against the white paper's red stripes without covering them. ‘Turn the marker in your mind,’ she says. ‘Would the other side add a stripe?’ Mel shakes their head. The paper moves again, but the little wooden tag stays still beside it."
        "Lia moved the marker from the tray to the line."
        :after #("hang-card") :reveal #(#(marker.id line))
        :pattern "set the marker on the line with ?thing")

      (Beat "line-test" "test-line" mel.id
        "You stand with Mel a few steps from the line. They point first to the moving paper and then to the still red oval. ‘Stripes there, none there. Even I can't say I've lost them this time.’ Lia asks what would happen if the paper turned. Mel glances at its plain back and laughs. ‘Then we'd have the first joke again.’"
        "Mel tested the view of the line show."
        :after #("line-marker")
        :pattern "test the view of the line with ?thing")

      (Beat "line-end" "finish-line" mel.id
        "Mel gives you the first turn as audience. They sweep an arm toward the line. ‘Here are the stripes that went missing. And here is a marker that stays plain whichever side you see.’ Lia claps once, then Mel gives a small bow. The paper moves in the breeze beside the wooden oval. For now, neither needs to be taken down."
        "The line show is ready, with both objects visible."
        :after #("line-test")
        :pattern "open the line show with ?thing")

      (Beat "choose-fold" "choose-fold" mel.id
        "‘The fold,’ you say. Mel's face lights up. ‘People can guess before we open it.’ Lia nods toward the tray. ‘Then let the plain marker stay in sight too. It will make a good comparison.’ Mel points to the empty fold rest on the tray, but has not brought it out yet. The paper and marker remain where Lia and Mel left them."
        "Mel chose the fold show; both objects remain on the tray."
        :after #("plan") :group "show-choice"
        :pattern "choose the fold show with ?thing")

      (Beat "fold-card" "fold-paper" mel.id
        "Mel brings out a small fold rest and sets it on the tray. This time they look at both sides of the paper before folding the stripes inside. They lay the folded paper on the rest, plain side out. ‘I meant to do that,’ they say, and Lia laughs. The rest holds the fold slightly open at one end, without showing the red stripes."
        "Mel folded the stripes inside and placed the paper on the rest."
        :after #("choose-fold") :reveal #(#(rest tray) #(paper rest))
        :pattern "fold the paper for the show with ?thing")

      (Beat "crease-card" "press-crease" paper
        "You press the folded edge gently against the rest. The paper makes a soft crackle. Mel peers at the plain outside. ‘Good. I thought the end might open and give the game away.’ You leave the fold where it is; the stripes remain inside. Lia watches the little opening at the end and says there is still room for Mel to open it later."
        "You pressed the fold without exposing the stripes."
        :after #("fold-card")
        :pattern "press the crease of ?thing")

      (Beat "fold-marker" "set-fold-marker" lia.id
        "Lia shifts the wooden marker across the tray and sets it on the fold rest beside the paper. She leaves a little space between them. ‘This one is plain outside and plain inside the other way round too,’ she says. Mel points at the folded paper. ‘And this one isn't.’ The two small shapes are close enough for an audience to compare."
        "Lia moved the marker beside the folded paper."
        :after #("crease-card") :reveal #(#(marker.id rest))
        :pattern "set the marker by the fold with ?thing")

      (Beat "fold-end" "finish-fold" mel.id
        "Mel invites you to be the first to guess. ‘One is plain whichever way you turn it. One is hiding stripes. Which is which?’ Lia points to the paper, and Mel gives her a look of great surprise. They leave the fold closed for the next person. The little red marker and the white folded paper rest side by side on the tray."
        "The fold show is ready, with the stripes hidden inside."
        :after #("fold-marker")
        :pattern "open the fold show with ?thing")

      (Beat "joke-memory" "recall-joke" mel.id
        "‘I nearly let out a laugh before you even looked,’ Mel admits. They try a straight face again, but their mouth gives way at one corner. ‘I wanted you to think the stripes had actually gone, just for a moment.’ Lia says she saw the smile at once. ‘You didn't say so,’ Mel replies. ‘No,’ Lia says. ‘I wanted to see what you'd do.’"
        "Mel explained why they made the joke."
        :after #("joke")
        :pattern "ask ?thing about the joke")

      (Beat "lia-memory" "recall-shelf" lia.id
        "Lia tells you about fetching the marker. ‘It was on the high shelf in the Chill Nook. I brought it out because I remembered its two plain faces.’ She rubs her thumb against her finger as if testing the smooth wood again. ‘I didn't need to draw on it to make the comparison. Mel's paper gave us the stripes we needed.’"
        "Lia described why she fetched the plain marker."
        :after #("fetch-marker")
        :pattern "ask ?thing why she fetched the marker")

      (Beat "fold-memory" "recall-fold" mel.id
        "Mel shows you the folding motion with empty hands. ‘I had the stripes facing me and thought that meant they'd be outside. Then I brought the sides together and they met in the middle.’ Lia copies the motion and turns her hands over. Mel grins. ‘Next time I'll check which sides are meeting before I say what everyone will see.’"
        "Mel described the mistaken fold."
        :after #("open-card")
        :pattern "ask ?thing how the fold went wrong")
      )
    :rooms [street.id dairy.id nook.id]
    :cast {lia.id street.id mel.id street.id}
    :props {marker.id shelf
            paper mel.id
            tray street.id
            line street.id
            rest None
            shelf nook.id}
    :local {paper (Entity "feature" "the striped paper" #("paper")
                    "A piece of paper with red stripes on one side and a plain side on the other.")
            tray (Entity "feature" "the show tray" #("tray")
                   "A small tray beside the public path.")
            line (Entity "feature" "the show line" #("line")
                   "A little line on a stand, with space for the paper and the marker.")
            rest (Entity "feature" "the fold rest" #("fold rest")
                   "A small support for a folded piece of paper.")
            shelf (Entity "feature" "the keeper shelf" #("keeper shelf")
                    "The high keeper's shelf in the Chill Nook.")}
    :fixtures [marker.id paper tray line rest shelf]
    :open-holders {tray "on" line "on" rest "on"}
    :aliases {lia.id #("lia") mel.id #("mel") marker.id #("marker")}
    :answers {"where is the paper" paper-place
              "where is the marker" marker-place
              "where are the stripes" stripe-state
              "what is the show plan" show-plan
              "what is on the marker" marker-face
              "what happened to the fold" fold-memory}
    :village v))

(setv common
  #("challenge mel kent about the missing stripes"
    "where is the paper"
    "ask mel to set out the paper"
    "where is the paper"
    "where are the stripes"
    "turn paper to find the stripes"
    "where is the paper"
    "where are the stripes"
    "ask lia kent to fetch the marker"
    "where is the paper"
    "where is the marker"
    "ask lia to compare the marker"
    "where is the paper"
    "what is on the marker"
    "invite mel to try a fold"
    "where is the paper"
    "what happened to the fold"
    "ask mel to open the fold"
    "where is the paper"
    "where are the stripes"
    "weigh the show ideas with mel"
    "where is the paper"
    "what is the show plan"))

(setv walkthroughs
  {"line-end"
    (+ common
      #("choose the line show with mel"
        "where is the paper"
        "hang the paper on the line with mel"
        "where is the paper"
        "where are the stripes"
        "set the marker on the line with lia"
        "where is the paper"
        "where is the marker"
        "test the view of the line with mel"
        "where is the paper"
        "open the line show with mel"))
   "fold-end"
    (+ common
      #("choose the fold show with mel"
        "where is the paper"
        "fold the paper for the show with mel"
        "where is the paper"
        "where are the stripes"
        "press the crease of paper"
        "where is the paper"
        "set the marker by the fold with lia"
        "where is the paper"
        "where is the marker"
        "open the fold show with mel"))})

(setv optional-walkthroughs
  {"line-end"
    (+ common
      #("ask mel about the joke"
        "ask lia why she fetched the marker"
        "ask mel how the fold went wrong"
        "choose the line show with mel"
        "where is the paper"
        "hang the paper on the line with mel"
        "where is the paper"
        "set the marker on the line with lia"
        "where is the paper"
        "what is on the marker"
        "test the view of the line with mel"
        "open the line show with mel"))
   "fold-end"
    (+ common
      #("choose the fold show with mel"
        "where is the paper"
        "fold the paper for the show with mel"
        "where is the paper"
        "ask mel about the joke"
        "ask lia why she fetched the marker"
        "ask mel how the fold went wrong"
        "press the crease of paper"
        "where is the paper"
        "set the marker by the fold with lia"
        "where is the paper"
        "what is on the marker"
        "open the fold show with mel"))})
