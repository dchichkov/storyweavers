"Erin's gloves give a goose two possible endings."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "erin-muir-gloves")
      erin (v.fact "erin-muir")
      sami (v.fact "sami-park")
      tao (v.fact "tao-park")
      home (v.fact "maplefold-29-maple-drive")
      road (v.fact "maple-drive")
      red-sill (v.fact "red-sill")
      patch "goose-tale-patch"
      table "goose-tale-table"
      boat "goose-tale-boat"
      hill "goose-tale-hill")

(assert (and (= (gloves.one "owner") erin.id)
             (gloves.allowed? "lend" erin.id)
             (gloves.allowed? "shift" erin.id)))
(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.attribute "hue") "green")
             (= (get gloves.fields "slot") "hook")))
(assert (and (= (get erin.fields "pronouns") "she")
             (= (get sami.fields "pronouns") "he")
             (= (get tao.fields "pronouns") "he")
             (in sami.id (tao.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in red-sill.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("erin-muir-gloves" "erin-muir" "sami-park" "tao-park"
                     "maplefold-29-maple-drive" "maple-drive" "red-sill"))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn boat-place [w]
  (at-item w boat))

(defn promise-state [w]
  (cond
    (in "lend" w.story)
      "Erin remembered her promise: the listener chooses the ending. She has agreed to lend the gloves for the chosen move."
    (in "promise" w.story)
      "Erin remembered promising Tao that the listener would choose the ending. She has not yet agreed to lend the gloves for a move."
    True
      "Erin has not yet spoken about a promise."))

(defn choice-state [w]
  (cond
    (in "roof" w.story)
      "The listener chose the boat. The gloves are on it as a green roof."
    (in "hill-move" w.story)
      "The listener chose the hill. The gloves are on it as a sleeping goose."
    (in "choose-boat" w.story)
      "The listener chose the boat, but the gloves have not been moved for that ending."
    (in "choose-hill" w.story)
      "The listener chose the hill, but the gloves have not been moved for that ending."
    True
      "No ending has been chosen."))

(defn tale-state [w]
  (cond
    (in "boat-voice" w.story)
      "Tao gave the goose a boat with a green roof, and Sami gave the roof a voice."
    (in "hill-voice" w.story)
      "Tao made the green shape on the hill a sleeping goose, and Sami tried to wake it."
    (in "mayor" w.story)
      "Tao's goose is mayor for a day. It has lost its hat and is looking for a place to rest."
    (in "listen" w.story)
      "Tao is about to tell a story about a goose and a hat."
    True
      "Tao has a story to tell, but it has not begun."))

(defn fall-state [w]
  (if (in "fall" w.story)
    (+ "Sami tipped the paper boat while trying to make it sail. "
       (boat-place w))
    "Sami has not yet tipped the paper boat."))

(setv story-type
  (connected-story
    "The Goose Who Borrowed a Roof"
    road.id
    "A paper boat tips in Sami's hand as he makes a loud splash with his mouth. Tao cries, ‘Not yet! That's the mayor's boat!’ Erin catches her breath and holds a pair of green gloves close. On Maple Drive a small table is ready for a story, but Sami's boat is already leaning toward the pavement."
    "Help Tao tell his story and choose what Erin's gloves become at the end."
    {"boat-end" #("goose-under-roof"
                  "The goose has a boat with a green roof; the gloves remain on the boat.")
     "hill-end" #("goose-on-hill"
                  "The goose is asleep on the hill; the gloves remain on the hill.")}
    #(
      (Beat "listen" "listen-story" erin.id
        "‘A goose is going to be mayor,’ Erin says, her warm voice almost lost under Sami's next splash. Tao puts up a hand. ‘The hat is mayor first. The goose just thinks it is.’ Erin laughs and lets him tell it his way. She keeps her green gloves together in her hand while Sami holds the paper boat balanced on his palm."
        "Erin invited the visitor to hear Tao's story."
        :pattern "listen to ?thing")

      (Beat "fall" "watch-sail" sami.id
        "Sami gives the boat a little push and makes a long, wet ‘Splash!’ He meant it to sail across his palm. Instead it slips off and lands on a dry patch beside the table. Tao looks at him. ‘You sank it before there was any water.’ Sami gives a bow. ‘A very fast boat,’ he says, and leaves it where it fell."
        "Sami tipped the boat onto the patch."
        :after #("listen")
        :reveal #(#(boat patch))
        :pattern "watch ?thing sail")

      (Beat "ask-ending" "ask-ending" tao.id
        "Tao crouches to see whether the boat has come apart. Its folds still hold. ‘I had an ending in mind,’ he says, ‘but I don't want to tell it if someone has a better one.’ He points at the cardboard hill on the table, then at the boat. Sami asks whether the mayor might have both. Tao gives him a long look."
        "Tao offered the listener a part in the ending."
        :after #("fall")
        :pattern "ask ?thing about the ending")

      (Beat "promise" "recall-promise" erin.id
        "Erin taps her hair against her shoulder. ‘I promised Tao last week that the person listening could choose how his next story ends. I nearly forgot.’ Tao smiles. ‘And you said you wouldn't move the gloves to make me choose your way.’ Erin nods. The pair stays in her hand; she wants to hear the choice before it becomes part of the story."
        "Erin remembered her promise to let the listener choose."
        :after #("ask-ending")
        :pattern "remind ?thing of the promise")

      (Beat "lend" "request-loan" erin.id
        "‘May I use the gloves for the ending?’ you ask. Erin turns the small wool pair over. ‘Yes, for this story. Once you've chosen, you may move them to the boat or the hill. Please leave them there while we finish.’ She keeps hold of them for now. Tao says a green roof would be good, but a green goose would be even better."
        "Erin agreed to lend the gloves for the chosen move."
        :after #("promise")
        :pattern "ask ?thing to lend the gloves")

      (Beat "set-boat" "set-boat" boat
        "You lift the paper boat from the dry patch and set it on the table beside the cardboard hill. One fold pops up like a little pointed seat. Sami leans close, then puts his hands behind his back. ‘No more boat trips until there's a story,’ he says. Tao tests the edge with a finger; the boat stays open."
        "The visitor moved the boat from the patch to the table."
        :after #("lend")
        :reveal #(#(boat table))
        :pattern "set ?thing on the table")

      (Beat "mayor" "hear-mayor" tao.id
        "Tao begins in a bright, important voice. ‘Once a goose found a mayor's hat. The hat said, “I am in charge.” The goose said, “Then why are you on my head?”’ Sami tries not to laugh and makes a small goose call instead. ‘The goose ran so fast that the hat blew away. Now the goose wants a quiet place to rest.’"
        "Tao told the first part of the goose story."
        :after #("set-boat")
        :pattern "hear ?thing tell the tale")

      (Beat "wind" "test-wind" sami.id
        "You ask Sami to show how the hat blew away. He blows across the table, carefully this time. The paper boat moves back and forth but does not fall; the cardboard hill stays still. ‘That was only a little wind,’ he says. Tao lifts his chin. ‘The hat was very light. It had nothing in it but important words.’ Erin's laugh comes out through her nose."
        "Sami tested a little wind across the table."
        :after #("mayor")
        :pattern "test the wind with ?thing")

      (Beat "possibilities" "hear-possibilities" erin.id
        "Erin holds the gloves where everyone can see the green wool. ‘They could make a roof over the boat,’ she says, ‘or they could be the goose asleep on the hill.’ Tao likes the sound of both. Sami wants the goose to tell the hat what to do. Erin looks at you instead. The choice is yours, and the gloves are still in her hand."
        "Erin offered two uses for the gloves."
        :after #("wind")
        :pattern "hear the two endings from ?thing")

      (Beat "choose-boat" "choose-boat" tao.id
        "‘The boat,’ you tell Tao. His eyes grow wider. ‘Then the goose can go in, and the hat can stand outside in the rain!’ Sami asks if a hat can knock on a door. ‘This one can,’ Tao says, ‘but it has to say please.’ Erin holds out the gloves for the next move. Choosing has not put them on the boat."
        "The listener chose the boat ending."
        :after #("possibilities")
        :group "goose-ending"
        :pattern "choose the boat with ?thing")

      (Beat "roof" "make-roof" erin.id
        "Erin lets you take the pair for the story. You spread the gloves across the paper boat, fingers together, making a low green roof. The boat's folds hold under their light weight. ‘A very fine roof,’ Sami says, peering under the edge. Tao lowers his voice. ‘The goose is inside. The hat is getting its feet wet.’"
        "The visitor moved Erin's gloves onto the boat."
        :after #("choose-boat")
        :reveal #(#(gloves.id boat))
        :pattern "spread the gloves over the boat with ?thing")

      (Beat "boat-voice" "voice-roof" tao.id
        "Tao speaks for the goose from under the green roof. ‘Who is there?’ Sami answers in a high voice, ‘The mayor's hat. I wish to come in.’ Tao pauses. ‘Have you brought the mayor?’ Sami looks at the boat, then at Tao. ‘No. I seem to have lost my goose.’ Erin presses a hand over her mouth."
        "Tao and Sami gave the boat ending its voices."
        :after #("roof")
        :pattern "give the boat a voice with ?thing")

      (Beat "boat-end" "finish-boat" sami.id
        "Sami gives the hat one last try. ‘Please, may I come in?’ Tao answers as the goose, ‘Only if you sit down and stop being mayor for a minute.’ Sami makes the sound of a hat sitting down. It is more like a small cough than anyone expected. Erin laughs aloud. The gloves stay spread over the paper boat while the three of you look at the tiny roof."
        "The hat asked in a polite way and sat beside the goose."
        :after #("boat-voice")
        :pattern "finish the boat tale with ?thing")

      (Beat "choose-hill" "choose-hill" tao.id
        "‘The hill,’ you tell Tao. ‘Good,’ he says. ‘The goose can sleep up there, and the hat will have to climb all the way up to ask for it back.’ Sami points out that a hat has no legs. ‘This one has a very good reason to find some,’ Tao says. Erin holds out the gloves; they are not on the hill yet."
        "The listener chose the hill ending."
        :after #("possibilities")
        :group "goose-ending"
        :pattern "choose the hill with ?thing")

      (Beat "hill-move" "make-goose" erin.id
        "Erin lets you take the pair for the story. You lay the gloves together on the cardboard hill, their fingers pointing down one side. From the table's edge the green shape looks rather like a goose with too many feet. Sami counts them and stops. ‘I'm not sure I want to wake it,’ he says. Tao makes a soft sound of sleep for the sleeping goose."
        "The visitor moved Erin's gloves onto the hill."
        :after #("choose-hill")
        :reveal #(#(gloves.id hill))
        :pattern "lay the gloves on the hill with ?thing")

      (Beat "hill-voice" "wake-goose" tao.id
        "Sami speaks for the hat in a small, tired voice. ‘Goose, I've gone up a hill. Please wake up.’ Tao makes the sound of sleep again, louder. Sami tries a fine mayor's voice. ‘That is an order!’ The sound of sleep stops. Tao opens one eye. ‘Then order me a pillow,’ he says. Erin has to hold the table while she laughs."
        "Tao and Sami gave the hill ending its voices."
        :after #("hill-move")
        :pattern "wake the goose with ?thing")

      (Beat "hill-end" "finish-hill" sami.id
        "Sami looks at the green shape and says, ‘I have no pillow. I am a hat.’ Tao answers, ‘That's close enough,’ and puts his cheek on his folded hands. Sami makes a soft thump as the hat sits beside the goose. The gloves remain on the cardboard hill. Erin says she has never heard a mayor work so hard for a rest."
        "The hat sat beside the sleeping goose."
        :after #("hill-voice")
        :pattern "finish the hill tale with ?thing")

      (Beat "splash-detail" "ask-splash" sami.id
        "‘I thought a splash would make the boat look faster,’ Sami says. ‘Then I pushed it before I thought about the edge of my hand.’ He makes a tiny splash instead, with his lips shut. Tao says that sounds like a fish trying not to wake anyone. Sami tries it again and nods. ‘That fish is more polite than my boat.’"
        "Sami explained how he tipped the boat."
        :after #("fall")
        :pattern "ask ?thing about the splash")

      (Beat "promise-detail" "ask-promise" tao.id
        "Tao says Erin made the promise when he was telling a different story. ‘She had an excellent ending ready, and I wanted to finish it myself. So she said the next listener could choose. I made her promise not to do the ending before the choice.’ He grins. ‘She was very good at waiting. I was not so good at making up a beginning.’"
        "Tao recalled how Erin made the promise."
        :after #("promise")
        :pattern "ask ?thing how the promise began")

      (Beat "wool-detail" "ask-wool" erin.id
        "‘They're wool,’ Erin says. ‘Small, green, and good for warm hands. They usually rest on my hook at home.’ She rubs a finger and thumb together as if feeling the soft pair. ‘I brought them out with me today. I didn't expect them to be a roof or a goose, but a story can find a use for almost anything.’"
        "Erin described her wool gloves."
        :after #("lend")
        :pattern "ask ?thing about the wool")

      (Beat "wind-detail" "ask-wind" sami.id
        "Sami remembers the little breath he sent across the table. ‘I wanted to see the boat move back and forth, not send it off again. The hill stayed still too.’ He lifts his eyebrows at Tao. ‘Your hat must have been lighter than a breath.’ Tao says, ‘It was. It only thought it was heavy because it was so important.’ Sami gives the imaginary hat a polite bow."
        "Sami remembered testing the wind."
        :after #("wind")
        :pattern "ask ?thing about the wind")
    )
    :rooms [road.id red-sill.id home.id]
    :closed [home.id]
    :cast {erin.id road.id sami.id road.id tao.id road.id}
    :props {gloves.id erin.id
            patch road.id
            table road.id
            boat sami.id
            hill table}
    :local {patch (Entity "feature" "the dry patch" #("patch")
                    "A dry patch beside the small table.")
            table (Entity "feature" "the small table" #("table")
                    "A small table with room for a paper boat and a cardboard hill.")
            boat (Entity "feature" "the paper boat" #("boat")
                   "A little boat folded from paper, with a pointed seat.")
            hill (Entity "feature" "the cardboard hill" #("hill")
                   "A low hill made from folded cardboard.")}
    :fixtures [gloves.id patch table boat hill]
    :open-holders {patch "on" table "on" boat "on" hill "on"}
    :aliases {erin.id #("erin") sami.id #("sami") tao.id #("tao")
              gloves.id #("gloves")}
    :answers {"where are erins gloves" gloves-place
              "where is the paper boat" boat-place
              "what did erin promise" promise-state
              "what is the choice" choice-state
              "what happens in the tale" tale-state
              "what did sami do" fall-state}
    :village v))

