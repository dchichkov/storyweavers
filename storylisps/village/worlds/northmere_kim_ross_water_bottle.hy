"An uncertain shape brings a rumor to Northmere Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "kim-ross-water-bottle")
      kim (v.fact "kim-ross")
      aled (v.fact "aled-pond")
      gita (v.fact "gita-sen")
      home (v.fact "northmere-29-northmere-lane")
      lane (v.fact "northmere-lane")
      turn (v.fact "mirror-turn")
      board "gray-shape-board"
      flap "gray-shape-flap"
      oval "gray-shape-oval"
      tray "gray-shape-tray"
      strip "gray-shape-strip"
      card "gray-shape-card")

(assert (and (= (bottle.one "owner") kim.id)
             (bottle.allowed? "shift" kim.id)))
(assert (= (bottle.attribute "base") "steel"))
(assert (and (= (get kim.fields "pronouns") "they")
             (= (get aled.fields "pronouns") "he")
             (= (get gita.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (in turn.id (lane.targets "joins"))
             (in gita.id (kim.targets "neighbor"))
             (in aled.id (kim.targets "neighbor"))))

(setv entry-room lane.id
      anchor-facts #("kim-ross-water-bottle" "kim-ross" "aled-pond"
                     "gita-sen" "northmere-29-northmere-lane"
                     "northmere-lane" "mirror-turn"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn rumor-state [w]
  (cond
    (in "gita-corrects" w.story)
    "Gita has said that she added the part about someone taking Kim's bottle. She did not see anyone take it."
    (in "hear-rumor" w.story)
    "Gita said that someone had taken Kim's bottle. She has not yet explained where that part came from."
    True
    "Gita has just said that someone took Kim's bottle. You have not yet asked her about it."))

(defn sight-state [w]
  (cond
    (in "aled-recalls" w.story)
    "Aled saw part of a gray oval near the locker earlier. It was gone when he looked again. He did not see who, if anyone, moved it."
    (in "aled-shape" w.story)
    "Aled has described a gray shape he saw near the locker. You have not yet asked what happened when he looked again."
    True
    "You have not yet heard Aled's account of the shape."))

(defn board-state [w]
  (setv cover (.get w.positions flap)
        bottle-at (.get w.positions bottle.id)
        card-at (.get w.positions card)
        strip-at (.get w.positions strip))
  (+ (if (= cover board)
       "The flap covers the card oval on the board."
       "The card oval is visible on the board.")
     (if (= bottle-at board) " Kim's bottle is on the board." "")
     (if (= card-at board) " The small card is on the board." "")
     (if (= strip-at board) " The paper strip is on the board." "")))

(defn plan-state [w]
  (cond
    (in "measure-end" w.story)
    "Kim has left the bottle on the board after the comparison."
    (in "words-end" w.story)
    "Kim has left the bottle on the tray, beside Gita's corrected card."
    (in "measure-choice" w.story)
    "Kim chose a comparison of shapes. The choice itself did not move the bottle."
    (in "words-choice" w.story)
    "Gita chose to make a correction in words. The choice itself did not move the bottle."
    (in "offer-plans" w.story)
    "Kim has offered a comparison, and Gita has offered a correction in words. Neither has been chosen."
    True
    "No plan has been chosen."))

(defn card-place [w]
  (if (is (.get w.positions card) None)
    "The small card has not been brought out."
    (at-item w card)))

(defn strip-place [w]
  (if (is (.get w.positions strip) None)
    "The paper strip has not been brought out."
    (at-item w strip)))

(setv story-type
  (connected-story
    "The Gray Shape at the Locker"
    lane.id
    "‘Someone took Kim's bottle!’ Gita calls across Northmere Lane. Kim stops beside a small board and tray, and Aled turns back, looking surprised. Gita says she heard about a gray shape near the locker. Kim's bottle was on their shelf when they last saw it. The three neighbors want to know how a shape became a story about a bottle."
    "Find out what each neighbor knows, then help them test the shape or put the words right."
    {"measure-end" #("shape-compared" "The bottle remains on Kim's board, and the paper strip rests on the tray.")
     "words-end" #("words-corrected" "The bottle and Gita's corrected card remain together on the tray.")}

    #((Beat "hear-rumor" "hear-rumor" gita.id
       "Gita's hand is still raised from her call. ‘Aled saw a gray thing by the locker, and then it was gone,’ she says. ‘I thought of Kim's bottle. I told Kim someone had taken it.’ Kim looks toward their own door. ‘That is a lot to make from a gray thing,’ they say, though their voice is more worried than sharp."
       "Gita connected Aled's sighting to Kim's bottle."
       :pattern "hear the story from ?thing")

      (Beat "aled-shape" "aled-shape" aled.id
       "Aled rubs his thumb along the edge of the board. ‘I saw a gray oval near the locker yesterday,’ he says quietly. ‘Part of it was covered. I couldn't see its top, and I didn't touch it.’ Gita looks at him. ‘I heard gray and thought bottle.’ Aled says he did not tell her whose thing it was."
       "Aled described the part of the shape he saw."
       :after #("hear-rumor")
       :pattern "trace the shape with ?thing")

      (Beat "lift-flap" "lift-flap" kim.id
       "Kim points to a flap of paper on the board. ‘There's a card shape under that. Will you lift the flap and hand it to me?’ You do. A small gray oval appears. Aled leans closer. ‘I saw only about that much of the thing by the locker, not this card. The rest could have been different.’ Kim folds the flap in their hand."
       "The flap is in Kim's hand; the card oval is visible."
       :after #("aled-shape")
       :reveal #(#(flap kim.id))
       :pattern "lift the flap with ?thing")

      (Beat "aled-recalls" "aled-recalls" aled.id
       "‘I went on, then looked back,’ Aled says. ‘The gray shape wasn't there. I didn't see anyone pick it up, and I didn't see where it went.’ He looks at the oval on the board, thinking. ‘I called it a shape because that was all I could make out. I shouldn't have let my words become more than that.’"
       "Aled did not see the shape move or know where it went."
       :after #("lift-flap")
       :pattern "follow the sighting with ?thing")

      (Beat "gita-corrects" "gita-corrects" gita.id
       "Gita presses her lips together. ‘I made the jump. I thought the gray thing was Kim's, and when Aled said it had gone, I said someone took it.’ She looks at Kim. ‘I'm sorry. I didn't see that happen.’ Kim nods, still watching her. ‘Thank you for saying which part was yours. I want to know about my bottle too.’"
       "Gita admitted that she added the claim about taking the bottle."
       :after #("aled-recalls")
       :pattern "untangle the story with ?thing")

      (Beat "fetch-bottle" "fetch-bottle" kim.id
       "Kim goes to their door and returns with their small gray bottle in hand. ‘It was on my shelf,’ they say. They turn it so Aled can see its plain side. The soft light catches the steel without a bright shine. Gita lets out a breath. Aled looks at the bottle, then at the card oval, but says nothing yet."
       "Kim brought their bottle from the shelf and holds it."
       :after #("gita-corrects")
       :reveal #(#(bottle.id kim.id))
       :pattern "invite ?thing to fetch the bottle")

      (Beat "offer-plans" "offer-plans" kim.id
       "Kim rests a hand near the board, keeping the bottle in the other. ‘We could compare this with the shape Aled remembers. I'm used to measuring things, though a memory isn't a measurement.’ Gita points to the empty tray. ‘Or I could write down what I should have said and show it to you both.’ Aled is willing to help with either."
       "Kim and Gita offered different ways to respond."
       :after #("fetch-bottle")
       :pattern "weigh the two ideas with ?thing")

      (Beat "measure-choice" "measure-choice" kim.id
       "‘Let's try the shapes,’ Kim says when you choose the comparison. ‘I can lay my bottle by the card and make a mark on a strip of paper. Aled can tell us whether that is more than he actually saw.’ They keep the bottle in their hand for now. Gita draws the tray a little closer with her eyes, waiting."
       "Kim chose a shape comparison; the bottle has not moved."
       :after #("offer-plans") :group "response-choice"
       :pattern "choose the shape test with ?thing")

      (Beat "board-bottle" "board-bottle" kim.id
       "Kim sets their bottle on the board beside the gray card oval. Its round edge touches the wood with a soft sound. They keep a hand close until it is steady, then let go. The bottle is whole and plain, while the card is only a flat stand in. Aled bends down for a better view of both."
       "Kim placed their bottle on the board."
       :after #("measure-choice")
       :reveal #(#(bottle.id board))
       :pattern "set out the bottle with ?thing")

      (Beat "mark-strip" "mark-strip" kim.id
       "Kim brings out a strip of paper and lays it beside the bottle. You hold one end while they mark the other. Then Kim slides the strip beside the card oval. ‘These aren't the same length,’ they say. Aled nods, but holds up a finger. ‘That card is our stand in. It isn't the thing I saw yesterday.’"
       "Kim marked a paper strip and placed it on the board."
       :after #("board-bottle")
       :reveal #(#(strip board))
       :pattern "mark a length with ?thing")

      (Beat "compare-memory" "compare-memory" aled.id
       "Aled looks from the strip to the bottle. ‘I couldn't have measured what I saw,’ he says. ‘The cover hid too much, and I was already walking on.’ You move the strip onto the tray at Kim's request, leaving the bottle and the oval apart on the board. Gita says, ‘So a good measurement here can't give you a measurement from there.’"
       "The strip is on the tray; Aled cannot size the earlier object."
       :after #("mark-strip")
       :reveal #(#(strip tray))
       :pattern "compare the memory with ?thing")

      (Beat "measure-end" "measure-end" gita.id
       "Gita looks down at the bottle and the small oval. ‘I can see the difference between these two. I can't see yesterday's thing at all.’ Kim smiles. ‘That's enough for me.’ Aled taps the empty end of the board, not the bottle. ‘Next time I'll say exactly how little I saw.’ Kim leaves the bottle on the board for the moment."
       "The bottle remains on the board after the comparison."
       :after #("compare-memory")
       :pattern "finish the shape test with ?thing")

      (Beat "words-choice" "words-choice" gita.id
       "‘Let's get the words right,’ Gita says when you choose her idea. ‘I want Kim to hear them, and I want something I can use if I meet anyone else I told.’ She reaches toward her pocket but does not bring anything out yet. Kim still holds the bottle. Aled offers to listen for anything the words claim he saw."
       "Gita chose a correction in words; the bottle has not moved."
       :after #("offer-plans") :group "response-choice"
       :pattern "choose the word test with ?thing")

      (Beat "tray-bottle" "tray-bottle" kim.id
       "Kim puts the bottle on the tray so their hands are free. The oval base settles with a quiet tap. ‘There. Now I can hold the card steady if the wind comes up.’ Gita smiles at the offer and brings her hand out of her pocket. Aled stands on the other side of the tray, ready to hear her."
       "Kim placed their bottle on the tray."
       :after #("words-choice")
       :reveal #(#(bottle.id tray))
       :pattern "set the tray with ?thing")

      (Beat "draft-card" "draft-card" gita.id
       "Gita brings out a small card. At your suggestion she writes, ‘I said Kim's bottle was taken. I didn't see that.’ Kim holds the card against the board while Gita makes the last mark, then leaves it there. ‘I nearly wrote that nobody took anything,’ she says. Aled shakes his head. ‘I don't know that either.’"
       "Gita wrote her first correction and left the card on the board."
       :after #("tray-bottle")
       :reveal #(#(card board))
       :pattern "draft the correction with ?thing")

      (Beat "read-card" "read-card" aled.id
       "You read the card aloud. Aled listens, then says, ‘Please add that I saw part of a gray shape, not a bottle I could name.’ Gita makes room below her first words and writes his account. She does not cross out her own mistake. Kim watches the little letters take shape. ‘That sounds like both of you,’ they say."
       "Gita added the limit of Aled's sighting to her card."
       :after #("draft-card")
       :pattern "read the correction to ?thing")

      (Beat "words-end" "words-end" gita.id
       "Gita reads the card once more, then places it on the tray beside Kim's bottle. ‘I'll use these words when I see the people I told,’ she says. Kim turns the bottle so it does not cover the writing. Aled gives Gita a quick smile. The card and bottle stay side by side while the three neighbors stand in the soft afternoon light."
       "The corrected card and Kim's bottle are on the tray."
       :after #("read-card")
       :reveal #(#(card tray))
       :pattern "finish the word test with ?thing")

      (Beat "aled-distance" "aled-distance" aled.id
       "Aled shows you the width of the covered part with his hands, then stops. ‘No, I can't be exact now. I was walking, and I only looked at it briefly.’ He holds his hands apart instead of making a number with his fingers. ‘I remember the color and the curve. I didn't see a name, a top, or a hand near it.’"
       "Aled explained the limits of his earlier glance."
       :after #("aled-recalls")
       :pattern "ask ?thing about the glance")

      (Beat "gita-worry" "gita-worry" gita.id
       "‘Kim is my neighbor,’ Gita says. ‘I didn't want them to come out and find something missing without a word from me.’ She rubs a thumb over her palm. ‘I wanted to help quickly, but I made my guess sound like a fact.’ She looks at Kim. ‘I can still help by telling people what I actually know.’"
       "Gita explained why she spoke quickly."
       :after #("gita-corrects")
       :pattern "ask ?thing about speaking quickly")

      (Beat "kim-bottle" "kim-bottle" kim.id
       "Kim describes their bottle with a turn of their hands. ‘It's small and gray, with a plain face. I use it for a drink, and I keep it on my shelf at home.’ They smile a little. ‘There can be more than one gray thing near a locker. A familiar color isn't a name, even when it makes me think of mine.’"
       "Kim described their own bottle and where they keep it."
       :after #("gita-corrects")
       :pattern "ask ?thing about their bottle")

      (Beat "kim-work" "kim-work" kim.id
       "Kim runs a finger along the edge of the board. ‘When I turn a piece of wood, I measure the piece in front of me. I don't measure a gap I can't see and call the number certain.’ They glance at Aled. ‘A good look can still leave a question. We don't need to make you remember a size you didn't see.’"
       "Kim explained how their work shapes the comparison."
       :after #("aled-recalls")
       :pattern "ask ?thing about measuring"))

    :rooms [lane.id turn.id home.id]
    :closed [home.id]
    :cast {kim.id lane.id aled.id lane.id gita.id lane.id}
    :props {bottle.id home.id
            board lane.id flap board oval board tray lane.id
            strip None card None}
    :local {board (Entity "feature" "the small board" #("board")
                    "A small wooden board with room for a few things.")
            flap (Entity "feature" "the paper flap" #("flap")
                   "A plain flap of paper.")
            oval (Entity "feature" "the card oval" #("oval")
                   "A small gray oval cut from card. It is a stand in, not the thing Aled saw.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A shallow tray beside the board.")
            strip (Entity "feature" "the paper strip" #("strip")
                    "A narrow strip of paper.")
            card (Entity "feature" "the small card" #("card")
                   "A small card with room for writing.")}
    :fixtures [bottle.id board flap oval tray strip card]
    :open-holders {board "on" tray "on"}
    :holder-covers {board flap}
    :aliases {kim.id #("kim") aled.id #("aled") gita.id #("gita")
              bottle.id #("bottle")}
    :answers {"where is kims bottle" bottle-place
              "what did gita say" rumor-state
              "what did aled see" sight-state
              "what is visible on the board" board-state
              "what plan was chosen" plan-state
              "where is the card" card-place
              "where is the strip" strip-place}
    :village v))

(setv common
  #("hear the story from gita"
    "trace the shape with aled"
    "what is visible on the board"
    "lift the flap with kim"
    "what is visible on the board"
    "follow the sighting with aled"
    "untangle the story with gita"
    "where is kims bottle"
    "invite kim to fetch the bottle"
    "where is kims bottle"
    "weigh the two ideas with kim"))

(setv measure-route
  #("choose the shape test with kim"
    "where is kims bottle"
    "set out the bottle with kim"
    "where is kims bottle"
    "where is the strip"
    "mark a length with kim"
    "where is the strip"
    "where is the strip"
    "compare the memory with aled"
    "where is the strip"
    "finish the shape test with gita"))

(setv words-route
  #("choose the word test with gita"
    "where is kims bottle"
    "set the tray with kim"
    "where is kims bottle"
    "where is the card"
    "draft the correction with gita"
    "where is the card"
    "read the correction to aled"
    "where is the card"
    "finish the word test with gita"
    "where is the card"))

(setv walkthroughs
  {"measure-end" (+ common measure-route)
   "words-end" (+ common words-route)})

(setv longer
  #("ask aled about the glance"
    "ask gita about speaking quickly"
    "ask kim about their bottle"
    "ask kim about measuring"
    "go to mirror turn"
    "go to northmere lane"))

(setv optional-walkthroughs
  {"measure-end" (+ common longer measure-route)
   "words-end" (+ common longer words-route)})
