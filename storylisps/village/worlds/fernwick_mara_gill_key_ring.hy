"Lake gives the king a better boat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "mara-gill-key-ring")
      mara (v.fact "mara-gill")
      tom (v.fact "tom-gill")
      lake (v.fact "lake-flint")
      home (v.fact "fernwick-25-school-brae")
      street (v.fact "school-brae")
      road (v.fact "bracken-hill")
      board "ring-tale-board"
      patch "ring-tale-patch"
      boat "ring-tale-boat"
      gate "ring-tale-gate"
      hill "ring-tale-hill"
      hat "ring-tale-hat")

(assert (and (= (ring.one "owner") mara.id)
             (ring.allowed? "shift" mara.id)
             (= (ring.attribute "base") "steel")))
(assert (and (= (get home.fields "access") "family")
             (= (ring.one "kept-at") home.id)))
(assert (and (= (get mara.fields "pronouns") "she")
             (= (get tom.fields "pronouns") "he")
             (= (get lake.fields "pronouns") "they")))
(assert (and (< (get lake.fields "age") (get tom.fields "age"))
             (< (get tom.fields "age") (get mara.fields "age"))))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("mara-gill-key-ring" "mara-gill" "tom-gill"
                     "lake-flint" "fernwick-25-school-brae"
                     "school-brae" "bracken-hill"))

(defn boat-place [w]
  (at-item w boat))

(defn ring-place [w]
  (at-item w ring.id))

(defn hat-place [w]
  (at-item w hat))

(defn gutter-story [w]
  (cond
    (in "rescue-boat" w.story)
    "The boat tipped onto the dry patch. You lifted it back onto the board before the story went on."
    (in "lake-correction" w.story)
    "The boat is on the dry patch. Lake pointed out that a dry gutter cannot float it."
    (in "try-gutter" w.story)
    "The boat tipped onto the dry patch instead of floating. Lake has not yet had their say."
    True
    "The boat has not been tried at the gutter."))

(defn ending-choice [w]
  (cond
    (in "gate-end" w.story)
    "The king has a gate for a hat, and the boat is on the paper gate."
    (in "hill-end" w.story)
    "The king shares the hill, and the boat is on the paper hill."
    (in "gate-scene" w.story)
    "Tom has given the king a gate for a hat; Mara has not finished that ending."
    (in "hill-scene" w.story)
    "Tom has given the king a place on the hill; Mara has not finished that ending."
    (in "place-gate" w.story)
    "The boat is on the paper gate. The gate ending still needs its king."
    (in "place-hill" w.story)
    "The boat is on the paper hill. The hill ending still needs its king."
    (in "choose-gate" w.story)
    "You chose the gate, but have not moved the boat there."
    (in "choose-hill" w.story)
    "You chose the hill, but have not moved the boat there."
    True
    "No ending has been chosen."))

(defn lake-correction [w]
  (cond
    (in "lake-correction" w.story)
    "Lake said the gutter was dry. Mara had expected the paper boat to float, but it tipped onto the patch."
    (in "try-gutter" w.story)
    "Lake is looking at the tipped boat, but has not yet spoken."
    True
    "Lake has not corrected Mara about the gutter."))

(defn story-progress [w]
  (cond
    (or (in "gate-end" w.story) (in "hill-end" w.story))
    "The little king has an ending chosen by the listener."
    (in "ask-ending" w.story)
    "Mara has stopped at the king's big question and left the ending to you."
    (in "tom-continues" w.story)
    "Tom has sent the little king looking for his sea."
    (in "hear-opening" w.story)
    "Mara has begun a story about a king who wanted to keep the sea."
    True
    "Mara is ready to begin a story about a very important king."))