(setv opening-commands
  #("listen to erin"
    "where is the paper boat"
    "what did sami do"
    "watch sami sail"
    "where is the paper boat"
    "what did sami do"
    "ask tao about the ending"
    "remind erin of the promise"
    "what did erin promise"
    "ask erin to lend the gloves"
    "what did erin promise"
    "where are erins gloves"
    "where is the paper boat"
    "set paper boat on the table"
    "where is the paper boat"
    "hear tao tell the tale"
    "test the wind with sami"
    "hear the two endings from erin"
    "what is the choice"
    "where are erins gloves"))

(setv boat-commands
  #("choose the boat with tao"
    "what is the choice"
    "where are erins gloves"
    "spread the gloves over the boat with erin"
    "where are erins gloves"
    "what is the choice"
    "give the boat a voice with tao"
    "what happens in the tale"
    "finish the boat tale with sami"))

(setv hill-commands
  #("choose the hill with tao"
    "what is the choice"
    "where are erins gloves"
    "lay the gloves on the hill with erin"
    "where are erins gloves"
    "what is the choice"
    "wake the goose with tao"
    "what happens in the tale"
    "finish the hill tale with sami"))

(setv walkthroughs
  {"boat-end" (+ opening-commands boat-commands)
   "hill-end" (+ opening-commands hill-commands)})

(setv optional-opening
  #("listen to erin"
    "watch sami sail"
    "ask sami about the splash"
    "ask tao about the ending"
    "remind erin of the promise"
    "ask tao how the promise began"
    "ask erin to lend the gloves"
    "set paper boat on the table"
    "hear tao tell the tale"
    "test the wind with sami"
    "hear the two endings from erin"))

(setv optional-walkthroughs
  {"boat-end"
    (+ optional-opening
       #("choose the boat with tao"
         "spread the gloves over the boat with erin"
         "ask erin about the wool"
         "ask sami about the wind"
         "give the boat a voice with tao"
         "finish the boat tale with sami"))
   "hill-end"
    (+ optional-opening
       #("choose the hill with tao"
         "lay the gloves on the hill with erin"
         "ask erin about the wool"
         "ask sami about the wind"
         "wake the goose with tao"
         "finish the hill tale with sami"))})
