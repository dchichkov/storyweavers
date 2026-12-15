"Rin's gloves and two ways to keep a pair together."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "rin-dan-gloves")
      rin (v.fact "rin-dan")
      moss (v.fact "moss-dan")
      tom (v.fact "tom-soto")
      home (v.fact "maplefold-23-red-sill")
      road (v.fact "red-sill"))

(assert (and (= (gloves.one "owner") rin.id)
             (= (gloves.attribute "base") "wool")
             (gloves.allowed? "shift" rin.id)))
(assert (and (= (get rin.fields "pronouns") "they")
             (= (get moss.fields "pronouns") "they")
             (= (get tom.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (= (home.one "street") road.id)))
(assert (and (in rin.id (moss.targets "child"))
             (in tom.id (moss.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("rin-dan-gloves" "rin-dan" "moss-dan" "tom-soto"
                     "maplefold-23-red-sill" "red-sill")
      patch "glove-reading-patch"
      tray "glove-reading-tray"
      cloth "glove-reading-cloth"
      red-card "glove-reading-red-card"
      gray-card "glove-reading-gray-card"
      arrow "glove-reading-arrow"
      pebble "glove-reading-pebble")

(defn cards-place [w]
  (+ (at-item w red-card) " " (at-item w gray-card)))

(defn glove-place [w]
  (at-item w gloves.id))

(defn card-test [w]
  (cond
    (in "stack-card" w.story)
      "First the cards lay side by side. Then you placed the gray card on the red card. Both ways kept the cards together, but the top card covered much of the lower one."
    (in "set-gray" w.story)
      "The cards have been placed side by side on the tray. The stacked reading has not yet been tried."
    (in "set-red" w.story)
      "The red card is on the tray; the gray card has not yet joined it there."
    True
      "The cards fell onto the patch. The two readings have not yet been tried."))

(defn rin-choice [w]
  (cond
    (in "choose-tray" w.story)
      (if (in "move-tray" w.story)
        "Rin chose the tray, and put their gloves there."
        "Rin chose the tray, but their gloves are still on the cloth.")
    (in "choose-pocket" w.story)
      (if (in "move-pocket" w.story)
        "Rin chose their pocket and put their gloves in it."
        "Rin chose their pocket, but their gloves are still on the cloth.")
    (in "set-gloves" w.story)
      "Rin has set the gloves on the cloth but has not chosen where to keep them for the game."
    True
      "Rin has not chosen where to keep the gloves for the game."))

(defn glove-view [w]
  (cond
    (in "move-pocket" w.story)
      "Rin's gloves are in their pocket, out of sight. The pocket keeps the pair with them."
    (in "move-tray" w.story)
      "The red gloves are on the tray, where Rin can see the pair."
    (in "set-gloves" w.story)
      "The red gloves are on the cloth, where Rin can see the pair."
    True
      "Rin has their gloves. They have not set the pair out."))

(defn moss-words [w]
  (if (in "hear-words" w.story)
    "Moss said to keep the two cards together. They did not say whether the cards should be side by side or one on top of the other."
    "Moss has called out, but you have not yet stopped to hear their words."))

(setv story-type
 (connected-story
  "Rin and the Cards That Covered"
  road.id
  "A red paper card slides across the paving and stops against Rin's boot. A gray card follows it. Moss calls out an instruction, but Tom is already reaching for the tray and Rin laughs at the chase. Rin has brought their small red wool gloves outside. The cards were meant for a game, and now nobody is quite sure how to arrange the pair."
  "Try both readings of Moss's words, then help Rin choose where their gloves will stay during the game."
  {"tray-end" #("gloves-on-tray" "Rin's gloves remain in view on the tray.")
   "pocket-end" #("gloves-in-pocket" "Rin keeps the gloves in their pocket.")}

  #((Beat "hear-words" "hear-words" moss.id
     "Moss catches the empty tray before it tips. ‘Keep them together,’ they say again, pointing at the two cards by Rin's boots. Tom reaches for one, then stops. ‘Together how? I can put one on the other, or lay them next to each other.’ Moss opens their mouth, then laughs. ‘I thought I had said enough. Let's see both.’"
     "Moss's instruction has two possible readings."
     :pattern "hear the words from ?thing")

    (Beat "hear-rin" "hear-rin" rin.id
     "Rin crouches beside the cards, their hair falling forward. ‘I want to see both colors,’ they say. ‘But I want to find my gloves again too.’ The game is to point to the color Moss calls, not to hide a card. Tom holds the tray level while Rin considers the red and gray papers. ‘Can you make them stay together?’ Rin asks you."
     "Rin wants to see the colors and keep track of their gloves."
     :after #("hear-words")
     :pattern "hear the game from ?thing")

    (Beat "set-red" "set-red" red-card
     "You lift the red card from the patch and lay it on the tray. Its corner has a small crease from its trip across the paving. Rin presses the crease flat with one finger, then lets go. The gray card is still by their boot. Tom leaves room beside the red card rather than deciding for you where the other card must go."
     "The red card moved from the patch to the tray."
     :after #("hear-rin")
     :reveal #(#(red-card tray))
     :pattern "set the first color with ?thing")

    (Beat "set-gray" "set-gray" gray-card
     "You lay the gray card next to the red one. A narrow line of the tray shows between them, and both colors are easy to see. ‘There!’ says Rin, pointing first to red and then to gray. Tom gives the tray a little turn so Moss can see it too. Neither card has to cover the other for them to be close together."
     "The gray card joined the red card side by side."
     :after #("set-red")
     :reveal #(#(gray-card tray))
     :pattern "set the second color with ?thing")

    (Beat "see-side" "see-side" tom.id
     "Tom looks across the two cards. ‘That is together,’ he says. ‘I can find either one without lifting anything.’ He points to the space they take across the tray. ‘They do need a wider place, though.’ Rin calls out both colors before he can ask. Moss smiles at the quick answer and turns the tray back toward you for the other test."
     "Tom noticed that the open pair is easy to see but takes more width."
     :after #("set-gray")
     :pattern "show the open pair to ?thing")

    (Beat "stack-card" "stack-card" gray-card
     "You lift the gray card and lay it on top of the red card. A red edge still shows, but most of the red is covered. Rin calls ‘gray’ at once, then leans close to find the other color. ‘Oh,’ they say. ‘It was there all the time.’ The two cards now take up less of the tray than they did side by side."
     "The gray card moved onto the red card."
     :after #("see-side")
     :reveal #(#(gray-card red-card))
     :pattern "try the top card with ?thing")

    (Beat "compare-readings" "compare-readings" rin.id
     "Rin looks at the small red edge. ‘I like seeing both,’ they say, ‘but the stack is little.’ Moss nods. ‘I meant next to each other for this game. I didn't say that.’ Tom taps the free part of the tray. ‘A stack leaves room for something else. It isn't a bad way, just harder for this game.’ Rin asks what to do with their gloves."
     "The two readings have different good points."
     :after #("stack-card")
     :pattern "compare the colors with ?thing")

    (Beat "set-gloves" "set-gloves" rin.id
     "Rin brings their red wool gloves out of their hands and lays the pair on a dry cloth beside the tray. The wool is plain, with gray trim. ‘I don't want to lose them while I play,’ they say. Moss lets Rin decide what to do with their own pair. Tom looks at the free part of the tray and then at Rin's deep pocket."
     "Rin put their gloves on the cloth."
     :after #("compare-readings")
     :reveal #(#(gloves.id cloth))
     :pattern "spread the gloves with ?thing")

    (Beat "choose-tray" "choose-tray" rin.id
     "Rin points to the tray. ‘There, please. I want to see the red gloves when I look up.’ Moss asks whether there is room beside the cards. Tom points to the space left by the stack, and Rin nods. The gloves are still on the cloth; pointing has not moved them. Rin reaches toward the cloth, ready to move their own pair."
     "Rin chose the tray; the gloves remain on the cloth."
     :after #("set-gloves")
     :group "glove-place-choice"
     :pattern "choose the tray with ?thing")

    (Beat "move-tray" "move-tray" rin.id
     "Rin lifts the gloves from the cloth and lays them on the free part of the tray. The red wool shows beside the paper stack. A small breeze lifts a corner of the cloth, but the gloves stay where Rin put them. ‘I can see them!’ Rin says. Tom moves his hand away from the tray so it does not cover their view."
     "Rin moved the gloves from the cloth to the tray."
     :after #("choose-tray")
     :reveal #(#(gloves.id tray))
     :pattern "move the gloves to the tray with ?thing")

    (Beat "point-tray" "point-tray" arrow
     "You place the little paper arrow on the tray, pointing toward the gloves. Rin follows it with a finger and finds the gray trim. ‘Even if I look at the cards first, I can find them,’ they say. Tom notices that the arrow and gloves use some of the space the stack saved. He shifts his elbow away, leaving the tray clear."
     "The arrow now points to the gloves on the tray."
     :after #("move-tray")
     :reveal #(#(arrow tray))
     :pattern "point out the tray with ?thing")

    (Beat "tray-end" "finish-tray" rin.id
     "Moss calls ‘gray,’ and Rin points to the top card. Then they glance at the gloves without touching them. ‘Still there,’ they say, pleased. Tom holds the tray steady while Rin asks for another color. The gloves stay visible beside the stack, and the cloth lies empty of gloves. Rin is ready to play another round without putting the pair away yet."
     "Rin can see the gloves beside the cards."
     :after #("point-tray")
     :pattern "start the tray game with ?thing")

    (Beat "choose-pocket" "choose-pocket" rin.id
     "Rin pats their deep pocket. ‘I want them with me if I run,’ they say. Moss asks whether Rin will mind not seeing the red wool during the game. ‘I'll know where it is,’ Rin replies. Tom agrees that a pocket leaves the tray free. The gloves are still on the cloth; Rin has not picked them up yet."
     "Rin chose the pocket; the gloves remain on the cloth."
     :after #("set-gloves")
     :group "glove-place-choice"
     :pattern "choose the pocket with ?thing")

    (Beat "move-pocket" "move-pocket" rin.id
     "Rin picks up their gloves from the cloth, folds the pair together and tucks them into their deep pocket. The red wool disappears below the edge. Rin pats the pocket and takes a quick step away from the tray; the pair stays with them. ‘I can't see them now,’ they say, ‘but I don't have to leave them behind when I move.’"
     "Rin moved the gloves from the cloth into their pocket."
     :after #("choose-pocket")
     :reveal #(#(gloves.id rin.id))
     :pattern "tuck the gloves away with ?thing")

    (Beat "point-cloth" "point-cloth" arrow
     "You place the paper arrow on the cloth, pointing toward its empty middle. Rin knows the arrow does not mean the gloves are there now. ‘That's where I can put them if I want to take them out again,’ they say. Moss leaves the cloth beside the tray, and Tom gives Rin space to move between it and the cards."
     "The arrow marks a place on the cloth for the gloves later."
     :after #("move-pocket")
     :reveal #(#(arrow cloth))
     :pattern "point out the cloth with ?thing")

    (Beat "pocket-end" "finish-pocket" rin.id
     "Moss calls ‘gray,’ and Rin points to the top card. Then they take two quick steps and tap their pocket again. ‘They came with me,’ they say. Tom grins and calls ‘red,’ making Rin bend to find the thin edge under the gray card. The gloves stay out of sight in Rin's pocket while the empty cloth waits beside the tray."
     "Rin can move about with the gloves in their pocket."
     :after #("point-cloth")
     :pattern "start the pocket game with ?thing")

    (Beat "ask-words" "ask-words" moss.id
     "‘I used one short word for two ideas,’ Moss says. They hold two fingers next to each other, then put one finger over the other. ‘I wanted the colors next to each other for Rin's game. If I want that again, I can say it.’ Tom tries the same two signs with his fingers and nearly puts one in his own eye. Rin laughs."
     "Moss explained what they had meant by together."
     :after #("hear-words")
     :pattern "ask ?thing about the short word")

    (Beat "ask-owner" "ask-owner" rin.id
     "Rin holds up their hands and spreads their fingers. ‘The red gloves are mine,’ they say. ‘They are warm, and Moss lets me choose what to do with them.’ Moss nods. ‘Ask Rin, rather than deciding for them.’ Rin points at the gray trim, remembering it from the pair. ‘I can tell mine from yours,’ they say to Moss."
     "Rin said the gloves are theirs and they choose where to keep them."
     :after #("hear-words")
     :pattern "ask ?thing about the red wool")

    (Beat "ask-width" "ask-width" tom.id
     "Tom holds his palms apart to show the width the cards used when they lay side by side. Then he puts one palm above the other. ‘The second way uses less width,’ he says. ‘I notice that when I have small things to set out. But if I need to see them all at once, I leave more room.’ He lets Rin compare his hands."
     "Tom explained why a stack can be useful."
     :after #("see-side")
     :pattern "ask ?thing about the width")

    (Beat "weight-tray" "weight-tray" pebble
     "You pick up the smooth pebble from the patch and set it on a bare corner of the tray. It clicks against the wood. Moss tips the tray a little and the pebble rolls a short way, so you settle it against the raised edge. ‘A good place to keep it,’ says Rin. It leaves the middle of the tray free for the game."
     "The pebble moved from the patch to the tray."
     :after #("hear-words")
     :reveal #(#(pebble tray))
     :pattern "settle the pebble with ?thing")

    (Beat "ask-game" "ask-game" rin.id
     "‘Call a color and I'll point,’ Rin says. ‘If I can't see it, I can ask to move the top card.’ Moss tries calling both colors at once. Rin puts up two fingers instead of pointing and gives them a quick smile. Tom says that sounds like a new game. ‘Maybe later,’ says Rin. ‘One color first, please.’"
     "Rin explained how they want to play."
     :after #("hear-rin")
     :pattern "ask ?thing about calling colors"))

  :rooms [road.id home.id]
  :closed [home.id]
  :cast {rin.id road.id moss.id road.id tom.id road.id}
  :props {gloves.id rin.id
          patch road.id tray road.id cloth road.id
          red-card patch gray-card patch arrow patch pebble patch}
  :local {patch (Entity "feature" "the clear patch" #("patch")
                   "A clear patch of paving beside the path.")
          tray (Entity "feature" "the wooden tray" #("tray")
                  "A shallow wooden tray with a raised edge.")
          cloth (Entity "feature" "the dry cloth" #("cloth")
                   "A small dry cloth beside the tray.")
          red-card (Entity "feature" "the red card" #("red card")
                      "A red paper card with a small crease at one corner.")
          gray-card (Entity "feature" "the gray card" #("gray card")
                       "A gray paper card, about the same size as the red one.")
          arrow (Entity "feature" "the paper arrow" #("arrow")
                  "A little paper arrow for pointing out a place.")
          pebble (Entity "feature" "the smooth pebble" #("pebble")
                   "A small smooth pebble.")}
  :fixtures [gloves.id patch tray cloth red-card gray-card arrow pebble]
  :open-holders {patch "on" tray "on" cloth "on" red-card "on"}
  :aliases {rin.id #("rin") moss.id #("moss") tom.id #("tom")
            gloves.id #("gloves")}
  :answers {"where are the cards" cards-place
            "where are rins gloves" glove-place
            "what did the cards show" card-test
            "what did rin choose" rin-choice
            "can rin see the gloves" glove-view
            "what did moss say" moss-words}
  :village v))

(setv common
 #("hear the words from moss"
   "hear the game from rin"
   "where are the cards"
   "set the first color with red card"
   "where are the cards"
   "set the second color with gray card"
   "where are the cards"
   "show the open pair to tom"
   "try the top card with gray card"
   "where are the cards"
   "compare the colors with rin"
   "where are rins gloves"
   "spread the gloves with rin"
   "where are rins gloves"))

(setv walkthroughs
 {"tray-end"
  (+ common
     #("choose the tray with rin"
       "where are rins gloves"
       "move the gloves to the tray with rin"
       "where are rins gloves"
       "point out the tray with arrow"
       "start the tray game with rin"))
  "pocket-end"
  (+ common
     #("choose the pocket with rin"
       "where are rins gloves"
       "tuck the gloves away with rin"
       "where are rins gloves"
       "point out the cloth with arrow"
       "start the pocket game with rin"))})

(setv optional-walkthroughs
 {"tray-end"
  (+ common
     #("ask moss about the short word"
       "ask rin about the red wool"
       "ask tom about the width"
       "settle the pebble with pebble"
       "ask rin about calling colors"
       "choose the tray with rin"
       "where are rins gloves"
       "move the gloves to the tray with rin"
       "where are rins gloves"
       "point out the tray with arrow"
       "start the tray game with rin"))
  "pocket-end"
  (+ common
     #("ask moss about the short word"
       "ask rin about the red wool"
       "ask tom about the width"
       "settle the pebble with pebble"
       "ask rin about calling colors"
       "choose the pocket with rin"
       "where are rins gloves"
       "tuck the gloves away with rin"
       "where are rins gloves"
       "point out the cloth with arrow"
       "start the pocket game with rin"))})
