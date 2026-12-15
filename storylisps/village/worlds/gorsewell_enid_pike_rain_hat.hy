"An early invitation on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "enid-pike-rain-hat")
      enid (v.fact "enid-pike")
      jemal (v.fact "jemal-kade")
      lou (v.fact "lou-hart")
      home (v.fact "gorsewell-31-well-steps")
      street (v.fact "well-steps")
      road "gorse-way"
      board "early-invite-board"
      rail "early-invite-rail"
      tray "early-invite-tray"
      sheet "early-invite-sheet"
      clip "early-invite-clip"
      arrow "early-invite-arrow"
      folds "early-invite-folds")

(assert (and (= (hat.one "owner") enid.id)
             (= (hat.attribute "base") "nylon")
             (hat.allowed? "shift" enid.id)))
(assert (and (= (get enid.fields "pronouns") "she")
             (= (enid.one "home") home.id)))
(assert (and (= (get lou.fields "pronouns") "they")
             (in enid.id (lou.targets "neighbor"))))
(assert (and (= (get jemal.fields "pronouns") "he")
             (in enid.id (jemal.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in road (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("enid-pike-rain-hat" "enid-pike" "jemal-kade"
                     "lou-hart" "gorsewell-31-well-steps" "well-steps"
                     "gorse-way"))

(defn hat-place [w] (at-item w hat.id))
(defn sheet-place [w] (at-item w sheet))

(defn invitation-meaning [w]
  (cond
    (in "wording" w.story)
      "Jemal meant that Enid could join them before the work began. He said not yet about the board, not about her."
    (in "greet" w.story)
      "Enid heard an invitation to come early, but she isn't sure whether she was meant to join the others yet."
    True
      "Enid has arrived early. You haven't heard what she made of the invitation yet."))

(defn hat-history [w]
  (cond
    (in "recover-hat" w.story)
      "Enid has picked up her hat after it slipped into the tray."
    (in "notice-slip" w.story)
      "Enid's hat slipped off the paper into the tray. She hasn't picked it up yet."
    (in "weight-paper" w.story)
      "Enid put her hat on the paper to hold it, but the paper hasn't been tested yet."
    True
      "Enid brought her hat out with her. She hasn't used it to hold the paper."))

(defn chosen-work [w]
  (cond
    (in "choose-sign" w.story)
      "Enid agreed to make a sign with Jemal. The other plan was to fold a paper tent with Lou."
    (in "choose-tent" w.story)
      "Enid agreed to fold a paper tent with Lou. The other plan was to make a sign with Jemal."
    (in "offer-work" w.story)
      "Enid can help make a sign or fold a paper tent. She hasn't chosen either yet."
    True
      "The work for Enid hasn't been settled yet."))

(defn sheet-work [w]
  (cond
    (in "fasten-tent" w.story)
      "The sheet is folded into a tent and held with a clip. It has no written invitation."
    (in "fold-tent" w.story)
      "The sheet is folded into a tent, but the clip isn't holding it yet."
    (in "write-sign" w.story)
      "The sheet has an arrow and the words come early."
    (in "place-sign" w.story)
      "The sheet is on the rail, ready for Enid to mark. It has no written invitation yet."
    True
      "The sheet has no written invitation or folds yet."))

(setv story-type
  (connected-story
    "Enid's Hat and the Early Invitation"
    street.id
    "A green cap lands on the invitation before anyone has written a word. Enid Pike catches it again with a quick hand. She has come early to help her neighbors on Well Steps, but she is standing apart from their board. ‘Jemal said not yet,’ she tells you. ‘I thought he wanted me to wait.’ Jemal is looking at the board; Lou is watching Enid."
    "Find out what the invitation meant, and help Enid take part in making a welcome."
    {"sign-end" #("early-sign" "The marked sheet stays on the rail, where people can read it.")
     "tent-end" #("early-tent" "The folded sheet stays in the tray, held open with the clip.")}
    #((Beat "greet" "greet-early" enid.id
       "Enid holds her small green rain hat by its round edge. ‘I came before the others started, like Jemal said. Then he said, “Not yet,” and I thought I'd got it wrong.’ She smiles, but her hand stays on the cap. She wants to help make a welcome for people coming to the garden gathering, not merely stand beside it."
       "Enid explained why she held back."
       :pattern "greet ?thing at the board")

      (Beat "wording" "clarify-wording" jemal.id
       "Jemal looks up sharply. ‘Oh! I meant the board wasn't ready. I was trying to stop the paper sliding, not stop Enid.’ He had asked her to come before they started because he wanted her there from the first. His bright voice drops. ‘I should have said the board. Enid, I'm sorry.’ She gives him a long look, then nods."
       "Jemal explained his mistaken wording."
       :after #("greet") :pattern "clarify the invitation with ?thing")

      (Beat "open-welcome" "open-welcome" lou.id
       "Lou draws the board closer to the others. ‘Then let's start with Enid, not leave her waiting while we make a welcome for everyone else.’ They point out a sheet, a low rail and a shallow tray. Jemal wants a sign people can read; Lou likes the idea of a folded paper tent that can stand in the tray. Enid wants to try something herself."
       "Lou brought Enid into the work."
       :after #("wording") :pattern "invite ?thing to join the talk")

      (Beat "weight-paper" "weight-paper" enid.id
       "A breeze lifts one corner of the sheet. Enid puts her cap on it, gray trim down. ‘There, that should hold it while we decide.’ The cap is light, and the paper moves a little beneath its round edge. Jemal reaches toward the board, then waits. Enid has not asked him to handle her hat; she is watching the corner herself."
       "Enid put her cap on the sheet."
       :after #("open-welcome") :reveal #(#(hat.id sheet))
       :pattern "test the paper with ?thing")

      (Beat "notice-slip" "notice-slip" enid.id
       "The breeze lifts the other corner. The sheet slides across the board and Enid's cap drops into the tray with a soft tap. ‘Oh, I thought it would be heavy enough,’ she says. She catches the sheet before it follows. Lou holds the board steady while Enid lays the paper flat again. The cap remains in the tray, within her reach."
       "The cap slipped into the tray; the sheet stayed on the board."
       :after #("weight-paper") :reveal #(#(hat.id tray))
       :pattern "watch the corner with ?thing")

      (Beat "recover-hat" "recover-hat" enid.id
       "Enid picks up her cap from the tray and brushes a finger over its green nylon. ‘No problem. I won't use it as a weight again.’ She keeps it in her own hand. Jemal offers the clip for the paper instead. Lou turns the empty tray so its broad side faces Enid, leaving the sheet on the board for the moment."
       "Enid recovered and holds her own cap."
       :after #("notice-slip") :reveal #(#(hat.id enid.id))
       :pattern "ask ?thing to recover her hat")

      (Beat "offer-work" "offer-work" enid.id
       "You point out two ways to begin together. Enid could letter a sign on the rail with Jemal, using the space to make the invitation clear. Or she could fold the sheet into a tent with Lou, who can welcome people aloud beside it. ‘Letters or folds,’ Enid says. ‘Both sound better than watching you work. Let me choose with you.’"
       "Enid considered two different ways to take part."
       :after #("recover-hat") :pattern "offer the work to ?thing")

      (Beat "choose-sign" "choose-sign" enid.id
       "‘Let's make the sign,’ Enid says. ‘I want people to see that early means welcome, not wait outside.’ Jemal grins and offers to hold the rail while she writes. Lou agrees to read the words from a little way back. You all look at the sheet on the board; nobody has moved it to the rail yet."
       "Enid chose lettering; the sheet is still on the board."
       :after #("offer-work") :group "early-work"
       :pattern "choose the sign with ?thing")

      (Beat "place-sign" "place-sign" sheet
       "You slide the sheet from the board onto the low rail. Jemal steadies the rail with one hand and holds a corner of the paper with the other. Enid leans in to judge the space. ‘A big arrow first,’ she says, ‘then words beside it.’ The tray is clear again, and her cap stays in her own hand."
       "The visitor moved the sheet onto the rail."
       :after #("choose-sign") :reveal #(#(sheet rail))
       :pattern "slide ?thing onto the rail")

      (Beat "write-sign" "write-sign" enid.id
       "Enid takes the chalk Jemal offers and draws an arrow across the sheet. Beside it she writes COME EARLY in broad letters. The chalk scrapes, then breaks; she laughs and uses the short piece to finish the last letter. Jemal keeps the paper from slipping. When she lifts her hand, the arrow and the words can be seen on the sheet."
       "Enid marked the sheet with an arrow and an invitation."
       :after #("place-sign") :reveal #(#(arrow sheet))
       :pattern "letter the welcome with ?thing")

      (Beat "read-sign" "read-sign" lou.id
       "Lou steps back and reads the sign aloud. ‘Come early.’ They look at Enid. ‘That sounds like being wanted, not being sent away.’ Enid asks whether the arrow can be seen from the street, and Lou moves a little farther along the pavement. ‘Yes. I can see both the point and your letters from here.’ Jemal lets go of the paper."
       "Lou read Enid's sign from the pavement."
       :after #("write-sign") :pattern "read the welcome with ?thing")

      (Beat "sign-end" "finish-sign" enid.id
       "Enid looks down the street in the direction of her arrow. ‘Good. Now if someone comes before the rest, they can come straight over.’ She keeps her cap in her hand and leaves the marked sheet on the rail. Jemal asks her to help greet the first arrival. ‘I already am here,’ she says, and he laughs."
       "Enid's marked welcome remains on the rail."
       :after #("read-sign") :pattern "finish the sign with ?thing")

      (Beat "choose-tent" "choose-tent" enid.id
       "‘Let's fold the tent,’ Enid says. ‘I like making a thing stand up from a flat sheet.’ Lou offers to fold the first edge with her, and Jemal says he can lend a hand with the clip. You all look at the sheet on the board; nobody has moved it into the tray yet. Enid keeps her cap close."
       "Enid chose folding; the sheet is still on the board."
       :after #("offer-work") :group "early-work"
       :pattern "choose the tent with ?thing")

      (Beat "place-tent" "place-tent" sheet
       "You lift the sheet from the board and lay it in the shallow tray. Lou holds one edge so it does not slide back out. Enid brings her free hand to the other edge, ready to make the first fold. Jemal sets the clip within reach but does not fasten it yet. The rail stays empty; the sheet is in the tray."
       "The visitor moved the sheet into the tray."
       :after #("choose-tent") :reveal #(#(sheet tray))
       :pattern "lay ?thing inside the tray")

      (Beat "fold-tent" "fold-tent" enid.id
       "Enid folds one side of the sheet up, then Lou folds the other toward it. The paper rises like a little roof. One edge is uneven, so Enid opens it and presses the crease again with her thumb. This time the two sides meet. The tent stands in the tray for a moment, although nothing is holding the folds together yet."
       "Enid and Lou folded the sheet into a tent."
       :after #("place-tent") :reveal #(#(folds sheet))
       :pattern "fold the tent with ?thing")

      (Beat "fasten-tent" "fasten-tent" jemal.id
       "Jemal offers the clip to Enid. She holds the two paper edges while he fastens it across them. The small tent stays open in the tray when they let go. Lou taps the tray lightly, and it stays standing. ‘Now we have a place to meet,’ they say. There are no words on this sheet; Lou will give the welcome aloud."
       "Jemal clipped the folded sheet open."
       :after #("fold-tent") :reveal #(#(clip sheet))
       :pattern "fasten the tent with ?thing")

      (Beat "tent-end" "finish-tent" enid.id
       "Lou tries the welcome in a warm voice: ‘Come over, even if you're early. We're starting together.’ Enid stands beside the little paper roof and tries it too. Jemal answers as if he has just arrived, making her laugh. The folded sheet stays clipped in the tray, and Enid keeps her cap in her hand as they wait for company."
       "Enid joined Lou in a spoken welcome beside the tent."
       :after #("fasten-tent") :pattern "finish the tent with ?thing")

      (Beat "hat-detail" "hear-hat" enid.id
       "‘It's my rain hat,’ Enid says. ‘It usually lives on a hook at home. I brought it out because the sky looked ready to change its mind.’ She traces the round edge in the air as she talks. ‘It's light, and that's just what I like about wearing it. It doesn't need to be anyone else's job to look after it.’"
       "Enid described the cap she brought from home."
       :after #("greet") :pattern "ask ?thing about her hat")

      (Beat "word-detail" "hear-words" jemal.id
       "Jemal rubs his chin. ‘I remember saying, “Come before we start.” I wanted Enid's help from the beginning. Then the paper shifted, and I said, “Not yet,” without saying what I meant.’ He glances toward her. ‘I was watching the board, so I didn't see her step back. Next time I can name the thing I'm talking about.’"
       "Jemal recalled the words that caused the mistake."
       :after #("wording") :pattern "ask ?thing about those words")

      (Beat "slip-detail" "hear-slip" lou.id
       "‘I saw the paper lift at the far corner,’ Lou says. ‘The hat went with it, then dropped into the tray. Enid caught the sheet before it could follow.’ They smile at her. ‘I thought that light cap might hold it too. The clip was there all along, but I didn't think of it until after the paper moved.’"
       "Lou described what they saw when the cap slipped."
       :after #("notice-slip") :pattern "ask ?thing what they saw")

      (Beat "work-detail" "hear-work" enid.id
       "Enid considers the two kinds of work. ‘With the sign I can choose the words and make them big enough to see. With the tent I can use my hands, and Lou and I can say the words to people directly.’ She smiles at both neighbors. ‘I don't mind which we try, as long as I get to do some of it.’"
       "Enid described what she likes about each plan."
       :after #("offer-work") :pattern "ask ?thing about the two plans"))
    :rooms [street.id road home.id]
    :closed [home.id]
    :cast {enid.id street.id jemal.id street.id lou.id street.id}
    :props {hat.id enid.id
            board street.id rail street.id tray street.id
            sheet board clip board arrow None folds None}
    :local {board (Entity "feature" "the low board" #("board")
                    "A low board with room for a sheet of paper.")
            rail (Entity "feature" "the low rail" #("rail")
                   "A low rail facing the pavement.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray beside the board.")
            sheet (Entity "feature" "the invitation sheet" #("sheet" "paper")
                    "A pale sheet of paper with light edges.")
            clip (Entity "feature" "the small clip" #("clip")
                   "A small clip for holding paper.")
            arrow (Entity "feature" "the chalk arrow" #("arrow" "letters")
                    "An arrow and the words COME EARLY, made in chalk.")
            folds (Entity "feature" "the paper folds" #("folds" "creases")
                    "Creases that make the sheet stand like a little roof.")}
    :fixtures [hat.id board rail tray sheet clip arrow folds]
    :open-holders {board "on" rail "on" tray "in" sheet "on"}
    :aliases {enid.id #("enid") jemal.id #("jemal") lou.id #("lou")
              hat.id #("rain hat" "hat" "cap")}
    :answers {"where is enids rain hat" hat-place
              "where is the invitation sheet" sheet-place
              "what did the invitation mean" invitation-meaning
              "what happened to the hat" hat-history
              "what work did enid choose" chosen-work
              "what is on the invitation sheet" sheet-work}
    :village v))

(setv common
  #("greet enid at the board"
    "clarify the invitation with jemal"
    "invite lou to join the talk"
    "where is enids rain hat"
    "test the paper with enid"
    "where is enids rain hat"
    "what happened to the hat"
    "watch the corner with enid"
    "where is enids rain hat"
    "ask enid to recover her hat"
    "where is enids rain hat"
    "offer the work to enid"))

(setv sign-commands
  #("choose the sign with enid"
    "what work did enid choose"
    "where is the invitation sheet"
    "slide invitation sheet onto the rail"
    "where is the invitation sheet"
    "what is on the invitation sheet"
    "letter the welcome with enid"
    "what is on the invitation sheet"
    "read the welcome with lou"
    "finish the sign with enid"))

(setv tent-commands
  #("choose the tent with enid"
    "what work did enid choose"
    "where is the invitation sheet"
    "lay invitation sheet inside the tray"
    "where is the invitation sheet"
    "what is on the invitation sheet"
    "fold the tent with enid"
    "what is on the invitation sheet"
    "fasten the tent with jemal"
    "what is on the invitation sheet"
    "finish the tent with enid"))

(setv walkthroughs
  {"sign-end" (+ common sign-commands)
   "tent-end" (+ common tent-commands)})

(setv optional-walkthroughs
  {"sign-end"
    (+ common
       #("ask enid about her hat"
         "ask jemal about those words"
         "ask lou what they saw"
         "ask enid about the two plans"
         "go to gorse way"
         "go to well steps")
       sign-commands)
   "tent-end"
    (+ common
       #("ask enid about her hat"
         "ask jemal about those words"
         "ask lou what they saw"
         "ask enid about the two plans"
         "go to gorse way"
         "go to well steps")
       tent-commands)})