(setv story-type
  (connected-story
    "The King Who Tried to Keep the Sea"
    street.id
    "A paper boat shoots off Tom's finger and bumps Mara's boot. Mara catches her small key ring before it follows. ‘The king has lost his ship,’ she says, in a voice much too important for the size of the boat. Tom has a board and two paper shapes. Lake is ready to hear a story, but wants a say in it."
    "Hear the king's story and use the paper boat to give it an ending."
    {"gate-end" #("gate-hat" "The boat rests on the paper gate, and the king has a very large hat.")
     "hill-end" #("hill-seat" "The boat rests on the paper hill, and the king has room for company.")}
    #(
      (Beat "hear-opening" "hear-opening" mara.id
        "Mara lifts her hand, with the key ring still in her grip. ‘Once there was a king who wanted the whole sea. He said, I shall lock it up!’ She gives a great turn of her wrist. Tom makes a loud squeak for the imaginary lock. Lake peers at the tiny ring. ‘That's not much room for a sea,’ they say."
        "Mara began the story of the king and his sea."
        :pattern "hear ?thing begin")

      (Beat "try-gutter" "try-gutter" boat
        "You tip the paper boat toward the gutter, as Mara suggests. It slides off the board, turns on its side and lands on a dry patch beside the curb. There is no splash. Mara had been looking at a dark mark and thought it was water. Tom makes a very small splash sound anyway. Lake bends closer to the patch."
        "The boat tipped from the board onto the dry patch."
        :after #("hear-opening") :reveal #(#(boat patch))
        :pattern "tip ?thing toward the gutter")

      (Beat "lake-correction" "lake-correction" lake.id
        "‘That's a shadow, not a puddle,’ Lake says. They point to Mara's boot and move their own foot through the dark mark. ‘The boat can't float on a shadow.’ Mara looks down, then laughs. ‘I made a sea out of my boot. The king will be cross with me.’ Tom gives the king a cross little cough."
        "Lake corrected Mara about the dry gutter."
        :after #("try-gutter")
        :pattern "hear ?thing correct mara")

      (Beat "rescue-boat" "rescue-boat" boat
        "You lift the boat from the patch and set it back on the board. Its folded sides open a little under your fingers, but it is still one boat. Lake watches the curb while Tom steadies the board. ‘The king needs a better sea,’ Tom says. Mara looks at the boat and lets him take over the telling."
        "The visitor returned the boat to the board."
        :after #("lake-correction") :reveal #(#(boat board))
        :pattern "lift ?thing to the board")

      (Beat "tom-continues" "tom-continues" tom.id
        "Tom clears his throat. ‘The king put his ear to the ring and heard the sea say, Let me out.’ He makes a squeaky voice for the sea. ‘But the sea wasn't in there. It was all around his boat, and it was laughing at him.’ Mara makes a face of great surprise. Lake asks whether the sea can laugh that loud."
        "Tom sent the king looking for a sea he could not keep."
        :after #("rescue-boat")
        :pattern "hear ?thing continue")

      (Beat "set-stage" "set-stage" lake.id
        "Lake takes a little paper hat from their pocket and sets it on the board. ‘For the king,’ they say. They point out a flat paper gate and a paper hill beside the boat. ‘He can go through the gate, or he can go up the hill. He can't do both at once, because there's only one boat.’ Tom nods at the three shapes."
        "Lake put the paper hat on the board and offered two places."
        :after #("tom-continues") :reveal #(#(hat board))
        :pattern "ask ?thing to set the stage")

      (Beat "ask-ending" "ask-ending" mara.id
        "Mara keeps the key ring in her hand and speaks in her important king voice again. ‘If I can't lock up the sea, where shall my ship go?’ She waits. Lake points first at the gate, then at the hill. Tom says he can tell a different ending for each. Neither paper place has the boat on it yet."
        "Mara left the king's last turn to the listener."
        :after #("set-stage")
        :pattern "hear ?thing ask for an ending")

      (Beat "choose-gate" "choose-gate" lake.id
        "You tell Lake you want the gate. They smile. ‘Then the king will have to get past it, and I think his hat is too tall.’ Tom squints at the small paper hat as if it were a tall building. The boat stays on the board while they wait for you to move it. Mara keeps a straight face with some difficulty."
        "The visitor chose the gate without moving the boat."
        :after #("ask-ending") :group "ring-tale-ending"
        :pattern "choose the gate with ?thing")

      (Beat "place-gate" "place-gate" boat
        "You slide the boat onto the flat paper gate. Its pointed end rests across the top of the drawn arch. Lake follows the movement with one finger but doesn't touch the boat. ‘Oh,’ they say, ‘he didn't go through it. He's on it!’ Tom looks very pleased. Mara asks him what a king does with a gate on his ship."
        "The visitor moved the boat onto the paper gate."
        :after #("choose-gate") :reveal #(#(boat gate))
        :pattern "sail ?thing onto the gate")

      (Beat "gate-scene" "gate-scene" tom.id
        "Tom makes the king look up at the gate. ‘That's not a gate,’ says the king. ‘It's my new hat.’ Tom holds his hands above his head to show how wide it is. Lake laughs. ‘He can't see!’ The king walks into an imaginary door, says sorry to it, and asks the door to move. The boat stays on the gate."
        "Tom made the gate into the king's very large hat."
        :after #("place-gate")
        :pattern "hear ?thing tell the gate ending")

      (Beat "gate-end" "gate-end" mara.id
        "Mara gives the king one last important line. ‘A king must always know where he is going!’ Lake taps the board, well away from the boat. ‘Then take the gate off your head.’ Mara lets the king consider this for a long moment. ‘Perhaps after tea,’ he says. Tom's door makes another patient squeak, and Lake laughs again."
        "The king kept his gate hat for the end of the story."
        :after #("gate-scene")
        :pattern "finish the gate tale with ?thing")

      (Beat "choose-hill" "choose-hill" lake.id
        "You tell Lake you want the hill. They look pleased. ‘There's room for the king and somebody else up there,’ they say. Tom asks whether a king would share the best view. ‘He might have to learn,’ Lake replies. The boat is still on the board; the hill waits beside it. Mara keeps the king's answer to herself for now."
        "The visitor chose the hill without moving the boat."
        :after #("ask-ending") :group "ring-tale-ending"
        :pattern "choose the hill with ?thing")

      (Beat "place-hill" "place-hill" boat
        "You slide the boat onto the paper hill. Its pointed end reaches the top, while its other end rests on the slope. Lake leans sideways to see it. ‘That's a sea with a very sharp slope,’ they say. Tom puts on his king voice and gives a long, worried ‘Oh.’ Mara asks how the boat got up there. Tom says he is just about to explain."
        "The visitor moved the boat onto the paper hill."
        :after #("choose-hill") :reveal #(#(boat hill))
        :pattern "sail ?thing onto the hill")

      (Beat "hill-scene" "hill-scene" tom.id
        "‘The sea picked up the boat and set it on a hill,’ Tom says. ‘The king was so surprised that he sat down. Then he found someone was already sitting there.’ Lake supplies a tiny voice: ‘You're on my lunch.’ The king jumps up, finds a flat biscuit on his coat, and offers half back. The boat stays on the hill."
        "Tom gave the king unexpected company on the hill."
        :after #("place-hill")
        :pattern "hear ?thing tell the hill ending")

      (Beat "hill-end" "hill-end" mara.id
        "Mara gives the king one last important line. ‘I shall share my hill with you!’ Lake folds their arms. ‘It's my hill,’ they say in the tiny voice. The king has to think about that. At last he asks if he may stay for the other half of the biscuit. Tom says yes, but only if the king sits on the grass this time."
        "The king asked to share the hill instead of claiming it."
        :after #("hill-scene")
        :pattern "finish the hill tale with ?thing")

      (Beat "ring-talk" "ring-talk" mara.id
        "Mara opens her fingers just enough to show the small steel ring, then closes them around it again. ‘This is mine. It usually has a place on the hook at home, but I brought it with me.’ She gives it a gentle turn. ‘It's useful to unlock things, not for keeping a sea. The king may have to find another plan.’"
        "Mara showed her own ring and kept it in her hand."
        :pattern "ask ?thing about the ring")

      (Beat "boat-talk" "boat-talk" tom.id
        "Tom shows you how he folded the sides of the paper boat. ‘I wanted a ship with a point at each end, so it could go either way without turning.’ He puts his hands together to show the folds rather than moving the boat. ‘Mara says it looks like a hat. That only means it's a ship for a very small head.’"
        "Tom described the folds of his paper boat."
        :pattern "ask ?thing about the boat")

      (Beat "hat-talk" "hat-talk" lake.id
        "Lake shows you with their fingers how small a head would fit the paper hat. ‘The king thinks it makes him tall,’ they say. ‘I think it makes him look like a folded letter.’ Tom tries to hold his mouth straight and fails. Lake adds, ‘If he sends himself to the sea, I hope somebody writes the address on him.’"
        "Lake imagined the king as a folded letter."
        :after #("set-stage")
        :pattern "ask ?thing about the hat")

      (Beat "shadow-talk" "shadow-talk" lake.id
        "Lake points to Mara's boot. ‘I saw the dark shape move when she moved her foot. Water doesn't do that.’ They make a small step to show how a shadow follows. Mara tries a step too, and Lake nods to show she did it right. ‘The king could still call it a sea,’ Lake says, ‘but his ship would need feet.’"
        "Lake explained how they recognized the shadow."
        :after #("lake-correction")
        :pattern "ask ?thing about the shadow")

      (Beat "sea-talk" "sea-talk" tom.id
        "Tom says he likes giving the sea a voice like a squeak because nobody expects it. ‘A great big sea could say a very small thing and still make the king listen.’ He tries a squeak, then a roar. Mara jumps at the squeak and not the roar. ‘See?’ Tom says. ‘I didn't even need the loud one.’"
        "Tom explained the small voice of the sea."
        :after #("tom-continues")
        :pattern "ask ?thing about the sea")

      (Beat "king-talk" "king-talk" mara.id
        "Mara says she likes playing the king because he is so sure of himself. ‘He has an important answer before he has heard the question. That gives the rest of us time to catch him out.’ Lake asks if the king ever listens. Mara lowers her voice. ‘When he does, he hears much better stories than his own.’"
        "Mara explained why she likes playing the king."
        :after #("tom-continues")
        :pattern "ask ?thing about the king")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {mara.id street.id tom.id street.id lake.id street.id}
    :props {ring.id mara.id
            board street.id patch street.id boat board
            gate board hill board hat lake.id}
    :local {board (Entity "feature" "the story board" #("board")
                    "A small board gives the paper shapes a flat place.")
            patch (Entity "feature" "the dry patch" #("patch")
                    "A dry patch beside the curb.")
            boat (Entity "feature" "the paper boat" #("boat")
                   "A small folded paper boat with a point at each end.")
            gate (Entity "feature" "the paper gate" #("gate")
                   "A flat paper gate with an arch drawn on it.")
            hill (Entity "feature" "the paper hill" #("hill")
                   "A flat paper hill with a pointed top.")
            hat (Entity "feature" "the paper hat" #("hat")
                  "A little folded paper hat for the king.")}
    :fixtures [ring.id board patch boat gate hill hat]
    :open-holders {board "on" patch "on" gate "on" hill "on"}
    :aliases {mara.id #("mara") tom.id #("tom") lake.id #("lake")
              ring.id #("key ring" "ring")}
    :answers {"where is the paper boat" boat-place
              "where is maras key ring" ring-place
              "where is the paper hat" hat-place
              "what happened at the gutter" gutter-story
              "what did lake correct" lake-correction
              "which ending did we choose" ending-choice
              "how is the story going" story-progress}
    :village v))

(setv common
  #("hear mara begin"
    "where is the paper boat"
    "tip the paper boat toward the gutter"
    "where is the paper boat"
    "hear lake correct mara"
    "where is the paper boat"
    "lift the paper boat to the board"
    "where is the paper boat"
    "hear tom continue"
    "ask lake to set the stage"
    "hear mara ask for an ending"
    "where is the paper boat"))

(setv gate-path
  #("choose the gate with lake"
    "where is the paper boat"
    "sail the paper boat onto the gate"
    "where is the paper boat"
    "hear tom tell the gate ending"
    "finish the gate tale with mara")
  hill-path
  #("choose the hill with lake"
    "where is the paper boat"
    "sail the paper boat onto the hill"
    "where is the paper boat"
    "hear tom tell the hill ending"
    "finish the hill tale with mara")
  extra-talk
  #("ask mara about the ring"
    "ask tom about the boat"
    "ask lake about the hat"
    "ask lake about the shadow"
    "ask tom about the sea"
    "ask mara about the king"))

(setv walkthroughs
  {"gate-end" (+ common gate-path)
   "hill-end" (+ common hill-path)}
  optional-walkthroughs
  {"gate-end" (+ common extra-talk gate-path)
   "hill-end" (+ common extra-talk hill-path)})
