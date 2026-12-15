"An audience changes the end of a story on Church Spinney."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      alda (v.fact "alda-daw")
      em (v.fact "em-daw")
      ivo (v.fact "ivo-daw")
      home (v.fact "dovecote-23-church-spinney")
      street (v.fact "church-spinney"))

(assert (= (get alda.fields "pronouns") "she"))
(assert (= (get em.fields "pronouns") "they"))
(assert (in alda.id (em.targets "child")))
(assert (in alda.id (ivo.targets "sibling")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("alda-daw" "em-daw" "ivo-daw"
                     "dovecote-23-church-spinney" "church-spinney")
      hat "daw-story-paper-hat"
      tray "daw-story-tray"
      ground "daw-story-paving"
      cloth "daw-story-blue-cloth"
      chair "daw-story-cardboard-chair")

(defn hat-place [w]
  (at-item w hat))

(defn hat-shape [w]
  (cond
    (in "fold-boat" w.story)
      "The yellow paper has been folded into a boat. Its old hat crease is still visible along one side. The boat is not only an idea in Ivo's story: you folded the paper and set it on the blue cloth."
    (in "stand-crown" w.story)
      "The yellow paper stands as a tall crown on the cardboard chair. Its old hat crease runs across the front. You stood the paper up yourself; the crown in Ivo's story takes its shape from that choice."
    (in "choose-boat" w.story)
      "The paper is still a hat. You have chosen a boat ending, but you have not folded the paper into a boat or moved it to the cloth yet."
    (in "choose-crown" w.story)
      "The paper is still a hat. You have chosen a crown ending, but you have not stood the paper on the chair yet."
    (in "tip" w.story)
      "The paper is still a hat, though the fall has bent one corner. Its long crease catches the light. It has not yet been made into either of the things Ivo imagines."
    True
      "It is a yellow paper hat with a long crease and a bent point. Ivo has balanced it on the tray for his story; the paper has not yet fallen."))

(defn story-so-far [w]
  (cond
    (in "boat-end" w.story)
      "Ivo's goose used the paper boat to carry the mayor across an imaginary puddle. Alda had the last sound: a small splash made with her hand beside the cloth. The paper boat remains where you set it."
    (in "crown-end" w.story)
      "Ivo's goose gave the mayor's empty chair to the paper crown. The mayor sat beside it rather than under it, and Alda gave a low laugh. The paper crown remains where you stood it."
    (in "boat-scene" w.story)
      "The goose has pushed the paper boat into the imaginary puddle with the mayor aboard. Ivo has not yet told the last part. The paper itself is on the blue cloth, not in water."
    (in "crown-scene" w.story)
      "The goose has given the paper crown the mayor's imaginary chair. Ivo has not yet told the last part. The actual paper stands on the little cardboard chair."
    (or (in "fold-boat" w.story) (in "stand-crown" w.story))
      "The paper is ready for the ending you chose. Ivo has reached the moment when the mayor finds the goose, but he has not yet told what the goose does with the paper."
    (in "middle" w.story)
      "A goose has taken the mayor's hat for a boat. The mayor is waiting beside a very small imaginary puddle. Ivo has stopped before the ending so that you can decide what the paper becomes."
    (in "begin" w.story)
      "Ivo has told of a mayor with a hat and a goose with an interest in it. He has not yet reached the puddle or offered the two endings."
    True
      "Ivo has a paper hat and wants to tell Alda a story with it. He has not begun the story of the mayor and the goose yet."))

(defn choice-state [w]
  (cond
    (in "fold-boat" w.story)
      "You chose a boat and folded the paper. It is on the blue cloth; the cardboard chair has no paper on it."
    (in "stand-crown" w.story)
      "You chose a crown and stood the paper on the cardboard chair; the blue cloth has no paper on it."
    (in "choose-boat" w.story)
      "You chose a boat. That choice has not moved or folded the hat; it is still on the paving."
    (in "choose-crown" w.story)
      "You chose a crown. That choice has not moved or stood up the hat; it is still on the paving."
    (in "middle" w.story)
      "Ivo has offered a boat or a crown. You have not chosen either ending, and the paper remains on the paving."
    True
      "No ending has been chosen. Ivo wants his listener to have a hand in the story, but he has not yet offered the two endings."))

(defn fall-state [w]
  (cond
    (in "tip" w.story)
      "Earlier, Ivo tapped the tray to make a drumbeat. The tray tilted and the paper hat fell onto the paving. He had expected it to stay balanced. That was a real fall, separate from anything the goose does in the story."
    True
      "The hat has not fallen. Ivo is about to use the tray for a drumbeat, and the paper is balanced near its edge."))

(defn alda-state [w]
  (cond
    (in "boat-end" w.story)
      "Alda watched the paper boat and made a little splash sound beside the cloth. Earlier, after the hat fell, she pointed at it; that earlier point did not move the hat."
    (in "crown-end" w.story)
      "Alda looked at the paper crown and gave a low laugh when Ivo put the mayor beside the chair. Earlier, after the hat fell, she pointed at it; that earlier point did not move the hat."
    (in "notice" w.story)
      "Alda pointed toward the fallen hat and made a low sound. Em noticed her looking. She can watch the paper from beside Em; her earlier point was not a request that anyone take it away."
    (in "tip" w.story)
      "Alda has watched the hat fall. You have not yet paused with her to notice where she is pointing."
    True
      "Alda is beside Em, looking toward Ivo and the yellow paper. The story has not started. Em stays close while she watches."))

(defn people-want [w]
  (cond
    (or (in "boat-end" w.story) (in "crown-end" w.story))
      "Ivo wanted a listener to change his ending, and you did. Em wanted to give Alda time to watch without hurrying her. Alda followed the paper and answered in her own small way."
    (in "middle" w.story)
      "Ivo wants you to make the ending different with the paper, not merely call one out. Em wants Alda to have time to watch. Alda is interested in the bright paper and the sounds around it."
    True
      "Ivo wants to make Alda laugh with a story. Em wants a quiet bit of time in which Alda can watch at her own pace. Alda is looking at the yellow paper; nobody needs to speak for her."))

(defn supports-state [w]
  (cond
    (in "fold-boat" w.story)
      "The blue cloth is the imaginary puddle, and the folded paper rests on it. The cardboard chair is still beside it, empty. Em brought both supports out for this little play."
    (in "stand-crown" w.story)
      "The cardboard chair holds the paper crown. The blue cloth beside it is empty and can still stand for an imaginary puddle. Em brought both supports out for this little play."
    True
      "The blue cloth can stand for a puddle, and the small cardboard chair can stand for the mayor's chair. Both are on the public paving. Neither has the paper on it yet."))

(defn goose-state [w]
  (cond
    (or (in "boat-scene" w.story) (in "boat-end" w.story))
      "In Ivo's story the goose first mistakes the mayor's hat for a boat, then uses the boat you made. There is no actual goose on Church Spinney; Ivo makes its voice by speaking through his teeth."
    (or (in "crown-scene" w.story) (in "crown-end" w.story))
      "In Ivo's story the goose first mistakes the mayor's hat for a boat, then gives the mayor's chair to the crown you stood up. There is no actual goose on Church Spinney; Ivo makes its voice by speaking through his teeth."
    (in "middle" w.story)
      "The imaginary goose has mistaken the mayor's hat for a boat. It is waiting for the listener's choice, not holding the actual paper. Ivo supplies its very firm voice."
    (in "begin" w.story)
      "Ivo's imaginary goose has noticed the mayor's hat. Its next mistake has not been told yet. The actual paper belongs to the little play, not to a goose."
    True
      "Ivo has not yet told of a goose. The yellow paper is a prop for a story he wants to tell Alda."))

(setv story-type
  (connected-story
    "The Mayor's Unsteady Hat"
    street.id
    "A yellow paper hat rocks on a tray on Church Spinney. Ivo lifts a finger to give the tray a drumbeat, but the hat is already leaning over the edge. ‘It won't fall,’ he says confidently. Alda watches from beside Em, who has brought a blue cloth and a tiny cardboard chair out onto the public paving. Ivo wants a funny story; Em wants to give Alda time to watch. You may help decide what the paper becomes."
    "Hear Ivo's story, then change its ending with the paper."
    {"boat-end" #("paper-boat" "The paper boat rests on the blue cloth, and Alda has added a splash to the story.")
     "crown-end" #("paper-crown" "The paper crown stands on the cardboard chair, and Alda has heard the mayor's answer.")}
    #(
      (Beat "tip" "tap-tray" ivo.id
        "Ivo taps the tray with one finger. ‘A drumbeat for the mayor!’ The tray tips, and the yellow hat slides over its edge onto the paving with a dry little tap. Ivo looks at it. ‘I said it wouldn't fall. I didn't say the tray would stay still.’ Em holds back a laugh while Alda looks down."
        "Ivo tipped the tray; the paper hat fell onto the paving."
        :reveal #(#(hat ground))
        :pattern "tap the tray with ?thing")

      (Beat "notice" "notice-alda" alda.id
        "Alda points toward the yellow paper and says a low ‘Oh.’ Em crouches beside her rather than picking the hat up at once. Ivo follows her pointing hand. ‘You saw that, did you?’ he asks. She looks from his face back to the hat, and he gives a small bow to his watching audience."
        "Alda pointed at the fallen paper; Em and Ivo gave her time to look."
        :after #("tip")
        :pattern "notice the paper with ?thing")

      (Beat "ask-em" "ask-em" em.id
        "‘We brought these out for a little play,’ Em says, touching the edge of the blue cloth. ‘Ivo wants a story, and Alda likes having time to see what is happening.’ They nod toward the paper on the paving. ‘You can help with that. Let him get to the part where he asks first.’ Ivo gives a loud cough."
        "Em invited the visitor to help when Ivo asks."
        :after #("notice")
        :pattern "ask ?thing about the play")

      (Beat "begin" "begin-tale" ivo.id
        "Ivo makes his voice deep. ‘There was a mayor whose hat was so important it had its own chair. The mayor had no chair at all.’ He points to the little cardboard chair and waits. Alda looks at it. ‘One morning a goose came by and said, “That is an excellent boat.”’ Ivo makes a very firm goose face."
        "Ivo told of a mayor, a hat and an interested goose."
        :after #("ask-em")
        :pattern "invite ?thing to begin the tale")

      (Beat "middle" "hear-middle" ivo.id
        "‘The goose took the hat to a puddle,’ Ivo says. ‘The mayor ran after it in one boot and one very wet sock.’ He makes a wet sound; Alda watches his mouth. ‘Now the mayor wants the hat back, and the goose wants a boat. You can make this paper a boat on the cloth or a crown on the chair.’"
        "Ivo offered two endings for the paper."
        :after #("begin")
        :pattern "hear the puddle from ?thing")

      (Beat "choose-boat" "choose-boat" ivo.id
        "‘A boat,’ you tell Ivo. He considers the cloth as if it were a wide blue sea. ‘Then the goose will need a passenger. A very important passenger with a wet sock.’ Em smiles at Alda. The paper hat is still on the paving; choosing the boat has not folded it or moved it onto the cloth."
        "The visitor chose the boat ending; the paper has not moved."
        :after #("middle") :group "paper-ending"
        :pattern "choose a boat with ?thing")

      (Beat "fold-boat" "fold-boat" hat
        "You lift the yellow paper, fold its sides along the old crease and settle the little boat on the blue cloth. Its bent point makes a lopsided bow. Ivo peers at it. ‘A fine boat,’ he says, ‘provided the mayor doesn't mind going round in circles.’ Alda leans toward the bright paper while Em stays beside her."
        "The visitor folded the paper into a boat and placed it on the cloth."
        :after #("choose-boat") :reveal #(#(hat cloth))
        :pattern "fold ?thing into a boat")

      (Beat "boat-scene" "sail-tale" ivo.id
        "Ivo points beside the paper boat without moving it. ‘The goose said, “All aboard!” The mayor said, “I am already a board. I am very stiff because I am so important.”’ Em laughs first. ‘The goose put the mayor in the boat anyway and pushed. The puddle was only one boot wide, so the crossing took a whole second.’ Alda watches his finger."
        "Ivo sailed the mayor across an imaginary puddle in the paper boat."
        :after #("fold-boat")
        :pattern "sail the tale with ?thing")

      (Beat "boat-end" "finish-boat" alda.id
        "You wait for Alda. She pats the paving beside the blue cloth and makes a soft ‘Plip.’ Ivo takes it up at once. ‘A wave! The mayor has arrived.’ Em grins. ‘And still has one dry sock.’ Alda looks at the boat; it remains on the cloth, its bent bow pointing toward the empty cardboard chair."
        "Alda added a splash sound; the paper boat remains on the cloth."
        :after #("boat-scene")
        :pattern "finish the crossing with ?thing")

      (Beat "choose-crown" "choose-crown" ivo.id
        "‘A crown,’ you tell Ivo. He looks at the cardboard chair and nods with a straight face. ‘Then the mayor can have something even more important than a hat. Perhaps it will need two chairs.’ Em gives him a surprised look. The paper hat is still on the paving; choosing the crown has not stood it up or moved it onto the chair."
        "The visitor chose the crown ending; the paper has not moved."
        :after #("middle") :group "paper-ending"
        :pattern "choose a crown with ?thing")

      (Beat "stand-crown" "stand-crown" hat
        "You lift the yellow paper and stand it on the cardboard chair, opening its folded sides so that the point rises like a crown. The old crease runs across its front. Ivo steps back to look. ‘Very fine. The chair has never met anyone so important.’ Alda reaches toward the yellow point, then looks up at Em."
        "The visitor stood the paper as a crown on the cardboard chair."
        :after #("choose-crown") :reveal #(#(hat chair))
        :pattern "stand ?thing as a crown")

      (Beat "crown-scene" "crown-tale" ivo.id
        "Ivo points to the crown without touching it. ‘The goose said, “Your hat has become a crown. It must sit on your chair.” The mayor said, “Where am I to sit?”’ Ivo pauses and looks at the empty paving beside the chair. ‘The goose said, “There is a perfectly good puddle.”’ Em makes a small, surprised sound."
        "Ivo gave the mayor's chair to the paper crown in the story."
        :after #("stand-crown")
        :pattern "crown the tale with ?thing")

      (Beat "crown-end" "finish-crown" alda.id
        "Ivo lowers himself beside the cardboard chair as the mayor. ‘I shall sit here and be important on the paving.’ Alda gives a low laugh. Em sits beside Ivo for a moment, leaving the chair to its paper crown. ‘Two of you,’ they say. The crown remains upright on the chair; the blue cloth beside it is empty."
        "Alda gave a low laugh; the paper crown remains on the cardboard chair."
        :after #("crown-scene")
        :pattern "finish the mayor seat with ?thing")

      (Beat "pause-talk" "ask-pause" em.id
        "Em rubs a thumb along the edge of the blue cloth. ‘Ivo likes a big voice. Alda likes a chance to look before the next thing happens. I thought we could fit both into one story.’ They glance at Ivo. ‘If he forgets to pause, you may remind him. He can fit quite a lot of words into one breath.’"
        "Em explained why they made time for the story."
        :pattern "ask ?thing about the pause")

      (Beat "paper-talk" "ask-paper" ivo.id
        "‘I made the hat from one piece of yellow paper,’ Ivo says. He holds his hands apart to show its original size. ‘I wanted the mayor to be important before the goose arrived. The point came out a little bent, but that makes it easier to tell which way the mayor is facing.’ He gives his imagined mayor a very stiff nod."
        "Ivo described making the paper hat and its bent point."
        :pattern "ask ?thing about the paper")

      (Beat "alda-talk" "listen-alda" alda.id
        "Alda makes a quiet sound, then watches as Ivo answers it with a much longer one. Em smiles. ‘That was his goose voice, not hers.’ Ivo closes his mouth and listens instead. Alda touches her own sleeve and looks toward the yellow paper again. Nobody asks her to explain; there is room for her sound in the play."
        "Alda made a sound and Ivo paused to listen."
        :after #("notice")
        :pattern "listen to ?thing between words")

      (Beat "goose-talk" "ask-goose" ivo.id
        "‘Why a goose?’ Ivo repeats. ‘Because a goose can say something very funny and still sound as if it has measured every word.’ He demonstrates with a low, firm ‘Boat.’ Em answers, ‘Chair,’ in the same voice. Ivo almost laughs, but keeps his face straight long enough to make Alda look from Ivo to Em."
        "Ivo explained the firm voice of the goose."
        :after #("begin")
        :pattern "ask ?thing why a goose")

      (Beat "crease-talk" "trace-crease" hat
        "You trace the long crease without shifting the paper from its support. The yellow is paler along that line, and the bent point has a tiny soft edge. ‘That was where I folded it first,’ Ivo says. ‘I thought a mayor's hat ought to have a very straight middle. The point had a different idea.’ Em calls that a good beginning."
        "The visitor followed the paper's original crease with a finger without moving it."
        :after #("tip")
        :pattern "trace the crease on ?thing")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {alda.id street.id em.id street.id ivo.id street.id}
    :props {hat tray tray street.id ground street.id cloth street.id chair street.id}
    :local {
      hat (Entity "feature" "the paper hat" #("paper" "hat" "yellow paper")
             "A single piece of yellow paper with a long crease and a bent point. Ivo made it into a hat for his story.")
      tray (Entity "feature" "the little tray" #("tray")
              "A light tray that Ivo uses to make a drumbeat for his story.")
      ground (Entity "feature" "the clear paving" #("paving" "clear paving")
                "A clear patch of public paving beside the little tray.")
      cloth (Entity "feature" "the blue cloth" #("cloth" "blue cloth")
               "A blue cloth spread on the paving. In Ivo's story it can stand for a puddle.")
      chair (Entity "feature" "the cardboard chair" #("chair" "cardboard chair")
               "A tiny cardboard chair, just large enough to support the yellow paper.")
    }
    :fixtures [hat tray ground cloth chair]
    :open-holders {tray "on" ground "on" cloth "on" chair "on"}
    :aliases {alda.id #("alda") em.id #("em") ivo.id #("ivo")}
    :answers {
      "where is the paper hat" hat-place
      "what shape is the paper" hat-shape
      "what has ivo told" story-so-far
      "which ending was chosen" choice-state
      "why did the hat fall" fall-state
      "what did alda do" alda-state
      "what does everyone want" people-want
      "what are the cloth and chair for" supports-state
      "what is the goose doing" goose-state
    }
    :village v))

(setv common
  #("where is the paper hat"
    "tap the tray with ivo"
    "where is the paper hat"
    "notice the paper with alda"
    "ask em about the play"
    "invite ivo to begin the tale"
    "hear the puddle from ivo"
    "where is the paper hat"))

(setv boat-route
  #("choose a boat with ivo"
    "where is the paper hat"
    "fold paper hat into a boat"
    "where is the paper hat"
    "sail the tale with ivo"
    "finish the crossing with alda"))

(setv crown-route
  #("choose a crown with ivo"
    "where is the paper hat"
    "stand paper hat as a crown"
    "where is the paper hat"
    "crown the tale with ivo"
    "finish the mayor seat with alda"))

(setv walkthroughs
  {"boat-end" (+ common boat-route)
   "crown-end" (+ common crown-route)})

(setv longer-common
  #("ask em about the pause"
    "ask ivo about the paper"
    "where is the paper hat"
    "tap the tray with ivo"
    "where is the paper hat"
    "notice the paper with alda"
    "listen to alda between words"
    "trace the crease on paper hat"
    "ask em about the play"
    "invite ivo to begin the tale"
    "ask ivo why a goose"
    "hear the puddle from ivo"
    "where is the paper hat"))

(setv optional-walkthroughs
  {"boat-end" (+ longer-common boat-route)
   "crown-end" (+ longer-common crown-route)})
