"An outdoor story with a loaf for an ending."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "cress-print-room-kit-bench-key")
      print-room (v.fact "cress-print-room")
      road (v.fact "fern-road")
      miles (v.fact "miles-knox")
      ewan (v.fact "ewan-knox")
      miles-pronouns (get miles.fields "pronouns")
      ewan-pronouns (get ewan.fields "pronouns")
      room-access (get print-room.fields "access")
      road-access (road.attribute "access")
      stage "loaf-tale-stage"
      boat "loaf-tale-boat"
      hat "loaf-tale-hat"
      loaf "loaf-tale-loaf"
      clue "loaf-tale-clue")

(assert (= (key.one "owner") print-room.id))
(assert (and (key.allowed? "shift" miles.id) (key.allowed? "lend" miles.id)))
(assert (= (key.attribute "base") "steel"))
(assert (and (= room-access "staff") (= road-access "open")))
(assert (and (= miles-pronouns "he") (= ewan-pronouns "he")))

(setv entry-room road.id
      anchor-facts #("cress-print-room-kit-bench-key" "cress-print-room"
                     "fern-road" "miles-knox" "ewan-knox"))

(defn key-place [w]
  (at-item w key.id))

(defn loaf-place [w]
  (at-item w loaf))

(defn clue-place [w]
  (cond
    (= (.get w.positions clue) stage)
      "The clue card is open on the little stage."
    (= (.get w.positions clue) ewan.id)
      "Ewan has folded the clue card and holds it out of sight."
    True "The clue card has not shown up."))

(defn clue-words [w]
  (cond
    (= (.get w.positions clue) stage)
      "The card shows a king wearing a loaf on his head."
    (in "read-clue" w.story)
      "You saw a king wearing a loaf on his head before Ewan folded the card."
    (= (.get w.positions clue) ewan.id)
      "Ewan folded the card before you read it. Its picture is hidden now."
    True "You haven't seen a clue card yet."))

(defn ending-plan [w]
  (cond
    (in "hat-ending" w.story)
      "The king wears the loaf on his paper hat."
    (in "boat-ending" w.story)
      "The loaf has sailed away on the paper boat."
    (in "move-hat" w.story)
      "The loaf is on the paper hat; Ewan has not finished the story."
    (in "move-boat" w.story)
      "The loaf is on the paper boat; Ewan has not finished the story."
    (in "choose-hat" w.story)
      "You chose the king's hat. The loaf has not moved yet."
    (in "choose-boat" w.story)
      "You chose the boat. The loaf has not moved yet."
    (in "offer-ending" w.story)
      "Ewan is waiting for you to choose the boat or the hat."
    True "Ewan has not offered a choice of endings yet."))

(defn key-story [w]
  (cond
    (in "return-key" w.story)
      "Miles showed the key on the stage, then picked it up again."
    (in "show-key" w.story)
      "Miles has set the key on the stage so you can see it."
    (in "fetch-key" w.story)
      "Miles brought the key outside and holds it."
    (in "talk-key" w.story)
      "Miles has described the key, but has not brought it outside."
    True "Miles has not brought the key outside."))

