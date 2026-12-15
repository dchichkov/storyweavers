"An unexpected welcome on Kingfisher Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "leat-road-lifeguard-shed-kit-inventory-board")
      shed (v.fact "leat-road-lifeguard-shed")
      way (v.fact "kingfisher-way")
      step (v.fact "leat-road-lifeguard-shed-practice-step")
      zora (v.fact "zora-fay")
      eli (v.fact "eli-fay")
      niall (v.fact "niall-price")
      banner "welcome-fay-banner"
      crate "welcome-fay-crate"
      paving "welcome-fay-paving"
      grass "welcome-fay-grass")

(assert (= (board.one "owner") shed.id))
(assert (board.allowed? "shift" zora.id))
(assert (= (board.attribute "base") "wood"))
(assert (and (= (way.attribute "access") "open")
             (= (get step.fields "access") "public")
             (= (step.one "street") way.id)))
(assert (and (= (get zora.fields "pronouns") "she")
             (= (get eli.fields "pronouns") "he")
             (= (get niall.fields "pronouns") "he")
             (in zora.id (eli.targets "parent"))
             (in zora.id (niall.targets "neighbor"))))

(setv entry-room way.id
      anchor-facts #("leat-road-lifeguard-shed-kit-inventory-board"
                     "leat-road-lifeguard-shed"
                     "kingfisher-way"
                     "leat-road-lifeguard-shed-practice-step"
                     "zora-fay" "eli-fay" "niall-price"))

(defn banner-place [w]
  (at-item w banner))

(defn board-place [w]
  (at-item w board.id))

(defn path-state [w]
  (cond
    (and (in "loosen" w.story) (not (in "fold" w.story)))
    "The banner lies across part of the paving. There is not a clear crossing beside it yet."
    (in "fold" w.story)
    "The paving where the banner fell is clear. The crate and the grass are off the walking line."
    True
    "The walking line is clear. The folded banner is on the crate at the side."))

(defn welcome-plan [w]
  (cond
    (in "grass-end" w.story)
    "The welcome is spread on the grass, with its words facing the path."
    (in "spread" w.story)
    "Eli and the visitor have spread the welcome on the grass."
    (in "grass-choice" w.story)
    "Eli chose the grass, but the banner is still on the crate."
    (in "hand-end" w.story)
    "Eli is holding the welcome for Zora."
    (in "unfold" w.story)
    "Eli is holding the open welcome."
    (in "hand-over" w.story)
    "Eli has the folded welcome in his hands."
    (in "hand-choice" w.story)
    "Eli chose to hold the welcome, but it is still on the crate."
    (in "places" w.story)
    "Eli has two ideas: spread the welcome on the grass or hold it himself."
    True
    "Eli and Niall are preparing a surprise welcome for Zora."))

(defn zora-saw [w]
  (cond
    (in "show" w.story)
    "Zora saw the welcome after she came out. She did not see the banner fall."
    (in "arrival" w.story)
    "Zora has come out, but the words have not been shown to her. She did not see the banner fall."
    True
    "Zora has not come out to the path yet."))

(defn banner-history [w]
  (cond
    (in "fold" w.story)
    "The breeze carried the loose banner onto the paving. The visitor and Eli folded it and cleared that spot."
    (in "loosen" w.story)
    "The breeze carried the loose banner onto the paving. It has not been folded again yet."
    True
    "The banner has not fallen."))

