"An independent game begins with a paper wheel and a borrowed satchel."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "iona-bell-satchel")
      iona (v.fact "iona-bell")
      oona (v.fact "oona-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk"))

(assert (= (satchel.one "owner") iona.id))
(assert (and (satchel.allowed? "lend" iona.id)
             (satchel.allowed? "shift" iona.id)))
(assert (and (= (get iona.fields "pronouns") "she")
             (= (get oona.fields "pronouns") "she")))
(assert (and (in oona.id (iona.targets "child"))
             (= (home.one "street") street.id)))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (= (satchel.attribute "base") "cloth")))

(setv entry-room street.id
      anchor-facts #("iona-bell-satchel" "iona-bell" "oona-bell"
                     "birchfield-21-birch-walk" "birch-walk")
      wheel "wheel-game-paper-wheel"
      board "wheel-game-board"
      patch "wheel-game-patch"
      tab "wheel-game-folded-tab"
      strip "wheel-game-start-strip")

(defn satchel-place [w]
  (at-item w satchel.id))

(defn wheel-place [w]
  (at-item w wheel))

(defn board-state [w]
  (setv tab-place (.get w.positions tab)
        strip-place (.get w.positions strip))
  (+ (if (= tab-place board)
         "The folded tab is on the board, at its far edge."
         "The folded tab is on the clear patch, not on the board.")
     (if (= strip-place board)
         " The start strip is on the board too."
         " The start strip is beside the board.")))

(defn attempt-state [w]
  (cond
    (in "retry-wheel" w.story)
      "Oona rolled the wheel again without a hand on it. The folded tab stopped it on the board."
    (in "first-roll" w.story)
      "Oona rolled the wheel without a hand on it, but it ran off the end of the board."
    True
      "Oona wants to roll her wheel by herself. She hasn't tried it on the board yet."))

(defn iona-state [w]
  (cond
    (in "lend-agreement" w.story)
      "Iona saw Oona roll the wheel against the tab. She agreed to let Oona use the satchel for this game."
    (in "retry-wheel" w.story)
      "Iona saw the second roll stay on the board. She hasn't yet said whether Oona may use the satchel."
    (in "first-roll" w.story)
      "Iona thought Oona needed a hand to stop the wheel. She hasn't agreed to lend the satchel."
    True
      "Iona wants to keep her satchel out of the way of the wheel. She hasn't agreed to lend it."))

(defn choice-state [w]
  (cond
    (in "choose-stop" w.story)
      "Oona chose to use the satchel as a soft stop for a roll."
    (in "choose-store" w.story)
      "Oona chose to make a home for the wheel inside the satchel."
    (in "lend-agreement" w.story)
      "Oona can choose a soft stop for a roll or a home for the wheel."
    True
      "Oona hasn't chosen how to use the satchel."))

(defn game-state [w]
  (cond
    (in "store-wheel" w.story)
      "Oona put the wheel inside the open satchel. She can still see it."
    (in "roll-to-bag" w.story)
      "Oona rolled the wheel against the satchel on the clear patch."
    (in "first-roll" w.story)
      (+ "The first roll ran off the board. " (wheel-place w))
    True
      "Oona has a paper wheel and wants a game she can play herself."))

