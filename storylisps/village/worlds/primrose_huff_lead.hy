"Zo's torn road and the card under the crate."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "primrose-huff-lead")
      dian (v.fact "dian-webb")
      zo (v.fact "zo-webb")
      farah (v.fact "farah-bakr")
      home (v.fact "primrose-25-violet-row")
      street (v.fact "violet-row")
      meadow (v.fact "low-meadow"))

(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.one "owner") dian.id)
             (lead.allowed? "shift" dian.id)))
(assert (and (= (get dian.fields "pronouns") "she")
             (= (get zo.fields "pronouns") "they")
             (= (get farah.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in meadow.id (street.targets "joins"))))
(assert (= (lead.one "kept-at") home.id))

(setv entry-room street.id
      anchor-facts #("primrose-huff-lead" "dian-webb" "zo-webb"
                     "farah-bakr" "primrose-25-violet-row"
                     "violet-row" "low-meadow")
      board "torn-road-board"
      crate "torn-road-crate"
      patch "torn-road-patch"
      strip "torn-road-strip"
      corner "torn-road-corner"
      card "torn-road-card"
      tape "torn-road-tape")

(defn lead-place [w]
  (at-item w lead.id))

(defn corner-place [w]
  (at-item w corner))

(defn card-place [w]
  (at-item w card))

(defn strip-state [w]
  (cond
    (in "tape-road" w.story)
      "Zo's paper road has its corner joined with tape on the board."
    (in "align-road" w.story)
      "The corner is on the paper road, but it has not been taped."
    (in "separate-pieces" w.story)
      "The paper road is on the board and its corner is separate on the card."
    (in "pull-road" w.story)
      "Zo's paper road is torn. The long piece is on the board."
    True
      "Zo's paper road is whole on the board, with one corner caught by the crate."))

(defn choice-state [w]
  (cond
    (in "keep-choice" w.story)
      "Zo chose to keep the torn edges separate for now."
    (in "repair-choice" w.story)
      "Zo chose to join the paper road now."
    True
      "Zo has not chosen whether to join the paper road or keep the torn edges apart."))

(defn sight-state [w]
  (cond
    (in "free-corner" w.story)
      "Earlier, Zo saw the corner disappear under the crate. It has since been brought out."
    (in "pull-road" w.story)
      "Zo saw the corner disappear under the crate when the paper was torn."
    True
      "Zo can see the paper caught at the crate, but has not pulled it."))

