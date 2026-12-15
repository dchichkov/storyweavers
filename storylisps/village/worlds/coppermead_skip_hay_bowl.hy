"The invitation on the wet paving."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bowl (v.fact "coppermead-skip-hay-bowl")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      selma (v.fact "selma-kaur")
      skip (v.fact "coppermead-skip")
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green"))

(assert (and (= (get june.fields "pronouns") "she")
             (= (get lew.fields "pronouns") "he")
             (= (get selma.fields "pronouns") "she")))
(assert (and (= (bowl.one "owner") june.id)
             (= (bowl.one "used-with") skip.id)
             (bowl.allowed? "shift" june.id)))
(assert (= (bowl.attribute "base") "clay"))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (= (home.one "street") street.id)
             (in "copper-way" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("coppermead-skip-hay-bowl" "june-cope" "lew-cope"
                     "selma-kaur" "coppermead-skip" "coppermead-23-bell-green"
                     "bell-green")
      card "early-bowl-invitation"
      patch "early-bowl-wet-patch"
      board "early-bowl-dry-board"
      tray "early-bowl-low-tray"
      sheet "early-bowl-paper"
      chalk "early-bowl-chalk"
      arrow "early-bowl-arrow"
      oval "early-bowl-oval")

(defn bowl-place [w] (at-item w bowl.id))
(defn card-place [w] (at-item w card))
(defn invitation-state [w]
  (cond
    (in "explain-invitation" w.story)
      "June meant to show Selma the bowl outside. Selma had understood that she was being invited to feed Skip."
    (in "read-card" w.story)
      "The card asks Selma to come early and help with Skip's bowl. It doesn't say what help June had in mind."
    True
      "The writing hasn't been read together yet."))
(defn choice-state [w]
  (cond
    (in "choose-outline" w.story)
      "Selma chose to make an outline with June, then let June return the bowl."
    (in "choose-display" w.story)
      "Selma chose to help show the bowl on the tray."
    True
      "Selma hasn't chosen how she wants to help."))
(defn paper-state [w]
  (cond
    (in "trace-oval" w.story)
      "An oval outline is on the paper. Selma and the visitor drew it around the bowl."
    (in "draw-arrow" w.story)
      "A chalk arrow is on the paper, pointing toward the tray."
    True
      "The paper has no chalk mark yet."))
(defn skip-state [w]
  "Skip is inside the house. The invitation was about the bowl, not a plan to bring Skip outside.")

