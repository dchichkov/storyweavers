"A paper rest for Joan's needle case."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      case (v.fact "joan-fox-needle-case")
      joan (v.fact "joan-fox")
      ava (v.fact "ava-watt")
      lena (v.fact "lena-amin")
      home (v.fact "fernwick-31-cress-lane")
      street (v.fact "cress-lane")
      ground "fox-lesson-ground"
      tray "fox-lesson-tray"
      board "fox-lesson-board"
      strip "fox-lesson-strip"
      scrap "fox-lesson-scrap")

(assert (= (case.one "owner") joan.id))
(assert (case.allowed? "shift" joan.id))
(assert (= (case.attribute "base") "wood"))
(assert (and (= (get joan.fields "pronouns") "she")
             (= (get ava.fields "pronouns") "she")
             (= (get lena.fields "pronouns") "she")
             (in joan.id (ava.targets "neighbor"))))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")
             (in street.id (home.targets "street"))))

(setv entry-room street.id
      anchor-facts #("joan-fox-needle-case" "joan-fox" "ava-watt"
                     "lena-amin" "fernwick-31-cress-lane" "cress-lane"))

(defn case-place [w] (at-item w case.id))
(defn strip-place [w] (at-item w strip))
(defn scrap-place [w] (at-item w scrap))

(defn first-try [w]
  (if (in "try-strip" w.story)
    "Lena pressed the strip around the case while Joan held it. The paper slipped out of her hands; that first try gave Ava something to teach from."
    "Lena hasn't tried the strip yet. She wants to find a way to keep the case easy to see."))

(defn lesson-state [w]
  (cond
    (in "teach-fold" w.story)
      "Ava has shown Lena how a fold can give paper an edge to rest against. She changed the lesson after seeing the strip slip."
    (in "notice-slip" w.story)
      "Ava noticed that the strip slipped before Lena could make a fold. She hasn't shown the fold yet."
    True
      "Ava hasn't started her lesson. She's watching Lena and Joan."))

(defn choice-state [w]
  (cond
    (in "choose-rest" w.story)
      "Lena chose a paper rest for the case. Choosing it didn't move the strip or the case."
    (in "choose-sign" w.story)
      "Lena chose a paper sign beside the case. Choosing it didn't move the strip or the case."
    True
      "Lena hasn't chosen between a paper rest and a paper sign."))

(defn joan-plan [w]
  (cond
    (in "hold-case" w.story)
      "Joan has picked up her case. She plans to keep it in her hand while Lena's sign stays on the board."
    (in "seat-case" w.story)
      "Joan has set her case on Lena's paper rest."
    (in "set-case" w.story)
      "Joan set her case on the tray. She hasn't given it away."
    True
      "Joan has her case. She hasn't set it on the tray."))

