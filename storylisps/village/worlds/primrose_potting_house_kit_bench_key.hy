"An oval key and a paper crown on Low Meadow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "primrose-potting-house-kit-bench-key")
      house (v.fact "primrose-potting-house")
      road (v.fact "low-meadow")
      abel (v.fact "abel-nunn")
      blythe (v.fact "blythe-pope"))

(assert (and (= (key.one "owner") house.id)
             (key.allowed? "shift" abel.id)
             (= (key.attribute "base") "steel")))
(assert (= (get house.fields "access") "staff"))
(assert (and (= (house.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (= (get abel.fields "pronouns") "he"))
(assert (= (get blythe.fields "pronouns") "she"))

(setv entry-room road.id
      anchor-facts #("primrose-potting-house-kit-bench-key"
                     "primrose-potting-house" "low-meadow"
                     "abel-nunn" "blythe-pope")
      tray "crown-tale-tray"
      ground "crown-tale-ground"
      crown "crown-tale-crown"
      pot "crown-tale-pot"
      boat "crown-tale-boat"
      arch "crown-tale-arch")

(defn key-place [w] (at-item w key.id))
(defn crown-place [w] (at-item w crown))
(defn arch-place [w] (at-item w arch))

(defn choice-state [w]
  (cond
    (in "choose-hat" w.story)
      "You chose a hat for the pot."
    (in "choose-sail" w.story)
      "You chose a sail for the paper boat."
    (in "invite" w.story)
      "Blythe has offered you a hat or a sail; you haven't chosen."
    True
      "Blythe hasn't yet offered an ending."))

(defn mishap-state [w]
  (cond
    (in "test-arch" w.story)
      "Blythe tried to pass the pot through her little arch. The pot bumped the crown off the tray. Abel later explained that the key is for adjusting a bench, not opening a door."
    (in "make-arch" w.story)
      "Blythe has made a little arch, but hasn't tested the pot against it."
    True
      "Blythe hasn't made her little arch yet."))

(defn tale-state [w]
  (cond
    (in "hat-finish" w.story)
      "The pot became mayor in a paper crown. Abel has taken the bench key back inside."
    (in "sail-finish" w.story)
      "The paper boat sailed in the story, with the crown for a sail. Abel has taken the bench key back inside."
    (in "hat-tale" w.story)
      "In Blythe's story, the pot has become a mayor in a paper crown."
    (in "sail-tale" w.story)
      "In Blythe's story, the crown is a sail and the pot has a place aboard."
    (in "place-hat" w.story)
      "The crown is on the pot. Blythe hasn't yet told that ending."
    (in "place-sail" w.story)
      "The crown is on the paper boat. Blythe hasn't yet told that ending."
    (in "listen" w.story)
      "Blythe's story has a pot, a key and a mayor who wants a fine entrance."
    True
      "Blythe hasn't begun her story."))

(setv story-type
  (connected-story
    "Blythe's Mayor and Abel's Key"
    road.id
    "A paper crown slides across a tray on Low Meadow and stops against a clay pot. Blythe catches the tray with both hands. ‘My mayor nearly lost his hat before he had a head,’ she says. Abel, outside the Potting House, smiles. He has a bench key to attend to; Blythe wants a listener for a story."
    "Hear Blythe's story and change its ending with the paper crown."
    {"hat-finish" #("pot-mayor" "The paper crown stays on the pot.")
     "sail-finish" #("boat-mayor" "The paper crown stays on the boat.")}
    #(
      (Beat "listen" "hear-mayor" blythe.id
        "Blythe taps the pot. ‘Once there was a mayor who was a pot. He wanted a great entrance, but he couldn't agree with his own feet about where to go.’ She looks at the pot's flat bottom. ‘That was because he hadn't any.’ Abel's smile comes quickly. Blythe points at the paper crown and asks you to listen for the place where her story needs help."
        "Blythe began a story about a pot who wanted a great entrance."
        :pattern "hear the mayor from ?thing")

      (Beat "fetch-key" "bring-bench-key" abel.id
        "Abel says he was about to attend to the Potting House bench key. He goes inside and comes back with the small, gray steel key from its hook. ‘It's for adjusting a bench,’ he says. He lays it on the tray beside Blythe's props so she can see its oval shape. ‘I'm keeping it here for a moment, not lending it.’"
        "Abel brought the bench key outside and laid it on the tray."
        :after #("listen")
        :reveal #(#(key.id tray))
        :pattern "invite ?thing to show the bench key")

      (Beat "make-arch" "fold-mayor-arch" blythe.id
        "‘A key!’ Blythe says. ‘Then my mayor needs a door.’ She folds a small paper arch and stands it on the tray. The key would pass under it, though the clay pot is much wider. Blythe bends close, pleased with the neat fold. ‘A very great entrance,’ she says. Abel opens his mouth, but she is already looking at the pot."
        "Blythe made an arch sized for the key."
        :after #("fetch-key")
        :reveal #(#(arch tray))
        :pattern "watch ?thing make an entrance")

      (Beat "test-arch" "try-mayor-arch" blythe.id
        "Blythe slides the pot toward the arch. Its side catches the paper before it can pass through, and its other side bumps the crown off the tray. The crown lands on a dry patch beside the path. Blythe looks hard at the pot, then laughs. ‘My mayor has stopped the entire line.’ The pot and the arch remain on the tray."
        "The pot caught at the arch and knocked the crown onto the ground."
        :after #("make-arch")
        :reveal #(#(crown ground))
        :pattern "test the entrance with ?thing")

      (Beat "explain-key" "explain-bench-key" abel.id
        "Abel points to the key. ‘I should have said it sooner. It adjusts a bench; it doesn't open the Potting House door.’ Blythe looks from the key to her tiny arch. ‘Then I've made a door for a key that doesn't need one, and a mayor who can't use it.’ Abel nods. ‘That's a difficult job for a door.’"
        "Abel explained the key's use; Blythe understood her mistake."
        :after #("test-arch")
        :pattern "ask ?thing what the key adjusts")

      (Beat "invite" "offer-crown-ending" blythe.id
        "Blythe points to the crown on the ground, then to the pot and the little paper boat on the tray. ‘You could give the mayor a hat. Or turn the crown into a sail, and let him go by boat instead.’ She leaves the crown where it fell. ‘Choose first. Then you can place it, and I'll tell the ending you give me.’"
        "Blythe offered a hat ending and a sail ending."
        :after #("explain-key")
        :pattern "ask ?thing for two endings")

      (Beat "choose-hat" "choose-pot-hat" blythe.id
        "‘A hat,’ you say. Blythe gives the pot a polite little bow. ‘Then he can be mayor without going through my door at all.’ She holds the tray steady for you, but neither of you moves the crown yet. Abel watches the paper arch. ‘It can still be a great entrance,’ he says. ‘For someone much thinner.’"
        "You chose the hat ending; the crown has not moved."
        :after #("invite")
        :group "crown-ending"
        :pattern "choose the hat with ?thing")

      (Beat "place-hat" "set-pot-crown" blythe.id
        "You pick the paper crown up from the dry patch and set it on the clay pot. Its points stand above the rim. Blythe keeps the tray steady until you have let go, then takes her hands away. ‘Oh, he looks pleased with himself,’ she says. The little arch is still beside him, much too narrow for his round sides."
        "You moved the crown from the ground onto the pot."
        :after #("choose-hat")
        :reveal #(#(crown pot))
        :pattern "set the crown on the pot with ?thing")

      (Beat "hat-tale" "tell-pot-ending" blythe.id
        "Blythe gives a little cough. ‘The mayor put on his crown and made a speech to the door. The door didn't answer. This was the best speech the mayor had ever heard.’ She gives the pot a very proper look, then lets it go. ‘So he stayed exactly where he was and opened the village from there.’ The crown remains on the pot."
        "Blythe told the ending in which the pot becomes mayor."
        :after #("place-hat")
        :pattern "hear the crowned ending from ?thing")

      (Beat "hat-answer" "answer-pot-mayor" abel.id
        "Abel studies the pot as if waiting for a reply. ‘Does the mayor have any plans for the bench?’ he asks. Blythe says the mayor has assigned a door to look into it. Abel gives the paper arch a short bow. The points of the crown throw small shadows on the pot; neither the pot nor the arch has to move for the meeting."
        "Abel added a question to the story of the mayor in the crown."
        :after #("hat-tale")
        :pattern "ask ?thing to meet the mayor")

      (Beat "hat-finish" "close-pot-story" abel.id
        "Abel lifts the bench key from the tray and takes it back to its hook inside the Potting House. When he returns to the street, the crown is still on the pot. Blythe asks whether the mayor has given him an answer. Abel looks at the silent pot. ‘He says the door is handling it,’ he says quietly."
        "Abel returned the key; the crown remains on the pot."
        :after #("hat-answer")
        :reveal #(#(key.id house.id))
        :pattern "finish the crowned story with ?thing")

      (Beat "choose-sail" "choose-boat-sail" blythe.id
        "‘A sail,’ you say. Blythe turns to look at the paper boat. ‘Then the mayor can go around the door. That may take him longer, but he won't have to ask it to move.’ She steadies the tray for you. The crown is still on the ground; you have chosen what to do with it, but haven't placed it yet."
        "You chose the sail ending; the crown has not moved."
        :after #("invite")
        :group "crown-ending"
        :pattern "choose the sail with ?thing")

      (Beat "place-sail" "set-boat-sail" blythe.id
        "You pick the paper crown up from the dry patch and set it on the paper boat. Its points stand up like a small, uneven sail. Blythe holds the tray until you let go. ‘A boat with a hat,’ she says, then shakes her head. ‘No, a sail. I must let it be a sail if the mayor is to get anywhere.’"
        "You moved the crown from the ground onto the boat."
        :after #("choose-sail")
        :reveal #(#(crown boat))
        :pattern "set the crown on the boat with ?thing")

      (Beat "sail-tale" "tell-boat-ending" blythe.id
        "Blythe lifts a finger toward the paper sail. ‘The mayor went by boat. He gave the wind a long speech, and the wind blew him away before he could finish.’ She waits while Abel laughs. ‘He liked that so much he went back and started again.’ The pot stays on the tray; in the story, it has a place aboard."
        "Blythe told the ending in which the mayor goes by boat."
        :after #("place-sail")
        :pattern "hear the sailing ending from ?thing")

      (Beat "sail-answer" "answer-boat-mayor" abel.id
        "Abel leans toward the boat. ‘What did the door do while the mayor was going by boat?’ Blythe considers it. ‘It stood there and was very good at being a door. At last someone said thank you to it.’ Abel looks at the little paper arch. ‘A fine afternoon for both of them, then.’ The crown stays on the boat, with its points above the folded sides."
        "Abel added a question to the story of the mayor's trip by boat."
        :after #("sail-tale")
        :pattern "ask ?thing about the sailing mayor")

      (Beat "sail-finish" "close-boat-story" abel.id
        "Abel lifts the bench key from the tray and takes it back to its hook inside the Potting House. When he returns to the street, the crown is still on the paper boat. Blythe asks whether the mayor has sent him a message. Abel looks at the little sail. ‘Only a very long speech,’ he says quietly."
        "Abel returned the key; the crown remains on the boat."
        :after #("sail-answer")
        :reveal #(#(key.id house.id))
        :pattern "finish the sailing story with ?thing")

      (Beat "pot-voice" "ask-pot-voice" blythe.id
        "‘How does a pot make a speech?’ you ask. Blythe draws herself up and speaks in a deep, slow voice. ‘Pots, all of you.’ She stops and waits. ‘That's as far as he gets when he's hungry.’ Abel suggests that a pot might be hungry for soil. ‘Then his next speech will be about lunch,’ Blythe says, and gives you a quick smile."
        "Blythe gave the pot mayor a voice."
        :after #("listen")
        :pattern "ask ?thing for the pots voice")

      (Beat "key-shape" "ask-key-shape" abel.id
        "Abel describes the key's oval shape with one finger in the air. ‘It's small, steel and gray, with a plain face. The round edge feels comfortable in the hand.’ Blythe says a mayor could use that shape for a very small mirror. Abel smiles. ‘He'd have to bring his own face. This one doesn't shine enough for that.’"
        "Abel described the bench key's shape and finish."
        :after #("fetch-key")
        :pattern "ask ?thing about the keys shape")

      (Beat "recall-bump" "recall-crown-bump" blythe.id
        "Blythe remembers sliding the pot toward her paper entrance. ‘I watched the door, not the other side of the pot. The crown went over the edge before I could catch it.’ She holds her hands apart to show the width she had missed. ‘I thought small and drew small. The mayor arrived with a much bigger bottom than my plan.’"
        "Blythe recalled how the crown fell."
        :after #("test-arch")
        :pattern "ask ?thing what made the crown fall")

      (Beat "key-joke" "ask-key-joke" abel.id
        "‘Could a bench key be in the story?’ you ask. ‘Of course,’ Abel says. ‘It could adjust the mayor's chair until his feet reach the floor.’ Blythe looks at the pot's flat bottom. Abel adds, ‘That could take some time.’ He makes a small turning motion with his hand, and Blythe laughs at the thought of the patient little key."
        "Abel imagined a job for the bench key in the story."
        :after #("explain-key")
        :pattern "ask ?thing for a key joke")

      (Beat "boat-fold" "ask-boat-fold" blythe.id
        "Blythe points out the folded sides of the little paper boat. ‘I made it from a square. It looked more like a hat at first, so I opened it again and brought the corners together.’ She pauses. ‘Now it looks like a boat, unless you put it on your head. Please don't; I don't want to tell that story yet.’"
        "Blythe described folding the paper boat."
        :after #("invite")
        :pattern "ask ?thing how the boat was made")

      (Beat "door-job" "ask-door-job" abel.id
        "Abel looks at the little arch. ‘Blythe made it for a key, before she knew what the key was for. It was too narrow for the pot when she tried it.’ He holds up a finger beside the arch without touching it. ‘It might still make a fine entrance for that finger. I'm not sure the finger wants the job.’"
        "Abel remembered the first test of the arch and found it another use."
        :after #("test-arch")
        :pattern "ask ?thing about the little entrance")
    )
    :rooms [road.id house.id]
    :closed [house.id]
    :cast {abel.id road.id blythe.id road.id}
    :props {key.id house.id
            tray road.id ground road.id crown tray
            pot tray boat tray arch None}
    :local {
      tray (Entity "feature" "the story tray" #("tray")
             "A small tray with room for Blythe's paper and clay props.")
      ground (Entity "feature" "the dry patch" #("patch")
               "A dry patch beside the paved path.")
      crown (Entity "feature" "the paper crown" #("crown")
              "A light paper crown with several pointed folds.")
      pot (Entity "feature" "the clay pot" #("pot")
            "A little round clay pot with a flat bottom.")
      boat (Entity "feature" "the paper boat" #("boat")
             "A small boat folded from paper.")
      arch (Entity "feature" "the paper arch" #("arch" "entrance")
             "A narrow folded paper arch.")}
    :fixtures [key.id tray ground crown pot boat arch]
    :open-holders {tray "on" ground "on" pot "on" boat "on"}
    :aliases {abel.id #("abel") blythe.id #("blythe")
              key.id #("bench key" "key")}
    :answers {
      "where is the bench key" key-place
      "where is the paper crown" crown-place
      "where is the paper arch" arch-place
      "what has the visitor chosen" choice-state
      "what happened to the crown" mishap-state
      "what is blythes story" tale-state}
    :village v))

(setv common
  #("hear the mayor from blythe"
    "where is the bench key"
    "invite abel to show the bench key"
    "where is the bench key"
    "watch blythe make an entrance"
    "where is the paper crown"
    "test the entrance with blythe"
    "where is the paper crown"
    "ask abel what the key adjusts"
    "ask blythe for two endings"))

(setv hat-route
  #("choose the hat with blythe"
    "what has the visitor chosen"
    "where is the paper crown"
    "set the crown on the pot with blythe"
    "where is the paper crown"
    "hear the crowned ending from blythe"
    "ask abel to meet the mayor"
    "finish the crowned story with abel"))

(setv sail-route
  #("choose the sail with blythe"
    "what has the visitor chosen"
    "where is the paper crown"
    "set the crown on the boat with blythe"
    "where is the paper crown"
    "hear the sailing ending from blythe"
    "ask abel about the sailing mayor"
    "finish the sailing story with abel"))

(setv walkthroughs
  {"hat-finish" (+ common hat-route)
   "sail-finish" (+ common sail-route)})

(setv optional-talk
  #("ask blythe for the pots voice"
    "ask abel about the keys shape"
    "ask blythe what made the crown fall"
    "ask abel for a key joke"
    "ask blythe how the boat was made"
    "ask abel about the little entrance"
    "what happened to the crown"
    "where is the paper arch"
    "what is blythes story"))

(setv optional-walkthroughs
  {"hat-finish" (+ common optional-talk hat-route)
   "sail-finish" (+ common optional-talk sail-route)})
