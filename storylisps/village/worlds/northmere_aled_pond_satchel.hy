"An open fold catches the wind on Basin Edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "aled-pond-satchel")
      aled (v.fact "aled-pond")
      kim (v.fact "kim-ross")
      irma (v.fact "irma-pond")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge")
      aled-pronouns (get aled.fields "pronouns")
      kim-pronouns (get kim.fields "pronouns")
      irma-pronouns (get irma.fields "pronouns")
      home-access (get home.fields "access")
      street-access (street.attribute "access")
      tray "pond-fold-tray"
      board "pond-fold-board"
      rest "pond-fold-rest"
      card "pond-fold-card"
      strip "pond-fold-strip"
      flap "pond-fold-flap")

(assert (= (satchel.one "owner") aled.id))
(assert (and (satchel.allowed? "take" aled.id)
             (satchel.allowed? "lend" aled.id)
             (satchel.allowed? "shift" aled.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "hue") "red")
             (get satchel.fields "portable")))
(assert (and (= home-access "family") (= street-access "open")
             (= (home.one "street") street.id)))
(assert (and (= aled-pronouns "he") (= kim-pronouns "they")
             (= irma-pronouns "she")
             (in kim.id (aled.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("aled-pond-satchel" "aled-pond" "kim-ross"
                     "irma-pond" "northmere-27-basin-edge" "basin-edge"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn card-place [w]
  (at-item w card))

(defn gust-state [w]
  (if (in "missed-tuck" w.story)
    "Aled tried to tuck the paper in. A gust caught it and left the folded card on the tray. That was where it fell, not necessarily where it is now."
    "Aled has not yet tried to tuck the paper in."))

(defn card-plan [w]
  (cond
    (in "close-flap" w.story)
      "The folded card is inside the satchel, under its flap."
    (in "slide-card" w.story)
      "The folded card is inside the open satchel. The flap has not been closed over it."
    (in "hide-choice" w.story)
      "Aled chose to keep the picture hidden. The card has not yet been slid into the satchel."
    (in "stand-card" w.story)
      "The open card is standing in the rest, with the paper strip supporting its fold."
    (in "support-fold" w.story)
      "The open card is on the board, with the paper strip supporting its fold."
    (in "spread-card" w.story)
      "The card is open on the board. Its fold has not yet been supported."
    (in "open-choice" w.story)
      "Aled chose to open the card. It is still folded on the tray."
    (in "missed-tuck" w.story)
      "The card fell on the tray. Aled has not chosen what to do with it."
    True
      "Aled has not yet had to choose what to do with the card."))

(defn kim-view [w]
  (cond
    (in "spread-card" w.story)
      "Kim can see the paper tree in the open card."
    (in "close-flap" w.story)
      "Kim cannot see the card under the satchel flap."
    (in "slide-card" w.story)
      "Kim can see an edge of the folded card in the open satchel, but not the picture."
    (in "missed-tuck" w.story)
      "Kim can see the folded card, but not the picture inside."
    True
      "Kim has not seen the picture inside the card."))

(defn fold-state [w]
  (cond
    (in "stand-card" w.story)
      "The open card stands in the rest. The strip supports its fold."
    (in "support-fold" w.story)
      "The strip supports the open fold, though the card has not been stood in the rest."
    (in "spread-card" w.story)
      "The card is open, and the soft fold needs support if it is to stand."
    (in "align-card" w.story)
      "The card has been aligned while folded. Its picture has not been opened to view."
    (in "missed-tuck" w.story)
      "The fold is soft from being caught in the wind. The card is still folded."
    True
      "The card is still tucked away; its fold has not been tested here."))

(setv story-type
  (connected-story
    "A Tree in Aled's Satchel"
    street.id
    "A red satchel opens in Aled's hands, and a corner of folded paper jumps into the air. ‘Not yet!’ he says. Kim catches the tray they brought, but the wind keeps pushing it over the paving. Aled wants to keep a surprise for Irma. Kim wants to know enough to help without making it less of a surprise."
    "Help Aled deal with the card and decide whether to keep its picture hidden or make it stand."
    {"hide-end" #("hidden-tree" "Aled takes the closed satchel, with the surprise still folded inside.")
     "open-end" #("standing-tree" "The open card stands on the board, its paper tree in view.")}
    #((Beat "brace-tray" "brace-tray" tray
       "You press the tray against the paving with both hands. It stops rattling. Aled lowers his red cloth satchel onto it, keeping one hand at the mouth while Kim moves the board close by. ‘Thank you,’ Aled says quietly. ‘There's a card in here for Irma. I wanted her to be the first to see it.’ A paper corner lifts again."
       "You steadied the tray; Aled set his satchel on it."
       :reveal #(#(satchel.id tray))
       :pattern "brace ?thing against the wind")

      (Beat "missed-tuck" "attempt-tuck" aled.id
       "Aled tries to tuck the corner back into the satchel. He thinks the wind has dropped, but another gust catches the paper before his fingers reach it. The folded card slips out and lands on the tray. ‘Oh! I made that worse,’ he says. Kim cups both hands near the edges without touching the card. The picture inside is still hidden."
       "Aled missed the paper; the folded card fell onto the tray."
       :after #("brace-tray") :reveal #(#(card tray))
       :pattern "try the tuck with ?thing")

      (Beat "call-kim" "seek-kim-help" kim.id
       "‘I can hold an edge,’ Kim says, ‘but which edge, and how hard?’ They have brought a little board and a paper strip for Aled to use, not knowing what he made. Aled looks at the folded card. He wants the picture to stay a surprise, but he can see that Kim needs more than a wave of his hand."
       "Kim asked for enough information to help with the card."
       :after #("missed-tuck") :pattern "seek a hand from ?thing")

      (Beat "show-edge" "indicate-edge" aled.id
       "Aled points without opening the card. ‘Hold the two outer corners, not the fold. The paper there has gone soft.’ Kim nods and puts a finger beside each corner, ready to help. The wind makes a faint tapping sound under the tray. You can see the fold well enough to follow his directions, but its picture remains between the sheets."
       "Aled identified the corners and the soft fold without showing the picture."
       :after #("call-kim") :pattern "find the right edge with ?thing")

      (Beat "discuss-plans" "weigh-plans" kim.id
       "Kim looks from the satchel to the board. ‘We can keep it folded and slide it back in. Or we can open it here and give that fold some support.’ Aled rubs his thumb against his palm. ‘Then you would see it before Irma does.’ Kim answers, ‘Yes. But she could see it standing up when she comes.’ Aled asks what you think."
       "Kim offered a hidden card or an open, supported one."
       :after #("show-edge") :pattern "weigh the two plans with ?thing")

      (Beat "hide-choice" "choose-hidden" aled.id
       "You suggest keeping the picture hidden. Aled gives a quick smile. ‘I'd like that. Irma can open it herself.’ Kim agrees to guide the folded corners while you work. Aled points to the mouth of his satchel, but nobody moves the card yet. The two edges are a little uneven after their fall, and the wind is still stirring them."
       "Aled chose to keep the card folded and hidden."
       :after #("discuss-plans") :group "card-choice"
       :pattern "keep the surprise with ?thing")

      (Beat "align-card" "align-corners" card
       "You bring the outer corners together, following Aled's directions. Kim keeps a finger near the paper but leaves the final adjustment to you. The fold bends softly; you don't open it. ‘There,’ Aled says, ‘the edges will fit through the mouth together.’ He holds the satchel open on the tray while Kim waits for your hands to clear the corners."
       "You aligned the folded card without exposing the picture."
       :after #("hide-choice") :pattern "align the corners of ?thing")

      (Beat "slide-card" "shelter-card" aled.id
       "You slide the folded card into Aled's satchel while he holds the mouth open. Kim guides the last corner past the cloth so it doesn't catch. A red edge of the satchel rises around the paper, though a little of the folded card is still visible. ‘It went in straight,’ Kim says. Aled keeps his hand beside the opening."
       "You slid the folded card into Aled's open satchel."
       :after #("align-card") :reveal #(#(card satchel.id))
       :pattern "shelter the card with ?thing")

      (Beat "close-flap" "cover-card" aled.id
       "Aled folds the satchel flap over the opening. The last visible corner of paper disappears beneath the red cloth. He pats the flap once, gently, and Kim lets out a long breath. ‘I still don't know what it is,’ they say. ‘Only how not to bend it.’ Aled laughs. He keeps the satchel on the tray for a moment."
       "Aled covered the card with the satchel flap."
       :after #("slide-card") :reveal #(#(flap satchel.id))
       :pattern "cover the opening with ?thing")

      (Beat "hide-end" "finish-hidden" aled.id
       "Aled lifts his satchel from the tray and holds it by its firm grip. ‘Irma can have the first look,’ he says. The card is still folded, so he doesn't yet know whether it will stand without help. Kim picks up the empty tray by one edge and smiles at him. ‘Ask me about corners any time. Pictures can wait.’"
       "Aled took the closed satchel with the folded card inside."
       :after #("close-flap") :reveal #(#(satchel.id aled.id))
       :pattern "finish the hidden card with ?thing")

      (Beat "open-choice" "choose-open" aled.id
       "You suggest opening the card so its fold can be supported. Aled pauses, then nods. ‘Irma won't be the first to see it. But I'd like it to stand for her.’ Kim brings their hands close to the folded corners, ready to follow his directions. The card is still on the tray; choosing the board has not moved it."
       "Aled chose to open and support the card."
       :after #("discuss-plans") :group "card-choice"
       :pattern "open the surprise with ?thing")

      (Beat "spread-card" "unfold-picture" card
       "You lift the folded card from the tray and open it on Kim's board. A small paper tree rises from the middle: green branches, a brown trunk, and a tiny red apple. Then the soft fold falls, and the tree leans. ‘That's for Irma,’ Aled says. Kim's eyes open wide. ‘Let me help it stand. I can see what it needs now.’"
       "You opened the card on the board and exposed the paper tree."
       :after #("open-choice") :reveal #(#(card board))
       :pattern "unfold the picture in ?thing")

      (Beat "support-fold" "support-crease" strip
       "Kim shows you how to set the folded paper strip against the soft crease. You ease it into place on the card, and the little tree rises again. Aled bends to look from the side. ‘I thought the fold alone would hold it,’ he says. ‘It didn't.’ Kim taps the board beside the card. ‘The strip gives it a little help.’"
       "You placed the strip on the card to support its fold."
       :after #("spread-card") :reveal #(#(strip card))
       :pattern "support the crease with ?thing")

      (Beat "stand-card" "raise-card" card
       "You lift the open card into the little rest on the board. The strip stays against the crease, and the paper tree stands above the edge. Kim steps back, then crouches to look from farther away. ‘Irma will be able to see it before she comes close,’ they say. Aled turns toward the street and gives them a quick smile."
       "You stood the supported card in the rest."
       :after #("support-fold") :reveal #(#(card rest))
       :pattern "stand the tree in ?thing")

      (Beat "open-end" "finish-open" aled.id
       "Aled leaves the card standing in its rest. The branches shake, but the strip holds the fold up. ‘It isn't the surprise I planned,’ he says, ‘and it looks better standing than it did in my hands.’ Kim moves beside him to look along the street. Together they wait for Irma, with the little red apple showing above the board."
       "The supported card remains open and standing for Irma."
       :after #("stand-card") :pattern "finish the standing tree with ?thing")

      (Beat "tray-detail" "test-tray" tray
       "You run a finger over the smooth tray. Kim says they brought it to give the card a flat place outside, but they hadn't counted on the wind pushing at the light paper. The rim is low enough for hands to reach over. Aled says it is easier to see what he is doing with the tray held steady."
       "You learned why Kim brought the tray."
       :after #("brace-tray") :pattern "test the surface of ?thing")

      (Beat "satchel-detail" "ask-satchel" aled.id
       "‘It's my satchel,’ Aled says. ‘I keep it on a hook at home, and I brought it out for the card.’ He runs a finger along his sleeve, thinking. ‘The cloth is soft, so I didn't want to press the paper against it too hard.’ He thanks you for letting him handle his own bag while you help with the card."
       "Aled explained where he keeps his satchel and why he brought it."
       :after #("brace-tray") :pattern "ask ?thing about his satchel")

      (Beat "wind-detail" "recall-gust" kim.id
       "Kim holds up a hand and lets the air pass between their fingers. ‘I saw Aled reach for that corner,’ they say. ‘The gust got there first. I thought he had it until the card came out.’ They give Aled a small smile. ‘I was glad the tray was there to catch it. I couldn't have reached it in time.’"
       "Kim described the gust and the card's fall."
       :after #("missed-tuck") :pattern "ask ?thing about the gust")

      (Beat "irma-detail" "ask-irma" aled.id
       "Aled glances toward the street. ‘I made the card for Irma,’ he says. ‘I wanted to give her something I'd made with my own hands.’ He turns one palm upward, then curls his fingers as if around a small fold. ‘She knows I can be slow with paper. She doesn't know what I made this time.’"
       "Aled explained why he made a card for Irma."
       :after #("missed-tuck") :pattern "ask ?thing about irma")

      (Beat "strip-detail" "ask-strip" kim.id
       "Kim tells you they folded the small strip before coming out. ‘Aled said he might need a hand with a card, so I brought a few simple things. I didn't know what the fold was meant to do.’ They hold two fingers apart to show the strip's width. ‘It can give a soft crease a little support without much weight.’"
       "Kim explained the paper strip they brought."
       :after #("call-kim") :pattern "ask ?thing about the strip")

      (Beat "fold-detail" "ask-fold" aled.id
       "‘The middle has to bend,’ Aled says, drawing a short line in the air. ‘If I press it too flat, it won't do what I want. If it stays too soft, it may not stand.’ He admits that he hadn't settled on an answer before coming outside. ‘I thought I'd see how it went. Then the wind decided to help.’"
       "Aled described the difficulty of the soft fold."
       :after #("show-edge") :pattern "ask ?thing about the fold"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {aled.id street.id kim.id street.id}
    :props {satchel.id aled.id
            tray street.id
            board street.id
            rest board
            card None
            strip tray
            flap None}
    :local {tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a low rim and a smooth surface.")
            board (Entity "feature" "Kim's board" #("board")
                    "A small flat board Kim brought outside.")
            rest (Entity "feature" "the card rest" #("rest")
                   "A little rest on the board can hold an open card upright.")
            card (Entity "feature" "the paper card" #("card")
                   "A paper card with a soft fold across its middle.")
            strip (Entity "feature" "the paper strip" #("strip")
                    "A light folded strip of paper.")
            flap (Entity "feature" "the satchel flap" #("flap")
                   "A cloth flap at the mouth of Aled's satchel.")}
    :fixtures [satchel.id tray board rest card strip flap]
    :open-holders {tray "on" board "on" rest "on" card "on" satchel.id "in"}
    :holder-covers {satchel.id flap}
    :aliases {aled.id #("aled") kim.id #("kim") satchel.id #("satchel")}
    :answers {"where is aleds satchel" satchel-place
              "where is the card" card-place
              "what happened in the gust" gust-state
              "what is the card plan" card-plan
              "what can kim see" kim-view
              "what happened to the fold" fold-state}
    :village v))

(setv common #("brace tray against the wind"
               "try the tuck with aled"
               "seek a hand from kim"
               "find the right edge with aled"
               "weigh the two plans with kim"))

(setv walkthroughs
  {"hide-end"
   (+ common #("keep the surprise with aled"
               "align the corners of card"
               "shelter the card with aled"
               "cover the opening with aled"
               "finish the hidden card with aled"))
   "open-end"
   (+ common #("open the surprise with aled"
               "unfold the picture in card"
               "support the crease with strip"
               "stand the tree in card"
               "finish the standing tree with aled"))})

(setv optional-walkthroughs
  {"hide-end"
   (+ common #("test the surface of tray"
               "ask aled about his satchel"
               "ask kim about the gust"
               "ask aled about irma"
               "ask kim about the strip"
               "ask aled about the fold"
               "keep the surprise with aled"
               "align the corners of card"
               "shelter the card with aled"
               "cover the opening with aled"
               "finish the hidden card with aled"))
   "open-end"
   (+ common #("test the surface of tray"
               "ask aled about his satchel"
               "ask kim about the strip"
               "open the surprise with aled"
               "unfold the picture in card"
               "support the crease with strip"
               "stand the tree in card"
               "ask kim about the gust"
               "ask aled about irma"
               "ask aled about the fold"
               "finish the standing tree with aled"))})
