"Two endings on Lime Fold, with one page between them."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "birchfield-25-lime-fold-doormat")
      home (v.fact "birchfield-25-lime-fold")
      street (v.fact "lime-fold")
      anwar (v.fact "anwar-hess")
      naji (v.fact "naji-hess")
      page "hess-ending-page"
      board "hess-ending-board"
      boat-circle "hess-ending-boat-circle"
      voice-circle "hess-ending-voice-circle"
      stone "hess-ending-stone"
      rail "hess-ending-rail"
      stand "hess-ending-stand")

(assert (= (mat.attribute "base") "coir"))
(assert (= (mat.one "owner") home.id))
(assert (not (mat.allowed? "shift" anwar.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get naji.fields "pronouns") "he")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("birchfield-25-lime-fold-doormat"
                     "birchfield-25-lime-fold" "lime-fold"
                     "anwar-hess" "naji-hess"))

(defn page-place [w] (at-item w page))
(defn stone-place [w] (at-item w stone))
(defn mat-place [w] (at-item w mat.id))

(defn page-face [w]
  (cond
    (in "fold-page" w.story)
      "The page is folded into a paper boat. Naji's words are inside the folds."
    (in "write-ending" w.story)
      "Anwar has written his last line on the page, below Naji's words."
    (in "turn-page" w.story)
      "Naji's words face up on the flat page."
    (in "wrong-side" w.story)
      "The blank back faces up. Anwar turned the written side down."
    True "Naji's words are on one side of the page; the other side is blank."))

(defn ending-choice [w]
  (cond
    (in "boat-end" w.story) "Naji told the boat ending."
    (in "voice-end" w.story) "Anwar told the spoken ending."
    (in "choose-boat" w.story) "The stone selects Naji's boat ending."
    (in "choose-voice" w.story) "The stone selects Anwar's spoken ending."
    (in "mark-circles" w.story)
      "The boat and voice circles are marked, but neither ending has been chosen."
    True "Neither ending has been chosen."))

(defn mistake-state [w]
  (cond
    (in "turn-page" w.story)
      "Anwar took the blank back for the front. Naji turned the words up again."
    (in "wrong-side" w.story)
      "Anwar turned the page to its blank back and thought the words were gone."
    True "Anwar has not yet turned the page."))

(defn circle-state [w]
  (if (in "mark-circles" w.story)
    "Naji marked a little boat in one circle and Anwar marked a sound in the other."
    "The two circles are plain; neither one has a mark yet."))

