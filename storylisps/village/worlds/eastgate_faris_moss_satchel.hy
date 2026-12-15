"Two endings and a loose speck on East Avenue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "faris-moss-satchel")
      faris (v.fact "faris-moss")
      rana (v.fact "rana-moss")
      reem (v.fact "reem-moss")
      home (v.fact "eastgate-21-east-avenue")
      street (v.fact "east-avenue"))

(assert (and (= (satchel.one "owner") faris.id)
             (satchel.allowed? "shift" faris.id)
             (satchel.allowed? "take" faris.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "hue") "blue")
             (= (get satchel.fields "state") "ready")))
(assert (and (= (get faris.fields "pronouns") "he")
             (= (get rana.fields "pronouns") "she")
             (= (get reem.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")
             (in rana.id (faris.targets "sibling"))
             (in faris.id (reem.targets "child"))))

(setv entry-room street.id
      anchor-facts #("faris-moss-satchel" "faris-moss" "rana-moss"
                     "reem-moss" "eastgate-21-east-avenue" "east-avenue")
      patch "moss-ending-patch"
      page "moss-ending-page"
      speck "moss-ending-speck"
      board "moss-ending-board"
      middle "moss-ending-middle"
      boat-side "moss-ending-boat-side"
      star-side "moss-ending-star-side"
      token "moss-ending-token")

(defn page-place [w] (at-item w page))
(defn speck-place [w] (at-item w speck))
(defn token-place [w] (at-item w token))
(defn satchel-place [w] (at-item w satchel.id))

(defn ending-voice [w]
  (cond
    (in "boat-tell" w.story) "Rana told her ending: the boat went under, and a fish found it."
    (in "star-tell" w.story) "Faris told his ending: the boat came home under a star."
    (in "boat-vote" w.story) "The token is on Rana's boat side. She has not told her ending yet."
    (in "star-vote" w.story) "The token is on Faris's star side. He has not told his ending yet."
    True "Neither ending has been chosen. Rana and Faris each want a turn."))

(defn rana-mind [w]
  (cond
    (in "yield" w.story) "Rana saw the speck come away. She no longer thinks the spot settles who speaks."
    (in "brush" w.story) "The speck came away from the page. Rana has not yet said what she thinks of it."
    (in "point" w.story) "Rana thinks the dark spot is ink and means the story has already ended."
    True "Rana wants her boat ending. She has not yet shown you the spot."))

(defn page-history [w]
  (cond
    (in "star-place" w.story) "The page fell from Faris's hand earlier. You caught it on the patch, and Faris later moved it onto the board."
    (in "catch" w.story) "The page fell from Faris's hand. You caught it on the patch."
    True "Faris has the page in his hand; the breeze is pulling at it."))

(setv story-type
 (connected-story
  "Faris and Rana's Loose Speck"
  street.id
  "‘It sank!’ Rana cries. ‘It came home,’ Faris says, and a breeze tugs the page from his hand. Reem reaches for the page, but you are closer. On the pavement beside them is a small board with a token in the middle. Faris has his blue cloth satchel at his side. The children have two endings for one boat story, and each wants to tell the last line."
  "Catch the page, discover what the spot means, and choose a voice for the ending."
  {"boat-end" #("rana-ending" "Rana's boat ending has its turn; the page stays on the patch.")
   "star-end" #("faris-ending" "Faris's star ending has its turn; the page rests on the board.")}
  #(
   (Beat "catch" "catch-page" faris.id
    "You catch the page just before it reaches the curb and set it on a clear patch of pavement. Faris lets out his breath. ‘That's the last page,’ he says. He keeps his satchel at his side and crouches near the paper. Rana points at a dark speck by the last line. ‘See? It's finished already. The boat went down!’"
    "The visitor caught the page and set it on the patch."
    :reveal #(#(page patch))
    :pattern "catch the page with ?thing")

   (Beat "rana-version" "hear-rana" rana.id
    "Rana makes a little boat with her hands and sends it down between her knees. ‘Down, down! A fish gets it.’ She wants to tell everyone that ending, with a very big splash. Faris shakes his head, but she keeps her hands under her chin. ‘The black spot is the end,’ she says. ‘That means I get to say it.’"
    "Rana offered a boat going down and a fish as her ending."
    :after #("catch")
    :pattern "hear the boat idea from ?thing")

   (Beat "faris-version" "hear-faris" faris.id
    "Faris speaks so softly that Reem bends closer. ‘My boat comes home when it sees a star.’ He draws a short line in the air, then smiles. ‘I want to say that bit myself.’ Rana taps her knee and asks where the fish went. ‘Your fish can be in it,’ he says, ‘but I want the boat to come back.’"
    "Faris offered a boat coming home under a star."
    :after #("catch")
    :pattern "hear the star idea from ?thing")

   (Beat "point" "point-spot" rana.id
    "Rana crouches beside you and points without touching the page. The dark spot is round and very small, just beyond Faris's last written line. ‘A full stop,’ she says. ‘So the end is down.’ Faris looks confused. He remembers writing the line, but he doesn't remember putting a stop there. Reem asks you to have a closer look."
    "Rana showed the spot she took for ink."
    :after #("rana-version" "faris-version")
    :pattern "find the dark spot with ?thing")

   (Beat "brush" "brush-spot" rana.id
    "You brush the spot with one fingertip. It rolls off the page onto the pavement: a tiny loose speck, not a mark made by Faris's pen. Rana leans close, then opens her mouth in surprise. The last line is still there, without a stop after it. ‘Oh,’ she says. Faris watches the speck rather than reaching for the paper."
    "The visitor moved the loose speck from the page to the patch."
    :after #("point")
    :reveal #(#(speck patch))
    :pattern "brush the spot with ?thing")

   (Beat "yield" "hear-change" rana.id
    "‘It was a bit on top!’ Rana says. She puts a finger beside the speck, leaving it where it lies. ‘I thought the page said my end.’ She still wants her fish, but the loose bit can't choose for her. Faris nods. Rana looks from him to you. ‘You heard both. Can you choose who says the end?’"
    "Rana changed her mind because the spot was a loose speck."
    :after #("brush")
    :pattern "hear what changed for ?thing")

   (Beat "arrange" "offer-choice" reem.id
    "Reem turns the little board so everyone can see its two sides. A boat is drawn on one side and a star on the other; the token waits between them. ‘You are our audience,’ she tells you. ‘Slide it to the voice you want to hear at the end.’ Rana makes a splash sound. Faris gives his sister a quick smile."
    "Reem offered the visitor a physical choice between the two voices."
    :after #("yield")
    :pattern "set the choice with ?thing")

   (Beat "boat-vote" "vote-boat" rana.id
    "You slide the token from the middle to the boat side. It makes a dry little scrape on the board. Rana follows it with her finger, then looks up at Faris. ‘I get the last bit!’ she says. Faris looks disappointed for a moment, but he nods. Rana hasn't told the ending yet; she is still working out the sound of the splash."
    "The visitor moved the token to Rana's boat side."
    :after #("arrange") :group "ending-choice"
    :reveal #(#(token boat-side))
    :pattern "slide the token to the boat with ?thing")

   (Beat "boat-rehearse" "rehearse-boat" rana.id
    "Rana tries a small splash, then a much louder one. Reem jumps, and Rana laughs. ‘The fish isn't afraid,’ she says. Faris asks whether the fish can see the boat underwater. Rana thinks hard. ‘Yes. It has big eyes.’ Faris puts his hands around his own eyes and peers at her. She likes that enough to try the line again."
    "Rana prepared her fish and splash for the chosen ending."
    :after #("boat-vote")
    :pattern "try the splash with ?thing")

   (Beat "boat-tell" "tell-boat" rana.id
    "Rana waits until you are looking at her. ‘The boat went down with a SPLASH. A fish with big eyes found it!’ She spreads her hands wide for the fish. Faris peers through his hands again, and Reem gives a low sound like water. Rana gives a bow so deep that she nearly sits down. The page stays on the patch beside the speck."
    "Rana told the ending in which the boat went down."
    :after #("boat-rehearse")
    :pattern "invite the boat ending from ?thing")

   (Beat "boat-end" "finish-boat" faris.id
    "Faris sits beside the page and draws a fish in the air with one finger. ‘It can find the boat again tomorrow,’ he says. Rana asks if it can have even bigger eyes. ‘As big as the boat,’ he replies, and she laughs. The token stays on the boat side, and the page is still on the patch for Faris to collect."
    "Faris and Rana leave the page on the patch after her ending."
    :after #("boat-tell")
    :pattern "leave the fish with ?thing")

   (Beat "star-vote" "vote-star" faris.id
    "You slide the token from the middle to the star side. It makes a dry little scrape on the board. Faris touches the edge of his satchel and looks at you. ‘My turn?’ he asks. Rana watches the token, then makes a small fish with her hands. Faris hasn't told the ending yet; he is finding the words he wants."
    "The visitor moved the token to Faris's star side."
    :after #("arrange") :group "ending-choice"
    :reveal #(#(token star-side))
    :pattern "slide the token to the star with ?thing")

   (Beat "star-rehearse" "rehearse-star" faris.id
    "Faris tries the last line under his breath. The first time, even Reem can't hear it. He takes a breath and tries again: ‘The boat saw a star.’ Rana looks up at the pale sky. ‘A big star?’ she asks. ‘A small one,’ Faris says, holding his fingers close together. ‘But the boat can see it.’ Rana holds her fingers close too."
    "Faris prepared his quiet line about the star."
    :after #("star-vote")
    :pattern "try the star line with ?thing")

   (Beat "star-place" "place-page" faris.id
    "Faris lifts the page from the patch and lays it on the board, beside the star side. ‘I can see the words from here,’ he says. The speck remains on the pavement; he leaves it behind. Reem steadies the board with one hand while Faris finds the last written line. Rana keeps her little fish hands still for a moment."
    "Faris moved the page from the patch onto the board."
    :after #("star-rehearse")
    :reveal #(#(page board))
    :pattern "move the page with ?thing")

   (Beat "star-tell" "tell-star" faris.id
    "Faris looks at the page, then at his audience. ‘The boat saw a small star and came home.’ His voice is still soft, but everyone hears. Rana lets her fish swim after the boat, all the way to his elbow. He adds, ‘And the fish came too.’ Reem smiles. The page lies on the board, clear of the little speck."
    "Faris told the ending in which the boat came home and added Rana's fish."
    :after #("star-place")
    :pattern "invite the star ending from ?thing")

   (Beat "star-end" "finish-star" rana.id
    "Rana holds her fish hands beside Faris's elbow. ‘It came home too,’ she says, pleased. Faris makes a tiny star with his fingers and sets it above her fish. Reem lets go of the board. The token remains on the star side and the page stays on the board; the speck is still on the patch where you brushed it."
    "Rana and Faris leave the page on the board after his ending."
    :after #("star-tell")
    :pattern "leave the star with ?thing")

   (Beat "satchel-talk" "ask-satchel" faris.id
    "Faris pats his blue satchel. The cloth is soft under his hand, and the gray trim runs around its edge. ‘It's mine,’ he says. ‘I brought the page out with it.’ He keeps hold of the satchel while he talks; he hasn't offered to lend it. Rana asks if a fish would fit inside. Faris says perhaps a very small paper fish would."
    "Faris described his satchel and kept it with him."
    :after #("catch")
    :pattern "ask ?thing about his satchel")

   (Beat "audience-talk" "ask-audience" reem.id
    "Reem lowers herself beside the children. ‘A listener can hear two ideas before choosing one,’ she says. ‘That doesn't make the other idea disappear.’ Rana makes her fish swim past Reem's sleeve. Faris watches it with a small smile. Reem asks you to listen for the bit each child most wants to say, not just for the loudest sound."
    "Reem described listening to both ideas."
    :after #("catch")
    :pattern "ask ?thing about listening")

   (Beat "splash-talk" "ask-splash" rana.id
    "Rana opens both hands with a loud ‘SPLASH!’ A passerby turns, and she gives them a quick smile. ‘That's the best bit,’ she tells you. Faris says the fish might hear it from under the water. Rana puts a hand over one ear and nods. ‘Then it comes to look.’ She makes the fish turn in a little circle."
    "Rana showed how she wanted her splash to sound."
    :after #("rana-version")
    :pattern "ask ?thing about the splash")

   (Beat "line-talk" "ask-line" faris.id
    "‘I wrote the bit before the end,’ Faris says. He traces a line in the air rather than touching the page. ‘The boat is out on the water, and it can't see home yet.’ He wanted a star to give it something to follow. Rana says a fish could follow it too. ‘A fish could,’ he agrees, and traces a second line."
    "Faris described the line he wrote before either ending."
    :after #("faris-version")
    :pattern "ask ?thing about the written line")

   (Beat "speck-talk" "ask-speck" rana.id
    "Rana holds her finger close to her thumb. ‘It was this little,’ she says. ‘I saw it on the paper and thought Faris made it with his pen.’ She blows gently, then stops before she reaches the patch. ‘You brushed it and it came off.’ Faris says he couldn't remember making the mark. Rana gives him a quiet nod."
    "Rana explained her earlier mistake about the speck."
    :after #("brush")
    :pattern "ask ?thing about the loose bit")

   (Beat "board-talk" "ask-board" reem.id
    "Reem points out the drawings on the board: a small boat on one side, a small star on the other. ‘Each one stands for a voice,’ she says. ‘The token shows which voice the audience chooses for the last line.’ Rana says the boat drawing needs a fish. Faris offers to draw one another time, and she accepts the offer."
    "Reem explained what the two sides of the board mean."
    :after #("arrange")
    :pattern "ask ?thing about the board")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {faris.id street.id rana.id street.id reem.id street.id}
  :props {satchel.id faris.id
          patch street.id page faris.id speck page
          board street.id middle street.id boat-side street.id star-side street.id
          token middle}
  :local
  {patch (Entity "feature" "the clear patch" #("patch")
           "A clear patch of pavement beside the board.")
   page (Entity "feature" "the story page" #("page")
          "Faris's last story page has a line of writing near its edge.")
   speck (Entity "feature" "the tiny speck" #("speck")
           "A tiny dark speck.")
   board (Entity "feature" "the story board" #("board")
           "A little board with room for the story page.")
   middle (Entity "feature" "the middle place" #("middle")
            "The middle place is between the two drawings.")
   boat-side (Entity "feature" "the boat side" #("boat side")
               "A small boat is drawn on this side.")
   star-side (Entity "feature" "the star side" #("star side")
               "A small star is drawn on this side.")
   token (Entity "feature" "the choice token" #("token")
           "A little token for choosing a voice.")}
  :fixtures [satchel.id patch page speck board middle boat-side star-side token]
  :open-holders {patch "on" page "on" board "on" middle "on"
                 boat-side "on" star-side "on"}
  :aliases {faris.id #("faris") rana.id #("rana") reem.id #("reem")
            satchel.id #("satchel")}
  :answers {"where is the page" page-place
            "where is the speck" speck-place
            "where is the token" token-place
            "where is faris satchel" satchel-place
            "who will tell the ending" ending-voice
            "what changed ranas mind" rana-mind
            "what happened to the page" page-history}
  :village v))

(setv common
 #("catch the page with faris"
   "where is the page"
   "hear the boat idea from rana"
   "hear the star idea from faris"
   "find the dark spot with rana"
   "where is the speck"
   "brush the spot with rana"
   "where is the speck"
   "hear what changed for rana"
   "set the choice with reem"
   "where is the token"))

(setv walkthroughs
 {"boat-end"
  (+ common #("slide the token to the boat with rana"
              "where is the token"
              "try the splash with rana"
              "invite the boat ending from rana"
              "who will tell the ending"
              "where is the page"
              "leave the fish with faris"))
  "star-end"
  (+ common #("slide the token to the star with faris"
              "where is the token"
              "try the star line with faris"
              "move the page with faris"
              "where is the page"
              "invite the star ending from faris"
              "who will tell the ending"
              "leave the star with rana"))})

(setv optional-walkthroughs
 {"boat-end"
  (+ common #("ask faris about his satchel"
              "ask reem about listening"
              "ask rana about the splash"
              "ask faris about the written line"
              "ask rana about the loose bit"
              "ask reem about the board"
              "what changed ranas mind"
              "slide the token to the boat with rana"
              "try the splash with rana"
              "invite the boat ending from rana"
              "leave the fish with faris"))
  "star-end"
  (+ common #("slide the token to the star with faris"
              "ask faris about his satchel"
              "ask reem about listening"
              "ask rana about the splash"
              "ask faris about the written line"
              "ask rana about the loose bit"
              "ask reem about the board"
              "try the star line with faris"
              "move the page with faris"
              "what happened to the page"
              "invite the star ending from faris"
              "leave the star with rana"))})
