"Sam's hat holds a place for an arrow."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "sam-flint-rain-hat")
      sam (v.fact "sam-flint")
      hal (v.fact "hal-amin")
      home (v.fact "fernwick-23-cress-lane")
      library (v.fact "cress-steps-library")
      lane (v.fact "cress-lane"))

(assert (and (= (hat.one "owner") sam.id)
             (hat.allowed? "lend" sam.id)
             (hat.allowed? "shift" sam.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "loan") "ask")))
(assert (and (= (get sam.fields "pronouns") "they")
             (= (get hal.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (lane.attribute "access") "open")
             (in hal.id (library.targets "workers"))
             (= (library.one "street") lane.id)))

(setv entry-room lane.id
      anchor-facts #("sam-flint-rain-hat" "sam-flint" "hal-amin"
                     "fernwick-23-cress-lane" "cress-steps-library" "cress-lane")
      tray "flint-sign-tray"
      sheet "flint-sign-sheet"
      patch "flint-sign-patch"
      stone "flint-sign-stone"
      pencil "flint-sign-pencil"
      cloth "flint-sign-cloth"
      ring "flint-sign-ring"
      arrow "flint-sign-arrow"
      fold "flint-sign-fold")

(defn hat-place [w]
  (at-item w hat.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn weight-state [w]
  (cond
    (= (.get w.positions stone) sheet)
      "The stone is on the sheet. It left a damp ring there."
    (= (.get w.positions hat.id) sheet)
      "Sam's hat is on the sheet."
    (= (.get w.positions sheet) patch)
      "Nothing is holding the sheet on the patch."
    True
      "Nothing is holding the sheet on the tray."))

(defn loan-state [w]
  (cond
    (in "hat-to-sam" w.story)
      "Hal returned the hat to Sam. Sam is holding it."
    (in "choose-longer" w.story)
      "Sam agreed that Hal may keep the hat until the sign is ready."
    (in "choose-return" w.story)
      "Sam asked for the hat back. Hal has not returned it yet."
    True
      "Sam lent Hal the hat for a walk. They have not agreed to a longer loan."))

(defn paper-state [w]
  (cond
    (in "stone-down" w.story)
      "The stone left a damp ring on the sheet. The ring is still visible."
    (in "fold-corner" w.story)
      "The sheet has a folded corner. The hat is still holding it."
    (in "rescue-sheet" w.story)
      "The sheet is back on the tray after falling onto the patch."
    (in "catch-corner" w.story)
      "The sheet fell onto the patch when Hal lifted the hat."
    True
      "The sheet is on the tray under the hat."))

(defn arrow-state [w]
  (cond
    (in "mark-arrow" w.story)
      "The arrow is on the sheet beside the damp ring."
    (in "trace-arrow" w.story)
      "The arrow is on the sheet. Its point is clear of the hat."
    True
      "The arrow has not been drawn yet."))

(setv story-type
  (connected-story
    "Sam's Hat and the Damp Ring"
    lane.id
    "A sheet gives a loud flap on Cress Lane. Hal has Sam's brown rain hat on it, but one corner is already lifting. Sam reaches for the tray as Hal catches at the hat. A few drops spot the pavement. Hal wanted to finish a sign for the library; Sam has come for their hat before setting off for the bike shed."
    "Help Sam and Hal settle the loan, then finish the sign in one of two ways."
    {"return-end" #("hat-returned"
                    "Sam has their hat. The sign stays on the tray, held by the stone, with a damp ring beside its arrow.")
     "longer-end" #("loan-extended"
                    "Sam lets Hal keep the hat until the sign is ready. It holds the sheet on the tray, with the arrow and folded corner showing.")}
    #(
      (Beat "catch-corner" "catch-corner" hal.id
        "You reach for the lifting corner. Hal catches the hat first, thinking its weight will tear the paper. A gust takes the free sheet across the pavement before either of you can catch it. Hal sets the hat on the tray and watches the sheet. ‘Oh. I thought I was helping,’ he says. The paper has stopped on a clear patch nearby."
        "Hal lifted the hat and the sheet fell onto the patch."
        :reveal #(#(hat.id tray) #(sheet patch))
        :pattern "catch the corner with ?thing")
      (Beat "spot-sheet" "spot-sheet" sam.id
        "Sam points to the sheet before another gust can take it. ‘There, by the curb. I'll keep the tray from sliding.’ They set a hand on its edge while you and Hal get a clear view. The paper has a few pencil words on it, but there is still room for the arrow Hal wanted to add. No one has picked it up yet."
        "Sam saw the sheet and steadied the tray."
        :after #("catch-corner")
        :pattern "spot the sheet with ?thing")
      (Beat "rescue-sheet" "rescue-sheet" hal.id
        "You get to the sheet with Hal. He catches the far edge and you lift the near one; together you bring it back to the tray. The paper has a little grit on one corner, but the pencil words can still be read. Hal brushes the grit aside with a fingertip. The hat stays beside the sheet, not on it."
        "The sheet returned to the tray while the hat stayed beside it."
        :after #("spot-sheet") :reveal #(#(sheet tray))
        :pattern "rescue the sheet with ?thing")
      (Beat "test-edge" "test-edge" sheet
        "You ease a finger away from the edge of the sheet. It curls up at once, though it does not leave the tray. Sam puts a hand near it and smiles. ‘That answers that. It wants to go again.’ Hal says he can finish the sign if something holds the paper still, but he cannot draw a straight arrow while the corner lifts."
        "The loose edge showed that the sheet needs a weight."
        :after #("rescue-sheet")
        :pattern "test the edge of ?thing")
      (Beat "ask-hat" "ask-hat" sam.id
        "Sam touches the gray trim on the brown hat. ‘I lent it to Hal for his walk. I was going to collect it now and wear it to the bike shed.’ They glance at the few drops on the pavement. ‘I would like it back, but I can wait a little if that really helps.’ They leave the hat on the tray."
        "Sam explained the original loan and their wish for the hat."
        :after #("test-edge")
        :pattern "ask ?thing about the hat")
      (Beat "ask-sign" "ask-sign" hal.id
        "Hal points to the words on the sheet. They tell people where to bring wet books at the library. ‘I want an arrow they can see before they reach the door,’ he says. ‘I borrowed the hat to wear on my walk, then used it to hold this while I wrote.’ He looks at Sam. ‘I should have asked before keeping it longer.’"
        "Hal explained the sign and why he still has the borrowed hat."
        :after #("ask-hat")
        :pattern "ask ?thing about the sign")
      (Beat "compare-plans" "compare-plans" sam.id
        "You point out a small stone beside the tray. Sam turns it over with a boot; its underside is damp. ‘I could take my hat now, and we could use that,’ they say. Hal answers, ‘Or I could keep the hat a little longer, if you agree. I can draw around it.’ Both look at you. The hat and stone stay where they are."
        "Sam and Hal considered the damp stone and a longer loan."
        :after #("ask-sign")
        :pattern "compare the plans with ?thing")

      (Beat "choose-return" "choose-return" sam.id
        "You suggest returning the hat now and trying the stone. Sam nods. ‘I'd rather have it for my walk. The mark from the stone may not be neat, but the sign can still work.’ Hal accepts that without reaching for either object. The hat is still on the tray, and the stone is still on the pavement. Sam waits for Hal to hand the hat over."
        "Sam chose to have the hat returned before the sign is finished."
        :after #("compare-plans") :group "hat-choice"
        :pattern "choose the stone with ?thing")
      (Beat "hat-to-sam" "hat-to-sam" sam.id
        "At your request, Hal picks up the hat and gives it back to Sam. They hold the light nylon cap by its round edge, ready for the walk. ‘Thanks for lending it,’ Hal says. Sam gives him a quick smile. The sheet is still on the tray, but there is nothing on it now. You can see its edge beginning to curl again."
        "Hal returned the hat to Sam."
        :after #("choose-return") :reveal #(#(hat.id sam.id))
        :pattern "ask ?thing to take the hat")
      (Beat "stone-down" "stone-down" stone
        "You slide the stone onto the sheet before the edge can lift. When you turn it, a damp ring spreads around its base. Hal makes a small sound of surprise. ‘That's not the clean page I wanted.’ Sam leans closer. ‘But look how it catches your eye. Put the arrow beside it and people may see that first.’ Hal considers the mark rather than rubbing it away."
        "The stone holds the sheet and left a visible damp ring."
        :after #("hat-to-sam")
        :reveal #(#(stone sheet) #(ring sheet))
        :pattern "slide ?thing onto the sheet")
      (Beat "mark-arrow" "mark-arrow" sheet
        "Hal offers the pencil, and you draw a broad arrow beside the damp ring. Its point faces the library. The dark mark looks almost like a round end for the arrow, though neither of you planned it. Hal laughs. ‘I wanted a clean sign. This one may be easier to notice.’ He takes the pencil back and leaves the stone in place."
        "The arrow was drawn beside the damp ring."
        :after #("stone-down") :reveal #(#(arrow sheet))
        :pattern "draw beside the ring on ?thing")
      (Beat "return-end" "return-end" hal.id
        "Hal holds the tray at an angle so you and Sam can read the sign. The arrow and its damp ring show clearly from a few steps away. He sets the tray level again, leaving the stone on the paper. Sam slips the hat over one hand. ‘I get to leave when I'm ready,’ they say, ‘and you get a rather good mark.’"
        "The stone holds the marked sign while Sam has the hat."
        :after #("mark-arrow")
        :pattern "finish the marked sign with ?thing")

      (Beat "choose-longer" "choose-longer" sam.id
        "You ask whether Hal may use the hat until the sign is ready. Sam looks at the sky, then at the paper. ‘All right. Just until you've finished the arrow and the corner,’ they say. Hal agrees to give it back then. Neither person moves the hat yet. It remains on the tray beside the sheet while Hal makes room to work around it."
        "Sam agreed to a little more time for the hat loan."
        :after #("compare-plans") :group "hat-choice"
        :pattern "request more time from ?thing")
      (Beat "settle-hat" "settle-hat" hal.id
        "Hal places Sam's hat back on the sheet, this time near the edge that lifted. He presses the round brim lightly, then lets go. The paper stays on the tray. ‘I won't lift it again until we're ready,’ he says. Sam watches the edge for a moment and gives a small nod. The pencil words remain clear, with an open space for the arrow."
        "Hal placed the borrowed hat on the sheet."
        :after #("choose-longer") :reveal #(#(hat.id sheet))
        :pattern "settle the hat with ?thing")
      (Beat "trace-arrow" "trace-arrow" sheet
        "Hal offers you his pencil. You draw the arrow through the open space, keeping its point clear of the hat. The brim covers a little of the line, so you make the point large enough to see on its own. ‘That will do,’ Hal says. He takes the pencil back. Sam bends to look from the side, then points toward the library door."
        "The arrow was drawn with its point visible beyond the hat."
        :after #("settle-hat") :reveal #(#(arrow sheet))
        :pattern "trace the arrow on ?thing")
      (Beat "fold-corner" "fold-corner" hal.id
        "The free corner begins to curl again. Hal holds it while you fold a narrow edge under the sheet. It stays flatter, though the hat is still needed on the other side. ‘A little corner is easier to work around than a whole hat,’ Hal says. Sam tries reading the sign from two steps away and can see the arrow without moving anything."
        "The sheet gained a folded corner while the hat held the other side."
        :after #("trace-arrow") :reveal #(#(fold sheet))
        :pattern "fold the corner with ?thing")
      (Beat "longer-end" "longer-end" sam.id
        "Sam reads the sign once more from the pavement. ‘There's the door, and there's the arrow. I can wait for you to finish with it,’ they tell Hal. The hat remains on the paper for this last look, and the folded corner stays flat. Hal smiles. ‘Then I'll bring your hat to you before you set off.’ Sam stays beside the tray."
        "Sam waits while the hat holds the sign for a last look."
        :after #("fold-corner")
        :pattern "finish the borrowed hat plan with ?thing")

      (Beat "sam-work" "sam-work" sam.id
        "Sam points down the lane. ‘I'm a mechanic at the bike shed. I want my hat for the walk there, not for a job on this tray.’ They rub a drop from their sleeve. ‘A little waiting won't stop me, though. I'd rather know what Hal needs than have him guess what I can spare.’ Their voice stays warm, even as they look at the sky."
        "Sam explained why the timing of the loan matters."
        :after #("ask-hat")
        :pattern "ask ?thing about the walk")
      (Beat "hal-gust" "hal-gust" hal.id
        "Hal looks toward the patch where the sheet landed. ‘I saw the corner lift and thought the hat would tear the page. So I lifted the hat, and the paper went instead.’ He gives a short laugh. ‘Next time I'll get a hand on the paper first.’ He does not pretend the gust was Sam's fault, or that he caught the sheet himself."
        "Hal described his mistake and what he saw happen."
        :after #("catch-corner")
        :pattern "ask ?thing about the gust")
      (Beat "offer-cloth" "offer-cloth" sam.id
        "Sam takes a small dry cloth from their pocket and offers it to Hal. ‘For the tray, if you need it. Not for rubbing the writing off.’ Hal accepts and lays the cloth beside his pencil. You can see the cloth there; no one has used it on the sheet. Sam brushes their hands together and looks again at the sign."
        "Sam offered a dry cloth, which Hal placed on the tray."
        :after #("rescue-sheet") :reveal #(#(cloth tray) #(pencil tray))
        :pattern "ask ?thing for a cloth")
      (Beat "hal-words" "hal-words" hal.id
        "Hal reads the pencil words aloud, softly enough that you step closer. ‘Wet books this way.’ He says the words can stay short because the arrow can do some of the work. ‘I don't want anyone to have to stand here in the rain reading a long note.’ He taps the side of the tray, away from the paper, and lets you read it too."
        "Hal explained the short words on the sign."
        :after #("rescue-sheet")
        :pattern "hear the words from ?thing")
    )
    :rooms [lane.id home.id library.id]
    :closed [home.id]
    :cast {sam.id lane.id hal.id lane.id}
    :props {hat.id sheet
            tray lane.id sheet tray patch lane.id stone lane.id
            pencil hal.id cloth sam.id ring None arrow None fold None}
    :local {tray (Entity "feature" "the sign tray" #("tray")
                    "A small tray with room for a sheet of paper.")
            sheet (Entity "feature" "the sign sheet" #("sheet" "sign")
                     "A sheet with the pencil words wet books this way.")
            patch (Entity "feature" "the clear patch" #("patch")
                     "A clear patch of pavement by the curb.")
            stone (Entity "feature" "the small stone" #("stone")
                     "A small stone with a damp underside.")
            pencil (Entity "feature" "the sign pencil" #("pencil")
                      "Hal's pencil, used for the sign.")
            cloth (Entity "feature" "the dry cloth" #("cloth")
                     "A small cloth Sam offered for the tray.")
            ring (Entity "feature" "the damp ring" #("ring")
                    "A round damp mark left by the stone.")
            arrow (Entity "feature" "the sign arrow" #("arrow")
                     "A broad pencil arrow pointing toward the library.")
            fold (Entity "feature" "the folded corner" #("fold" "corner")
                    "A narrow edge folded under the sheet.")}
    :fixtures [hat.id tray sheet patch stone pencil cloth ring arrow fold]
    :open-holders {tray "on" sheet "on" patch "on"}
    :aliases {sam.id #("sam") hal.id #("hal") hat.id #("rain hat" "hat")}
    :answers {"where is sams hat" hat-place
              "where is the sheet" sheet-place
              "what is holding the sheet" weight-state
              "what did sam agree" loan-state
              "what happened to the paper" paper-state
              "what can be read" arrow-state}
    :village v))

(setv questions #("where is sams hat" "where is the sheet")
      common
        (+ #("catch the corner with hal")
           questions
           #("spot the sheet with sam"
             "rescue the sheet with hal")
           questions
           #("test the edge of sheet"
             "ask sam about the hat"
             "ask hal about the sign"
             "compare the plans with sam"))
      return-route
        (+ #("choose the stone with sam")
           questions
           #("ask sam to take the hat")
           questions
           #("slide stone onto the sheet")
           questions
           #("draw beside the ring on sheet"
             "finish the marked sign with hal"))
      longer-route
        (+ #("request more time from sam")
           questions
           #("settle the hat with hal")
           questions
           #("trace the arrow on sheet"
             "fold the corner with hal")
           questions
           #("finish the borrowed hat plan with sam"))
      extra
        #("ask sam about the walk"
          "ask hal about the gust"
          "ask sam for a cloth"
          "hear the words from hal"
          "what happened to the paper"
          "what did sam agree"))

(setv walkthroughs
      {"return-end" (+ common return-route)
       "longer-end" (+ common longer-route)}
      optional-walkthroughs
      {"return-end" (+ common extra return-route)
       "longer-end" (+ common extra longer-route)})