(setv story-type
 (connected-story
  "Naji's Boat, Anwar's Last Line"
  street.id
  "A page slides over the paving on Lime Fold and stops beside your shoe. Naji reaches for it, then stops. ‘That's the end,’ he says. Anwar looks from the page to his boy. ‘Only one end?’ he asks. Naji has been making a story about the plain gray mat at home, and Anwar has an ending of his own. Both are waiting to see what the page says."
  "Help Naji and Anwar make room for an audience choice, then make the chosen ending real."
  {"boat-end" #("boat-ending" "The folded page rests on the low rail, with Naji's ending told.")
   "voice-end" #("spoken-ending" "The written page stands on the little stand, with Anwar's ending told.")}

  #((Beat "listen-spill" "listen-spill" naji.id
     "Naji keeps his hands at his sides, though his eyes follow every twitch of the page. ‘I had it with me when I came out,’ he says. ‘The air took it before I could finish.’ Anwar offers a soft laugh. ‘I thought you were bringing it out to read to me.’ Naji's quick smile goes away. ‘I was. I just didn't say you could finish it.’"
     "Naji wants to tell his own ending."
     :pattern "listen to the spill with ?thing")

    (Beat "catch-page" "catch-page" naji.id
     "You lift the page from the paving and lay it on the little board beside Naji. It makes a dry, thin sound against the wood. He holds one corner while the air settles. ‘Thanks. I didn't want a shoe on that bit.’ Anwar leans closer, but Naji keeps his hand on the corner until he is sure the page will stay."
     "The visitor moved Naji's page from the street to the board."
     :after #("listen-spill")
     :reveal #(#(page board))
     :pattern "catch the page with ?thing")

    (Beat "wrong-side" "wrong-side" anwar.id
     "Anwar lifts a corner to see the last line and turns the whole page over. The side facing him is blank. ‘Oh. Did the words come off?’ he asks. Naji gives him a long look. Anwar pats his pocket as if he might find the missing words there. He has only turned them face down, but neither can read them this way."
     "Anwar turned the page to its blank back and took it for the front."
     :after #("catch-page")
     :pattern "hear the mistake from ?thing")

    (Beat "turn-page" "turn-page" naji.id
     "Naji turns the page back over. The writing is still there, a little crooked at the bottom. ‘It's paper, Dad. The words didn't run away.’ Anwar bends close, then gives a quiet laugh at himself. Naji lets him read the beginning, keeping one finger below the last line. ‘This part is where I want you to stop,’ he says."
     "Naji turned the written side up again."
     :after #("wrong-side")
     :pattern "turn the page with ?thing")

    (Beat "hear-endings" "hear-endings" naji.id
     "Naji tells you the story begins with a plain mat that wants to be a boat. ‘At the end it gets its wish,’ he says. Anwar shakes his head. ‘I want it to stay at the door. Someone comes home and knows they're in the right place.’ Naji taps the page. ‘A boat can come home too.’ Anwar smiles. ‘But does it have to be a boat first?’"
     "Naji wants a boat ending; Anwar wants a spoken ending about coming home."
     :after #("turn-page")
     :pattern "hear the endings from ?thing")

    (Beat "set-choice" "set-choice" anwar.id
     "Anwar brings a small gray stone from his pocket and sets it on the board between two chalk circles. ‘You heard us both,’ he tells you. ‘You can be the audience. Move this to the circle for the ending you want.’ Naji looks at the circles. ‘They're the same,’ he says. Anwar puts his hands up. ‘All right. We need to make them different first.’"
     "Anwar set the choice stone on the board."
     :after #("hear-endings")
     :reveal #(#(stone board))
     :pattern "set the choice with ?thing")

    (Beat "mark-circles" "mark-circles" naji.id
     "Naji draws a little boat inside the left circle. Anwar adds a small sound mark inside the right one. The pale chalk stands out against the board. ‘Boat for me,’ Naji says. ‘A voice for me,’ says Anwar. You can reach the stone from either side. Neither man touches it; they leave the next move to you."
     "The two circles now identify the competing endings."
     :after #("set-choice")
     :pattern "mark the circles with ?thing")

    (Beat "choose-boat" "choose-boat" naji.id
     "You lift the stone and place it in the boat circle. Naji's finger follows it through the air, but he doesn't touch it. ‘Then let me show you,’ he says. Anwar draws back from the board, looking pleased and a little disappointed at once. The page is still flat and its words still face up. Naji has not folded it yet."
     "The visitor placed the stone in the boat circle."
     :after #("mark-circles") :group "ending-choice"
     :reveal #(#(stone boat-circle))
     :pattern "choose the boat with ?thing")

    (Beat "fold-page" "fold-page" naji.id
     "You hold the page while Naji folds one edge to meet the other. He makes a sharp crease with his thumb, opens it, and folds the corners in. You help him bring the sides together. At last the page stands as a small paper boat on the board, its written side tucked inside. ‘There,’ he says. ‘It didn't need water to start.’"
     "Naji and the visitor folded the actual page into a boat."
     :after #("choose-boat")
     :pattern "fold the page with ?thing")

    (Beat "balance-boat" "balance-boat" naji.id
     "Naji lifts the paper boat from the board. You point to the low rail, and he sets it there with the two folded sides spread. At first it leans toward the street. You ease the sides apart until the bottom sits flat. Naji takes his hand away a little at a time. The boat stays on the rail, with its pointed ends facing along the path."
     "The folded page moved from the board to the low rail."
     :after #("fold-page")
     :reveal #(#(page rail))
     :pattern "balance the boat with ?thing")

    (Beat "tell-boat" "tell-boat" naji.id
     "Naji crouches until his eyes are level with the paper boat. ‘The mat went out over the water,’ he says, ‘and every wave was a doorstep it didn't know.’ He pauses. Anwar starts to speak, then closes his mouth. Naji sees him and grins. ‘You can be the wind, if you like.’ Anwar makes a low, gentle sound. The boat stays where it is."
     "Naji began his boat ending and gave Anwar the sound of the wind."
     :after #("balance-boat")
     :pattern "hear the boat tale from ?thing")

    (Beat "boat-end" "boat-end" naji.id
     "‘At last,’ Naji says, ‘the boat found a door it knew. It didn't have to stop being a boat. It could wait there until somebody wanted to sail again.’ Anwar gives the paper a careful look. ‘I like that door,’ he says. Naji leaves the folded page on the rail, its two points clear against the street, and lets you see where his story came to rest."
     "Naji finished his ending with the folded page on the rail."
     :after #("tell-boat")
     :pattern "finish the boat tale with ?thing")

    (Beat "choose-voice" "choose-voice" anwar.id
     "You lift the stone and place it in the voice circle. Anwar watches it settle, then gives a little cough. Naji looks at the boat mark for a moment before he nods. ‘You get the last line,’ he says, ‘but don't lose the beginning.’ The page is still flat on the board. Anwar has not written or spoken his ending yet."
     "The visitor placed the stone in the voice circle."
     :after #("mark-circles") :group "ending-choice"
     :reveal #(#(stone voice-circle))
     :pattern "choose the voice with ?thing")

    (Beat "write-ending" "write-ending" anwar.id
     "Anwar asks Naji for room at the bottom of the page. With Naji holding the corner, he writes one short line below the story: ‘There was the door, and there was home.’ His letters slope the other way from Naji's. ‘That's not a boat,’ Naji says. ‘No,’ Anwar replies, ‘but it knows where it is.’ He gives the pencil back."
     "Anwar wrote his last line below Naji's story."
     :after #("choose-voice")
     :pattern "write the last line with ?thing")

    (Beat "raise-page" "raise-page" anwar.id
     "You lift the page by its clean edges and set it on the little stand. Anwar adjusts the lower edge so the writing faces him and Naji. The page stays flat, though it bends a little at the top. ‘Now I don't have to hold it in front of my face,’ he says. Naji steps beside him, close enough to follow the words."
     "The visitor moved the written page from the board to the stand."
     :after #("write-ending")
     :reveal #(#(page stand))
     :pattern "raise the page with ?thing")

    (Beat "sound-ending" "sound-ending" anwar.id
     "Anwar reads the beginning in his soft voice, then stops just before his own line. He asks you to tap a slow beat on the board. Naji joins in, a little quicker, and Anwar waits until your hands find the same pace. ‘That's footsteps,’ he says. ‘Now listen for the stop.’ He lets the last tap fade before he speaks again."
     "The visitor and Naji made a rhythm with footsteps for Anwar's ending."
     :after #("raise-page")
     :pattern "sound the footsteps with ?thing")

    (Beat "voice-end" "voice-end" anwar.id
     "‘There was the door,’ Anwar says, ‘and there was home.’ He lets the words sit in the quiet. Naji looks at the page on the stand. ‘You didn't say who came back,’ he says. ‘I wanted the person listening to decide,’ Anwar answers. Naji tries the line himself, leaving a longer space before home. Anwar listens without filling it."
     "Anwar finished his spoken ending with the written page on the stand."
     :after #("sound-ending")
     :pattern "finish the spoken tale with ?thing")

    (Beat "naji-mat" "naji-mat" naji.id
     "Naji remembers wiping his boots on the gray mat before he came out. ‘It's so plain,’ he says. ‘I kept thinking it ought to have a picture on it. Then I thought it could have a story instead.’ He draws an oval in the air with one finger. ‘The real mat can stay where it is. This one can do anything on a page.’"
     "Naji explained how the plain mat gave him a story."
     :after #("listen-spill")
     :pattern "ask ?thing about the mat")

    (Beat "anwar-mat" "anwar-mat" anwar.id
     "Anwar says he likes the mat because it is there when he comes home. ‘I don't look for a picture. My boots know what to do.’ He rubs one boot against the paving and laughs at himself. ‘That's not quite true. I do look down.’ He remembers its plain gray face and the rough coir under his feet, not a picture or a name."
     "Anwar described why the mat makes him think of home."
     :after #("listen-spill")
     :pattern "ask ?thing what home feels like")

    (Beat "own-mistake" "own-mistake" anwar.id
     "‘I saw a blank side and thought the writing had gone,’ Anwar says. ‘I was ready to say sorry for losing it before I'd even looked at the other side.’ Naji gives him a quick smile. Anwar smiles back. ‘You may tell that part to anyone you like. I can hardly ask you not to tell a story when I've been trying to tell one too.’"
     "Anwar admitted how he took the blank side for the front."
     :after #("wrong-side")
     :pattern "ask ?thing about the blank side")

    (Beat "paper-memory" "paper-memory" naji.id
     "Naji shows you with his hands how he held the page when the air caught it. ‘I had one corner, not two. It turned right around before it landed.’ He makes a small circle with his hand, then stops. ‘I thought the writing would be a mess. I didn't think Dad would find a blank side and think the words had gone.’ He laughs at that."
     "Naji described how the page slipped from his hand."
     :after #("turn-page")
     :pattern "ask ?thing how the page flew")

    (Beat "marks-memory" "marks-memory" naji.id
     "Naji traces a boat in the air, then makes a short sound with his mouth. ‘I nearly drew two boats,’ he says. ‘One for going away and one for coming home. Dad said his ending didn't need a boat at all.’ Anwar nods. ‘The sound mark was my idea. The little boat is much better drawn than my mark.’ Naji accepts that with a smile."
     "Naji explained how the two different marks were made."
     :after #("mark-circles")
     :pattern "ask ?thing about the marks"))

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {anwar.id street.id naji.id street.id}
  :props {mat.id home.id
          page street.id board street.id
          boat-circle board voice-circle board
          stone anwar.id rail street.id stand street.id}
  :local {page (Entity "feature" "the story page" #("page" "paper")
                        "A single sheet of paper with Naji's story on one side.")
          board (Entity "feature" "the little board" #("board")
                         "A little wooden board with room for a page and two circles.")
          boat-circle (Entity "feature" "the boat circle" #("boat circle")
                               "The left chalk circle on the board.")
          voice-circle (Entity "feature" "the voice circle" #("voice circle")
                                "The right chalk circle on the board.")
          stone (Entity "feature" "the choice stone" #("stone")
                         "A small gray stone, easy to move from one circle to the other.")
          rail (Entity "feature" "the low rail" #("rail")
                        "A low rail beside the public path.")
          stand (Entity "feature" "the little stand" #("stand")
                         "A small stand that can hold a page facing its reader.")}
  :fixtures [mat.id page board boat-circle voice-circle stone rail stand]
  :open-holders {board "on" boat-circle "on" voice-circle "on"
                 rail "on" stand "on"}
  :aliases {anwar.id #("anwar") naji.id #("naji") mat.id #("doormat" "mat")}
  :answers {"where is the page" page-place
            "where is the stone" stone-place
            "where is the doormat" mat-place
            "what is on the page" page-face
            "who will tell the ending" ending-choice
            "what happened to the words" mistake-state
            "how were the circles marked" circle-state}
  :village v))