(setv story-type
  (connected-story
    "The Strip That Slipped"
    street.id
    "A blue wooden needle case tips in Joan's hand as Lena presses a strip of paper against it. The strip is nearly loose already. Ava catches her breath but says nothing yet. On Cress Lane, Joan has brought a small tray and a board outside; Lena wants people to see where the case belongs without covering it."
    "Help Lena learn from her first try, then make either a paper rest or a paper sign."
    {"rest-end" #("paper-rest" "The case rests on Lena's folded paper, where its blue side can be seen.")
     "sign-end" #("paper-sign" "The paper sign stays on the board while Joan holds her case.")}

    #((Beat "suggest-standing" "suggest-standing" joan.id
       "You suggest standing the case on end. Joan gives a quick smile, then shakes her head. ‘I'd rather not balance it like that. I want to see the blue side, and I don't want it tipping while Lena works.’ She turns her hand so Lena can reach the paper, keeping the case herself. Ava watches the edge of the strip."
       "Joan didn't agree with standing her case on end."
       :pattern "suggest standing the case to ?thing")

      (Beat "try-strip" "try-strip" lena.id
       "Lena tries pressing the strip around the case while Joan holds it. ‘It'll stay if I make it tight,’ she says. The paper slides past her thumb and flutters onto the clear patch. Lena looks steadily at her empty hand. ‘Oh. I was holding the case, not the paper.’ Joan keeps the case; the strip lies on the ground."
       "Lena's first try slipped; the strip fell onto the patch."
       :after #("suggest-standing")
       :reveal #(#(strip ground))
       :pattern "invite ?thing to try the strip")

      (Beat "notice-slip" "notice-slip" ava.id
       "Ava crouches beside the patch, but leaves the strip where it fell. ‘I saw your thumb move,’ she says softly. ‘The paper needed an edge before you tried to hold it round anything.’ Lena looks up. Ava usually listens while the others talk; now she asks for a turn to show her. Joan says, ‘Please do.’"
       "Ava noticed the slip and offered to teach from it."
       :after #("try-strip")
       :pattern "ask ?thing what slipped")

      (Beat "set-case" "set-case" joan.id
       "Joan lowers her needle case onto the small tray. Its blue wood looks dull in the soft light, and the gray trim shows against the tray. ‘There. You can see it without my fingers in the way.’ She keeps her hands close. Lena looks from the case to the fallen strip, then makes room for Ava beside her."
       "Joan moved her case from her hand onto the tray."
       :after #("notice-slip")
       :reveal #(#(case.id tray))
       :pattern "ask ?thing to set out the case")

      (Beat "test-base" "test-base" lena.id
       "Lena gives the case a gentle touch where it rests on the tray. It turns a little under her finger. She takes her hand away and looks at Ava. ‘I thought the paper had to go all the way round.’ Ava points to the open space beside it. ‘Maybe it only needs to give the case somewhere to rest.’"
       "Lena saw that a small touch could turn the case."
       :after #("set-case")
       :pattern "invite ?thing to test the base")

      (Beat "teach-fold" "teach-fold" ava.id
       "Ava holds up two fingers like the sides of a fold. ‘First make a little edge. Then press along it, like this. You can do that before the paper meets the case.’ Lena copies her in the air, slowly at first. Ava waits for her to finish. ‘You saw my mistake,’ Lena says. ‘That's how you knew.’"
       "Ava taught a fold in response to Lena's first try."
       :after #("test-base")
       :pattern "ask ?thing to teach the fold")

      (Beat "weigh-plans" "weigh-plans" lena.id
       "Lena points first at the tray and then at the little board. ‘I could fold the strip into a rest, and Joan could set the case on it. Or I could make a sign for the board, and Joan could hold the case.’ Ava says either will let the blue side be seen. Joan asks Lena to choose what she wants to make."
       "Lena considered a paper rest and a separate sign."
       :after #("teach-fold")
       :pattern "weigh the two plans with ?thing")

      (Beat "choose-rest" "choose-rest" lena.id
       "‘The rest,’ Lena says. ‘I want to see if the fold can hold its shape with the case on it.’ Joan likes that she can still see the blue wood. Ava asks Lena where she will start; Lena points down at the strip. No one has picked it up yet, and Joan's case remains on the tray."
       "Lena chose the paper rest without moving anything."
       :after #("weigh-plans") :group "paper-choice"
       :pattern "choose the paper rest with ?thing")

      (Beat "lift-rest" "lift-rest" lena.id
       "Lena picks the strip off the patch and holds it by both ends. A little grit falls away. ‘This time I'll fold it before I bring it near the case.’ Ava nods but doesn't reach for the paper. Joan waits by the tray, giving Lena the time to find the edge with her thumb."
       "Lena picked up the strip for the rest."
       :after #("choose-rest")
       :reveal #(#(strip lena.id))
       :pattern "lift the strip for the rest with ?thing")

      (Beat "fold-rest" "fold-rest" lena.id
       "Lena folds each long edge of the strip and presses the paper against the tray. One edge opens again. She presses it once more, from end to end, as Ava showed her. This time both edges stand a little way up. Lena leaves the folded strip on the tray beside the case. ‘It looks like a tiny bed,’ Joan says."
       "Lena folded the strip and placed the rest on the tray."
       :after #("lift-rest")
       :reveal #(#(strip tray))
       :pattern "fold the rest with ?thing")

      (Beat "seat-case" "seat-case" joan.id
       "At Lena's request, Joan lifts her case just enough to set it across the paper rest. The folds give a little under its weight but stay up. Lena watches without touching either one. ‘Now I can see the blue,’ Joan says. Ava looks at the ends of the paper, then smiles at Lena. The case is on the strip."
       "Joan moved her case onto Lena's paper rest."
       :after #("fold-rest")
       :reveal #(#(case.id strip))
       :pattern "seat the case on the rest with ?thing")

      (Beat "rest-end" "rest-end" lena.id
       "Lena bends to look along the tray. ‘My first try went on the ground,’ she says. ‘This one has edges first.’ Ava asks her to show the fold with her fingers once more, and Lena does. Joan leaves the case on the paper for now. A little blue shows between the raised edges, and Lena's smile comes quickly."
       "Lena finished with the case on her paper rest."
       :after #("seat-case")
       :pattern "finish the rest lesson with ?thing")

      (Beat "choose-sign" "choose-sign" lena.id
       "‘The sign,’ Lena says. ‘I want a place to point to, even when Joan has the case in her hand.’ Joan gives her a quick smile. Ava points to the board and asks how Lena might make the paper stand out. Lena looks down at the strip, still on the patch. The case remains on the tray."
       "Lena chose the paper sign without moving anything."
       :after #("weigh-plans") :group "paper-choice"
       :pattern "choose the paper sign with ?thing")

      (Beat "lift-sign" "lift-sign" lena.id
       "Lena picks up the strip from the patch and brushes off a little grit. She holds the ends apart, not wrapped around anything. ‘I'll make the edge first this time,’ she says. Ava lets her find the place for the fold herself. Joan keeps her case on the tray while Lena works out how much paper she needs."
       "Lena picked up the strip for the sign."
       :after #("choose-sign")
       :reveal #(#(strip lena.id))
       :pattern "lift the strip for the sign with ?thing")

      (Beat "mount-sign" "mount-sign" lena.id
       "Lena folds one edge of the strip, then sets it on the little board so the fold makes a raised line. She presses the paper down with her thumb. ‘I can point here when the case isn't on the tray,’ she says. Ava follows the line with her eyes. The strip stays on the board when Lena takes her hand away."
       "Lena placed her folded sign on the board."
       :after #("lift-sign")
       :reveal #(#(strip board))
       :pattern "mount the sign with ?thing")

      (Beat "hold-case" "hold-case" joan.id
       "Joan picks up her needle case from the tray and holds it beside the board. Lena points to her paper sign and then to the case. ‘There it is,’ she says, pleased that the sign can stay when the case moves. Joan turns the blue side toward her. Ava watches the raised paper edge stay in place."
       "Joan picked up her case; Lena's sign remains on the board."
       :after #("mount-sign")
       :reveal #(#(case.id joan.id))
       :pattern "ask ?thing to hold the case")

      (Beat "sign-end" "sign-end" lena.id
       "Lena points to the sign again, this time without touching it. ‘The fold makes a line I can find,’ she says. Joan holds her case beside it, and Ava asks Lena to show the fold with her fingers. Lena does, then asks Ava if she will teach her another one another day. Ava's answer is a quiet, happy ‘Yes.’"
       "Lena finished with her sign on the board and Joan holding the case."
       :after #("hold-case")
       :pattern "finish the sign lesson with ?thing")

      (Beat "ask-first" "ask-first" lena.id
       "Lena holds her thumb and finger close together. ‘I thought tight meant it couldn't slip. But I didn't have the paper where I thought I had it.’ She laughs at herself, not in disappointment. ‘Ava saw that before I did.’ She shows you the little space between her fingers where the strip had slid away."
       "Lena explained what surprised her about the first try."
       :after #("try-strip")
       :pattern "ask ?thing about her first try")

      (Beat "ask-case" "ask-case" joan.id
       "‘It's my needle case,’ Joan says. ‘I like the feel of the wood, and I can find the blue even among my other things.’ She tells you she usually keeps it on a shelf at home. ‘I brought it out because Lena wanted to try her paper idea. I'm glad she asked me first.’"
       "Joan described her case and its usual shelf."
       :after #("set-case")
       :pattern "ask ?thing about her case")

      (Beat "ask-seeing" "ask-seeing" ava.id
       "Ava holds her thumb against her finger to show what she saw earlier. ‘Lena's thumb stayed on the case as the paper moved. I nearly told her to press harder, but that wasn't the trouble.’ She lowers her hand. ‘It helps me to watch the small bit that moves before I decide what to say.’"
       "Ava described what she saw during the first try."
       :after #("notice-slip")
       :pattern "ask ?thing how she noticed")

      (Beat "practice-scrap" "practice-scrap" ava.id
       "You take the small practice scrap from the tray and fold an edge as Ava showed Lena. It pops partly open. Ava says, ‘Try pressing all the way along, not just at the ends.’ You do, then leave the scrap on the board. Lena runs a finger through the air beside the new edge, copying the movement."
       "You folded the practice scrap and placed it on the board."
       :after #("teach-fold")
       :reveal #(#(scrap board))
       :pattern "practice the fold with ?thing"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {joan.id street.id ava.id street.id lena.id street.id}
    :props {case.id joan.id
            ground street.id
            tray street.id
            board street.id
            strip lena.id
            scrap tray}
    :local {ground (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the paved lane.")
            tray (Entity "feature" "the small tray" #("tray")
                  "Joan's small tray has room for the case and some paper.")
            board (Entity "feature" "the little board" #("board")
                   "A little board stands beside the tray.")
            strip (Entity "feature" "the paper strip" #("strip")
                   "A long strip of paper, wide enough to fold.")
            scrap (Entity "feature" "the practice scrap" #("scrap")
                   "A small piece of paper for trying a fold.")}
    :details {street.id "The paved lane is quiet. Joan, Ava and Lena stand beside a small tray and a little board."
              case.id "Joan's needle case is a light blue wooden tube with gray trim and a round edge."
              joan.id "Joan has silver hair and a quick smile. She speaks in a warm voice."
              ava.id "Ava speaks softly and watches the small movements of hands."
              lena.id "Lena watches closely and likes to try things for herself."}
    :aliases {joan.id #("joan")
              ava.id #("ava")
              lena.id #("lena")
              case.id #("needle case" "case")}
    :fixtures [case.id ground tray board strip scrap]
    :open-holders {ground "on" tray "on" board "on" strip "on"}
    :answers {"where is joans needle case" case-place
              "where is the paper strip" strip-place
              "where is the practice scrap" scrap-place
              "what did lena try" first-try
              "what is ava teaching" lesson-state
              "what has lena chosen" choice-state
              "what is joan doing with the case" joan-plan}
    :village v))

(setv paper-question "where is the paper strip"
      case-question "where is joans needle case"
      common #("suggest standing the case to joan"
               "where is the paper strip"
               "invite lena to try the strip"
               "where is the paper strip"
               "ask ava what slipped"
               "where is joans needle case"
               "ask joan to set out the case"
               "where is joans needle case"
               "invite lena to test the base"
               "ask ava to teach the fold"
               "weigh the two plans with lena")
      rest-route #("choose the paper rest with lena"
                   "where is the paper strip"
                   "lift the strip for the rest with lena"
                   "where is the paper strip"
                   "fold the rest with lena"
                   "where is the paper strip"
                   "where is joans needle case"
                   "seat the case on the rest with joan"
                   "where is joans needle case"
                   "finish the rest lesson with lena")
      sign-route #("choose the paper sign with lena"
                   "where is the paper strip"
                   "lift the strip for the sign with lena"
                   "where is the paper strip"
                   "mount the sign with lena"
                   "where is the paper strip"
                   "where is joans needle case"
                   "ask joan to hold the case"
                   "where is joans needle case"
                   "finish the sign lesson with lena")
      walkthroughs {"rest-end" (+ common rest-route)
                    "sign-end" (+ common sign-route)}
      optional-walkthroughs
        {"rest-end"
          (+ common
             #("ask lena about her first try"
               "ask joan about her case"
               "ask ava how she noticed"
               "where is the practice scrap"
               "practice the fold with ava"
               "where is the practice scrap")
             rest-route)
         "sign-end"
          (+ common
             #("ask lena about her first try"
               "ask joan about her case"
               "ask ava how she noticed"
               "where is the practice scrap"
               "practice the fold with ava"
               "where is the practice scrap")
             sign-route)} )