(setv story-type
 (connected-story
  "Oona's Wheel and the Red Satchel"
  street.id
  "‘Stop!’ Oona catches a blue paper wheel against her coat just before it slips away. Iona stands beside her on Birch Walk, holding her small red satchel. A low board lies by a clear patch of pavement. Oona wants to roll the wheel on her own; Iona wants her satchel out of its way. Oona looks at you. ‘Will you watch what I can do?’"
  "Help Oona try her wheel, then find a way for her to use Iona's satchel in her own game."
  {"stop-end" #("soft-stop" "The wheel rests against the satchel on the clear patch.")
   "store-end" #("wheel-home" "The wheel stands inside the open satchel on the board.")}
  #(
    (Beat "hear-oona" "hear-wheel-wish" oona.id
     "Oona holds up the blue circle. Its edge is a little uneven, and a fold across the middle makes it stand. ‘I made a wheel. I want to roll it without someone holding my hand.’ Iona smiles, then moves her red satchel closer to her side. ‘Show us on the board first,’ she says. Oona nods and sets her feet beside it."
     "Oona wants to roll her paper wheel independently."
     :pattern "hear ?thing tell her wish")

    (Beat "first-roll" "watch-first-roll" oona.id
     "Oona sets the wheel upright at one end of the board and gives it a small push. It rolls straight, runs off the far edge and falls flat on the clear patch. ‘I didn't touch it after the push,’ she says. Iona reaches toward her, then stops. ‘Maybe you need a hand to keep it there.’ Oona's mouth closes."
     "Oona rolled the wheel; it fell off the board."
     :after #("hear-oona") :reveal #(#(wheel patch))
     :pattern "watch ?thing roll the wheel")

    (Beat "first-thought" "hear-first-thought" iona.id
     "‘When it ran off, I thought Oona couldn't stop it without help,’ Iona says. She rubs a thumb along her sleeve. ‘I was already reaching for her hand. I didn't look at the far edge first.’ She speaks softly, not quite looking at Oona. ‘I should have watched the whole roll before saying that.’"
     "Iona described what she thought after the first roll."
     :after #("first-roll") :pattern "ask ?thing what she first thought")

    (Beat "find-edge" "study-far-edge" board
     "You look along the board from the place where Oona pushed. The far edge has nothing to catch a paper wheel. A small folded card tab lies on the clear patch; one side of it could stand up on the board. Oona crouches beside you. ‘It went where I sent it,’ she says. ‘It just kept going.’"
     "The board has no stop at its far edge."
     :after #("first-roll") :pattern "study the far edge of ?thing")

    (Beat "place-tab" "set-card-stop" tab
     "You set the folded tab on the board at the far edge, with its short side standing up. It stays there when you let go. Oona taps it gently; the card bends and comes back. ‘That can be the end of my road,’ she says. Iona watches the little upright edge instead of reaching for Oona's hand."
     "The visitor set the folded tab on the board."
     :after #("find-edge") :reveal #(#(tab board))
     :pattern "set ?thing at the far edge")

    (Beat "retry-wheel" "watch-second-roll" oona.id
     "Oona picks up the wheel, sets it at the near end and pushes. Her hands stay at her sides as it rolls. The blue edge meets the folded tab with a soft tap and stays on the board. Oona grins. ‘I can start it myself, and I can make a stop.’ Iona looks from the wheel to the tab."
     "Oona rolled the wheel herself and the tab stopped it."
     :after #("place-tab") :reveal #(#(wheel board))
     :pattern "watch ?thing try the wheel again")

    (Beat "lend-agreement" "request-satchel-loan" iona.id
     "You ask Iona whether Oona may use the satchel for the game. ‘I thought she needed me to stop the wheel,’ Iona says. ‘She showed me the board needed a stop instead.’ She agrees to lend her satchel to Oona for this game. ‘It's my red one, so ask me before moving it.’ Iona keeps hold of it while Oona thinks."
     "Iona agreed to lend Oona her satchel for this game."
     :after #("retry-wheel") :pattern "ask ?thing to lend the satchel")

    (Beat "choose-stop" "choose-soft-stop" oona.id
     "Oona points to the clear patch beyond the board. ‘I'd like the satchel there, so the wheel can roll right off and meet something soft.’ Iona looks at the clean patch and agrees to set it down herself. The wheel and the folded tab remain on the board; Iona still holds the satchel. Oona waits for her before making another roll."
     "Oona chose a soft stop; nothing moved yet."
     :after #("lend-agreement") :group "wheel-game-choice"
     :pattern "choose the soft stop with ?thing")

    (Beat "place-satchel-stop" "set-satchel-stop" iona.id
     "Iona lowers her red satchel onto the clear patch at the end of the board. The cloth side faces the board, and the gray trim lies clear of the path of the wheel. ‘There,’ she says. ‘A very small stop for a very small wheel.’ Oona leans over to see the gap between the board and the satchel, then steps back."
     "Iona placed her satchel on the clear patch."
     :after #("choose-stop") :reveal #(#(satchel.id patch))
     :pattern "ask ?thing to set the soft stop")

    (Beat "roll-to-bag" "roll-against-satchel" oona.id
     "Oona moves the folded tab from the far edge to the patch, then lifts the wheel back to the near end. She pushes and lets go. It rolls off the board and against the red cloth, then settles beside the satchel. ‘It made it all the way!’ she says. Iona's hand stays at her side. The paper wheel is still visible."
     "Oona moved the tab aside and rolled the wheel against the satchel."
     :after #("place-satchel-stop") :reveal #(#(tab patch) #(wheel patch))
     :pattern "invite ?thing to roll to the satchel")

    (Beat "stop-end" "finish-soft-stop" oona.id
     "Oona crouches beside the wheel without picking it up. ‘Next time I might give it a smaller push,’ she says. Iona sits on her heels nearby and watches Oona point out where the wheel met the cloth. A little breeze moves Oona's hair. The wheel stays beside the red satchel, ready for Oona's next turn."
     "Oona left the wheel beside the satchel for her next turn."
     :after #("roll-to-bag") :pattern "leave the next roll to ?thing")

    (Beat "choose-store" "choose-wheel-home" oona.id
     "Oona looks at the wheel on the board. ‘Could the satchel be its home between rolls? I'd like to get it out when I want another turn.’ Iona agrees to open her satchel on the board. She still holds it, and Oona has not moved the wheel. ‘A home with a red roof,’ Oona says, then laughs. ‘No, no roof. I want to see it.’"
     "Oona chose a home for the wheel; nothing moved yet."
     :after #("lend-agreement") :group "wheel-game-choice"
     :pattern "choose a wheel home with ?thing")

    (Beat "open-satchel" "open-satchel-home" iona.id
     "Iona sets her satchel on the board and opens it wide enough for the paper wheel. The red cloth rests flat, with the gray trim around the opening. ‘You can put it in yourself,’ she tells Oona. ‘I won't shut it over the paper.’ Oona looks inside, then measures the wheel with her fingers without lifting it yet."
     "Iona placed and opened her satchel on the board."
     :after #("choose-store") :reveal #(#(satchel.id board))
     :pattern "ask ?thing to open the wheel home")

    (Beat "store-wheel" "shelter-paper-wheel" oona.id
     "Oona lifts the wheel from the board and slips it into the open satchel. The blue circle stands against the inside, with its top still in view. She takes her hands away and peers down. ‘I can find it again without anyone getting it for me.’ Iona holds the opening clear until Oona says she can see the wheel."
     "Oona placed the wheel inside the open satchel."
     :after #("open-satchel") :reveal #(#(wheel satchel.id))
     :pattern "invite ?thing to shelter the wheel")

    (Beat "store-end" "finish-wheel-home" oona.id
     "Oona points into the satchel. ‘There's its blue top. When I want it, I can reach it.’ Iona lets go of the opening, leaving the satchel open on the board. Oona puts a finger beside the wheel, then draws it back. ‘Not yet,’ she says. ‘It's resting.’ The folded tab stands at the other end of the board."
     "Oona left her wheel visible inside the open satchel."
     :after #("store-wheel") :pattern "leave the wheel home to ?thing")

    (Beat "wheel-talk" "hear-wheel-story" oona.id
     "Oona shows you the shape of a circle with her hands. ‘I like the little sound when it meets something,’ she says. ‘Not a big bang. Just tap.’ She made the fold in the paper so the wheel could stand on its edge. ‘I don't mind if it falls. I want to be the one who tries again.’"
     "Oona explained what she likes about her wheel."
     :after #("hear-oona") :pattern "ask ?thing about her wheel")

    (Beat "satchel-talk" "hear-satchel-story" iona.id
     "‘The satchel is mine,’ Iona says. ‘It's light, and the cloth is soft. I use it to carry things.’ She runs a finger along an edge of her coat as she speaks. ‘I like someone to ask before using it. Then I can say what I need it for, and they can tell me what they have in mind.’"
     "Iona explained why she likes to be asked about her satchel."
     :after #("hear-oona") :pattern "ask ?thing about her satchel")

    (Beat "retry-talk" "hear-second-try" oona.id
     "‘That time I watched the wheel all the way to the tab,’ Oona says. She holds one hand flat and makes two fingers roll across it. ‘I didn't have to stop it with my other hand.’ She looks pleased with the tiny tap she remembers. ‘You put the tab there, but the push was mine. Can I make another game too?’"
     "Oona described her second roll and her own part in it."
     :after #("retry-wheel") :pattern "ask ?thing about her second try")

    (Beat "edge-talk" "hear-edge-discovery" iona.id
     "Iona points toward the far end of the board. ‘I didn't notice there was nothing there to stop the wheel. I saw it fall and looked at Oona instead.’ She gives a short laugh. ‘You found the tab, and Oona showed us what the wheel could do against it. I want to look at the whole board next time.’"
     "Iona remembered the bare edge and finding the tab."
     :after #("retry-wheel") :pattern "ask ?thing about the far edge")

    (Beat "start-strip" "mark-wheel-start" strip
     "You lay the narrow card strip across the near end of the board. Its pale edge makes a starting line that Oona can see without counting the boards in the pavement. ‘There,’ she says, tracing the air above it. ‘I can start from that line if I want to.’ The strip lies flat and leaves the rest of the board clear."
     "The visitor placed a visible starting strip on the board."
     :after #("first-roll") :reveal #(#(strip board))
     :pattern "mark the start with ?thing")

    (Beat "independent-talk" "hear-oona-plan" oona.id
     "‘Playing by myself doesn't mean nobody can watch,’ Oona says. ‘It means I get to make the wheel go and decide when to try again.’ She glances at Iona. ‘You can still tell me if it's your satchel.’ Iona nods. Oona holds up her hands, ready to show the size of the next circle she might make."
     "Oona explained what playing independently means to her."
     :after #("first-roll") :pattern "ask ?thing about playing alone")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {iona.id street.id oona.id street.id}
  :props {satchel.id iona.id
          wheel oona.id board street.id patch street.id
          tab patch strip street.id}
  :local {wheel (Entity "feature" "the paper wheel" #("wheel" "blue wheel")
                        "A blue paper circle with a fold through its middle.")
          board (Entity "feature" "the low board" #("board")
                        "A low board with a near end and a far edge.")
          patch (Entity "feature" "the clear patch" #("patch")
                        "A clean patch of pavement beside the board.")
          tab (Entity "feature" "the folded tab" #("tab" "card tab")
                      "A small folded card with a short upright side.")
          strip (Entity "feature" "the start strip" #("strip")
                        "A narrow, pale strip of card.")}
  :fixtures [satchel.id wheel board patch tab strip]
  :open-holders {board "on" patch "on" satchel.id "in"}
  :aliases {iona.id #("iona") oona.id #("oona") satchel.id #("satchel")}
  :answers {"where is ionas satchel" satchel-place
            "where is the wheel" wheel-place
            "what is on the board" board-state
            "what did oona try" attempt-state
            "what does iona think" iona-state
            "what has oona chosen" choice-state
            "what happened in the game" game-state}
  :village v))

(setv common
 #("hear oona tell her wish"
   "where is the wheel"
   "watch oona roll the wheel"
   "where is the wheel"
   "study the far edge of board"
   "what is on the board"
   "set tab at the far edge"
   "what is on the board"
   "where is the wheel"
   "watch oona try the wheel again"
   "where is the wheel"
   "ask iona to lend the satchel"))

(setv stop-route
 #("choose the soft stop with oona"
   "where is ionas satchel"
   "ask iona to set the soft stop"
   "where is ionas satchel"
   "where is the wheel"
   "invite oona to roll to the satchel"
   "where is the wheel"
   "leave the next roll to oona"))

(setv store-route
 #("choose a wheel home with oona"
   "where is ionas satchel"
   "ask iona to open the wheel home"
   "where is ionas satchel"
   "where is the wheel"
   "invite oona to shelter the wheel"
   "where is the wheel"
   "leave the wheel home to oona"))

(setv walkthroughs
 {"stop-end" (+ common stop-route)
  "store-end" (+ common store-route)})

(setv optional-walkthroughs
 {"stop-end"
  (+ #("hear oona tell her wish"
       "ask oona about her wheel"
       "ask iona about her satchel"
       "where is the wheel"
       "watch oona roll the wheel"
       "where is the wheel"
       "ask iona what she first thought"
       "ask oona about playing alone"
       "what is on the board"
       "mark the start with strip"
       "what is on the board"
       "study the far edge of board"
       "set tab at the far edge"
       "watch oona try the wheel again"
       "ask oona about her second try"
       "ask iona about the far edge"
       "ask iona to lend the satchel")
     stop-route)
  "store-end"
  (+ #("hear oona tell her wish"
       "ask iona about her satchel"
       "ask oona about her wheel"
       "watch oona roll the wheel"
       "ask iona what she first thought"
       "ask oona about playing alone"
       "mark the start with strip"
       "study the far edge of board"
       "set tab at the far edge"
       "watch oona try the wheel again"
       "ask iona about the far edge"
       "ask oona about her second try"
       "ask iona to lend the satchel")
     store-route)})
