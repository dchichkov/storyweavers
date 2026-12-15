"A folded invitation and a sheet of paper make room for an early guest."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "six-alder-close-doormat")
      home (v.fact "six-alder-close")
      street (v.fact "alder-close")
      salim (v.fact "salim-dari")
      mina (v.fact "mina-dari")
      nora (v.fact "nora-vale"))

(assert (= (mat.attribute "base") "coir"))
(assert (= (mat.one "kept-at") home.id))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get salim.fields "pronouns") "he")
             (= (get mina.fields "pronouns") "she")
             (= (get nora.fields "pronouns") "she")
             (in mina.id (salim.targets "child"))
             (in nora.id (salim.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("six-alder-close-doormat" "six-alder-close"
                     "alder-close" "salim-dari" "mina-dari" "nora-vale")
      crate "early-mat-crate"
      patch "early-mat-patch"
      sheet "early-mat-sheet"
      invitation "early-mat-invitation"
      stone "early-mat-stone")

(defn sheet-place [w] (at-item w sheet))
(defn invitation-place [w] (at-item w invitation))
(defn stone-place [w] (at-item w stone))
(defn mat-place [w] (at-item w mat.id))

(defn invitation-meaning [w]
  (if (in "read-last-line" w.story)
    "Nora saw the time on the first line and thought she should wait. Mina's last line also asked her to come early if she wanted to draw."
    "Nora has mentioned a time on the invitation, but the last line has not been read together."))

(defn first-idea [w]
  (if (in "suggest-mat" w.story)
    "You suggested that Nora wait at the mat. Salim didn't agree: the mat is inside, and Mina wanted Nora to join them now."
    "You have not suggested a place for Nora to wait."))

(defn nora-place [w]
  (cond
    (in "picture-finish" w.story) "Nora has the picture; she can carry it to the gathering."
    (in "sign-finish" w.story) "Nora helped make the arrow and can point out the gathering from the street."
    (in "give-picture" w.story) "Nora holds the picture against her coat."
    (in "weight-sign" w.story) "Nora can use the arrow on the crate to show the way."
    (in "set-sign" w.story) "The arrow is on the crate; it has not been weighted yet."
    (in "picture-choice" w.story) "Nora chose to make a picture with Mina; the choice alone did not move the sheet."
    (in "sign-choice" w.story) "Nora chose to make an arrow with Mina; the choice alone did not move the sheet."
    (in "offer-choice" w.story) "Nora has two ways to join Mina, but has not chosen one."
    True "Nora is here early; no plan for joining in has been chosen."))

(defn sheet-story [w]
  (cond
    (in "weight-sign" w.story) "The folded arrow is on the crate with a stone on it."
    (in "set-sign" w.story) "The folded arrow is on the crate without the stone."
    (in "fold-sign" w.story) "You hold the folded arrow; it has not been set on the crate."
    (in "give-picture" w.story) "Nora holds the picture against her coat."
    (in "draw-picture" w.story) "You hold the sheet with Mina's and Nora's picture on it."
    (in "rescue-sheet" w.story) "You and Mina returned the sheet to the crate after it fell."
    (in "test-edge" w.story) "The sheet slipped from the crate onto the clear patch."
    True "The sheet is on the crate."))

(setv story-type
  (connected-story
    "Nora and the Folded Last Line"
    street.id
    "A sheet of paper lifts at one corner as Nora arrives on Alder Close. She is early, and she has stopped with a folded invitation in her hand. Mina waves from beside Salim's small crate, but Nora points toward 6 Alder Close instead. ‘I thought I was meant to wait by the red mat,’ she says. Mina's smile goes still."
    "Find out what Nora understood, then help her join Mina before the gathering."
    {"picture-finish" #("picture-in-hand" "Nora carries the picture against her coat. Mina walks beside her, ready to show it at the gathering.")
     "sign-finish" #("arrow-on-crate" "The paper arrow stays on the crate under the stone. Nora stands beside it, ready to point out the way.")}
    #(
      (Beat "open-invitation" "open-invitation" nora.id
        "Nora catches the invitation before its folded end can flap shut. ‘I came early so I wouldn't be late,’ she says in a low voice. ‘But I didn't want to walk straight in.’ She opens the card and lays it on Salim's crate. A sheet of paper lies beside it. Mina leans close enough to read, her finger held over the fold."
        "Nora opened the invitation on the crate."
        :reveal #(#(invitation crate))
        :pattern "open the invitation with ?thing")

      (Beat "read-last-line" "read-last-line" mina.id
        "Mina reads the first line: ‘Come to the red mat at four.’ Nora nods. Then Mina smooths the fold and reads the last line: ‘Come early if you want to draw with me.’ Nora blinks. ‘I saw four and stopped reading. I thought early meant waiting.’ Mina gives a small laugh. ‘I meant now, if you were here now.’"
        "Mina showed Nora the last line of the invitation."
        :after #("open-invitation")
        :pattern "read the last line with ?thing")

      (Beat "suggest-mat" "suggest-mat" salim.id
        "You suggest that Nora wait by the mat until four. Salim shakes his head. ‘I don't think that will give Mina the company she asked for. Our mat is inside, too. Let's not send Nora to wait there while we're all out here.’ Nora looks less worried, though she keeps one hand on the card. Mina taps the paper beside it. ‘We could start here.’"
        "Salim didn't agree with sending Nora to wait by the mat."
        :after #("read-last-line")
        :pattern "suggest waiting by the mat to ?thing")

      (Beat "test-edge" "test-edge" nora.id
        "Nora tries to clear room by sliding the sheet to the edge of the crate. ‘The card will hold it,’ she says, but the card is not on top of the sheet. A breeze lifts the loose corner. The sheet slips onto the clear patch beside the crate. Nora reaches too late and laughs at herself. ‘I was watching the wrong piece of paper.’"
        "Nora's attempt to clear the crate let the sheet fall."
        :after #("suggest-mat")
        :reveal #(#(sheet patch))
        :pattern "clear the crate with ?thing")

      (Beat "rescue-sheet" "rescue-sheet" mina.id
        "You and Mina crouch beside the patch. She holds one corner while you lift the other, and together you set the sheet back in the middle of the crate. There is a little grit on its edge; Mina brushes it off with her sleeve. Nora keeps the invitation from folding over again. ‘This time,’ Mina says, ‘we can see what goes where.’"
        "You and Mina returned the fallen sheet to the crate."
        :after #("test-edge")
        :reveal #(#(sheet crate))
        :pattern "lift the fallen sheet with ?thing")

      (Beat "offer-choice" "offer-choice" nora.id
        "You ask Nora how she would like to join in. Mina offers her pencil and points to the sheet. ‘We could draw a picture together for you to carry. Or we could fold it into an arrow and leave it on the crate, so you can show people where we are.’ Nora considers both. The sheet stays in the middle of the crate while she decides."
        "Nora was offered a picture or an arrow."
        :after #("rescue-sheet")
        :pattern "offer the paper choices to ?thing")

      (Beat "picture-choice" "picture-choice" nora.id
        "‘A picture,’ Nora says. ‘I like having something to show people myself.’ Mina wants to draw the red mat from memory; Nora asks if she may add the people beside it. Salim moves his hands away from the crate to give them room. They have agreed what to make, but neither has lifted or marked the sheet yet. Nora waits for you to hold it steady."
        "Nora chose a picture to carry."
        :after #("offer-choice") :group "paper-choice"
        :pattern "choose the picture with ?thing")

      (Beat "draw-picture" "draw-picture" mina.id
        "You lift the sheet from the crate and hold it while Mina draws a red oval. Nora adds three small figures, leaving a space beside them. ‘That's for whoever comes next,’ she says. Mina gives the oval a gray edge and laughs when her pencil makes it a little uneven. The picture is in your hands now; Nora has not taken it yet."
        "You lifted the sheet while Mina and Nora drew."
        :after #("picture-choice")
        :reveal #(#(sheet "pack"))
        :pattern "draw the picture with ?thing")

      (Beat "give-picture" "give-picture" nora.id
        "You pass the picture to Nora. She holds it against her coat, with the drawing turned toward her, and tests whether she can keep a hand free. ‘Yes. I can show it when somebody arrives.’ Mina asks her not to fold the little empty space over. Nora moves her thumb to the edge instead. The sheet is no longer in your hands."
        "Nora took the picture and holds it against her coat."
        :after #("draw-picture") :carry #(sheet)
        :reveal #(#(sheet nora.id))
        :pattern "hand the picture to ?thing")

      (Beat "picture-memory" "picture-memory" salim.id
        "Salim remembers the space Nora left beside the figures. ‘I saw that before she took the picture,’ he says. ‘There's room for another person in it.’ Nora keeps the drawing against her coat and says she wants to show it herself. Mina tries making a tiny oval in the air with her finger, then asks Salim whether her gray edge was really as crooked as it felt."
        "Salim remembered the space in the picture."
        :after #("give-picture")
        :pattern "recall the picture with ?thing")

      (Beat "picture-finish" "picture-finish" nora.id
        "Nora turns toward Mina, still holding the picture. ‘Will you stand with me when I show it?’ she asks. Mina slips alongside her. Salim offers to bring the invitation, but Nora says it can stay on the crate for a moment. When someone comes, she wants to show the picture first and tell them about the space she left for them."
        "Nora will show the picture with Mina."
        :after #("picture-memory")
        :pattern "finish the picture with ?thing")

      (Beat "sign-choice" "sign-choice" nora.id
        "‘An arrow,’ Nora says. ‘Then I can stand beside it and show people where to come.’ Mina offers to help fold a point, though she gives a warning: her points sometimes come out round. Salim grins. ‘A round point can still point somewhere.’ Nobody has moved the sheet yet. Nora watches you reach toward it and tells Mina which way the arrow should face."
        "Nora chose an arrow to display."
        :after #("offer-choice") :group "paper-choice"
        :pattern "choose the arrow with ?thing")

      (Beat "fold-sign" "fold-sign" mina.id
        "You lift the sheet and fold one end while Mina presses a crease with her thumb. The first point bends sideways. Mina squints at it, opens the fold and tries again, this time lining up the edges. Nora holds out the pencil so Mina can draw a dark line along the point. You keep the folded arrow in your hands while they choose its direction."
        "You lifted and folded the sheet with Mina."
        :after #("sign-choice")
        :reveal #(#(sheet "pack"))
        :pattern "fold the arrow with ?thing")

      (Beat "set-sign" "set-sign" nora.id
        "Nora stands where a person coming along the street could see the crate. ‘A little more this way,’ she says. You set the folded arrow on the crate and turn its point toward the place where Mina and Salim are standing. Mina steps back beside Nora to see it. The arrow is easy to read, but its loose end lifts in the breeze."
        "You placed the folded arrow on the crate."
        :after #("fold-sign") :carry #(sheet)
        :reveal #(#(sheet crate))
        :pattern "set the arrow with ?thing")

      (Beat "weight-sign" "weight-sign" salim.id
        "Salim points to a small stone on the clear patch. You lift it and set it on the broad end of the arrow, leaving the dark point showing. The paper settles against the crate. Mina blows gently at the loose edge; it lifts a little but stays put. ‘That works better than my card did,’ Nora says, looking at the stone and then at her invitation."
        "You weighted the arrow with the stone."
        :after #("set-sign")
        :reveal #(#(stone crate))
        :pattern "weight the arrow with ?thing")

      (Beat "sign-finish" "sign-finish" nora.id
        "Nora takes her place beside the crate and points along the arrow. Mina stands on the other side and asks, ‘Like this?’ Nora copies her wide sweep of the arm, then makes it smaller and laughs. The arrow remains under its stone, visible from the street. Nora wants to greet the next person herself, with Mina beside her if she wants company."
        "Nora will point out the way beside Mina."
        :after #("weight-sign")
        :pattern "finish the arrow with ?thing")

      (Beat "mat-memory" "mat-memory" salim.id
        "Salim describes the mat inside 6 Alder Close: red coir, an oval with a gray edge. ‘It's for wiping boots,’ he says. ‘Mina thought Nora would know which home she meant if she named it.’ The mat stays where it belongs. Salim rubs a thumb across his boot and adds, ‘A good thing to name isn't always a good place to wait.’"
        "Salim described the mat Mina named."
        :after #("open-invitation")
        :pattern "ask ?thing about the red mat")

      (Beat "early-reason" "early-reason" nora.id
        "‘I had time, so I came along,’ Nora says. ‘I thought Mina might need a hand, but the first line made me think I should wait until four.’ She folds one hand over the other and smiles at Mina. ‘Next time I'll read the whole card before I decide what it says.’ She says it lightly, not to say there is anything wrong with the invitation."
        "Nora explained why she came early."
        :after #("read-last-line")
        :pattern "ask ?thing why she came early")

      (Beat "fold-memory" "fold-memory" nora.id
        "Nora shows you with her hands how the card was folded when she read it. Her fingers meet just below the first line. ‘I tucked it away there and didn't open it again until you asked,’ she says. ‘I wasn't keeping the last line from anyone. I simply hadn't seen it.’ Mina nods. She remembers writing that line after the first one."
        "Nora explained how she missed the last line."
        :after #("read-last-line")
        :pattern "ask ?thing about the fold")

      (Beat "drawing-talk" "drawing-talk" mina.id
        "Mina says she likes drawing things people can recognize, even when the edges come out uneven. ‘A red oval can be our mat,’ she says, making the shape in the air. ‘But a person can be just a few lines, too.’ Nora says a few lines can be enough if the person gets to decide what they are doing. Mina tries a waving hand next."
        "Mina and Nora spoke about drawing."
        :after #("offer-choice")
        :pattern "ask ?thing about drawing people")

      (Beat "crate-talk" "crate-talk" salim.id
        "Salim taps the side of the small crate. ‘I brought this out for the paper. It gives us a flat place to work without going back inside.’ He remembers watching the sheet slip from its edge earlier. ‘I thought the invitation was holding it too, until Nora moved her hand.’ Nora looks surprised. ‘So I wasn't the only one watching the wrong thing.’"
        "Salim described the crate and recalled the falling sheet."
        :after #("rescue-sheet")
        :pattern "ask ?thing about the crate")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {salim.id street.id mina.id street.id nora.id street.id}
    :props {mat.id home.id
            crate street.id
            patch street.id
            sheet crate
            invitation nora.id
            stone patch}
    :local {crate (Entity "feature" "the small crate" #("crate")
                   "A small crate with a flat top.")
            patch (Entity "feature" "the clear patch" #("patch")
                   "A clear patch beside the crate.")
            sheet (Entity "item" "the paper sheet" #("sheet" "paper")
                   "A sheet of paper for Mina and Nora to use.")
            invitation (Entity "item" "the invitation" #("invitation" "card")
                        "Mina's invitation to Nora.")
            stone (Entity "item" "the small stone" #("stone")
                   "A small stone with a broad, flat side.")}
    :fixtures [mat.id crate patch sheet invitation stone]
    :open-holders {crate "on" patch "on"}
    :aliases {salim.id #("salim")
              mina.id #("mina")
              nora.id #("nora")
              mat.id #("doormat" "mat")}
    :answers {"where is the sheet" sheet-place
              "where is the invitation" invitation-place
              "where is the stone" stone-place
              "where is the mat" mat-place
              "what did nora misunderstand" invitation-meaning
              "what did salim say" first-idea
              "how is nora included" nora-place
              "what happened to the sheet" sheet-story}
    :village v))

(setv common
  #("open the invitation with nora"
    "where is the invitation?"
    "where is the sheet?"
    "read the last line with mina"
    "what did nora misunderstand?"
    "suggest waiting by the mat to salim"
    "what did salim say?"
    "where is the sheet?"
    "clear the crate with nora"
    "where is the sheet?"
    "lift the fallen sheet with mina"
    "where is the sheet?"
    "offer the paper choices to nora"
    "how is nora included?"))

(setv walkthroughs
  {"picture-finish"
   (+ common
      #("where is the sheet?"
        "choose the picture with nora"
        "where is the sheet?"
        "how is nora included?"
        "draw the picture with mina"
        "where is the sheet?"
        "hand the picture to nora"
        "where is the sheet?"
        "recall the picture with salim"
        "finish the picture with nora"))

   "sign-finish"
   (+ common
      #("where is the sheet?"
        "choose the arrow with nora"
        "where is the sheet?"
        "how is nora included?"
        "fold the arrow with mina"
        "where is the sheet?"
        "set the arrow with nora"
        "where is the sheet?"
        "where is the stone?"
        "weight the arrow with salim"
        "where is the stone?"
        "where is the sheet?"
        "finish the arrow with nora"))})

(setv optional-walkthroughs
  {"picture-finish"
   (+ common
      #("ask salim about the red mat"
        "where is the mat?"
        "ask nora why she came early"
        "ask nora about the fold"
        "ask mina about drawing people"
        "ask salim about the crate"
        "where is the sheet?"
        "choose the picture with nora"
        "where is the sheet?"
        "draw the picture with mina"
        "where is the sheet?"
        "hand the picture to nora"
        "where is the sheet?"
        "how is nora included?"
        "recall the picture with salim"
        "finish the picture with nora"))})
