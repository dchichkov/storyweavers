"An unmarked ruler and a paper boat make room for Nell's own game."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "bryn-lake-pocket-ruler")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      bea (v.fact "bea-cruz")
      home (v.fact "northmere-23-mirror-turn")
      street (v.fact "mirror-turn"))

(assert (and (= (ruler.one "owner") bryn.id)
             (ruler.allowed? "lend" bryn.id)
             (ruler.allowed? "shift" bryn.id)))
(assert (and (= (ruler.attribute "base") "wood")
             (= (ruler.attribute "mark") "none")))
(assert (and (= (get bryn.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get bea.fields "pronouns") "she")))
(assert (and (= (get nell.fields "age") 4)
             (= (get bea.fields "age") 11)
             (in nell.id (bryn.targets "child"))))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)
             (= (get home.fields "access") "family")))

(setv entry-room street.id
      anchor-facts #("bryn-lake-pocket-ruler" "bryn-lake" "nell-lake"
                     "bea-cruz" "northmere-23-mirror-turn" "mirror-turn")
      mat "nell-boat-game-mat"
      tray "nell-boat-game-tray"
      boat "nell-boat-game-paper-boat"
      strip "nell-boat-game-paper-strip"
      pebble "nell-boat-game-pebble"
      mouth "nell-boat-game-arch-mouth")

(defn boat-place [w] (at-item w boat))
(defn ruler-place [w] (at-item w ruler.id))
(defn pebble-place [w] (at-item w pebble))
(defn game-plan [w]
  (cond
    (in "arch-end" w.story) "Nell's boat is in the arch mouth, and the paper strip stands over it."
    (in "arch-sail" w.story) "Nell sent the boat into the arch mouth."
    (in "arch-fold" w.story) "Nell chose an arch and folded the strip; the boat has not gone through it yet."
    (in "arch-choice" w.story) "Nell chose an arch. The strip is still on the tray."
    (in "path-end" w.story) "Nell's boat rests on the paper path."
    (in "path-sail" w.story) "Nell sent the boat along the paper path."
    (in "path-lay" w.story) "Nell chose a path and laid the strip flat; the boat has not sailed along it yet."
    (in "path-choice" w.story) "Nell chose a path. The strip is still on the tray."
    (in "plans" w.story) "Nell is choosing between a flat path and a paper arch."
    True "Nell hasn't chosen a way to use the strip yet."))

(defn first-try [w]
  (cond
    (in "first-try" w.story)
      "On her first try, Nell pushed the boat at the paper edge. It caught and turned; she stopped it on the mat."
    (in "catch" w.story)
      "You caught the boat on the tray. Nell hasn't tried sending it past the paper yet."
    True "The boat is moving across the mat. Nell hasn't tried her game yet."))

(defn comparison [w]
  (cond
    (in "compare" w.story)
      "Nell lined up the boat with one end of the ruler. The other end of the ruler reached beyond the boat."
    (in "align" w.story)
      "Nell has put the ruler beside the boat. She hasn't finished showing Bea what she can see."
    (in "correct" w.story)
      "Nell noticed that Bea's pebble was not at the end. They haven't compared the boat with the ruler yet."
    True "They haven't compared the boat with the ruler yet."))

