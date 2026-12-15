"Anwar, Naji, and the line in the glass."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      wipe (v.fact "lime-fold-shelter-timetable-glass-wipe")
      shelter (v.fact "lime-fold-shelter")
      glass (v.fact "lime-fold-shelter-timetable-glass")
      bank (v.fact "orchard-bank")
      fold (v.fact "lime-fold")
      anwar (v.fact "anwar-hess")
      naji (v.fact "naji-hess")
      mae (v.fact "mae-cole")
      shelf "glass-line-keeper-shelf"
      table "glass-line-street-table"
      patch "glass-line-patch"
      warning "glass-line-warning-card"
      shade "glass-line-shade-card"
      stand "glass-line-shade-stand")

(assert (= (wipe.attribute "base") "linen"))
(assert (= (wipe.one "owner") shelter.id))
(assert (and (wipe.allowed? "shift" anwar.id) (wipe.allowed? "lend" anwar.id)))
(assert (and (= (get anwar.fields "pronouns") "he")
             (= (get naji.fields "pronouns") "he")
             (= (get mae.fields "pronouns") "she")))
(assert (and (= (bank.attribute "access") "open")
             (in fold.id (bank.targets "joins"))))

(setv entry-room bank.id
      anchor-facts #("lime-fold-shelter-timetable-glass-wipe"
                     "lime-fold-shelter"
                     "lime-fold-shelter-timetable-glass"
                     "orchard-bank"
                     "anwar-hess"
                     "naji-hess"
                     "mae-cole"))

(defn wipe-place [w]
  (at-item w wipe.id))

(defn shade-place [w]
  (at-item w shade))

(defn warning-place [w]
  (at-item w warning))

(defn line-state [w]
  (cond
    (in "wipe-patch" w.story)
      "The visitor wiped the small patch outside the glass. The dark line came away there; the rest of the glass has not been checked."
    (in "shade-test" w.story)
      "With the shade on the stand, the reflection has moved away from the patch. A line is still visible, but this view alone does not show whether the glass is broken."
    (in "reflection-test" w.story)
      "The reflection moved when the visitor changed position. A dark line was still visible at the patch."
    True
      "A dark line is visible at the small patch outside the timetable glass. Nobody has tested it yet."))

(defn rumor-state [w]
  (cond
    (in "hear-news" w.story)
      "Mae heard a passer say the glass was broken. She also saw a line, but she did not see the glass break."
    True
      "Mae is about to tell the visitor what she heard."))

(defn choice-state [w]
  (cond
    (in "wipe-end" w.story)
      "The patch was wiped, and Mae has taken the warning card in her hand."
    (in "shade-end" w.story)
      "The shade is on its stand, and Mae's changed card remains on the table."
    (in "wipe-patch" w.story)
      "The patch has been wiped. Mae has not yet taken the warning card."
    (in "set-shade" w.story)
      "The shade is on its stand. The patch has not been wiped."
    (in "choose-wipe" w.story)
      "The visitor chose to try the wipe. That choice alone did not move it."
    (in "choose-shade" w.story)
      "The visitor chose to try the shade. That choice alone did not move it."
    True
      "No way of testing the patch has been chosen."))

(defn witness-state [w]
  (cond
    (in "naji-view" w.story)
      "Earlier, Naji saw a leaf rub the outside of the glass. He did not see the whole glass and cannot say it is all sound."
    True
      "The visitor has not yet heard what Naji saw."))

