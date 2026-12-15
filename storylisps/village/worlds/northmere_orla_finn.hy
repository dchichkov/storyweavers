"An audience chooses who tells the end of a small boat story."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      bryn (v.fact "bryn-lake")
      street (v.fact "dock-leaf")
      road (v.fact "basin-edge")
      home (v.fact "northmere-25-dock-leaf")
      shop (v.fact "mirror-embroidery-shop")
      tray "finn-ending-tray"
      page "finn-joke-page"
      stone "finn-vote-stone"
      orla-board "finn-orla-board"
      asha-board "finn-asha-board"
      orla-card "finn-orla-card"
      asha-card "finn-asha-card")

(assert (= (get orla.fields "pronouns") "she"))
(assert (= (asha.one "parent") orla.id))
(assert (shop.allowed? "manage" bryn.id))
(assert (= (street.attribute "access") "open"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("orla-finn" "asha-finn" "bryn-lake" "dock-leaf"
                     "basin-edge" "northmere-25-dock-leaf" "mirror-embroidery-shop"))

(defn joke-place [w]
  (at-item w page))

(defn stone-place [w]
  (at-item w stone))

(defn ending-place [w]
  (cond
    (in "orla-display" w.story) (at-item w orla-card)
    (in "asha-display" w.story) (at-item w asha-card)
    True "Neither ending card has been set out yet."))

(defn choice-state [w]
  (cond
    (in "vote-orla" w.story) "The stone is on Orla's board. The audience chose her ending."
    (in "vote-asha" w.story) "The stone is on Asha's board. The audience chose her ending."
    (in "choose-orla" w.story) "You said you want Orla's ending. The stone is still on the tray."
    (in "choose-asha" w.story) "You said you want Asha's ending. The stone is still on the tray."
    (in "ready" w.story) "Both endings are waiting. The stone is still on the tray."
    True "The two speakers haven't yet offered their endings to the audience."))

(defn telling-state [w]
  (cond
    (in "orla-tells" w.story) "Orla told of the boat returning with the bell."
    (in "asha-tells" w.story) "Asha told of the boat going out, with the bell silent until morning."
    True "Neither has told the ending yet."))

(defn joke-state [w]
  (cond
    (in "challenge-fold" w.story)
      "Asha said the goose page was a joke, not the end of the boat story."
    (in "bryn-folds" w.story)
      "Bryn took the goose page for the ending; Asha hasn't answered them yet."
    (in "catch-joke" w.story)
      "Orla found a goose page where she expected her opening words."
    True "A goose page has landed on the tray, but Orla hasn't read it aloud yet."))

(setv story-type
 (connected-story
  "Orla and the Goose Page"
  street.id
  "A paper goose drops out of Orla's folded notice and lands on a tray on Dock Leaf. Under it are the words THE END: ORLA IS A GOOSE. Asha has both hands over her mouth. Bryn makes a small sound that might be a laugh. Orla picks up the notice and looks over her wire glasses at the page."
  "Help the audience choose which of two people gets to tell the end of the boat story."
  {"orla-end" #("orla-ending" "The stone and Orla's ending card remain together on her board.")
   "asha-end" #("asha-ending" "The stone and Asha's ending card remain together on her board.")}
  #(
    (Beat "catch-joke" "catch-joke" orla.id
     "Orla reads the goose page in her soft voice. Then she looks down at her boots as if she expects to find goose feet. Asha's laugh comes out all at once. ‘I was going to welcome our audience,’ Orla says, ‘but it seems the audience has already been warned.’ She leaves the page on the tray and gives Asha a quick smile."
     "Orla read the joke and left the page on the tray."
     :pattern "hear the surprise with ?thing")

    (Beat "confess-joke" "confess-joke" asha.id
     "‘I made it,’ Asha says. ‘I thought Mum would read the first line before she saw the goose.’ She had tucked the page into Orla's notice while they were getting ready outside. Orla says she did see it, but not soon enough to stop the paper from falling. Asha gives a bow to the tray, then nearly laughs again."
     "Asha admitted making the goose page."
     :after #("catch-joke") :pattern "ask ?thing who made the goose")

    (Beat "bryn-folds" "bryn-folds" bryn.id
     "Bryn picks up the goose page from the tray and folds it in half. ‘A good ending needs a good pause,’ they say, holding the paper against their coat. Orla lifts a hand, but Bryn has already turned to the audience. ‘There. The end.’ Asha's smile goes still. Bryn had thought the goose was the end of the boat story."
     "Bryn took the joke page, mistaking it for the ending."
     :after #("confess-joke") :reveal #(#(page bryn.id))
     :pattern "invite ?thing to close the story")

    (Beat "challenge-fold" "challenge-fold" asha.id
     "‘No, not that end!’ Asha says. ‘The boat hasn't even reached the bridge.’ Bryn looks at the folded page in their hand, then at Orla. The two of them had been talking about different stories. Orla lets out the laugh she was holding. Bryn laughs too, though their face has gone warm. ‘Then I closed it rather early.’"
     "Asha showed Bryn that the goose page was not the ending of the boat story."
     :after #("bryn-folds") :pattern "hear ?thing object to the ending")

    (Beat "return-page" "return-page" bryn.id
     "At your request, Bryn opens the goose page and sets it back on the tray. The fold runs through the bird's round middle. ‘I should have listened for the boat,’ they say. Asha smooths the edge with one finger. Orla points to the two small boards beside the tray. ‘There is still an end to choose, if you don't mind waiting.’"
     "Bryn returned the joke page to the tray."
     :after #("challenge-fold") :reveal #(#(page tray))
     :pattern "ask ?thing to return the page")

    (Beat "orla-plan" "orla-plan" orla.id
     "Orla tells the beginning in a low, careful voice: a small boat carrying a bell has come to a bridge. It can turn back or go on. ‘I want it to find its way home,’ she says. ‘Not because the water makes me afraid. I like the sound of the bell coming nearer, and someone hearing it from the bank.’"
     "Orla offered an ending in which the boat returns."
     :after #("return-page") :pattern "hear ?thing offer an ending")

    (Beat "asha-plan" "asha-plan" asha.id
     "Asha leans toward the audience. ‘I want the boat to go on past the bridge. It doesn't have to come back in the same story.’ She holds out her left hand as though the little boat is on it. ‘And the bell could stay quiet all night. Then someone could hear it in the morning, somewhere new.’"
     "Asha offered an ending in which the boat goes on."
     :after #("orla-plan") :pattern "hear ?thing offer another ending")

    (Beat "ready" "ready" bryn.id
     "Bryn points out the smooth stone on the tray and the two boards, one for each person speaking. ‘You're our audience. Say whose ending you want, then move the stone onto that person's board. That's the voice we'll hear today.’ Orla and Asha stand on either side of the tray. Neither board has an ending card on it yet."
     "Bryn offered the audience a stone and two boards for the choice."
     :after #("asha-plan") :pattern "ask ?thing how the audience chooses")

    (Beat "choose-orla" "choose-orla" orla.id
     "You tell Orla you want to hear her ending. She smiles, but keeps her hands at her sides. Asha looks at the stone on the tray and says, ‘It hasn't moved yet. You still have to show us.’ Bryn waits without reaching across either board. The stone remains beside the goose page until you place it yourself."
     "The audience chose Orla's voice in words; the stone has not moved."
     :after #("ready") :group "voice-choice"
     :pattern "choose the returning boat with ?thing")

    (Beat "vote-orla" "vote-orla" stone
     "You lift the smooth stone from the tray and set it on Orla's board. It makes a small, hard click. Asha touches the edge of her own empty board, then pulls her hand back. ‘All right,’ she says. ‘I want to hear the bell.’ Orla moves closer to the audience, leaving the stone where you placed it."
     "The audience placed the stone on Orla's board."
     :after #("choose-orla") :reveal #(#(stone orla-board))
     :pattern "place ?thing for the returning boat")

    (Beat "orla-tells" "orla-tells" orla.id
     "Orla waits until Bryn has stopped tapping a boot. ‘The boat turned under the bridge,’ she says. ‘The bell rang once against its side. A woman on the bank heard it and ran along the path. The boat came in slowly, and she caught its edge with both hands.’ Orla pauses. ‘She didn't have to pull very hard.’"
     "Orla told her ending about the boat and the bell returning."
     :after #("vote-orla") :pattern "invite ?thing to tell the return")

    (Beat "orla-display" "orla-display" orla.id
     "You ask Orla to give the audience something to keep in view. She takes a folded card from her pocket, opens it and sets it on her board beside the stone. On it she has drawn a boat, a bell and two hands reaching from a bank. Asha bends close. ‘Those hands are almost as big as the boat,’ she says."
     "Orla set her return card beside the stone."
     :after #("orla-tells") :reveal #(#(orla-card orla-board))
     :pattern "ask ?thing to show the return card")

    (Beat "orla-end" "orla-end" asha.id
     "Asha studies the big hands on the card. ‘Perhaps the boat was very small,’ she says, and makes a little space between her finger and thumb. Orla answers, ‘Perhaps the hands were very glad to see it.’ Bryn gives the audience a quiet clap. The card stays open beside the stone, with the boat facing the bank."
     "Asha answered Orla's ending while the return card stayed on the board."
     :after #("orla-display") :pattern "hear ?thing answer the return")

    (Beat "choose-asha" "choose-asha" asha.id
     "You tell Asha you want to hear her ending. Her bright answer comes so fast that she has to start it again. Orla points to the stone, still beside the goose page. ‘Show us,’ she says, and leaves both boards clear. Asha waits with her hands in her pockets. You have named a voice, but haven't moved the stone."
     "The audience chose Asha's voice in words; the stone has not moved."
     :after #("ready") :group "voice-choice"
     :pattern "choose the onward boat with ?thing")

    (Beat "vote-asha" "vote-asha" stone
     "You lift the smooth stone from the tray and set it on Asha's board. It makes a small, hard click. Orla looks at the empty board beside it and gives Asha a surprised look. ‘Somewhere new, then.’ Asha nods and takes her hands out of her pockets. The stone stays on her board as she faces the audience."
     "The audience placed the stone on Asha's board."
     :after #("choose-asha") :reveal #(#(stone asha-board))
     :pattern "place ?thing for the onward boat")

    (Beat "asha-tells" "asha-tells" asha.id
     "‘The boat went on under the bridge,’ Asha says. ‘Its bell didn't make a sound all night. In the morning a child was eating an apple beside the water. The boat bumped the bank, and the bell went clink.’ She grins at Orla. ‘The child was so surprised she dropped her apple. The boat didn't stop to get it.’"
     "Asha told her ending about the boat going on and the bell ringing in the morning."
     :after #("vote-asha") :pattern "invite ?thing to tell the onward story")

    (Beat "asha-display" "asha-display" asha.id
     "You ask Asha to give the audience something to keep in view. She takes a folded card from her pocket, opens it and sets it on her board beside the stone. She has drawn the boat beyond a bridge, with a bell and a round apple on the bank. Bryn bends to see. ‘That's a very surprised apple,’ they say."
     "Asha set her onward card beside the stone."
     :after #("asha-tells") :reveal #(#(asha-card asha-board))
     :pattern "ask ?thing to show the onward card")

    (Beat "asha-end" "asha-end" orla.id
     "Orla looks at the apple on Asha's card. ‘I hope the child had another one,’ she says. Asha makes a great show of thinking. ‘Yes. But she ate it before the boat came.’ Bryn gives the audience a quiet clap. The card stays open beside the stone, with the boat drawn on the far side of the bridge."
     "Orla answered Asha's ending while the onward card stayed on the board."
     :after #("asha-display") :pattern "hear ?thing answer the onward story")

    (Beat "goose-memory" "goose-memory" orla.id
     "‘The best part,’ Orla says, ‘was Asha trying not to laugh while I opened my notice. I knew something was coming, but I thought it might be a very long welcome.’ She makes her voice sound important for the last two words, then loses it and smiles. ‘A goose was a good deal quicker than a welcome from me.’"
     "Orla described what she noticed before opening the notice."
     :after #("catch-joke") :pattern "ask ?thing about the first surprise")

    (Beat "page-memory" "page-memory" asha.id
     "Asha says she drew the goose with one round shape and a long neck. ‘I tried to make it look like Mum, but a goose doesn't have wire glasses. So I wrote her name under it.’ Orla asks whether that was meant to help. ‘Yes,’ Asha says. ‘I didn't want anyone to think it was Bryn.’"
     "Asha explained how she made the goose page."
     :after #("confess-joke") :pattern "ask ?thing about drawing the goose")

    (Beat "host-memory" "host-memory" bryn.id
     "Bryn runs a finger along the edge of their coat. ‘I wanted a good pause for the audience,’ they say. ‘That's why I was so quick to fold the page earlier. I heard “the end” and thought I knew which story we were in.’ Orla gives them a look. Bryn adds, ‘Next time I'll listen for the bridge first.’"
     "Bryn explained why they folded the joke page earlier."
     :after #("challenge-fold") :pattern "ask ?thing about the early pause")
   )
  :rooms [street.id road.id home.id shop.id]
  :closed [home.id shop.id]
  :cast {orla.id street.id asha.id street.id bryn.id street.id}
  :props {tray street.id page tray stone tray orla-board street.id asha-board street.id
          orla-card None asha-card None}
  :local {
    tray (Entity "feature" "the ending tray" #("tray")
                 "A small tray with a flat space for paper and a stone.")
    page (Entity "feature" "the goose page" #("goose page")
                 "A page with a round goose and the words THE END: ORLA IS A GOOSE.")
    stone (Entity "feature" "the vote stone" #("stone")
                  "A small, smooth stone used by the audience to choose a voice.")
    orla-board (Entity "feature" "Orla board" #("orla board")
                       "A small board for Orla's ending.")
    asha-board (Entity "feature" "Asha board" #("asha board")
                       "A small board for Asha's ending.")
    orla-card (Entity "feature" "the return card" #("return card")
                      "A drawing of a boat, a bell and two large hands at a bank.")
    asha-card (Entity "feature" "the onward card" #("onward card")
                      "A drawing of a boat beyond a bridge, with a bell and an apple.")
   }
  :fixtures [tray page stone orla-board asha-board orla-card asha-card]
  :open-holders {tray "on" orla-board "on" asha-board "on"}
  :aliases {orla.id #("orla") asha.id #("asha") bryn.id #("bryn")}
  :answers {"where is the goose page" joke-place
            "where is the vote stone" stone-place
            "where is the ending card" ending-place
            "what has the audience chosen" choice-state
            "who has told an ending" telling-state
            "what happened to the joke" joke-state}
  :village v))

(setv common
 #("hear the surprise with orla"
   "ask asha who made the goose"
   "where is the goose page"
   "invite bryn to close the story"
   "where is the goose page"
   "hear asha object to the ending"
   "where is the goose page"
   "ask bryn to return the page"
   "where is the goose page"
   "hear orla offer an ending"
   "hear asha offer another ending"
   "ask bryn how the audience chooses"
   "where is the vote stone"))

(setv orla-route
 #("choose the returning boat with orla"
   "what has the audience chosen"
   "where is the vote stone"
   "place stone for the returning boat"
   "where is the vote stone"
   "invite orla to tell the return"
   "where is the ending card"
   "ask orla to show the return card"
   "where is the ending card"
   "hear asha answer the return"))

(setv asha-route
 #("choose the onward boat with asha"
   "what has the audience chosen"
   "where is the vote stone"
   "place stone for the onward boat"
   "where is the vote stone"
   "invite asha to tell the onward story"
   "where is the ending card"
   "ask asha to show the onward card"
   "where is the ending card"
   "hear orla answer the onward story"))

(setv walkthroughs
 {"orla-end" (+ common orla-route)
  "asha-end" (+ common asha-route)})

(setv optional-walkthroughs
 {"orla-end" (+ common
   #("ask orla about the first surprise"
     "ask asha about drawing the goose"
     "ask bryn about the early pause"
     "go to basin edge"
     "go to dock leaf")
   orla-route)
  "asha-end" (+ common
   #("ask asha about drawing the goose"
     "ask bryn about the early pause"
     "ask orla about the first surprise"
     "go to basin edge"
     "go to dock leaf")
   asha-route)})