(setv story-type
  (connected-story
    "Eli's Welcome and the Wooden Board"
    way.id
    "A corner of Eli's paper banner lifts from a crate beside Kingfisher Way. Eli catches at it and misses. ‘It has to be a surprise!’ he says. Niall reaches for the other corner, but a little breeze is already getting under the fold. The paved path runs close by. Zora is still at the lifeguard shed."
    "Help Eli welcome Zora while keeping the public path clear."
    {"grass-end" #("welcome-on-grass"
                   "The welcome lies on the grass, and Zora's inventory board rests on the crate.")
     "hand-end" #("welcome-in-hand"
                  "Eli holds the welcome, and Zora's inventory board is back in the shed.")}
    #(
      (Beat "loosen" "loosen-fold" eli.id
        "You catch the fold with Eli. He wants the big letters ready before Zora comes out, so he lets go of his corner too soon. The breeze gets under the paper. It slides off the crate and opens across the paving with a soft clap. ‘Oh,’ Eli says. Niall takes a step back rather than onto the letters."
        "Eli let go too soon and the banner fell across the paving."
        :reveal #(#(banner paving))
        :pattern "loosen the fold with ?thing")

      (Beat "crossing" "test-crossing" niall.id
        "Niall stands at one end of the paper and tries a careful step past it. His boot reaches the edge before he reaches the other side. ‘I thought a folded sheet would stay small,’ he says. ‘That was a bad guess.’ He lifts his foot again. From here you can see that the loose paper takes up part of the walking line."
        "Niall found that the open paper occupies part of the path."
        :after #("loosen")
        :pattern "test the crossing with ?thing")

      (Beat "fold" "fold-welcome" eli.id
        "You take the near edge while Eli takes the far one. Together you fold the paper along its old crease and lift it onto the crate at the side. The paving is clear again. Eli presses the fold with both palms. ‘I wanted it big,’ he says. ‘I didn't want feet on it.’ Niall holds the crate steady until you finish."
        "The visitor and Eli folded the banner onto the crate."
        :after #("crossing")
        :reveal #(#(banner crate))
        :pattern "fold the welcome with ?thing")

      (Beat "arrival" "watch-arrival" niall.id
        "Niall hears the shed door before he sees Zora. She comes out carrying a small wooden board, then stops beside the crate. ‘Sorry I'm late,’ she says softly. ‘I was checking the kit list.’ Eli turns the folded paper so its words face away from her. Niall gives him a quick smile, but says nothing about the earlier fall."
        "Zora came out of the shed carrying the inventory board."
        :after #("fold")
        :reveal #(#(zora.id way.id) #(board.id zora.id))
        :pattern "watch for zora with ?thing")

      (Beat "board-talk" "ask-board" zora.id
        "Zora turns the small oval board in her hands. Its plain face has no welcome written on it. ‘This is the shed's inventory board,’ she says. ‘I use it for the kit list. I brought it out while I finish checking.’ She glances at Eli's folded paper. ‘That looks much more interesting, but I don't think it's part of my list.’"
        "Zora explained why she brought the inventory board outside."
        :after #("arrival")
        :pattern "ask ?thing about the board")

      (Beat "show" "show-welcome" zora.id
        "You turn the folded banner toward Zora so she can read the big words: WELCOME, ZORA. Eli watches her face instead of the paper. Her quick smile arrives a little at a time. ‘For me? I thought you were both waiting for the shed.’ Eli laughs. ‘We were waiting for you to come out of it.’ The banner stays on the crate."
        "Zora saw the welcome on Eli's folded banner."
        :after #("board-talk")
        :pattern "show the welcome to ?thing")

      (Beat "places" "weigh-places" eli.id
        "Eli points first to the grass beyond the walking line, then to his own hands. ‘We could spread it there, or I could hold it up for Mum.’ Niall looks from the paper to the open path. Zora still has the board to deal with. She says she would like to enjoy Eli's letters without making anyone step around them."
        "Eli offered the grass and his hands as different places for the welcome."
        :after #("show")
        :pattern "weigh the places with ?thing")

      (Beat "grass-choice" "choose-grass" eli.id
        "You and Eli choose the grass. He wants Zora to see all the letters at once, even the little ones he put underneath. ‘The green will make the paper look bright,’ he says. Niall offers to stand at the path side while you spread it. For now the banner remains folded on the crate; choosing the grass has not moved it."
        "Eli chose the grass for the banner."
        :after #("places") :group "welcome-place"
        :pattern "choose the grass with ?thing")

      (Beat "spread" "spread-welcome" eli.id
        "You carry one end from the crate while Eli carries the other. On the grass you open the paper, turning the words toward the path. Eli smooths a crease with his palm, then sits beside the near corner to keep it from lifting. The banner is off the paving. Niall has room to walk between the crate and the grass."
        "The visitor and Eli spread the banner on the grass."
        :after #("grass-choice")
        :reveal #(#(banner grass))
        :pattern "spread the welcome with ?thing")

      (Beat "grass-crossing" "try-grass-crossing" niall.id
        "Niall walks along the paving, past the crate and the edge of the grass. This time his boots do not meet the paper. He turns back to read the smaller letters from where a passerby might stand. ‘There they are,’ he says. Eli keeps a hand on his corner as the breeze moves it, pleased that Niall can read them."
        "Niall walked past the grass display without stepping on it."
        :after #("spread")
        :pattern "try the grass crossing with ?thing")

      (Beat "board-crate" "rest-board" zora.id
        "Zora sets the inventory board on the empty top of the crate, where she can see its plain face while she stands beside Eli. She keeps her kit list separate from his welcome. ‘I'll finish with the board in a moment,’ she says. With both hands free, she points to the smallest letters on the paper and asks Eli to read them aloud."
        "Zora shifted the inventory board from her hand onto the crate."
        :after #("grass-crossing")
        :reveal #(#(board.id crate))
        :pattern "rest the board with ?thing")

      (Beat "grass-end" "finish-grass" eli.id
        "Eli reads the little line: ‘We're glad you're here.’ Zora crouches beside him, careful not to cover the words with her boots. ‘I'm glad too,’ she says. The paper stays on the grass under Eli's hand. Niall remains by the clear paving, and the small inventory board is where Zora placed it on the crate."
        "Eli's welcome remains spread on the grass."
        :after #("board-crate")
        :pattern "finish the grass welcome with ?thing")

      (Beat "hand-choice" "choose-hands" eli.id
        "You and Eli choose his hands. He wants to hold the words at just the right height for Zora, then fold them again himself. ‘I can turn them if the breeze comes back,’ he says. Niall agrees to give him room beside the path. The banner remains on the crate while Eli gets ready to take it."
        "Eli chose to hold the banner."
        :after #("places") :group "welcome-place"
        :pattern "choose the hand display with ?thing")

      (Beat "hand-over" "offer-welcome" eli.id
        "You lift the folded banner from the crate and offer it to Eli. He takes it in both hands, with the crease against his coat. ‘I've got it,’ he says, and steps back from the walking line. The crate top is empty. Zora keeps her inventory board in her own hand as she turns to watch what Eli will do."
        "The visitor handed the folded banner to Eli."
        :after #("hand-choice")
        :reveal #(#(banner eli.id))
        :pattern "offer the welcome to ?thing")

      (Beat "unfold" "open-welcome" eli.id
        "Eli opens the banner in his hands, lifting the far edge toward Zora. The paper gives a small rustle but does not reach the paving. Niall reads the big words, then leans a little closer to see the small line. Eli changes his grip without letting go. ‘Don't read it yet,’ he tells Niall. ‘It's Mum's turn.’"
        "Eli opened the banner while holding it."
        :after #("hand-over")
        :pattern "open the welcome with ?thing")

      (Beat "return-board" "return-board" zora.id
        "Zora looks at Eli's open banner, then at the board in her hand. ‘I'd like both hands for this,’ she says. She takes the inventory board back into the shed and returns without it, leaving it on its hook. Eli waits outside with the banner. When Zora comes back, she can hold one edge while he keeps the other."
        "Zora returned the inventory board to its hook in the shed."
        :after #("unfold")
        :reveal #(#(board.id shed.id))
        :pattern "return the board with ?thing")

      (Beat "hand-end" "finish-hands" niall.id
        "Niall watches as Zora takes an edge of the banner and Eli reads the little line: ‘We're glad you're here.’ She smiles over the top. ‘I'm glad too.’ Eli keeps hold when she lets her edge go, and the paper stays with him beside the path. Niall steps through the clear space and gives him a little bow."
        "Eli holds the welcome beside the clear path."
        :after #("return-board")
        :pattern "finish the hand welcome with ?thing")

      (Beat "letter-story" "ask-letters" eli.id
        "Eli tells you he made the big letters first and nearly forgot the little line. ‘I wanted Mum to know it wasn't just a sign,’ he says. He followed the small words with one finger before anyone else saw them. ‘Niall said she might have to come close to read them. I said that was the good part.’"
        "Eli explained why he added a small line to the welcome."
        :after #("loosen")
        :pattern "ask ?thing about the letters")

      (Beat "crossing-story" "ask-footstep" niall.id
        "Niall tells you about the step he tried when the paper was on the paving. ‘I could see the other side, so I thought my foot would fit. Then the edge met my boot.’ He gives a little shake of his head. ‘Seeing a way past and having room for a foot aren't quite the same thing, are they?’"
        "Niall described the crossing he tried while the banner was on the paving."
        :after #("crossing")
        :pattern "ask ?thing about the footstep")

      (Beat "list-story" "ask-list" zora.id
        "‘The board belongs to the shed,’ Zora says. ‘I brought it out after checking inside. Its job is the kit list, not Eli's welcome.’ She smiles at the thought of mixing them up. ‘A list can wait for a moment, but I do want to know where I've left the board when I go back to it.’"
        "Zora explained that the shed board is for the kit list."
        :after #("board-talk")
        :pattern "ask ?thing about the list")

      (Beat "surprise-story" "ask-surprise" eli.id
        "‘I nearly said welcome before Mum saw the words,’ Eli tells you. ‘Niall looked at me, so I put my lips together like this.’ He keeps a straight face for a moment, then grins. ‘I thought she might be cross that she was late. She wasn't. She gave a smile at both the little line and the big one.’"
        "Eli recalled keeping the words a surprise until Zora saw them."
        :after #("show")
        :pattern "ask ?thing about the surprise")
     )
    :rooms [way.id shed.id]
    :closed [shed.id]
    :cast {eli.id way.id niall.id way.id zora.id shed.id}
    :props {board.id shed.id
            banner crate
            crate way.id
            paving way.id
            grass way.id}
    :local {banner (Entity "feature" "the welcome banner" #("banner" "welcome")
                     "A paper welcome with large letters and a smaller line.")
            crate (Entity "feature" "the small crate" #("crate")
                    "A small crate set to the side of the walking line.")
            paving (Entity "feature" "the paving" #("paving")
                     "The paved walking line beside the crate.")
            grass (Entity "feature" "the grass" #("grass")
                    "A patch of grass beside the walking line.")}
    :fixtures [board.id banner crate paving grass]
    :open-holders {crate "on" paving "on" grass "on"}
    :aliases {zora.id #("zora") eli.id #("eli") niall.id #("niall")
              board.id #("inventory board" "board")}
    :answers {"where is the banner" banner-place
              "where is the inventory board" board-place
              "is the path clear" path-state
              "what is the welcome plan" welcome-plan
              "what did zora see" zora-saw
              "what happened to the banner" banner-history}
    :village v))