(setv story-type
 (connected-story
  "Naji and the Line in the Glass"
  bank.id
  "Mae lifts a pencil over a card on Orchard Bank. ‘The timetable glass is broken,’ she says, and begins a big warning cross. Anwar turns from the shelter. Naji looks from the glass to Mae's pencil. ‘Wait. I saw something there,’ he says. A dark line shows through the light on the glass, but from here it is hard to tell what made it."
  "Find out what each witness can say, then choose a way to make the small patch easier to see."
  {"wipe-end" #("patch-wiped" "The used wipe is on the street table. Mae holds the warning card, and the small patch has been wiped.")
   "shade-end" #("patch-shaded" "The shade stands beside the glass. Mae's changed warning card remains on the street table, and the wipe is still on its shelf.")}
  #(
    (Beat "hear-news" "hear-news" mae.id
     "‘A passer told me the glass was broken,’ Mae says. ‘Then I saw that line and thought it must be true.’ Her pencil makes a quick cross on her card. She lays the card on the little table she brought outside. Anwar looks at the line, then at the cross. ‘Did the passer see it break?’ he asks. Mae's hand stops above the table."
     "Mae repeated the unconfirmed story and put her warning card on the table."
     :reveal #(#(warning table))
     :pattern "hear the news from ?thing")

    (Beat "naji-view" "naji-view" naji.id
     "Naji speaks quietly, but he does not wait for Anwar to answer. ‘I was inside earlier. A leaf rubbed against the outside, right there. I saw a dark mark after it fell.’ He points at the small patch, not the whole pane. ‘I didn't see the glass break, and I didn't check all of it.’ Mae lowers her pencil. ‘I didn't know about the leaf.’"
     "Naji described the leaf and the limit of his view."
     :after #("hear-news")
     :pattern "trace the line with ?thing")

    (Beat "anwar-view" "anwar-view" anwar.id
     "Anwar moves his head to one side. The pale light on the glass moves with him, while the dark line stays near Naji's patch. ‘I heard Mae just now,’ he says. ‘I didn't hear the passer, and I wasn't here when the leaf fell.’ He wants people to be able to read the timetable, but he will not call the whole pane sound from this distance."
     "Anwar separated what he heard from what he could see."
     :after #("naji-view")
     :pattern "compare the views with ?thing")

    (Beat "reflection-test" "reflection-test" mae.id
     "You stand where Mae stood, then step to one side. A bright reflection slides across the patch; the dark line does not follow it. Mae tries the same step. ‘I took the two together,’ she says. ‘I was too quick.’ She does not rub the glass. The line is still there, and her warning cross is still on the card by her elbow."
     "The visitor and Mae found that the reflection moves separately."
     :after #("anwar-view")
     :pattern "test the reflection with ?thing")

    (Beat "warning-talk" "warning-talk" naji.id
     "Naji points to Mae's cross. ‘That could make someone think the whole pane has broken.’ Mae turns the pencil between her fingers. ‘I wanted people to notice it. I didn't want them to miss the bus while they waited for a clear answer.’ Naji suggests saying that the patch needs a look instead. He does not claim his leaf explains every mark."
     "Naji questioned the warning without claiming to know the whole pane."
     :after #("reflection-test")
     :pattern "question the cross with ?thing")

    (Beat "compare-plans" "compare-plans" anwar.id
     "Anwar offers two ways to learn more. He can lend the shelter's small linen wipe, so you can rub the outside patch. Or Naji can lend a card to shade it from the bright reflection; the line would remain untouched. ‘The first changes the patch,’ Anwar says. ‘The second changes our view.’ Mae wants a better view before she changes her warning."
     "Anwar offered to wipe the patch or shade the reflection."
     :after #("warning-talk")
     :pattern "weigh the two ways with ?thing")

    (Beat "choose-wipe" "choose-wipe" anwar.id
     "You choose to try the linen wipe. Anwar nods toward the shelter. ‘I'll bring it from its shelf and lend it to you,’ he says. Naji watches the patch rather than the bright glass around it. The wipe has not left its shelf yet, and Mae's cross remains on the table. You will be able to see what comes away from this one small area."
     "The visitor chose the wipe without moving it."
     :after #("compare-plans") :group "glass-line-choice"
     :pattern "choose the wipe with ?thing")

    (Beat "lend-wipe" "lend-wipe" anwar.id
     "Anwar goes inside to the high keeper shelf and brings out the shelter's wipe. The small tan linen cloth has a gray edge and a plain face. ‘Here, you may use it on that patch,’ he says, and places it in your hand. It is dry and light. Mae shifts back from the glass so you can reach the outside without brushing her pencil."
     "Anwar brought the wipe from the shelf and lent it to the visitor."
     :after #("choose-wipe")
     :reveal #(#(wipe.id "pack"))
     :pattern "borrow the wipe from ?thing")

    (Beat "wipe-patch" "wipe-patch" patch
     "You rub the small patch with the linen wipe. A dark streak comes off onto the cloth. Under it, the glass at this spot looks clear; you cannot see a crack there. Naji leans close, then steps back to let Mae see. ‘That could be where the leaf rubbed,’ he says. Anwar agrees it could, but neither of them can know that from the cloth alone."
     "The visitor wiped the patch and found a dark streak on the cloth."
     :after #("lend-wipe") :carry #(wipe.id)
     :pattern "rub ?thing with the wipe")

    (Beat "rest-wipe" "rest-wipe" anwar.id
     "You show Anwar the streak, then place the used wipe on the little table at his request. He keeps it separate from Mae's card, with the marked face upward. ‘I'll deal with the cloth,’ he says. Mae looks through the cleaned patch at the timetable, then along the glass beyond it. The small clear spot does not tell her about the whole pane."
     "The visitor placed the used wipe on the street table."
     :after #("wipe-patch") :carry #(wipe.id)
     :reveal #(#(wipe.id table))
     :pattern "leave the wipe with ?thing")

    (Beat "wipe-end" "wipe-end" mae.id
     "Mae turns her card over and writes, ‘Please check the glass.’ She lifts it from the table and holds it so Naji can read the words. ‘That's better than my cross,’ she says. Naji points out the clear patch once more. Anwar stays beside the table with the used wipe, while the timetable can be read through the spot you cleaned."
     "Mae took the changed warning card; the used wipe remains visible."
     :after #("rest-wipe")
     :reveal #(#(warning mae.id))
     :pattern "finish the wipe test with ?thing")

    (Beat "choose-shade" "choose-shade" naji.id
     "You choose to try Naji's shade instead. He holds up a spare piece of card. ‘We can set it beside the patch, not over the timetable,’ he says. Mae turns toward the small stand by the table. The card is still in Naji's hand, and the dark line is still on the glass. Choosing the shade has not moved either of them."
     "The visitor chose the shade without moving it."
     :after #("compare-plans") :group "glass-line-choice"
     :pattern "choose the shade with ?thing")

    (Beat "lend-shade" "lend-shade" naji.id
     "Naji passes you the card. One side is pale and the other is dark; it is stiff enough to stand in the little holder by the glass. ‘Try the dark side toward us,’ he says. Mae holds her pencil still, watching the reflection move across the pane. Anwar leaves the shelter's wipe where it is, since nobody has asked him to bring it out."
     "Naji lent the shade card to the visitor."
     :after #("choose-shade")
     :reveal #(#(shade "pack"))
     :pattern "borrow the shade from ?thing")

    (Beat "set-shade" "set-shade" stand
     "You slide Naji's card into the stand beside the patch, dark side facing the street. It stays upright. The card does not cover the timetable, but its shadow reaches the bright edge of the small area you are trying to see. Naji crouches and looks from the side. Mae waits for him to move before she takes his place."
     "The visitor placed the shade card on its stand."
     :after #("lend-shade") :carry #(shade)
     :reveal #(#(shade stand))
     :pattern "set the shade on ?thing")

    (Beat "shade-test" "shade-test" mae.id
     "Mae bends beside the stand. The bright reflection has moved away from the patch, and the dark line is easier to see. She reaches toward it, then stops short. ‘It might be a mark on the outside,’ she says. ‘I still can't tell if the glass underneath is broken.’ Naji agrees. The card has changed their view, not cleaned the glass."
     "Mae saw the line more clearly but could not identify it."
     :after #("set-shade")
     :pattern "view the shaded line with ?thing")

    (Beat "shade-end" "shade-end" mae.id
     "Mae turns her warning card over on the table and writes, ‘Please check the glass.’ She leaves it there, beside the stand, where someone approaching can read it. ‘I won't say I saw it break,’ she tells Naji. He tips his head toward the shaded patch. The line remains visible, the timetable remains uncovered, and the wipe stays on its shelf."
     "Mae left a changed warning on the table; the shade remains on its stand."
     :after #("shade-test")
     :pattern "finish the shade test with ?thing")

    (Beat "passer-detail" "passer-detail" mae.id
     "Mae remembers the passer pointing toward the shelter, but not stopping at the glass. ‘I didn't ask how they knew,’ she says. ‘I saw the line and filled in the rest myself.’ She taps her pencil against her thumb. She can describe what she heard earlier; she cannot tell you what the passer saw, or whether that person ever stood close to the pane."
     "Mae could not say what the passer had seen."
     :after #("hear-news")
     :pattern "ask ?thing about the passer")

    (Beat "leaf-detail" "leaf-detail" naji.id
     "‘It was a leaf, not a hand,’ Naji says of what he saw earlier. ‘It pressed against the glass for a moment and then fell. I didn't pick it up.’ He shows the height with his hand without touching the pane. ‘I could see that little part from inside. I couldn't see all the way around the glass from where I stood.’"
     "Naji described his earlier view of the leaf."
     :after #("naji-view")
     :pattern "ask ?thing about the leaf")

    (Beat "shelf-detail" "shelf-detail" anwar.id
     "Anwar describes the shelter's wipe: a small piece of tan linen, with a gray edge, kept on a high shelf at the timetable glass. ‘I can shift it and lend it if someone asks,’ he says. ‘It belongs to the shelter, not to me.’ He does not need to hold the cloth while he tells you where it is usually kept."
     "Anwar described the wipe and his permission to lend it."
     :after #("anwar-view")
     :pattern "ask ?thing about the cloth")

    (Beat "cross-detail" "cross-detail" mae.id
     "Mae says she made the cross because she wanted a warning that could be understood quickly. ‘But a big cross doesn't say what I actually know,’ she adds. She thinks for a moment. ‘Please check the glass would leave room for someone to look.’ She can talk about the cross she made even if the card has since been turned over."
     "Mae explained why her first warning was too broad."
     :after #("warning-talk")
     :pattern "ask ?thing about the cross")

    (Beat "reading-detail" "reading-detail" naji.id
     "Naji points out that the timetable and the patch are different things to read. ‘You might make the words easier to see without finding out what the line is,’ he says. He looks toward the stand. ‘And if a bit of the glass comes clean, that doesn't show the whole pane is clear.’ His voice is low, but Mae hears him and nods."
     "Naji distinguished reading the timetable from checking the glass."
     :after #("compare-plans")
     :pattern "ask ?thing about reading")
   )
  :rooms [bank.id fold.id shelter.id glass.id]
  :cast {anwar.id bank.id naji.id bank.id mae.id bank.id}
  :props {wipe.id shelf
          shelf glass.id
          table bank.id
          patch bank.id
          warning mae.id
          shade naji.id
          stand bank.id}
  :local {shelf (Entity "feature" "keeper shelf" #("shelf")
                 "A high shelf at the timetable glass, kept for the shelter's keeper.")
          table (Entity "feature" "street table" #("table")
                 "Mae's little table stands outside the shelter.")
          patch (Entity "feature" "glass patch" #("patch")
                 "A small area on the outside of the timetable glass catches the light.")
          warning (Entity "feature" "warning card" #("warning" "card")
                   "Mae's card has pencil writing on its sides.")
          shade (Entity "item" "shade card" #("shade")
                 "A stiff card with one pale side and one dark side.")
          stand (Entity "feature" "shade stand" #("stand")
                 "A small holder stands beside the glass patch.")}
  :fixtures [shelf table patch warning stand]
  :open-holders {table "on" stand "on"}
  :aliases {anwar.id #("anwar")
            naji.id #("naji")
            mae.id #("mae")
            wipe.id #("wipe" "linen wipe")}
  :answers {"where is the wipe" wipe-place
            "where is the shade" shade-place
            "where is the warning card" warning-place
            "what can we see on the glass" line-state
            "what did mae hear" rumor-state
            "what has been chosen" choice-state
            "what did naji see" witness-state}
  :village v))

(setv common
 #("hear the news from mae"
   "where is the warning card"
   "what did mae hear"
   "trace the line with naji"
   "compare the views with anwar"
   "what can we see on the glass"
   "test the reflection with mae"
   "what can we see on the glass"
   "question the cross with naji"
   "weigh the two ways with anwar"))

