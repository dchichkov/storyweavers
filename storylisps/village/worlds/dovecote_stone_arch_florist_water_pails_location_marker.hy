"Em, Nell, and Ivo give a wooden marker two possible parts to play."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "stone-arch-florist-water-pails-location-marker")
      shop (v.fact "stone-arch-florist")
      pails (v.fact "stone-arch-florist-water-pails")
      road (v.fact "pear-tree-row")
      em (v.fact "em-daw")
      nell (v.fact "nell-reed")
      ivo (v.fact "ivo-daw")
      stage "pail-tale-stage"
      boat "pail-tale-boat"
      crown "pail-tale-crown"
      patch "pail-tale-patch")

(assert (= (marker.attribute "base") "wood"))
(assert (and (= (marker.one "owner") shop.id)
             (= (marker.one "kept-at") pails.id)))
(assert (and (marker.allowed? "shift" em.id)
             (marker.allowed? "lend" em.id)))
(assert (and (= (get em.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get ivo.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (in road.id (shop.targets "street"))
             (in shop.id (nell.targets "works-at"))
             (in em.id (ivo.targets "parent"))))

(setv entry-room road.id
      anchor-facts #("stone-arch-florist-water-pails-location-marker"
                     "stone-arch-florist"
                     "stone-arch-florist-water-pails"
                     "pear-tree-row"
                     "em-daw"
                     "nell-reed"
                     "ivo-daw"))

(defn marker-place [w]
  (at-item w marker.id))

(defn tale-state [w]
  (cond
    (in "crown-end" w.story)
      "Ivo's king has a round hat, and the moon has gone home."
    (in "boat-end" w.story)
      "Ivo's king has sent the moon across the water in a boat."
    (in "crown-story" w.story)
      "The king has tried on the round hat; Ivo is still telling the story."
    (in "boat-story" w.story)
      "The king has given the moon a sail; Ivo is still telling the story."
    (in "crown-move" w.story)
      "The round marker is on the crown, ready to be the king's hat."
    (in "boat-move" w.story)
      "The round marker is on the boat, ready to be the moon."
    (in "choose-crown" w.story)
      "Ivo is waiting for the round marker to become the king's hat."
    (in "choose-boat" w.story)
      "Ivo is waiting for the round marker to become the moon in the boat."
    (in "continue-tale" w.story)
      "A king in a pail wants to find the moon before the rain."
    (in "begin" w.story)
      "Em has begun a story about a king who lives in a pail."
    True
      "Ivo has a king in mind, but Em has not begun the story yet."))

(defn pancake-state [w]
  (cond
    (in "recover" w.story)
      "Em tried the flat cake idea. The marker slipped onto the paving, and they picked it up."
    (in "pancake-test" w.story)
      "Em tried the flat cake idea. The marker slipped onto the paving and is still there."
    (in "pancake-idea" w.story)
      "Nell did not agree with making the marker a flat cake; Em has not tried the idea yet."
    True
      "Nobody has offered a flat cake for this story yet."))

(defn nell-witness [w]
  (cond
    (in "pancake-test" w.story)
      "Nell saw Em tip the marker and saw it fall. That was earlier; ask where the marker is to find its place now."
    (in "pancake-idea" w.story)
      "Nell heard the flat cake idea and said she did not think it would stay on a tilted hand."
    True
      "Nell has not yet heard the flat cake idea."))

(defn loan-state [w]
  (if (in "lend" w.story)
    "Em lent the shop's marker for this story and set it on the stage for the visitor to move. It is not a gift."
    "Em has not yet lent the marker for the story."))

(defn choice-state [w]
  (cond
    (in "choose-boat" w.story)
      "The visitor chose the boat. The choice alone did not move the marker."
    (in "choose-crown" w.story)
      "The visitor chose the crown. The choice alone did not move the marker."
    (in "endings" w.story)
      "Ivo has offered a boat ending and a hat ending. Neither has been chosen."
    True
      "Ivo has not yet offered the two endings."))

(setv story-type
  (connected-story
    "The King Who Sent the Moon by Boat"
    road.id
    "A king falls into a pail before the story has even begun. That, anyway, is what Ivo calls outside Stone Arch Florist. Em holds a round wooden marker, Nell has a small stage ready, and Ivo wants an ending nobody can guess. The shop marker has come from the Water Pails shelf for their story; Em intends it to go back afterward."
    "Help Ivo tell the king's story and change its ending with the marker."
    {"boat-end" #("moon-by-boat" "The moon rests on its boat while Ivo takes a bow.")
     "crown-end" #("king-in-a-hat" "The king's round hat rests on the crown while Ivo takes a bow.")}
    #(
      (Beat "begin" "hear-beginning" em.id
        "Em holds the oval marker against their coat. ‘Once there was a king,’ they begin, ‘who lived in a pail. He was very imposing until he tried to sit down.’ Ivo makes a splash with his mouth. Nell's quiet laugh comes before the splash is quite finished. The marker is plain brown wood, but Em says it could be almost anything in a story."
        "Em began the pail king's story."
        :pattern "hear the beginning from ?thing")

      (Beat "pancake-idea" "offer-pancake" nell.id
        "You suggest a flat cake for the king's breakfast. Nell looks at the marker, then at Em's tilted hand. ‘A flat cake that size might slide right off,’ she says. ‘And our king has only a pail to catch it in.’ Ivo says a flat cake in a pail would still be breakfast. Em, with a smile, says they could try it without pretending it is food."
        "Nell did not think the flat cake would stay on a tilted hand."
        :after #("begin") :pattern "offer a pancake to ?thing")

      (Beat "pancake-test" "test-pancake" em.id
        "Em holds the marker balanced on their palm and tips their hand toward Ivo. ‘See? A perfect—’ The marker slides off, taps the paving, and comes to rest on the clear patch beside the stage. Ivo calls, ‘Breakfast has left the pail!’ Em looks at their empty hand. ‘Nell, you were right about the slide.’ The wood looks whole from here."
        "Em's flat cake test sent the marker onto the paving."
        :after #("pancake-idea")
        :reveal #(#(marker.id patch))
        :pattern "test the pancake with ?thing")

      (Beat "recover" "recover-marker" em.id
        "Em bends and picks up the marker from the patch. They turn it over in their hand; both plain faces are still clear, and the round edge has no new chips they can see. ‘The king may have his breakfast later,’ they say. Nell offers a finger to steady the little stage. Ivo asks whether the king can have a boat instead."
        "Em picked up the marker after the fall."
        :after #("pancake-test")
        :reveal #(#(marker.id em.id))
        :pattern "ask ?thing to recover the marker")

      (Beat "lend" "lend-marker" em.id
        "Em lends you the shop's marker for the story and sets it flat on the stage, where you can slide it into a part. ‘It belongs back at Water Pails when we're done,’ they say. ‘For now, you may move it on the stage.’ Ivo holds his hands behind his back. Nell shifts the stage a little, leaving the path beside it clear."
        "Em lent the marker for use on the stage."
        :after #("recover")
        :reveal #(#(marker.id stage))
        :pattern "ask ?thing to lend the marker")

      (Beat "continue-tale" "invite-story" ivo.id
        "Ivo puts on a deep voice. ‘The king looked up and saw the moon in his pail. He put out a hand to catch it, and his sleeve got wet.’ Em makes a very small splash this time. Ivo says the king must get the moon out before the rain, or there will be no room left for his feet."
        "Ivo sent the king looking for a way to move the moon."
        :after #("lend") :pattern "invite ?thing to continue")

      (Beat "endings" "weigh-endings" ivo.id
        "Ivo points first to the little paper boat and then to the paper crown. ‘The moon could sail away,’ he says. ‘Or perhaps it isn't the moon at all. Perhaps it's a hat for the king.’ Nell likes the boat; Em wants to hear what a king says to a hat. Ivo leaves the choice to you. The marker stays where Em set it."
        "Ivo offered a boat or a hat without moving the marker."
        :after #("continue-tale") :pattern "weigh the endings with ?thing")

      (Beat "shelf-talk" "ask-shelf" em.id
        "Em says the marker is normally kept at Water Pails on a shelf in the shop. They brought it out for this little story, not for the king to keep. ‘It marks a place, though today we're letting it be something else for a while.’ Ivo asks whether a king can mark his place by sitting in a pail. Em says he can, of course."
        "Em explained where the shop keeps the marker."
        :after #("begin") :pattern "ask ?thing about the shelf")

      (Beat "king-talk" "ask-king" nell.id
        "‘A king who lives in a pail must be very good at folding his knees,’ Nell says. Her voice is quiet, but she draws her own knees up a little to show you. Ivo tries it and nearly sits on his heel. Nell smiles. She wants the king to be imposing in his own mind, even when his pail makes him look very small."
        "Nell imagined how the pail king sits."
        :after #("continue-tale") :pattern "ask ?thing about the king")

      (Beat "boat-talk" "ask-boat" ivo.id
        "Ivo shows you the little paper boat without moving it from the stage. Its sides have been folded up, and its bottom is flat enough to stand. ‘It doesn't need real water,’ he says. ‘The king can make the noise himself.’ He opens his mouth for another splash, catches Nell's eye, and makes a very soft plip instead."
        "Ivo described his paper boat."
        :after #("continue-tale") :pattern "ask ?thing about the boat")

      (Beat "fall-talk" "ask-fall" nell.id
        "Nell remembers the way Em tipped their palm and the marker slipped. ‘I thought that might happen,’ she says, ‘but I didn't know it would make a breakfast noise that good.’ She taps one finger against her other palm. ‘I saw the fall. Ivo gave it a name before any of us picked anything up.’ She lets him have the credit."
        "Nell remembered the fall of the marker and Ivo's joke."
        :after #("recover") :pattern "ask ?thing about the fall")

      (Beat "wood-talk" "ask-wood" em.id
        "Em tells you that the marker is wood, with a plain face and a plain back. Its edge is round, which makes it easy to hold but did not stop it sliding from their hand. ‘I like a thing that can be a moon without anyone drawing a face on it,’ they say. Ivo says his moon has a face, but only when it is cross."
        "Em described the wood and plain faces of the marker."
        :after #("begin") :pattern "ask ?thing about the wood")

      (Beat "rain-talk" "ask-rain" ivo.id
        "Ivo says the rain in his story is not ordinary rain. ‘Every drop says plop, but one says please.’ The king cannot tell which one until he stops talking. Ivo tries three different voices for the polite drop, each smaller than the last. Nell chooses the smallest. Em says that is a good reason to leave a little quiet in the story."
        "Ivo gave the story one drop of rain more polite than usual."
        :after #("continue-tale") :pattern "ask ?thing about the rain")

      (Beat "choose-boat" "choose-boat" ivo.id
        "You choose the boat for the moon. Ivo folds his arms like a captain and gives a nod with a very straight face. ‘The king will need to tell it where to go,’ he says. Nell suggests a place beyond the edge of the pail. Em asks Ivo to leave that part for the telling. Nothing has moved yet; the marker is still on the stage."
        "The visitor chose the boat ending."
        :after #("endings") :group "tale-ending"
        :pattern "choose the boat with ?thing")

      (Beat "boat-move" "sail-marker" marker.id
        "You slide the marker from the stage onto the little paper boat. Its plain brown face becomes Ivo's moon, and the boat stays flat under it. Ivo leans close, making a sound like water against the sides. ‘The moon is aboard,’ he says. Nell points to the empty space it left on the stage. ‘Now the king has room for his feet.’"
        "The visitor moved the marker onto the boat."
        :after #("choose-boat")
        :reveal #(#(marker.id boat))
        :pattern "slide ?thing onto the boat")

      (Beat "boat-story" "sail-story" ivo.id
        "Ivo sends the king to the edge of his pail. ‘Moon,’ the king says, ‘you may sail wherever you like, but please take the rain with you.’ The moon answers, ‘I haven't got a sail.’ The king takes off one sock and holds it up. Em asks about the other sock. ‘That's the captain,’ Ivo says, and Nell laughs aloud."
        "Ivo gave the moon a sock for a sail."
        :after #("boat-move") :pattern "give the moon a sail with ?thing")

      (Beat "boat-end" "finish-voyage" em.id
        "Em speaks for the moon. ‘Thank you, Captain Sock. Next time, please wash your boat.’ Ivo gives the king a bow so deep his head nearly touches the stage. Nell keeps a hand near the paper boat while he stands up. The wooden moon remains on the boat for everyone to see; Em says they can return the marker after the play."
        "The journey of the moon ended with the marker on the boat."
        :after #("boat-story") :pattern "finish the voyage with ?thing")

      (Beat "choose-crown" "choose-crown" ivo.id
        "You choose the crown and the king's round hat. Ivo looks at the paper crown, then puts on his lowest voice again. ‘A king cannot go out in the rain without a hat,’ he says. Nell asks if he can go out with a pail. ‘Only if it fits,’ Ivo replies. The marker is still on the stage; choosing has not moved it."
        "The visitor chose the hat ending."
        :after #("endings") :group "tale-ending"
        :pattern "choose the crown with ?thing")

      (Beat "crown-move" "crown-marker" marker.id
        "You slide the marker from the stage onto the paper crown. The oval piece rests across the top like an enormous flat hat. Ivo puts a hand over his mouth, then says the king cannot see a thing beneath it. Nell bends to the level of the stage. ‘He'll have to ask the rain for directions,’ she says."
        "The visitor moved the marker onto the crown."
        :after #("choose-crown")
        :reveal #(#(marker.id crown))
        :pattern "slide ?thing onto the crown")

      (Beat "crown-story" "hat-story" ivo.id
        "Ivo makes the king ask the rain which way is up. One drop says, ‘Please,’ so the king thanks it and turns in a circle. ‘That was not the answer,’ Nell says. ‘No,’ says Ivo, ‘but it was very polite.’ The king takes one step, finds the edge of his pail with his foot, and decides to stay exactly where he is."
        "Ivo's king asked the rain for directions."
        :after #("crown-move") :pattern "give the king directions with ?thing")

      (Beat "crown-end" "finish-hat" em.id
        "Em speaks for the king. ‘A fine hat,’ they say. ‘If only I had a head big enough to see out from under it.’ Ivo gives a deep bow, and Nell gives the king one quiet clap. The marker stays across the paper crown, making the hat much wider than the king. Em says they can return it after the play."
        "The king's hat ended with the marker on the crown."
        :after #("crown-story") :pattern "finish the hat story with ?thing")
      )
    :rooms [road.id]
    :cast {em.id road.id nell.id road.id ivo.id road.id}
    :props {marker.id em.id stage road.id boat stage crown stage patch road.id}
    :local {stage (Entity "feature" "the little stage" #("stage")
                    "A small flat stage beside the path, with room for the story things.")
            boat (Entity "feature" "the paper boat" #("boat")
                   "A little paper boat with a flat bottom and folded sides.")
            crown (Entity "feature" "the paper crown" #("crown")
                    "A paper crown, wide enough to support the round marker.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the stage.")}
    :details {marker.id "A light oval wooden marker with plain faces and a round edge."}
    :aliases {em.id #("em") nell.id #("nell") ivo.id #("ivo")
              marker.id #("marker")}
    :fixtures [marker.id stage boat crown patch]
    :open-holders {stage "on" boat "on" crown "on" patch "on"}
    :answers {"where is the marker" marker-place
              "what is the story" tale-state
              "what happened to the pancake" pancake-state
              "what did nell see" nell-witness
              "what has em lent" loan-state
              "which ending was chosen" choice-state
              "where is the boat" (fn [w] (at-item w boat))}
    :village v))

(setv common
  #("hear the beginning from em"
    "offer a pancake to nell"
    "where is the marker"
    "test the pancake with em"
    "where is the marker"
    "ask em to recover the marker"
    "where is the marker"
    "ask em to lend the marker"
    "where is the marker"
    "invite ivo to continue"
    "weigh the endings with ivo"))

(setv boat-route
  #("choose the boat with ivo"
    "where is the marker"
    "slide marker onto the boat"
    "where is the marker"
    "give the moon a sail with ivo"
    "finish the voyage with em"))

(setv crown-route
  #("choose the crown with ivo"
    "where is the marker"
    "slide marker onto the crown"
    "where is the marker"
    "give the king directions with ivo"
    "finish the hat story with em"))

(setv walkthroughs
  {"boat-end" (+ common boat-route)
   "crown-end" (+ common crown-route)})

(setv optional-walkthroughs
  {"boat-end"
    (+ common
       #("ask em about the shelf"
         "ask nell about the king"
         "ask ivo about the boat"
         "ask nell about the fall"
         "ask em about the wood"
         "ask ivo about the rain")
       boat-route)
   "crown-end"
    (+ common
       #("ask em about the shelf"
         "ask nell about the king"
         "ask ivo about the boat"
         "ask nell about the fall"
         "ask em about the wood"
         "ask ivo about the rain")
       crown-route)})
