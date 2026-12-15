"An interrupted message on Wren Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "ida-vale-pocket-tin")
      ida (v.fact "ida-vale")
      mei (v.fact "mei-vale")
      home (v.fact "four-wren-lane")
      road (v.fact "wren-lane")
      board (v.fact "alderbank-notice-board")
      rail "lost-word-rail"
      card "lost-word-card"
      rose "lost-word-rose-writing"
      brook "lost-word-brook-writing")

(assert (and (= (tin.one "owner") ida.id)
             (tin.allowed? "lend" ida.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "hue") "red")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (get ida.fields "pronouns") "she")
             (= (get mei.fields "pronouns") "she")))
(assert (and (= (get board.fields "access") "public")
             (= (board.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("ida-vale-pocket-tin" "ida-vale" "mei-vale"
                     "four-wren-lane" "wren-lane" "alderbank-notice-board"))

(defn tin-place [w]
  (at-item w tin.id))

(defn card-place [w]
  (at-item w card))

(defn heard [w]
  (cond
    (in "spot-error" w.story)
      "Mei heard Rose when Ida said Brook. They found the mistake before settling on a way to leave the reply."
    (in "write-error" w.story)
      "Mei heard Rose and wrote it on the card. Ida meant Brook."
    True
      "The cart made a clatter over Ida's words. Mei hasn't yet written what she thinks she heard."))

(defn card-words [w]
  (cond
    (in "correct-card" w.story) "The card says Brook Turn. Mei rubbed out Rose and wrote the new words."
    (in "write-error" w.story) "The card says Rose Bend. That's what Mei thought she heard, not the turn Ida meant."
    True "Mei hasn't written a turn on the card yet."))

(defn plan [w]
  (cond
    (in "choose-weight" w.story)
      "Ida and Mei chose to leave the card on the rail under Ida's tin."
    (in "choose-hand" w.story)
      "Mei chose to keep the card with her as a reminder."
    (in "compare-ways" w.story)
      "They have considered the rail and Mei's hand, but haven't chosen either."
    True
      "They haven't yet settled how to keep the reply."))

(defn reply-state [w]
  (cond
    (in "hand-reply" w.story)
      "Mei said yes to Brook Turn, with the card in her hand when she answered."
    (in "weight-reply" w.story)
      "Mei said yes to Brook Turn after reading the card under the tin."
    (in "read-correction" w.story)
      "Mei read Brook Turn aloud, but hasn't yet given Ida her answer."
    True
      "Ida hasn't yet received Mei's answer about Brook Turn."))

(setv story-type
 (connected-story
  "A Red Tin for a Lost Word"
  road.id
  "‘Brook—’ Ida calls, and a cart rattles past on Wren Lane. At the other side of the noisy stretch, Mei raises a hand and calls back, ‘Rose?’ Ida cups her ear. Mei has a small card and a pencil; Ida has brought her red pocket tin from home. The notice board stands nearby. Both are trying to arrange where to meet, but the turn between them has gone missing."
  "Help Ida and Mei recover the turn and get Mei's answer to Ida."
  {"weight-end" #("card-on-rail" "The corrected card is left on the rail under Ida's red tin.")
   "hand-end" #("card-with-mei" "Mei keeps the corrected card with her.")}
  #(
   (Beat "answer-ida" "answer-ida" ida.id
    "You call to Ida that the cart has gone by. She lowers her hand from her ear and gives you a quick smile. ‘I said Brook Turn. I want to meet Mei there, not send her the wrong way.’ Mei is still waiting across the lane, pencil ready. Ida asks you to see what Mei heard before anyone starts walking."
    "Ida asked the visitor to find out what Mei heard."
    :pattern "answer ida across the lane with ?thing")

   (Beat "write-error" "write-error" mei.id
    "You call to Mei, but another clatter covers the name. ‘Rose Bend, yes?’ she calls back. Before you can answer, she sets her card on the low rail and writes ROSE BEND in pencil. She stands back to show Ida. The card is on the rail, not in Mei's hand, and the dark words are easy to see from nearby."
    "Mei wrote the wrong turn and left the card on the rail."
    :after #("answer-ida")
    :reveal #(#(card rail) #(rose card))
    :pattern "watch ?thing write the turn")

   (Beat "spot-error" "spot-error" ida.id
    "You read the card aloud to Ida. ‘Oh, no. Brook, not Rose,’ she says, and points along the lane. Mei comes close enough to see Ida's face. ‘I thought I had it,’ she says. ‘I nearly went the other way.’ She looks at the card again, then at the pencil in her hand. Ida waits for her to put it right."
    "Ida and Mei discovered that the written turn was wrong."
    :after #("write-error")
    :pattern "read the turn to ?thing")

   (Beat "correct-card" "correct-card" mei.id
    "You hold the card steady on the rail while Mei rubs out ROSE BEND. The pencil leaves a faint gray patch. She writes BROOK TURN above it, slowly enough for you to follow each word. ‘There. Will you read it too?’ she asks. The card stays on the rail; Mei hasn't yet decided whether to leave it there."
    "Mei replaced the wrong turn with Brook Turn."
    :after #("spot-error")
    :reveal #(#(rose None) #(brook card))
    :pattern "steady the card for ?thing")

   (Beat "read-correction" "read-correction" mei.id
    "You read the new words back. Mei follows them with her finger and says, ‘Brook Turn. That's where Ida wants to meet.’ She calls the name toward Ida, who nods. ‘Now I know what she asked,’ Mei says. She hasn't answered yes yet; she wants to decide what to do with the card before she gives Ida a reply."
    "Mei read the corrected turn but has not yet answered Ida."
    :after #("correct-card")
    :pattern "read the correction with ?thing")

   (Beat "compare-ways" "compare-ways" ida.id
    "Ida looks at the card on the rail. ‘It could stay there where we can both see it. My tin would hold it down.’ Mei touches the edge of the paper. ‘Or I could keep it with me. Then I can read it on the way.’ Ida says the tin is hers and she can lend it for the rail if they choose that."
    "Ida and Mei considered putting a weight on the card or keeping it in Mei's hand."
    :after #("read-correction")
    :pattern "weigh the two ways with ?thing")

   (Beat "choose-weight" "choose-weight" ida.id
    "‘Let's leave the words where we can both see them,’ you suggest. Ida agrees to lend her tin as a weight, and Mei likes being able to point to the turn from either side of the lane. The choice hasn't moved anything: the card is still on the rail, and Ida still has her tin. She holds it out for you to set down."
    "Ida chose to lend her tin for the card; neither object moved yet."
    :after #("compare-ways") :group "card-choice"
    :pattern "choose the rail with ?thing")

   (Beat "set-tin" "set-tin" ida.id
    "Ida lends you her small red tin. Its round edge feels smooth in your hand. You set the actual tin on the edge of the card, leaving BROOK TURN clear. The card stays flat against the wooden rail. Ida watches the other edge lift once in the breeze and settle again. ‘That's the right amount of weight,’ she says."
    "The visitor set Ida's lent tin on the rail over the card's edge."
    :after #("choose-weight")
    :reveal #(#(tin.id rail))
    :pattern "set the tin with ?thing")

   (Beat "weight-reply" "weight-reply" mei.id
    "Mei steps back and reads the words beside the red tin. ‘Yes, Brook Turn. I'll meet you there, Ida!’ This time Ida hears the whole answer. She calls back, ‘Good. I heard yes.’ Mei laughs at the extra words, but gives a nod as well. Neither she nor Ida lifts the card or the tin from the rail."
    "Mei answered yes, and Ida heard her."
    :after #("set-tin")
    :pattern "send the rail reply with ?thing")

   (Beat "weight-end" "weight-end" ida.id
    "Ida stands beside you and looks at the red tin against the pale card. ‘I can see Brook from here,’ she says. ‘I'll collect my tin when we leave.’ Mei points at the same words from farther along the lane and gives Ida a wave. The paper and tin remain on the rail for this pause, with the turn still visible."
    "The corrected card and Ida's tin remain on the rail."
    :after #("weight-reply")
    :pattern "leave the weighted words with ?thing")

   (Beat "choose-hand" "choose-hand" mei.id
    "‘I'd rather have the words with me,’ Mei says. You agree to bring her the card, and Ida says she doesn't need to lend her tin for that. Mei holds out her hand, but the card is still on the rail. She wants to keep the reminder while she goes to the turn, rather than leave it for both of them to see."
    "Mei chose to keep the card; it has not moved yet."
    :after #("compare-ways") :group "card-choice"
    :pattern "choose the reminder with ?thing")

   (Beat "carry-card" "carry-card" mei.id
    "You lift the card from the rail and carry it to Mei. She takes it by one corner, looks down at BROOK TURN, and folds her fingers around it. The rail is bare where the card lay. Ida keeps her tin with her; there was no need to set it down. ‘I won't have to guess at the turn now,’ Mei says."
    "The visitor transferred the corrected card from the rail to Mei."
    :after #("choose-hand")
    :reveal #(#(card mei.id))
    :pattern "carry the card to ?thing")

   (Beat "hand-reply" "hand-reply" mei.id
    "Mei holds the card close and calls, ‘Yes, Ida, Brook Turn!’ Ida raises a hand. You repeat Mei's yes when a last rattle passes between them, and Ida answers, ‘I heard you both that time.’ Mei gives you a smile. She keeps the card in her hand instead of putting it back on the rail."
    "Mei answered yes and the visitor helped Ida hear it."
    :after #("carry-card")
    :pattern "carry the spoken reply from ?thing")

   (Beat "hand-end" "hand-end" ida.id
    "‘Brook Turn it is,’ Ida says. Mei lifts the corner of the card in answer, then closes her hand around it again. Ida smiles and keeps her red tin with her. The rail has no card on it now. When Mei starts toward the meeting place, she can take the written words with her instead of relying on the first call she heard."
    "Mei keeps the corrected card, while Ida keeps her tin."
    :after #("hand-reply")
    :pattern "finish the hand reply with ?thing")

   (Beat "tin-story" "tin-story" ida.id
    "Ida tells you that the little tin is hers. ‘It usually lives on a shelf at home. I brought it with me today because I like having a small place to keep things.’ She turns her hand over to show its size. ‘If I lend it, I want to know what it will be used for. It's light, but it's useful.’"
    "Ida described her tin and how she decides about lending it."
    :after #("answer-ida")
    :pattern "ask ?thing about her red tin")

   (Beat "first-hearing" "first-hearing" mei.id
    "‘I heard the end of a word and thought it was Rose,’ Mei says. ‘It seemed to fit, so I wrote it down.’ She presses her lips together, then gives a small laugh. ‘That was quick, but it wasn't much use. Next time I can't hear the whole name, I can ask for it again before I write.’"
    "Mei described how she guessed at the first turn."
    :after #("spot-error")
    :pattern "ask ?thing about the first word")

   (Beat "ida-voice" "ida-voice" ida.id
    "Ida touches the front of her neck. ‘I can call, but my voice doesn't always carry over a cart. I saw Mei lift her hand, and I thought perhaps she'd heard me.’ She looks along the lane. ‘A hand in the air can mean wait as well as yes. I should have waited to hear the name back before counting on it.’"
    "Ida explained what she saw during the first call."
    :after #("spot-error")
    :pattern "ask ?thing about the raised hand")

   (Beat "pencil-story" "pencil-story" mei.id
    "Mei shows you the end of her pencil. ‘The rubbing made a gray patch, but there was room above it for the new words.’ She makes a small writing movement in the air. ‘I'm glad you read them with me. A neat card with the wrong turn on it would still send me the wrong way.’ She puts the pencil back in her pocket."
    "Mei explained how she corrected the writing."
    :after #("correct-card")
    :pattern "ask ?thing about the pencil")

   (Beat "lane-story" "lane-story" ida.id
    "Ida points toward the notice board and the open lane beside it. ‘We started here because we could see each other. I didn't count on the cart coming just as I spoke.’ She gives a quick smile. ‘The lane can be quiet one moment and full of wheels the next. There was room for us to stop and ask, anyway.’"
    "Ida recalled why they were speaking on the lane."
    :after #("answer-ida")
    :pattern "ask ?thing about the lane")

   (Beat "reading-story" "reading-story" mei.id
    "‘When I read Brook aloud, Ida gave a nod,’ Mei says. ‘That told me we had the same name. It wasn't my answer about meeting her yet, though.’ She draws a little line in the air with her finger. ‘First I needed to know the place. Then I could say whether I would meet her there.’"
    "Mei separated reading the place from answering Ida."
    :after #("read-correction")
    :pattern "ask ?thing about reading aloud")

   (Beat "rail-story" "rail-story" ida.id
    "Ida runs a finger along a clear piece of the wooden rail. ‘There's room for a small card here. A breeze can lift a loose edge, though.’ She holds her hand above the wood without moving anything. ‘My tin is small enough to leave the words showing. Mei's hand would do a different job: it could take the words with her.’"
    "Ida described the rail and the two uses for the card."
    :after #("compare-ways")
    :pattern "ask ?thing about the rail")
  )
  :rooms [road.id]
  :cast {ida.id road.id mei.id road.id}
  :props {tin.id ida.id rail road.id card mei.id rose None brook None}
  :local {
    rail (Entity "feature" "the low rail" #("rail" "low rail")
      "A low wooden rail beside the lane has a flat upper edge.")
    card (Entity "feature" "the turn card" #("card" "turn card")
      "A small card with room for a turn to be written in pencil.")
    rose (Entity "feature" "the rose writing" #("rose writing")
      "The pencil words ROSE BEND.")
    brook (Entity "feature" "the brook writing" #("brook writing")
      "The pencil words BROOK TURN.")
  }
  :fixtures [tin.id rail card rose brook]
  :open-holders {rail "on" card "on"}
  :aliases {ida.id #("ida") mei.id #("mei") tin.id #("tin" "red tin" "pocket tin")}
  :answers {
    "where is idas tin" tin-place
    "where is the card" card-place
    "what did mei hear" heard
    "what does the card say" card-words
    "what is the plan" plan
    "what was meis reply" reply-state
  }
  :village v))

(setv common
 #("answer ida across the lane with ida"
   "what did mei hear"
   "watch mei write the turn"
   "where is the card"
   "read the turn to ida"
   "steady the card for mei"
   "what does the card say"
   "read the correction with mei"
   "weigh the two ways with ida"))

(setv walkthroughs
 {"weight-end"
  (+ common
   #("choose the rail with ida"
     "where is idas tin"
     "set the tin with ida"
     "where is idas tin"
     "send the rail reply with mei"
     "what was meis reply"
     "leave the weighted words with ida"))
  "hand-end"
  (+ common
   #("choose the reminder with mei"
     "what is the plan"
     "carry the card to mei"
     "where is the card"
     "carry the spoken reply from mei"
     "what was meis reply"
     "finish the hand reply with ida"))})

(setv optional-walkthroughs
 {"weight-end"
  (+ common
   #("ask ida about her red tin"
     "ask mei about the first word"
     "ask ida about the raised hand"
     "ask mei about the pencil"
     "ask ida about the lane"
     "ask mei about reading aloud"
     "ask ida about the rail"
     "choose the rail with ida"
     "set the tin with ida"
     "send the rail reply with mei"
     "leave the weighted words with ida"))
  "hand-end"
  (+ common
   #("choose the reminder with mei"
     "carry the card to mei"
     "carry the spoken reply from mei"
     "ask ida about her red tin"
     "ask mei about the first word"
     "ask ida about the raised hand"
     "ask mei about the pencil"
     "ask ida about the lane"
     "ask mei about reading aloud"
     "ask ida about the rail"
     "finish the hand reply with ida"))})