(setv walkthroughs
 {"wipe-end"
   (+ common
      #("where is the wipe"
        "choose the wipe with anwar"
        "where is the wipe"
        "what has been chosen"
        "borrow the wipe from anwar"
        "where is the wipe"
        "what can we see on the glass"
        "rub glass patch with the wipe"
        "what can we see on the glass"
        "where is the wipe"
        "leave the wipe with anwar"
        "where is the wipe"
        "where is the warning card"
        "finish the wipe test with mae"
        "where is the warning card"))
  "shade-end"
   (+ common
      #("where is the shade"
        "choose the shade with naji"
        "where is the shade"
        "what has been chosen"
        "borrow the shade from naji"
        "where is the shade"
        "set the shade on shade stand"
        "where is the shade"
        "what can we see on the glass"
        "view the shaded line with mae"
        "what can we see on the glass"
        "where is the warning card"
        "finish the shade test with mae"
        "where is the warning card"))})

(setv optional-common
 #("hear the news from mae"
   "ask mae about the passer"
   "trace the line with naji"
   "ask naji about the leaf"
   "compare the views with anwar"
   "ask anwar about the cloth"
   "go to lime fold"
   "go to orchard bank"
   "test the reflection with mae"
   "question the cross with naji"
   "ask mae about the cross"
   "weigh the two ways with anwar"
   "ask naji about reading"))

(setv optional-walkthroughs
 {"wipe-end"
   (+ optional-common
      #("choose the wipe with anwar"
        "where is the wipe"
        "borrow the wipe from anwar"
        "where is the wipe"
        "rub glass patch with the wipe"
        "what can we see on the glass"
        "leave the wipe with anwar"
        "where is the wipe"
        "finish the wipe test with mae"))
  "shade-end"
   (+ optional-common
      #("choose the shade with naji"
        "where is the shade"
        "borrow the shade from naji"
        "where is the shade"
        "set the shade on shade stand"
        "where is the shade"
        "view the shaded line with mae"
        "what can we see on the glass"
        "finish the shade test with mae"))})
