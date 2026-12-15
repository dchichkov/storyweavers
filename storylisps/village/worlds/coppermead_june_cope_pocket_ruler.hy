"June, Lew, Selma, and a king with a paper crown."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "june-cope-pocket-ruler")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green")
      june-pronouns (get june.fields "pronouns")
      lew-pronouns (get lew.fields "pronouns")
      selma-pronouns (get selma.fields "pronouns")
      street-access (street.attribute "access")
      stage "crown-tale-stage"
      crown "crown-tale-crown"
      patch "crown-tale-patch"
      gap "crown-tale-gap"
      hill "crown-tale-hill"
      puddle "crown-tale-puddle")

(assert (= (ruler.one "owner") june.id))
(assert (and (ruler.allowed? "lend" june.id)
             (ruler.allowed? "shift" june.id)))
(assert (and (= (ruler.attribute "base") "wood")
             (= (get ruler.fields "use") "measure")))
(assert (and (= june-pronouns "she") (= lew-pronouns "he")
             (= selma-pronouns "she")))
(assert (and (= street-access "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (in "copper-way" (street.targets "joins"))
             (in selma.id (june.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("june-cope-pocket-ruler" "june-cope" "lew-cope"
                     "selma-kaur" "coppermead-23-bell-green"
                     "bell-green" "copper-way"))

(defn ruler-place [w]
  (at-item w ruler.id))

(defn crown-place [w]
  (at-item w crown))

(defn crown-trouble [w]
  (cond
    (in "crown-wet" w.story)
      "Lew's paper crown slipped into the little puddle. It is wet."
    (in "crown-high" w.story)
      "The crown rests on the ruler on the little hill."
    (in "free-crown" w.story)
      "You freed the crown from the board. It came away with a bent point."
    (in "try-crown" w.story)
      "You pulled, but a point caught in the board. The crown stayed where it was."
    True
      "Lew's paper crown is on the board. He has not tried to move it yet."))

(defn tale-state [w]
  (cond
    (in "hill-end" w.story)
      "The king has a high seat, and the crown stays dry."
    (in "bridge-end" w.story)
      "The king gets across, but his crown falls into the water."
    (in "crown-wet" w.story)
      "The king has crossed. His paper crown did not stay on the bridge."
    (in "crown-high" w.story)
      "The king has a high seat. Selma has not yet finished the story."
    (in "middle" w.story)
      "King Bun wants his dinner, but there is water in his way."
    (in "begin-tale" w.story)
      "Lew has begun a story about King Bun and a very small dinner."
    True
      "Lew has a paper crown, but he has not begun the story."))

(defn choice-state [w]
  (cond
    (in "choose-bridge" w.story)
      "You chose a bridge for the king. The choice itself did not move the ruler."
    (in "choose-hill" w.story)
      "You chose a high seat for the king. The choice itself did not move the ruler."
    (in "weigh-endings" w.story)
      "You can choose a bridge or a high seat. Neither has been made yet."
    True
      "You have not chosen an ending."))

(defn cost-state [w]
  (cond
    (in "crown-wet" w.story)
      "The crossing cost the king his dry paper crown. Lew did not expect it to fall."
    (in "crown-high" w.story)
      "The crown is dry. The king has a fine seat, but his dinner is still across the water."
    (in "choose-bridge" w.story)
      "Lew hopes the crown will cross with the king. It has not crossed yet."
    (in "choose-hill" w.story)
      "The king can have a high seat, but it will not bring his dinner across."
    True
      "The king has not paid for either ending yet."))

(setv story-type
  (connected-story
    "King Bun and June's Ruler"
    street.id
    "‘The king is stuck!’ Lew calls out on Bell Green. His paper crown will not come off a little board, and the king himself is only a voice. June has brought her pocket ruler outside; Selma has stopped to listen. Lew wants a great story, Selma wants an ending she can't guess, and June wants her ruler back when the play is over."
    "Free the crown, hear the story, and give King Bun an ending with June's ruler."
    {"bridge-end" #("the-wet-crown"
                    "The little bridge remains in place. The king's paper crown is wet, and Lew has a new voice for a king with no crown.")
     "hill-end" #("the-high-seat"
                  "The ruler and dry crown remain on the little hill. King Bun still has his dinner to fetch.")}
    #(
      (Beat "try-crown" "test-crown" lew.id
        "Lew gives you a bow. ‘Please rescue the king's crown. He can't begin without it.’ You tug a paper point. Nothing comes away: the point is caught in a seam of the board. Lew tries his king's voice. ‘I command my hat to move!’ It doesn't. June's quiet laugh makes him bow again, this time to the board."
        "A paper point caught in the board stopped your first attempt."
        :pattern "test the crown with ?thing")

      (Beat "free-crown" "free-crown" lew.id
        "You hold the board while Lew eases the caught point back through the seam. He slides the crown onto a dry patch of the board. One point is bent, but the little paper ring is whole. ‘A mark from the contest,’ he says. Selma leans close. ‘Your king has had a contest with a board and nearly lost.’ Lew gives the board a careful look."
        "Lew freed the crown and placed it on the dry patch."
        :after #("try-crown")
        :reveal #(#(crown patch))
        :pattern "free the crown with ?thing")

      (Beat "begin-tale" "begin-tale" lew.id
        "Lew puts on a deep voice. ‘King Bun sat down to a great dinner. There was one pea.’ He changes to a thin voice. ‘A whole pea?’ June asks, ‘Was he hungry?’ ‘Very,’ says Lew. ‘He had eaten the rest of his dinner while waiting for the pea to cool.’ Selma laughs, then asks where the crown comes in."
        "Lew began the story of King Bun and his dinner."
        :after #("free-crown")
        :pattern "hear the king from ?thing")

      (Beat "invite-selma" "invite-ending" selma.id
        "Selma taps the edge of the board. ‘Don't tell me the ending yet. Let our visitor make one.’ Lew opens his mouth, then shuts it with a little click. She smiles. ‘You can still do the voices. I want to see what happens when someone else has the last word.’ June offers to help if the story needs a real thing."
        "Selma invited the visitor to change the ending."
        :after #("begin-tale")
        :pattern "invite an ending from ?thing")

      (Beat "borrow-ruler" "borrow-ruler" june.id
        "June takes her green pocket ruler from her pocket. Its smooth wooden edge catches a little light. ‘I brought it to measure something, but you may borrow it for the story,’ she says. She puts it in your hand. ‘Please leave it where I can find it afterward.’ Lew looks at the ruler. ‘That is a very long pea.’"
        "June lent her own ruler to the visitor."
        :after #("invite-selma")
        :reveal #(#(ruler.id "pack"))
        :pattern "borrow the ruler from ?thing")

      (Beat "measure-gap" "measure-gap" june.id
        "You hold the ruler over the little gap in the board. June looks along its edge with you. It reaches across, though there isn't much room on either side. ‘Long enough for a bridge,’ she says, ‘but it has a round edge. A paper crown might not sit still on it.’ Lew narrows his eyes. ‘My king has excellent balance.’"
        "You compared the ruler with the gap."
        :after #("borrow-ruler")
        :carry #(ruler.id)
        :pattern "measure the gap with ?thing")

      (Beat "middle" "tell-middle" lew.id
        "Lew points across the board. ‘The pea was on the far side of a stream. The king was on this side, with a spoon and no boat.’ He makes a small splash sound. ‘He asked the stream to move. It said no.’ Selma asks how he knows what a stream sounds like. ‘This one sounds like me,’ Lew says."
        "Lew put a stream between King Bun and his pea."
        :after #("measure-gap")
        :pattern "hear the stream from ?thing")

      (Beat "weigh-endings" "weigh-endings" selma.id
        "Selma points first to the gap, then to a little raised part of the board. ‘A bridge could get him to dinner. Or give him a high seat and let him call for it.’ Lew likes the bridge. June likes the sound of a king calling for one pea. Selma turns to you. ‘Which story shall we make?’"
        "Selma offered the visitor two different endings."
        :after #("middle")
        :pattern "weigh the endings with ?thing")

      (Beat "choose-bridge" "choose-bridge" selma.id
        "You ask for the bridge ending. Selma gives King Bun a very small bow. ‘Then he'll have to cross for his own dinner.’ Lew grins and makes a sound like a band walking and playing for a king, with only one member. June waits for you to place the ruler. The choice has changed the story, but the things on the board have not moved."
        "The visitor chose the bridge ending."
        :after #("weigh-endings")
        :group "tale-ending"
        :pattern "choose the bridge with ?thing")

      (Beat "lay-bridge" "lay-bridge" june.id
        "You lay June's ruler across the gap, with an end on each side. Its green face makes a narrow bridge. June watches the ends settle and keeps her hands close without taking it from you. Lew gives the king a quick walking sound. ‘Not yet,’ says Selma. ‘He hasn't put his crown on.’ Lew looks at the paper ring."
        "The visitor placed June's ruler across the gap."
        :after #("choose-bridge")
        :carry #(ruler.id)
        :reveal #(#(ruler.id gap))
        :pattern "lay the bridge with ?thing")

      (Beat "crown-wet" "cross-crown" lew.id
        "At your suggestion Lew sends the paper crown across as the king. He thinks it will balance on the ruler. It tips at the round edge, slips off, and lands in the little puddle below. ‘My hat!’ cries the king. Lew lifts his hand, then stops: the paper is already wet. Selma's laugh is warm, and Lew joins in."
        "Lew's crown fell from the ruler into the puddle."
        :after #("lay-bridge")
        :reveal #(#(crown puddle))
        :pattern "send the crown across with ?thing")

      (Beat "bridge-end" "finish-bridge" selma.id
        "Selma gives the king a low, strong voice. ‘I crossed for my dinner, and my dinner cost me my best hat.’ Lew answers in his thin pea voice, ‘You could eat me with your hair wet.’ June has to turn away to laugh. The ruler stays across the gap; the wet paper crown stays in the puddle for now."
        "King Bun crossed, but his paper crown got wet."
        :after #("crown-wet")
        :pattern "finish the bridge tale with ?thing")

      (Beat "choose-hill" "choose-hill" selma.id
        "You ask for the high seat. Selma gives King Bun a very small bow. ‘Then his dinner will have to come to him.’ Lew makes a loud toot and waits for someone to make another. June gives one quiet toot. The ruler is still yours to hold; nobody has put it on the little hill just by choosing this ending."
        "The visitor chose the high-seat ending."
        :after #("weigh-endings")
        :group "tale-ending"
        :pattern "choose the high seat with ?thing")

      (Beat "raise-seat" "raise-seat" june.id
        "You lay June's ruler on the raised part of the board. Its green face makes a long, narrow seat above the gap. June presses the board lightly while you settle the ruler, then takes her hand away. ‘A king could sit there,’ she says. Lew tries the royal voice again. ‘A king could lie down there after dinner.’"
        "The visitor placed June's ruler on the little hill."
        :after #("choose-hill")
        :carry #(ruler.id)
        :reveal #(#(ruler.id hill))
        :pattern "raise the seat with ?thing")

      (Beat "crown-high" "seat-crown" lew.id
        "You ask Lew to give the king his high seat. He lifts the paper crown from the dry patch and sets it on the ruler. The bent point makes it lean, which gives the king an air of great interest in his own feet. Selma gives a bow. ‘Your dinner is still across the water, King Bun.’ ‘Then bring me a longer spoon!’"
        "Lew placed the paper crown on the ruler."
        :after #("raise-seat")
        :reveal #(#(crown ruler.id))
        :pattern "seat the crown with ?thing")

      (Beat "hill-end" "finish-hill" selma.id
        "Selma makes a small bow to the crown. ‘The king called for a longer spoon. The spoon called for a longer arm. The arm asked for the rest of the person.’ Lew laughs so hard that June has to supply the last word for the king: ‘Dinner!’ The ruler remains on the hill, with the dry crown resting on it."
        "King Bun got a high seat but not yet his dinner."
        :after #("crown-high")
        :pattern "finish the high tale with ?thing")

      (Beat "crown-memory" "recall-crown" lew.id
        "Lew shows you the shape he cut for the crown by drawing points in the air. ‘I thought a king needed three or more. Then one got caught, and I thought he might have to be a king with two.’ He makes a face. ‘That would have been a very short contest.’ June says the board was hard to beat."
        "Lew described making the paper crown."
        :after #("free-crown")
        :pattern "ask ?thing about the paper points")

      (Beat "ruler-memory" "describe-ruler" june.id
        "June traces an oval in the air with one finger. ‘It's wood, and the edge is round. I use it to measure; I didn't buy it for a king.’ She smiles at Lew. ‘Still, I'm glad I brought it.’ Lew asks whether a ruler can rule a land. ‘This one can help you measure one,’ June says."
        "June described her wooden measuring ruler."
        :after #("borrow-ruler")
        :pattern "ask ?thing about her ruler")

      (Beat "king-memory" "discuss-king" selma.id
        "‘King Bun thinks a small dinner ought to come with a large show,’ Selma says. ‘I like him, but I wouldn't want to cook for him.’ Lew says the cook only had to make one pea. ‘Yes,’ Selma replies, ‘and listen to a speech about it afterward.’ She gives you a quick smile, as if she has heard that speech."
        "Selma gave her view of the king."
        :after #("begin-tale")
        :pattern "ask ?thing about the king")

      (Beat "voice-memory" "practice-voices" lew.id
        "Lew tries the king's deep voice again, then changes to the thin voice of the pea. ‘Please don't eat me until I'm cool.’ He adds a third voice, so quiet you lean toward him. ‘I'm the spoon,’ he says. ‘I have nothing to say.’ Selma claps for the silent spoon. Lew looks pleased with the noise."
        "Lew practiced three voices for the story."
        :after #("begin-tale")
        :pattern "practice the voices with ?thing")

      (Beat "gap-memory" "recall-measure" june.id
        "June holds her hands apart to show the gap you measured together. ‘The ruler reaches across, but the edge is round,’ she says. ‘That tells us something about the bridge, not everything about what a paper crown will do.’ Lew says a king should be able to balance. June looks at him. ‘Have you asked this king?’"
        "June recalled what the measurement showed."
        :after #("measure-gap")
        :pattern "ask ?thing about the measurement")
      )
    :rooms [street.id "copper-way" home.id]
    :closed [home.id]
    :cast {june.id street.id lew.id street.id selma.id street.id}
    :props {ruler.id june.id
            stage street.id
            crown stage
            patch stage
            gap stage
            hill stage
            puddle stage}
    :local {stage (Entity "feature" "the story board" #("board")
                    "A small board for Lew's story, with a seam and a raised part.")
            crown (Entity "feature" "the paper crown" #("crown")
                    "A little ring of paper with points cut along one edge.")
            patch (Entity "feature" "the dry patch" #("patch")
                    "A dry part of the story board.")
            gap (Entity "feature" "the little gap" #("gap")
                    "A narrow gap in the story board.")
            hill (Entity "feature" "the little hill" #("hill")
                    "A raised part of the story board.")
            puddle (Entity "feature" "the little puddle" #("puddle")
                    "A shallow puddle below the gap in the story board.")}
    :details {ruler.id "June's green wooden pocket ruler has a round edge."}
    :aliases {june.id #("june")
              lew.id #("lew")
              selma.id #("selma")
              ruler.id #("ruler" "pocket ruler")}
    :fixtures [stage crown patch gap hill puddle]
    :open-holders {stage "on" patch "on" gap "on" hill "on"
                   puddle "in" ruler.id "on"}
    :answers {"where is the ruler" ruler-place
              "where is the crown" crown-place
              "what happened to the crown" crown-trouble
              "what is happening in the story" tale-state
              "which ending did i choose" choice-state
              "what does the ending cost" cost-state}
    :village v))

(setv common
  #("test the crown with lew"
    "what happened to the crown"
    "where is the crown"
    "free the crown with lew"
    "where is the crown"
    "what happened to the crown"
    "hear the king from lew"
    "invite an ending from selma"
    "where is the ruler"
    "borrow the ruler from june"
    "where is the ruler"
    "measure the gap with june"
    "hear the stream from lew"
    "weigh the endings with selma"))

(setv bridge-route
  #("choose the bridge with selma"
    "which ending did i choose"
    "where is the ruler"
    "lay the bridge with june"
    "where is the ruler"
    "where is the crown"
    "send the crown across with lew"
    "where is the crown"
    "what does the ending cost"
    "finish the bridge tale with selma"))

(setv hill-route
  #("choose the high seat with selma"
    "which ending did i choose"
    "where is the ruler"
    "raise the seat with june"
    "where is the ruler"
    "where is the crown"
    "seat the crown with lew"
    "where is the crown"
    "what does the ending cost"
    "finish the high tale with selma"))

(setv extra-talk
  #("ask lew about the paper points"
    "ask june about her ruler"
    "ask selma about the king"
    "practice the voices with lew"
    "ask june about the measurement"))

(setv walkthroughs
  {"bridge-end" (+ common bridge-route)
   "hill-end" (+ common hill-route)})

(setv optional-walkthroughs
  {"bridge-end" (+ common extra-talk bridge-route)
   "hill-end" (+ common extra-talk hill-route)})