(setv story-type
  (connected-story
    "Selma and the Early Bowl"
    street.id
    "A card slides out of Selma's hand and lands in a wet patch on Bell Green. ‘Oh! The invitation!’ she says. June and Lew are outside 23 Bell Green, beside a dry board with paper and chalk on it. Selma has come early to help with Skip's bowl, but June looks surprised. A low tray waits beside the board."
    "Help Selma and June find a way for Selma to take part."
    {"display-end" #("bowl-on-tray" "The bowl is on the tray, and Selma's arrow gives it a place in their display.")
     "outline-end" #("bowl-at-home" "The bowl is back at home, and Selma's outline remains on the paper.")}
    #((Beat "hurry" "suggest-hurry" june.id
       "‘Shall June bring the bowl out at once?’ you ask. June shakes her head. ‘Not yet. I thought Selma knew what I meant, but she has come ready for something else.’ Selma looks from June to the wet card. ‘I thought I was to help feed Skip.’ June's hand stops at the door. The bowl stays where it is."
       "June declined the quick start until they understood the invitation."
       :pattern "suggest a quick start to ?thing")
      (Beat "save-card" "slide-invitation" selma.id
       "You slide the card off the wet paving and onto the dry board. Selma holds the board steady, keeping her fingers away from the damp edge. The pencil words are still there, though one corner has gone dark. ‘That's better,’ she says. ‘I was afraid I'd have to tell you what it said from memory.’ Lew bends to look."
       "The visitor moved the invitation from the wet patch to the board."
       :after #("hurry") :reveal #(#(card board))
       :pattern "slide the invitation with ?thing")
      (Beat "read-card" "read-invitation" selma.id
       "Selma reads aloud: ‘Come early and help with Skip's bowl.’ She taps the word help. ‘I brought myself early, and I thought there would be hay to put in it.’ June's quick smile disappears. Lew looks at the card through his glasses. The words are easy to read, but none of them says where the help will happen."
       "Selma read the invitation and explained what she expected."
       :after #("save-card") :pattern "read the invitation with ?thing")
      (Beat "lew-copy" "ask-about-copy" lew.id
       "Lew rubs a little chalk from his sleeve. ‘I wrote it for Mum while she was busy. I thought “help with the bowl” was enough.’ He looks at Selma. ‘I didn't say you should feed Skip, but I didn't say what we were doing either.’ Selma gives him a warm smile. ‘I can see why you thought it was clear.’"
       "Lew explained the words he had written."
       :after #("read-card") :pattern "ask ?thing about the writing")
      (Beat "explain-invitation" "untangle-invitation" june.id
       "June says, ‘I wanted to show you the bowl out here before I use it again. I hoped you could help us make a little picture of it.’ Selma had expected to feed Skip instead. ‘I can still help,’ she says, ‘but please let me do more than stand and watch.’ June nods. Skip is inside, not waiting on the street."
       "June explained the invitation; Selma asked for an active part."
       :after #("lew-copy") :pattern "untangle the invitation with ?thing")
      (Beat "bring-bowl" "request-bowl" june.id
       "June goes inside and comes back holding Skip's small gray bowl. Its clay base rests in her palm, and the round edge catches the soft light. ‘It's mine to move,’ she says. ‘I'll keep hold of it until we know where it should go.’ Selma leans closer, but doesn't reach for it. Lew clears a little space beside the paper."
       "June brought her bowl outside and holds it."
       :after #("explain-invitation") :reveal #(#(bowl.id june.id))
       :pattern "ask ?thing to bring the bowl")
      (Beat "test-shape" "compare-shape" lew.id
       "Lew holds his hands apart beside the bowl without touching it. ‘I was going to draw a circle,’ he says, then looks again. ‘It's longer this way.’ June turns the bowl in her hands so Selma can see its oval shape. Selma laughs. ‘My eyes told me round too. Your hands make the difference easy to see.’"
       "Lew noticed that the bowl is oval rather than round."
       :after #("bring-bowl") :pattern "compare the shape with ?thing")
      (Beat "talk-plans" "offer-two-plans" selma.id
       "You point to the tray and the paper. Selma could help show the bowl on the tray and draw an arrow toward it. Or June could set it on the paper for Selma to trace, then take it home. ‘I'd like either,’ Selma says. ‘The first lets people see the bowl. The other leaves a picture when it's gone.’"
       "Selma considered two different ways to help."
       :after #("test-shape") :pattern "offer the two plans to ?thing")

      (Beat "choose-display" "choose-display" selma.id
       "‘Let's show the bowl,’ Selma says. ‘I can make a sign for it, and June can choose how long it stays out.’ She points to the low tray, then waits for June to answer. June agrees to set her bowl there. For now she still holds it; Selma's choice has not moved it."
       "Selma chose the tray display; June still holds the bowl."
       :after #("talk-plans") :group "early-bowl-choice"
       :pattern "choose the tray with ?thing")
      (Beat "set-on-tray" "set-bowl-on-tray" june.id
       "At your request, June lowers the bowl onto the low tray. Its clay base makes a small, dull sound. She takes her hand away, and the gray bowl stays upright. Selma walks around the board to see it from the other side. ‘Now I can point to the actual bowl,’ she says. The paper is still blank."
       "June set the actual bowl on the tray."
       :after #("choose-display") :reveal #(#(bowl.id tray))
       :pattern "ask ?thing to set the bowl on the tray")
      (Beat "draw-arrow" "draw-tray-arrow" selma.id
       "You hold the paper flat while Selma draws a long chalk arrow toward the tray. She makes the point too small at first, then adds two clear strokes. ‘There. Even Lew can see which way I mean.’ Lew puts a hand to his chest. ‘I can see it from here,’ he says. The arrow remains on the paper beside the bowl."
       "Selma drew an arrow toward the bowl on the tray."
       :after #("set-on-tray") :reveal #(#(arrow sheet))
       :pattern "draw an arrow with ?thing")
      (Beat "display-end" "finish-tray-display" june.id
       "June looks from Selma's arrow to the bowl. ‘That will do well for a little while,’ she says. Selma stands beside the board and invites Lew to look from the other end of the path. He follows the arrow with one finger in the air. June leaves the bowl upright on the tray, where all three can see it."
       "The bowl remains on the tray beside Selma's arrow."
       :after #("draw-arrow") :pattern "finish the tray display with ?thing")

      (Beat "choose-outline" "choose-outline" selma.id
       "‘I'd like to make the outline,’ Selma says. ‘Then June can take the bowl back, and we can still show its shape.’ June agrees, holding the bowl level while Lew moves his hand away from the paper. Selma has chosen a way to work, but nobody has set the bowl down or made a mark yet."
       "Selma chose to trace the bowl; June still holds it."
       :after #("talk-plans") :group "early-bowl-choice"
       :pattern "choose the outline with ?thing")
      (Beat "set-on-paper" "set-bowl-on-paper" june.id
       "June lowers the bowl onto the paper, leaving enough room around the edge for a chalk line. The sheet shifts a little, so you hold its corner against the board. Selma tests the space with a finger. ‘I can reach all the way round,’ she says. June lets go of the bowl, but stays beside it."
       "June set the actual bowl on the paper."
       :after #("choose-outline") :reveal #(#(bowl.id sheet))
       :pattern "ask ?thing to set the bowl on the paper")
      (Beat "trace-oval" "trace-bowl" selma.id
       "You hold the paper while Selma draws around the bowl. The chalk catches once on the edge of the sheet, leaving a thick white mark. She turns it and carries on until the line meets itself. ‘Not quite as neat as I hoped,’ she says. Lew leans over. ‘It looks like the bowl, though. Much better than my circle.’"
       "Selma drew an oval around the bowl."
       :after #("set-on-paper") :reveal #(#(oval sheet))
       :pattern "trace the bowl with ?thing")
      (Beat "return-bowl" "return-bowl-home" june.id
       "June lifts the bowl from the paper. The full oval appears beneath it, with Selma's thick chalk mark at one end. June carries her bowl back into the house and returns outside with empty hands. Selma keeps one finger on the paper while Lew studies the line. ‘It's longer than I thought,’ he says. ‘Now I can see it.’"
       "June returned the bowl home, leaving the outline visible."
       :after #("trace-oval") :reveal #(#(bowl.id home.id))
       :pattern "ask ?thing to return the bowl")
      (Beat "outline-end" "finish-bowl-outline" selma.id
       "Selma lifts her finger from the paper and gives the board a small turn so June can see. ‘That end is mine,’ she says, pointing to the thick mark. June smiles. ‘Then I'll know which way round we drew it.’ Lew holds the board while they look. The chalk oval stays on the paper after the bowl has gone home."
       "Selma's outline remains on the paper."
       :after #("return-bowl") :pattern "finish the outline with ?thing")

      (Beat "selma-early" "ask-about-arrival" selma.id
       "‘I came early because I thought there was a job waiting,’ Selma says. ‘I don't mind finding out I was wrong. I do mind arriving ready to help and being told to sit still.’ Her voice is warm, but she makes the last words quite plain. ‘A small job is enough. I like having a hand in it.’"
       "Selma explained why taking part matters to her."
       :after #("read-card") :pattern "ask ?thing why she came early")
      (Beat "lew-words" "ask-about-words" lew.id
       "Lew recalls writing the short card in a hurry. ‘Mum said Selma could help with the bowl. I knew what she meant, so I left the rest out.’ He presses his lips together. ‘Next time I'll read the words as if I don't already know.’ He lifts his shoulders a little. ‘That might take me longer than writing them.’"
       "Lew described how he shortened the invitation."
       :after #("lew-copy") :pattern "ask ?thing how he chose the words")
      (Beat "june-skip" "ask-about-skip" june.id
       "‘Skip likes hay,’ June says quietly. ‘The bowl is for feeding, but I didn't invite Selma to feed Skip today.’ She glances toward the house. ‘Skip is inside. We can make our picture out here without bringing it out.’ Selma nods. ‘I had imagined a very different job. I'm glad I asked before trying to start.’"
       "June explained that Skip is inside and the invitation was not for feeding."
       :after #("explain-invitation") :pattern "ask ?thing about skip")
      (Beat "june-clay" "ask-about-clay" june.id
       "June says the bowl has a clay base and a plain gray face. ‘It's light enough for my hand, but I still like to set it down gently.’ Selma says she had pictured a metal bowl when she read the card. ‘That would have made a different sound,’ June answers. Lew tries a soft clink with his tongue and makes them both smile."
       "June described the clay base and gray face of the bowl."
       :after #("bring-bowl") :pattern "ask ?thing about the clay"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {june.id street.id lew.id street.id selma.id street.id skip.id home.id}
    :props {bowl.id home.id
            card patch patch street.id board street.id tray street.id
            sheet board chalk board arrow None oval None}
    :local {card (Entity "feature" "the invitation" #("invitation" "card")
                   "A small card with pencil writing and a dark corner.")
            patch (Entity "feature" "the wet patch" #("wet patch" "patch")
                    "A wet patch on the paving.")
            board (Entity "feature" "the dry board" #("dry board" "board")
                    "A dry board with room for paper.")
            tray (Entity "feature" "the low tray" #("low tray" "tray")
                   "A low tray beside the board.")
            sheet (Entity "feature" "the paper" #("paper" "sheet")
                    "A sheet of paper on the board.")
            chalk (Entity "feature" "the chalk" #("chalk")
                    "A piece of white chalk.")
            arrow (Entity "feature" "the chalk arrow" #("arrow")
                    "A chalk arrow pointing toward the tray.")
            oval (Entity "feature" "the chalk oval" #("oval" "outline")
                   "A chalk outline with a thick mark at one end.")}
    :fixtures [bowl.id card patch board tray sheet chalk arrow oval]
    :open-holders {patch "on" board "on" tray "on" sheet "on"}
    :aliases {june.id #("june") lew.id #("lew") selma.id #("selma")
              skip.id #("skip") bowl.id #("bowl" "hay bowl")}
    :answers {"where is skips hay bowl" bowl-place
              "where is the invitation" card-place
              "what did the invitation mean" invitation-state
              "what did selma choose" choice-state
              "what is on the paper" paper-state
              "where is skip" skip-state}
    :village v))

(setv q-bowl "where is skips hay bowl"
      q-card "where is the invitation"
      q-paper "what is on the paper"
      common
      #("suggest a quick start to june"
        q-card
        "slide the invitation with selma"
        q-card
        "read the invitation with selma"
        "ask lew about the writing"
        "untangle the invitation with june"
        q-bowl
        "ask june to bring the bowl"
        q-bowl
        "compare the shape with lew"
        "offer the two plans to selma")
      display-route
      #("choose the tray with selma"
        q-bowl
        "ask june to set the bowl on the tray"
        q-bowl
        q-paper
        "draw an arrow with selma"
        q-paper
        "finish the tray display with june")
      outline-route
      #("choose the outline with selma"
        q-bowl
        "ask june to set the bowl on the paper"
        q-bowl
        q-paper
        "trace the bowl with selma"
        q-paper
        q-bowl
        "ask june to return the bowl"
        q-bowl
        "finish the outline with selma")
      optional-talk
      #("ask selma why she came early"
        "ask lew how he chose the words"
        "ask june about skip"
        "ask june about the clay"))

(setv walkthroughs
  {"display-end" (+ common display-route)
   "outline-end" (+ common outline-route)}
  optional-walkthroughs
  {"display-end" (+ common optional-talk display-route)
   "outline-end" (+ common optional-talk outline-route)})