(setv common
 #("listen to the spill with naji"
   "where is the page"
   "catch the page with naji"
   "where is the page"
   "what is on the page"
   "hear the mistake from anwar"
   "what is on the page"
   "turn the page with naji"
   "what is on the page"
   "hear the endings from naji"
   "where is the stone"
   "set the choice with anwar"
   "where is the stone"
   "mark the circles with naji"))

(setv boat-route
 #("where is the stone"
   "choose the boat with naji"
   "where is the stone"
   "what is on the page"
   "fold the page with naji"
   "what is on the page"
   "where is the page"
   "balance the boat with naji"
   "where is the page"
   "hear the boat tale from naji"
   "finish the boat tale with naji"))

(setv voice-route
 #("where is the stone"
   "choose the voice with anwar"
   "where is the stone"
   "what is on the page"
   "write the last line with anwar"
   "what is on the page"
   "where is the page"
   "raise the page with anwar"
   "where is the page"
   "sound the footsteps with anwar"
   "finish the spoken tale with anwar"))

(setv walkthroughs
 {"boat-end" (+ common boat-route)
  "voice-end" (+ common voice-route)})

(setv optional-walkthroughs
 {"boat-end" (+ common
                #("ask naji about the mat"
                  "ask anwar what home feels like"
                  "ask anwar about the blank side"
                  "ask naji how the page flew"
                  "ask naji about the marks")
                boat-route)
  "voice-end" (+ common
                 #("ask naji about the mat"
                   "ask anwar what home feels like"
                   "ask anwar about the blank side"
                   "ask naji how the page flew"
                   "ask naji about the marks")
                 voice-route)})