(setv common
  #("loosen the fold with eli"
    "what happened to the banner"
    "test the crossing with niall"
    "is the path clear"
    "fold the welcome with eli"
    "where is the banner"
    "watch for zora with niall"
    "where is the inventory board"
    "ask zora about the board"
    "show the welcome to zora"
    "what did zora see"
    "weigh the places with eli"))

(setv walkthroughs
  {"grass-end"
   (+ common
      #("choose the grass with eli"
        "what is the welcome plan"
        "spread the welcome with eli"
        "where is the banner"
        "try the grass crossing with niall"
        "rest the board with zora"
        "where is the inventory board"
        "finish the grass welcome with eli"))
   "hand-end"
   (+ common
      #("choose the hand display with eli"
        "what is the welcome plan"
        "offer the welcome to eli"
        "where is the banner"
        "open the welcome with eli"
        "return the board with zora"
        "where is the inventory board"
        "finish the hand welcome with niall"))})

(setv optional-walkthroughs
  {"grass-end"
   (+ common
      #("ask eli about the letters"
        "ask niall about the footstep"
        "choose the grass with eli"
        "spread the welcome with eli"
        "ask zora about the list"
        "try the grass crossing with niall"
        "rest the board with zora"
        "ask eli about the surprise"
        "is the path clear"
        "finish the grass welcome with eli"))
   "hand-end"
   (+ common
      #("ask eli about the letters"
        "ask niall about the footstep"
        "choose the hand display with eli"
        "offer the welcome to eli"
        "open the welcome with eli"
        "ask zora about the list"
        "return the board with zora"
        "ask eli about the surprise"
        "is the path clear"
        "finish the hand welcome with niall"))})