(setv story-type
  (connected-story
    "Nell's Boat and the Plain Ruler"
    street.id
    "A paper boat glides across a little mat on Mirror Turn. Nell makes a grab for it and misses. ‘Don't let it get away!’ she calls. A strip of paper and a pebble sit on a tray beside her. Bea is ready to help, perhaps too ready. Bryn has brought their pocket ruler outside from its hook at home."
    "Catch the boat, let Nell try her game, and help her make either a path or an arch."
    {"path-end" #("boat-on-path" "The boat stays on Nell's paper path while Bryn takes back their ruler.")
     "arch-end" #("boat-in-arch" "The boat stays in the mouth of Nell's paper arch, with the ruler beside it.")}
    #((Beat "catch" "catch-boat" nell.id
       "You catch the boat at the edge of the mat and set it on the tray. Its paper sides give a little under your fingers, then spring up. ‘That was fast,’ Nell says. She crouches beside the tray, her glasses slipping down her nose. Bea steadies the tray with one hand, but Nell reaches for the boat herself."
       "You caught the boat and set it on the tray."
       :reveal #(#(boat tray)) :pattern "catch the boat with ?thing")
      (Beat "wish" "hear-wish" nell.id
       "‘I want to make a way for it,’ Nell says. She points from the boat to the strip of paper. ‘I want to do the boat part myself.’ Bea offers to make the whole thing for her. Nell shakes her head so hard that her glasses slip again. ‘You can watch. And you can tell me what you see.’"
       "Nell wants to make a way and move the boat herself."
       :after #("catch") :pattern "hear the boat plan from ?thing")
      (Beat "first-try" "try-edge" nell.id
       "Nell pushes the boat toward the edge of the paper strip. The bow catches instead of passing it; the boat turns sideways and slides off the tray onto the mat. Nell follows it with both hands and stops it. ‘Oh. It went the wrong way.’ Bea starts to reach down, but Nell has already picked the boat straight."
       "Nell's first push caught the paper and turned the boat."
       :after #("wish") :reveal #(#(boat mat)) :pattern "try the paper edge with ?thing")
      (Beat "estimate" "mark-middle" bea.id
       "Bea puts the pebble on the strip, well away from its end. ‘Start here,’ she says. ‘That looks like enough paper for the boat.’ She is keen to get the game going and hasn't lined up either end. Nell looks from the pebble to the boat, then presses one finger against the end of the strip."
       "Bea placed the pebble without lining up the ends."
       :after #("first-try") :reveal #(#(pebble strip)) :pattern "test the paper guess with ?thing")
      (Beat "correct" "notice-gap" nell.id
       "‘But there's a bit before it,’ Nell says. She points between the end of the strip and Bea's pebble. Bea leans closer. ‘You're right. I started in the middle.’ Nell grins, pleased to have caught it. Bryn turns their little ruler in their hand. Both faces are plain; there are no marks to read as numbers."
       "Nell noticed the gap in Bea's guess."
       :after #("estimate") :pattern "listen to the gap from ?thing")
      (Beat "request" "request-ruler" bryn.id
       "‘Could I use that?’ Nell asks Bryn, pointing at the ruler. ‘I can put one end by the boat.’ Bryn looks at her and then at Bea. ‘Yes. It's mine, and I'll lend it to Nell for this game.’ They hold it out but haven't let go yet. Bea gives Nell room beside the mat."
       "Bryn agreed to lend their ruler to Nell."
       :after #("correct") :pattern "ask ?thing to lend the ruler")
      (Beat "lend" "lend-ruler" bryn.id
       "Bryn gives Nell the small wooden ruler. She closes her hand around it and turns it over, looking at both plain faces. ‘No numbers,’ she says. ‘We can still put an end next to an end,’ Bryn replies. They let her hold it herself. Bea watches her fingers instead of taking it to show her."
       "Bryn lent the actual ruler to Nell."
       :after #("request") :reveal #(#(ruler.id nell.id)) :pattern "invite ?thing to lend it")
      (Beat "align" "align-ends" nell.id
       "Nell takes the pebble off the strip and sets it on the mat. Then she puts the ruler beside the boat, with one end by the bow. She has to turn it once to get the ends together. ‘There,’ she says, and lifts her hands away so Bea can see. Neither adult has placed the ruler for her."
       "Nell placed the ruler beside the boat and moved the pebble."
       :after #("lend") :reveal #(#(pebble mat) #(ruler.id mat)) :pattern "line up the ends with ?thing")
      (Beat "compare" "compare-boat" bea.id
       "Bea crouches low enough to see across the mat. The other end of the ruler reaches past the stern of the boat. ‘The boat is shorter than the ruler,’ she says. Nell checks the two ends herself and nods. ‘I did that bit.’ Bryn smiles. The ruler gives them a length to compare, not a number to read."
       "The aligned boat was shorter than the ruler."
       :after #("align") :pattern "compare the boat with ?thing")
      (Beat "plans" "weigh-plans" nell.id
       "Nell touches the paper strip on the tray. ‘It could be a path,’ she says, flattening the air with her palm. Then she bends her hand like a little roof. ‘Or an arch for the boat.’ Bea likes the arch. Bryn likes the long path. Nell looks at you. ‘Help me choose. I still want to move my boat.’"
       "Nell offered a path or an arch for her boat."
       :after #("compare") :pattern "weigh the two ways with ?thing")

      (Beat "path-choice" "choose-path" nell.id
       "You point along the mat. ‘A path?’ Nell asks. She follows your finger with her eyes and nods. Bea makes a long, low boat sound, and Nell laughs. The paper strip is still on the tray, and the boat is still on the mat. Nell reaches toward the strip but waits until you make room."
       "Nell chose a path; the strip has not moved yet."
       :after #("plans") :group "paper-choice" :pattern "choose a path with ?thing")
      (Beat "path-lay" "lay-path" nell.id
       "Nell lifts the strip from the tray and lays it flat on the mat. One end curls up, so she smooths it with the side of her hand. The ruler and boat remain beside it. ‘There's my long water,’ she says. Bea keeps her hands in her lap, although her fingers move as if she wants to help."
       "Nell laid the paper strip flat on the mat."
       :after #("path-choice") :reveal #(#(strip mat)) :pattern "lay the paper path with ?thing")
      (Beat "path-mark" "mark-path" nell.id
       "You set the pebble on one end of the paper path, where Nell points. It holds down the curl without covering the whole strip. ‘That's where the boat stops,’ she says. Bea looks at the other end. ‘And this is where it starts?’ Nell nods, then turns the boat toward the open end herself."
       "You placed the pebble on the paper path."
       :after #("path-lay") :reveal #(#(pebble strip)) :pattern "mark the path end with ?thing")
      (Beat "path-sail" "sail-path" nell.id
       "Nell sets her boat on the flat strip and pushes it along with one finger. This time the bow travels toward the pebble instead of catching the paper edge. She stops just before the stone. ‘I got there!’ Bea makes the boat sound again, softer this time. Nell leaves the boat on the paper and looks back at the start."
       "Nell moved the boat onto the paper path."
       :after #("path-mark") :reveal #(#(boat strip)) :pattern "sail along the path with ?thing")
      (Beat "path-end" "finish-path" bryn.id
       "Bryn picks up their ruler from the mat and slips it into their hand. The boat and pebble stay on Nell's flat paper path. Nell points to the place where the bow stopped and asks Bea to be the next boat. Bea puts one finger at the start. ‘This one goes slowly,’ she says, and Nell gives her room."
       "Bryn took back their ruler; the boat remains on the path."
       :after #("path-sail") :reveal #(#(ruler.id bryn.id)) :pattern "leave the path ready with ?thing")

      (Beat "arch-choice" "choose-arch" nell.id
       "You curve your hand over the mat. ‘An arch?’ Nell asks. She copies the shape with both hands and nods. Bea is pleased but waits for Nell to reach for the paper. The strip is still on the tray, and the boat is still on the mat. Nothing has been folded or moved by the choice."
       "Nell chose an arch; the strip has not moved yet."
       :after #("plans") :group "paper-choice" :pattern "choose an arch with ?thing")
      (Beat "arch-fold" "fold-arch" nell.id
       "Nell lifts the strip from the tray and bends it into an arch on the mat. The paper snaps wide at first. She presses its ends down and makes two small folds so it stands. There is an open mouth beneath it. ‘A boat door,’ she says. Bea crouches to look through and sees Nell's eye on the other side."
       "Nell folded the strip into an arch on the mat."
       :after #("arch-choice") :reveal #(#(strip mat) #(mouth mat)) :pattern "fold the boat arch with ?thing")
      (Beat "arch-brace" "brace-arch" nell.id
       "You put the pebble on one folded end, where Nell asks for it. The paper shifts, then stays standing. Nell peers through the opening. ‘I can see you,’ she tells Bea. Bea closes one eye and peers back. The boat is still beside the arch; Nell hasn't tried to send it through yet."
       "You weighted one end of the arch with the pebble."
       :after #("arch-fold") :reveal #(#(pebble strip)) :pattern "brace the arch end with ?thing")
      (Beat "arch-sail" "sail-arch" nell.id
       "Nell takes the boat from beside the arch and eases its bow into the opening. She pushes, pauses when a paper side brushes the arch, then turns the boat a little. It fits into the mouth. ‘I did it slowly,’ she says. Bea watches from the other side, ready to see the bow appear."
       "Nell moved the boat into the arch mouth."
       :after #("arch-brace") :reveal #(#(boat mouth)) :pattern "sail into the arch with ?thing")
      (Beat "arch-end" "finish-arch" nell.id
       "Nell leaves the boat in the arch mouth and puts her eye close to the opening. ‘It's waiting inside,’ she tells Bea. The pebble holds the folded end down, and Bryn's ruler lies beside the arch on the mat. Bea offers to make a boat sound. Nell considers this very carefully. ‘A quiet one,’ she says."
       "The boat remains in the arch mouth."
       :after #("arch-sail") :pattern "leave the arch ready with ?thing")

      (Beat "bea-memory" "recall-guess" bea.id
       "‘I thought the middle was a good place for the pebble,’ Bea says. ‘I didn't look at the bit before it.’ She holds her finger and thumb apart to show the gap she noticed when Nell pointed. ‘Nell saw it first.’ Bea laughs at herself, then asks Nell to tell her when she sees another bit Bea has missed."
       "Bea recalled the gap Nell noticed."
       :after #("correct") :pattern "ask ?thing about her guess")
      (Beat "bryn-memory" "recall-ruler" bryn.id
       "Bryn rubs a thumb against their palm. ‘I keep the ruler on a hook at home,’ they say. ‘I brought it out today, and Nell asked before using it.’ They remember her turning the plain wooden faces over. ‘I like that she found a way to use the ends. She didn't need me to place it for her.’"
       "Bryn recalled bringing and lending their ruler."
       :after #("lend") :pattern "ask ?thing about the plain ruler"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {bryn.id street.id nell.id street.id bea.id street.id}
    :props {ruler.id bryn.id
            mat street.id tray street.id boat mat strip tray pebble tray mouth None}
    :local {mat (Entity "feature" "the little mat" #("mat")
                  "A little mat spread on the paving for the paper boat.")
            tray (Entity "feature" "the low tray" #("tray")
                   "A low tray with room for the paper pieces.")
            boat (Entity "feature" "the paper boat" #("boat")
                   "A small folded paper boat with a pointed bow.")
            strip (Entity "feature" "the paper strip" #("strip")
                    "A strip of paper, light enough for Nell to bend.")
            pebble (Entity "feature" "the smooth pebble" #("pebble")
                     "A small smooth pebble.")
            mouth (Entity "feature" "the arch mouth" #("arch mouth" "mouth")
                    "The open space beneath Nell's paper arch.")}
    :fixtures [ruler.id mat tray boat strip pebble mouth]
    :open-holders {mat "on" tray "on" strip "on" mouth "in"}
    :aliases {bryn.id #("bryn") nell.id #("nell") bea.id #("bea")
              ruler.id #("ruler" "pocket ruler")}
    :answers {"where is the boat" boat-place
              "where is bryns ruler" ruler-place
              "where is the pebble" pebble-place
              "what is nells plan" game-plan
              "what happened on the first try" first-try
              "what did they find out" comparison}
    :village v))

(setv common
  #("catch the boat with nell"
    "hear the boat plan from nell"
    "try the paper edge with nell"
    "test the paper guess with bea"
    "listen to the gap from nell"
    "ask bryn to lend the ruler"
    "invite bryn to lend it"
    "line up the ends with nell"
    "compare the boat with bea"
    "weigh the two ways with nell"))

(setv walkthroughs
  {"path-end"
   (+ common #("choose a path with nell"
               "lay the paper path with nell"
               "mark the path end with nell"
               "sail along the path with nell"
               "leave the path ready with bryn"))
   "arch-end"
   (+ common #("choose an arch with nell"
               "fold the boat arch with nell"
               "brace the arch end with nell"
               "sail into the arch with nell"
               "leave the arch ready with nell"))})

(setv optional-walkthroughs
  {"path-end"
   (+ common #("ask bea about her guess"
               "ask bryn about the plain ruler"
               "choose a path with nell"
               "lay the paper path with nell"
               "mark the path end with nell"
               "sail along the path with nell"
               "leave the path ready with bryn"))
   "arch-end"
   (+ common #("choose an arch with nell"
               "fold the boat arch with nell"
               "brace the arch end with nell"
               "sail into the arch with nell"
               "ask bea about her guess"
               "ask bryn about the plain ruler"
               "leave the arch ready with nell"))})