(setv story-type
 (connected-story
  "Miles and the King of Bread"
  road.id
  "A paper king flies across Fern Road and lands face down on a little wooden stage. Ewan catches the stage before it tips. Miles catches his breath and says, very softly, ‘That wasn't the ending I had in mind.’ Ewan turns the paper king over. He has a large blank space where his crown ought to be."
  "Help Ewan tell the king's story and give its ending a place on the little stage."
  {"boat-ending" #("bread-aboard" "The paper boat rests on the stage with the loaf aboard.")
   "hat-ending" #("bread-crown" "The paper hat rests on the stage with the loaf on top.")}
  #(
   (Beat "greet-ewan" "greet-ewan" ewan.id
    "Ewan sets the king upright against a fold in the stage. ‘He was going to have a fine crown,’ he says, ‘but Dad says it looks like a loaf.’ Miles gives the paper a doubtful look. Ewan grins. ‘That is why I asked him to help with the story. He knows a loaf when he sees one. Usually.’"
    "Ewan wants to tell a story about his paper king."
    :pattern "greet ?thing and the king")

   (Beat "talk-key" "talk-key" miles.id
    "Miles points at the king's blank head. ‘I thought an oval might make a crown. Then I remembered the little key at the print room. It's an oval, too, but it isn't a crown or a nose.’ Ewan says a king with a key for a nose would have trouble eating. Miles tries not to laugh and fails."
    "Miles thought of the print room's oval key."
    :after #("greet-ewan") :pattern "ask ?thing about the oval")

   (Beat "fetch-key" "fetch-key" miles.id
    "‘I'll bring it out for a moment,’ Miles says. He goes to the print room himself and returns with the small steel key in his hand. He says it is for adjusting the print room kit bench, not for the king's face. Ewan leans close, then pulls back. ‘A very stern nose,’ he says. Miles keeps hold of the key."
    "Miles brought the print room key outside and holds it."
    :after #("talk-key") :reveal #(#(key.id miles.id))
    :pattern "ask ?thing to bring the key")

   (Beat "show-key" "show-key" miles.id
    "Miles sets the actual key on the edge of the wooden stage. Its gray surface is dull in the soft light; the oval is plain on both sides. ‘There,’ he says. ‘No eyes, no mouth, and no crown.’ Ewan bends to see. ‘It would still be a better king than the one in my story,’ he says."
    "Miles set the key on the stage for a closer look."
    :after #("fetch-key") :reveal #(#(key.id stage))
    :pattern "ask ?thing to show the key")

   (Beat "return-key" "return-key" miles.id
    "Miles lifts the key from the stage and holds it again. ‘The print room owns this. I'll take it back when we're done,’ he says. Ewan gives the king a little bow. ‘Your nose has gone home early, my king.’ Miles points out that the key is still in his hand. ‘Then it has gone almost home,’ Ewan says."
    "Miles picked the key up from the stage."
    :after #("show-key") :reveal #(#(key.id miles.id))
    :pattern "ask ?thing to keep the key")

   (Beat "begin-tale" "begin-tale" ewan.id
    "Ewan opens the rest of his paper stage. A little boat, a paper hat and a cutout loaf stand beside the king. ‘Once there was a king who wanted everyone to like his crown,’ he says. ‘He had no crown, so he wore a saucepan. The saucepan was not pleased.’ Miles makes a small clattering sound."
    "Ewan began the story and set out its paper pieces."
    :after #("return-key")
    :reveal #(#(boat stage) #(hat stage) #(loaf stage))
    :pattern "invite ?thing to begin the tale")

   (Beat "show-clue" "show-clue" miles.id
    "Miles reaches for what he thinks is the next part of the stage and opens a small card instead. An ink picture appears: a king with a loaf on his head. ‘Oh,’ he says. ‘I thought that was the boat.’ Ewan makes a grab for the card, but stops short. ‘You've shown the ending! Quick, have a look before I fold it.’"
    "Miles opened the clue card by mistake."
    :after #("begin-tale") :reveal #(#(clue stage))
    :pattern "watch ?thing open the fold")

   (Beat "read-clue" "read-clue" clue
    "You lean over the card while it is open. The king in the ink picture wears a loaf on his head; two little lines show it slipping toward his ear. Ewan peers over your shoulder. ‘That was one ending I drew,’ he says. ‘It doesn't have to be the one we tell.’ Miles keeps his hands well away from the folds."
    "You saw the king wearing a loaf in Ewan's picture."
    :after #("show-clue") :pattern "read the picture on ?thing")

   (Beat "fold-clue" "fold-clue" ewan.id
    "Ewan folds the card and takes it into his hand, with the picture inside. ‘There. The king can be surprised again.’ Miles looks at the boat and then at the hat. ‘I really did think it was the boat,’ he says. ‘The fold was in the same place.’ Ewan nods. ‘And now you know where the boat isn't.’"
    "Ewan folded the clue card and holds it out of sight."
    :after #("show-clue") :reveal #(#(clue ewan.id))
    :pattern "ask ?thing to fold the card")

   (Beat "offer-ending" "offer-ending" ewan.id
    "‘The king took the saucepan off,’ Ewan goes on, ‘because it kept falling over his eyes. He found a loaf instead. Just then a boat came past.’ He points to the paper pieces. ‘You can send the loaf away on the boat, or set it on the king's hat. Choose first; then you can move it yourself.’"
    "Ewan offered the boat and the hat as different endings."
    :after #("fold-clue") :pattern "ask ?thing for the ending choices")

   (Beat "choose-boat" "choose-boat" ewan.id
    "‘The boat,’ you say. Ewan puts a finger beside it without touching the loaf. ‘Then the king must decide whether to let his dinner sail away.’ Miles gives the king a long look. ‘He could ask where it is going, if nothing else.’ The loaf is still beside the other pieces, waiting for you to move it."
    "You chose the boat; the loaf has not moved."
    :after #("offer-ending") :group "loaf-ending"
    :pattern "choose the boat with ?thing")

   (Beat "move-boat" "move-boat" loaf
    "You slide the paper loaf onto the little boat. Its brown end rests just above the folded side. Ewan nudges the boat a little with one finger, and the loaf stays aboard. ‘The king waved the boat off,’ he says, ‘though his middle made a noise rather like a door opening.’ Miles makes the noise for him, slowly and with feeling."
    "You placed the loaf on the paper boat."
    :after #("choose-boat") :reveal #(#(loaf boat))
    :pattern "slide ?thing aboard")

   (Beat "boat-voice" "boat-voice" ewan.id
    "Ewan gives the boat a high voice. ‘I've never carried a royal dinner before. Do I need a hat?’ The king says he would like his dinner back. The boat says it is already busy carrying it. Miles laughs so hard that he has to start his door noise again. The loaf stays on the boat."
    "Ewan gave the boat a voice in the story."
    :after #("move-boat") :pattern "ask ?thing for the boat voice")

   (Beat "boat-bargain" "boat-bargain" miles.id
    "Miles thinks for a moment. ‘The king could offer the boat a saucepan in exchange.’ Ewan makes the boat consider this. ‘Does the saucepan like water?’ Miles says he doesn't know, but it didn't like being worn. Ewan decides the boat should think about the offer on its journey. Neither of them moves the loaf."
    "Miles offered the boat a saucepan in the story."
    :after #("boat-voice") :pattern "ask ?thing for a boat bargain")

   (Beat "boat-ending" "boat-ending" ewan.id
    "‘So the loaf sailed away,’ Ewan says, ‘and the king had a saucepan for supper. He found it rather hard to eat.’ Miles gives a slow, deliberate nod. ‘He should have taken the lid off first.’ Ewan makes the paper king bow toward you. The boat remains on the stage, with the loaf still aboard."
    "The story ended with the loaf aboard the boat."
    :after #("boat-bargain") :pattern "finish the boat tale with ?thing")

   (Beat "choose-hat" "choose-hat" ewan.id
    "‘The hat,’ you say. Ewan holds the paper king steady, leaving the loaf where it is. ‘Then the king can have a crown after all. He may have to stop himself from eating it.’ Miles considers the little hat. ‘A crown should fit,’ he says. ‘This one might fit better after lunch.’ You can place the loaf yourself."
    "You chose the hat; the loaf has not moved."
    :after #("offer-ending") :group "loaf-ending"
    :pattern "choose the hat with ?thing")

   (Beat "move-hat" "move-hat" loaf
    "You lift the cutout loaf and set it on the paper hat above the king's face. For a moment it leans to one side, but the fold holds it. ‘His crown smells lovely,’ Ewan says in his king voice. Miles gives a bow to the loaf rather than the king. ‘You have excellent taste, my king,’ he says."
    "You placed the loaf on the paper hat."
    :after #("choose-hat") :reveal #(#(loaf hat))
    :pattern "crown the king with ?thing")

   (Beat "hat-voice" "hat-voice" ewan.id
    "Ewan makes the king speak through a very small mouth. ‘Nobody may eat my crown,’ he says. Then he changes his voice. ‘Not even you?’ asks the hat. The king says above all, not him, because he is most likely to try. Miles presses his lips together. The loaf stays balanced on the paper hat."
    "Ewan gave the king with a crown a voice in the story."
    :after #("move-hat") :pattern "ask ?thing for the king voice")

   (Beat "hat-bargain" "hat-bargain" miles.id
    "Miles offers the king a deal. ‘You can have a thin piece if you let the hat wear the saucepan tomorrow.’ Ewan makes the king think about this for a long time. ‘Only if the saucepan agrees,’ he says at last. Miles gives another bow, this time to the hat. The loaf remains on its fold."
    "Miles offered the king a thin piece in the story."
    :after #("hat-voice") :pattern "ask ?thing for a crown bargain")

   (Beat "hat-ending" "hat-ending" ewan.id
    "‘The king wore his loaf all afternoon,’ Ewan says. ‘At supper he took a tiny bite and forgot where he had put his crown.’ Miles looks up at the paper loaf. ‘Did he find it?’ ‘Yes,’ Ewan says. ‘It was on his head, except for the bit in his mouth.’ The loaf stays on the hat."
    "The story ended with the loaf on the king's hat."
    :after #("hat-bargain") :pattern "finish the crown tale with ?thing")

   (Beat "ask-stage" "ask-stage" ewan.id
    "Ewan taps the edge of the wooden stage. ‘I wanted the king to stand up without me holding him the whole time. The paper folds do most of the work.’ He shows you the crease behind the king without moving any of the pieces. ‘I can use the same king for another story, even if he has a different ending today.’"
    "Ewan explained how the paper king stands."
    :after #("begin-tale") :pattern "ask ?thing about the stage")

   (Beat "ask-shape" "ask-shape" miles.id
    "Miles draws an oval in the air with his finger. ‘The key is plain and gray. I thought Ewan might like the shape, not the key itself, for his picture.’ Ewan says an oval can be a face, a loaf or a very small boat seen from above. ‘Or a saucepan lid,’ Miles adds. They both look at the king."
    "Miles explained why the key's shape made him think of the story."
    :after #("talk-key") :pattern "ask ?thing about the shape")
   )
  :rooms [road.id print-room.id]
  :closed [print-room.id]
  :cast {miles.id road.id ewan.id road.id}
  :props {key.id print-room.id stage road.id boat None hat None loaf None clue None}
  :local {stage (Entity "feature" "little stage" #("stage" "wooden stage")
                        "A small wooden stage stands beside the public path.")
          boat (Entity "feature" "paper boat" #("boat")
                       "A folded paper boat has room for one small paper loaf.")
          hat (Entity "feature" "paper hat" #("hat")
                      "A paper hat stands above the king's face.")
          loaf (Entity "feature" "paper loaf" #("loaf")
                       "A brown paper loaf is cut small enough for the boat or the hat.")
          clue (Entity "feature" "clue card" #("card")
                       "An ink picture shows a king wearing a loaf on his head.")}
  :fixtures [key.id stage boat hat loaf clue]
  :open-holders {stage "on" boat "on" hat "on"}
  :aliases {miles.id #("miles") ewan.id #("ewan") key.id #("bench key" "key")}
  :answers {"where is the bench key" key-place
            "where is the paper loaf" loaf-place
            "where is the clue card" clue-place
            "what is on the clue card" clue-words
            "what is the ending" ending-plan
            "what did miles do with the key" key-story}
  :village v))

(setv common-start
 #("greet ewan and the king"
   "ask miles about the oval"
   "where is the bench key"
   "ask miles to bring the key"
   "where is the bench key"
   "ask miles to show the key"
   "where is the bench key"
   "ask miles to keep the key"
   "where is the bench key"
   "where is the paper loaf"
   "invite ewan to begin the tale"
   "where is the paper loaf"
   "where is the clue card"
   "watch miles open the fold"
   "where is the clue card"))

(setv common-finish
 #("what is on the clue card"
   "ask ewan to fold the card"
   "where is the clue card"
   "what is on the clue card"
   "ask ewan for the ending choices"))

(setv common (+ common-start common-finish))

(setv boat-route
 #("what is the ending"
   "choose the boat with ewan"
   "what is the ending"
   "where is the paper loaf"
   "slide paper loaf aboard"
   "where is the paper loaf"
   "what is the ending"
   "ask ewan for the boat voice"
   "ask miles for a boat bargain"
   "finish the boat tale with ewan"))

(setv hat-route
 #("what is the ending"
   "choose the hat with ewan"
   "what is the ending"
   "where is the paper loaf"
   "crown the king with paper loaf"
   "where is the paper loaf"
   "what is the ending"
   "ask ewan for the king voice"
   "ask miles for a crown bargain"
   "finish the crown tale with ewan"))

(setv walkthroughs
 {"boat-ending" (+ common boat-route)
  "hat-ending" (+ common hat-route)})

(setv longer-common
 (+ common-start
    #("read the picture on clue card"
      "ask ewan about the stage"
      "ask miles about the shape"
      "what is on the clue card"
      "ask ewan to fold the card"
      "where is the clue card"
      "what is on the clue card"
      "ask ewan for the ending choices")))

(setv optional-walkthroughs
 {"boat-ending" (+ longer-common boat-route)
  "hat-ending" (+ longer-common hat-route)})