(setv story-type
  (connected-story
    "Zo's Road Under the Crate"
    street.id
    "A red paper road is caught under the edge of a crate on Violet Row. Zo has one hand on the paper and is about to pull. Dian, holding Huff's red lead, says, ‘Wait, I can't see the corner.’ A flat board rests beside the crate; Zo's road runs across it. Huff is at home. Farah is nearby on Low Meadow."
    "Help Zo deal with the torn paper road, either joining it now or keeping the edges apart."
    {"repair-end" #("road-joined" "The paper road stays on the board with its corner taped in place.")
     "keep-end" #("edges-kept" "The paper road stays on the board, and its loose corner stays separate on the card.")}
    #(
      (Beat "pull-road" "watch-pull" zo.id
        "Zo pulls before Dian can finish speaking. The paper makes a sharp little tearing sound. A corner slips under the crate, beyond their fingers, while the long red piece stays on the board. ‘Oh. I thought it was only resting there,’ Zo says. Dian sets her free hand on the board so it won't move. The crate doesn't move."
        "Zo pulled the paper, tearing it; its corner fell under the crate."
        :reveal #(#(corner crate))
        :pattern "watch ?thing pull the strip")

      (Beat "trace-edge" "trace-edge" dian.id
        "Dian bends over the long piece. ‘Look at the white edge,’ she says quietly. ‘It wasn't cut straight.’ The red face ends in a thin, uneven line. Zo reaches toward the crate, then stops when their fingers meet its wooden edge. Dian can see a little red underneath, but neither of them can reach it from this side."
        "Dian noticed the uneven edge and the corner under the crate."
        :after #("pull-road")
        :pattern "trace the torn edge with ?thing")

      (Beat "get-card" "get-card" farah.id
        "Farah listens as you tell her about the paper and the crate. She draws a stiff, clean card from her pouch and gives it to you. ‘Try this flat on the ground,’ she says. ‘The edge may reach where fingers don't.’ She presses the card into your hand. It is long enough to try, though she can't see the corner from Low Meadow."
        "Farah gave the visitor a stiff card."
        :after #("trace-edge")
        :reveal #(#(card "pack"))
        :pattern "ask ?thing for a card")

      (Beat "free-corner" "free-corner" zo.id
        "You slide Farah's card under the crate. At first it meets wood; Zo points a little farther left, where they saw the corner go. The card catches the red paper and draws it into the light. You leave the corner on a clear patch beside the board and keep the card. Zo crouches close. ‘There's the bend I made!’"
        "The visitor drew the corner out and left it on the patch."
        :after #("get-card")
        :carry #(card)
        :reveal #(#(corner patch))
        :pattern "slide the corner free with ?thing")

      (Beat "compare-edges" "compare-edges" dian.id
        "Dian holds the long piece still with one finger while you and Zo compare the edges without joining them. A small white point on the corner matches a dip in the strip. ‘That is where it came apart,’ Dian says. Zo turns the corner back over on the patch. Both red faces are up, and the two pieces remain apart."
        "The matching point and dip showed where the paper was torn."
        :after #("free-corner")
        :pattern "compare the edges with ?thing")

      (Beat "remember-pull" "remember-pull" zo.id
        "Zo shows you how their hand moved when they pulled: a quick tug straight toward their coat. ‘I couldn't see what was holding the corner,’ they say. ‘I thought the crate would let go.’ Dian says she saw the paper tighten just before it was torn. Zo makes the same little hand movement again, this time without touching the paper."
        "Zo and Dian described what they saw before the tear."
        :after #("pull-road")
        :pattern "ask ?thing how the paper tore")

      (Beat "lead-talk" "lead-talk" dian.id
        "Dian lifts her wrist a little. ‘This is Huff's lead, not part of Zo's paper game.’ The red nylon strap has a gray trim, and she keeps hold of it. ‘I brought it out for later. Huff is at home, and this paper isn't a reason to bring it out.’ Zo grins at the two different shades of red."
        "Dian identified her lead and kept it in her hand."
        :after #("pull-road")
        :pattern "ask ?thing about huffs lead")

      (Beat "card-talk" "card-talk" farah.id
        "Farah taps the side of her pouch. ‘I keep a stiff card there for a flat edge,’ she says. ‘It can reach a little way under things, but it won't tell you what the paper looks like until it comes out.’ She has not seen the paper herself. ‘You'll have to tell me what you find,’ she adds."
        "Farah explained why she offered the card."
        :after #("get-card")
        :pattern "ask ?thing why the card is stiff")

      (Beat "crate-talk" "crate-talk" dian.id
        "Dian points to the low edge of the crate. ‘From this side there was wood between our hands and the corner,’ she says. ‘We could see a little red, but seeing it wasn't the same as reaching it.’ She holds her fingers just short of the edge to show the distance. The crate stands where it stood when the paper was torn."
        "Dian showed how the crate blocked a hand."
        :after #("trace-edge")
        :pattern "ask ?thing about the crate")

      (Beat "game-talk" "game-talk" zo.id
        "‘It's a road for my paper game,’ Zo says. ‘The red strip goes past the board and around the crate. I was going to make a little turn here.’ They draw a curve in the air. ‘A tear wasn't the turn I wanted.’ Dian smiles, and Zo adds, ‘It could still be a very interesting turn, though.’"
        "Zo explained the paper road and the turn they intended."
        :after #("pull-road")
        :pattern "ask ?thing about the paper game")

      (Beat "weigh-ways" "weigh-ways" zo.id
        "Zo looks from the card to the paper. ‘I want my road back for the game. But I also want to show Farah the funny white point.’ Dian suggests joining the corner now, or leaving it separate on the card so the edges can be seen. ‘You choose,’ she tells Zo. Neither piece moves while Zo considers."
        "Zo considered joining the road or keeping its torn edges apart."
        :after #("compare-edges")
        :pattern "weigh the two ways with ?thing")

      (Beat "repair-choice" "choose-repair" zo.id
        "‘Let's join it,’ Zo says. ‘The road needs its turn.’ They point to the dip in the long piece and then to the point on the corner. Dian offers a small piece of tape from her pocket, but waits for you to line up the paper. The corner is still on the patch; the strip is still on the board."
        "Zo chose to join the paper road."
        :after #("weigh-ways")
        :group "paper-choice"
        :pattern "choose the joined road with ?thing")

      (Beat "align-road" "align-road" zo.id
        "You lift the loose corner from the patch and set it against the long strip on the board. Zo leans close and guides the white point into the dip. The red faces make a crooked road again, though the corner can still slip away. ‘There!’ Zo says. Dian holds the tape ready without pressing it down yet."
        "The visitor aligned the corner on the paper road."
        :after #("repair-choice")
        :reveal #(#(corner strip))
        :pattern "align the road with ?thing")

      (Beat "tape-road" "tape-road" dian.id
        "Dian passes you the little piece of tape. You press it across the tear, from the long strip onto the corner. It catches the light as your finger smooths it down. Zo gently lifts the free end of the road; the corner stays with it. They lower the paper onto the board again. The white edge is partly covered now."
        "The visitor taped the corner to the paper road."
        :after #("align-road")
        :reveal #(#(tape strip))
        :pattern "press the tape with ?thing")

      (Beat "road-turn" "road-turn" zo.id
        "Zo follows the red road with a fingertip, stopping at the clear tape. ‘The turn is a little crooked,’ they say, ‘but my paper people can still get around it.’ Dian points out the small white bit still showing at one end of the tape. Zo bends close to see it, then draws the intended turn in the air again."
        "Zo found a little of the torn edge still visible beside the tape."
        :after #("tape-road")
        :pattern "follow the joined turn with ?thing")

      (Beat "repair-end" "finish-road" zo.id
        "Zo leaves the joined road on the board and sets an imaginary paper person at its crooked turn. ‘Farah can see the white bit when she comes past,’ they say. Dian keeps Huff's lead in her own hand and watches Zo's finger travel along the road. ‘That corner made you work for it,’ she says. Zo gives the crate a long look."
        "The joined road remains on the board."
        :after #("road-turn")
        :pattern "finish the joined road with ?thing")

      (Beat "keep-choice" "choose-edges" zo.id
        "Zo holds their hands on either side of the board without touching the paper. ‘I want Farah to see both edges first,’ they say. ‘My road can wait.’ Dian nods toward the stiff card, where the small corner could lie apart from the strip. The corner is still on the patch. Nothing has been joined or moved by the choice."
        "Zo chose to keep the torn edges apart."
        :after #("weigh-ways")
        :group "paper-choice"
        :pattern "choose the separate edges with ?thing")

      (Beat "place-card" "place-card" zo.id
        "You set Farah's card on the board beside the long strip, leaving a little space between them. Zo checks that the card lies flat and won't cover the red paper. ‘The corner can go there,’ they say, pointing to the clear card. Dian steadies the board while a small breeze lifts the end of the strip and lets it fall."
        "The visitor placed Farah's card beside the paper road."
        :after #("keep-choice")
        :carry #(card)
        :reveal #(#(card board))
        :pattern "set the card beside the road with ?thing")

      (Beat "separate-pieces" "separate-pieces" zo.id
        "You lift the corner from the patch and set it red side up on Farah's card. Zo turns the card just enough to put the white point toward the matching dip in the long strip. There is a clear gap between the two pieces. ‘Now she can see both sides of the break,’ Zo says. Nothing covers either torn edge."
        "The visitor placed the loose corner on the card."
        :after #("place-card")
        :reveal #(#(corner card))
        :pattern "lay the corner apart with ?thing")

      (Beat "show-gap" "show-gap" dian.id
        "Dian bends close to the board. ‘The little point belongs in that dip,’ she says, keeping her hands clear of both pieces. Zo looks along the gap. ‘And the white part is much wider here than there.’ They point without touching it. Dian agrees that Farah will be able to see the edge as it came apart."
        "Dian and Zo looked at both uncovered edges."
        :after #("separate-pieces")
        :pattern "show the open gap to ?thing")

      (Beat "keep-end" "finish-edges" zo.id
        "Zo leaves the long road on the board and the corner on the card. ‘I'll show Farah before I mend it,’ they say. They set an imaginary paper person at the gap and make it stop. Dian laughs softly. ‘A long wait at that turn.’ Zo moves their finger around the gap instead, without touching either piece."
        "The loose corner remains separate from the paper road."
        :after #("show-gap")
        :pattern "finish the open gap with ?thing")
    )
    :rooms [street.id meadow.id home.id]
    :closed [home.id]
    :cast {dian.id street.id zo.id street.id farah.id meadow.id}
    :props {lead.id dian.id
            board street.id
            crate street.id
            patch street.id
            strip board
            corner None
            card None
            tape None}
    :local {
      board (Entity "feature" "the flat board" #("board")
                    "A flat board beside the crate holds Zo's paper road.")
      crate (Entity "feature" "the wooden crate" #("crate")
                    "A wooden crate stands beside the board. Its low edge makes a narrow gap above the ground.")
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of pavement beside the board.")
      strip (Entity "feature" "Zo's paper road" #("paper road" "road" "strip")
                    "A red paper strip for Zo's game. Its red face is up.")
      corner (Entity "feature" "the paper corner" #("corner")
                     "A red paper corner with a small white point at its edge.")
      card (Entity "item" "Farah's card" #("card")
                   "A stiff, clean card with a thin edge.")
      tape (Entity "feature" "the clear tape" #("tape")
                   "A small piece of clear tape across the paper.")
    }
    :fixtures [lead.id board crate patch strip corner tape]
    :open-holders {board "on" patch "on" strip "on" card "on"}
    :aliases {dian.id #("dian") zo.id #("zo") farah.id #("farah")
              lead.id #("lead" "huffs lead")}
    :answers {
      "where is huffs lead" lead-place
      "where is the paper corner" corner-place
      "where is farahs card" card-place
      "what happened to the paper road" strip-state
      "what did zo choose" choice-state
      "what did zo see" sight-state
    }
    :village v))

(setv common-start
  #("watch zo pull the strip"
    "trace the torn edge with dian"
    "go to low meadow"
    "ask farah for a card"))

(setv common-return
  #("go to violet row"
    "slide the corner free with zo"
    "compare the edges with dian"
    "weigh the two ways with zo"))

(setv common (+ common-start common-return))

(setv repair-route
  #("choose the joined road with zo"
    "align the road with zo"
    "press the tape with dian"
    "follow the joined turn with zo"
    "finish the joined road with zo"))

(setv keep-route
  #("choose the separate edges with zo"
    "set the card beside the road with zo"
    "lay the corner apart with zo"
    "show the open gap to dian"
    "finish the open gap with zo"))

(setv walkthroughs
  {"repair-end" (+ common repair-route)
   "keep-end" (+ common keep-route)})

(setv optional-walkthroughs
  {"repair-end"
     (+ common-start
        #("ask farah why the card is stiff")
        common-return
        #("ask zo how the paper tore"
          "ask dian about huffs lead"
          "ask dian about the crate"
          "ask zo about the paper game")
        repair-route)
   "keep-end"
     (+ common-start
        #("ask farah why the card is stiff")
        common-return
        #("choose the separate edges with zo"
          "set the card beside the road with zo"
          "lay the corner apart with zo"
          "ask zo how the paper tore"
          "ask dian about huffs lead"
          "ask dian about the crate"
          "ask zo about the paper game"
          "show the open gap to dian"
          "finish the open gap with zo"))})
