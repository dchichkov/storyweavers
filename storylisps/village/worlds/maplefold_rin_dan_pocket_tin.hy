"Rin's tin comes due while Tom's paper letters are still loose."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "rin-dan-pocket-tin")
      rin (v.fact "rin-dan")
      tom (v.fact "tom-soto")
      moss (v.fact "moss-dan")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill")
      tray "tin-due-tray"
      tabs "tin-due-letters"
      paper "tin-due-paper"
      screen "tin-due-screen"
      stone "tin-due-stone")

(assert (and (= (tin.one "owner") rin.id)
             (tin.allowed? "lend" rin.id)
             (= (tin.attribute "base") "tin")))
(assert (and (= (get rin.fields "pronouns") "they")
             (= (get tom.fields "pronouns") "he")
             (= (get moss.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in rin.id (moss.targets "child"))))
(assert (and (= (get tin.fields "slot") "shelf")
             (= (tin.one "kept-at") home.id)))

(setv entry-room street.id
      anchor-facts #("rin-dan-pocket-tin" "rin-dan" "tom-soto"
                     "moss-dan" "maplefold-23-red-sill" "red-sill"))

(defn tin-place [w] (at-item w tin.id))
(defn letters-place [w] (at-item w tabs))
(defn paper-place [w] (at-item w paper))
(defn stone-place [w] (at-item w stone))

(defn loan-state [w]
  (cond
    (in "return-tin" w.story)
      "Tom has returned the tin to Rin."
    (in "agree-time" w.story)
      "Rin agreed that Tom may use the tin until he can check the letters in it. He has not returned it yet."
    (in "request-time" w.story)
      "Tom has asked for more time. Rin has not answered yet."
    (in "choose-return" w.story)
      "Rin wants the tin back now. Tom has not returned it yet."
    True
      "Rin lent Tom the tin until this stop. They have not agreed to more time."))

(defn slip-state [w]
  (if (in "catch-slip" w.story)
    "Tom tried to close the tin as he set it down. The lid caught a paper letter and the letters slid out onto the tray."
    "Tom is trying to keep the paper letters in the tin as he brings it down to the tray."))

(defn screen-state [w]
  (if (in "raise-screen" w.story)
    "Moss set the card screen on the tray, between the letters and the breeze."
    "The card screen is beside the tray; it is not yet between the letters and the breeze."))

(defn pocket-state [w]
  (cond
    (in "press-pocket" w.story)
      "The folded paper pocket has a pressed edge. The letters are inside it, with their ends showing."
    (in "fill-pocket" w.story)
      "The letters are inside the folded paper pocket, with their ends showing. Its edge has not been pressed yet."
    (in "fold-pocket" w.story)
      "The paper is folded into a pocket, but the letters are still on the tray."
    True
      "The paper has not been folded into a pocket."))

(setv story-type
  (connected-story
    "The Tin and the Escaping Letters"
    street.id
    "A paper letter sticks out of Rin's pocket tin. Tom tries to catch it with the lid, but the little square keeps slipping. On the tray below, a breeze lifts the corner of a clean sheet of paper. Rin stands close with a smooth stone in their hand. ‘I need my tin back,’ they say. Tom looks at the letters he still has to sort."
    "Help Rin and Tom settle the loan, then give the loose letters a place to stay."
    {"return-end" #("tin-returned" "Rin has the tin and stone; the paper pocket stays on the tray.")
     "loan-end" #("loan-renewed" "The letters are back in the tin on the tray for the rest of the agreed job.")}

    #((Beat "catch-slip" "catch-slip" tom.id
       "Tom sets the tin on the tray and tries to close it with one quick press. The lid catches a paper letter. ‘Oh, no,’ he says, and tilts the tin to free it. The little letters slide out across the tray. One lands against the paper sheet. Tom holds the lid still now; his quick fix has made more work for him."
       "Tom's attempt to close the tin spilled the letters."
       :reveal #(#(tin.id tray) #(tabs tray))
       :pattern "catch the slipping letter with ?thing")

      (Beat "raise-screen" "raise-screen" moss.id
       "Moss sees the corner of a letter lift. They pick up a piece of card from beside the tray and set it on edge between the breeze and the letters. The paper settles. ‘That buys us a moment,’ Moss says in a low voice. Rin leans close to see the letters, keeping their stone tucked in one hand."
       "Moss set the card screen on the tray."
       :after #("catch-slip")
       :reveal #(#(screen tray))
       :pattern "screen the letters with ?thing")

      (Beat "notice-letters" "notice-letters" rin.id
       "Rin points to the paper letters. Each is cut from a little square; together they will spell a name for Tom's work. One is upside down, and Rin turns it with a fingertip. ‘That one was trying to stand on its head,’ they say. Tom grins. The letters are still loose on the tray, but none is under the screen."
       "Rin noticed an upside down letter and turned it."
       :after #("raise-screen")
       :pattern "sort the loose letters with ?thing")

      (Beat "hear-rin" "hear-rin" rin.id
       "Rin opens their hand just enough to show you a smooth stone. ‘I want to keep it in my tin and show Moss the sound it makes,’ they say. They shake their closed hand: almost no sound at all. The tin is theirs, and the time they gave Tom has come to an end. Rin waits for him to hear that."
       "Rin wants their tin for a stone."
       :after #("notice-letters")
       :pattern "hear the stone plan from ?thing")

      (Beat "hear-tom" "hear-tom" tom.id
       "Tom touches the edge of the tray, away from the letters. ‘I borrowed the tin to keep these together while I cut them,’ he says. ‘I still need to take them back to my work. I thought the lid would shut over that last bit.’ He gives the trapped letter a rueful look. ‘I should have looked before I pressed.’"
       "Tom explained the unfinished job and his mistake."
       :after #("hear-rin")
       :pattern "hear the letter job from ?thing")

      (Beat "test-sheet" "test-sheet" tom.id
       "Tom lays the clean sheet flat and puts a fingertip in its middle. He lifts one edge as if the sheet might hold the letters, but the edge falls open again. ‘Not much of a pocket yet,’ he says. You try the other edge; it falls too. The sheet remains on the tray, separate from the letters. It needs a fold before it can hold anything."
       "The flat sheet did not hold its shape."
       :after #("hear-tom")
       :pattern "test the flat sheet with ?thing")

      (Beat "compare-plans" "compare-plans" moss.id
       "Moss holds the screen steady. ‘Rin could have the tin now, and we could make a paper pocket for Tom's letters,’ they say. ‘Or Tom could ask Rin for a little more time and put the letters back in the tin.’ Tom looks at Rin, not at the lid. Rin weighs the stone in their hand. Neither plan has moved the tin."
       "Moss named a paper pocket and a request for more time."
       :after #("test-sheet")
       :pattern "compare the two plans with ?thing")

      (Beat "choose-return" "choose-return" rin.id
       "You suggest giving the tin back now and making the paper pocket. Rin nods at once. ‘Yes. I want to hear my stone in it.’ Tom looks at the sheet and then at the scattered letters. ‘All right. I can carry them in paper if we make an edge that stays up.’ The tin is still on the tray; Tom has not handed it over."
       "Rin chose to have the tin back now."
       :after #("compare-plans") :group "tin-choice"
       :pattern "suggest returning the tin to ?thing")

      (Beat "return-tin" "return-tin" tom.id
       "Tom lifts the empty tin from the tray and gives it to Rin. They take it in their free hand, with the stone still in the other. The cream tin disappears against their coat as they hold it close. ‘Thank you for lending it,’ Tom says. He looks back at the open sheet. The letters still need somewhere to go."
       "Tom returned the tin to Rin."
       :after #("choose-return")
       :reveal #(#(tin.id rin.id))
       :pattern "return the tin with ?thing")

      (Beat "fold-pocket" "fold-pocket" paper
       "You fold the lower edge of the sheet up, then bring the two sides in. Moss holds a corner while you make a crease with your thumb. The paper makes a soft crackle. When you let go, the middle stays open and the folded sides stand a little way up. Tom puts a hand by the screen and smiles at the small pocket."
       "The sheet was folded into a pocket."
       :after #("return-tin")
       :pattern "fold ?thing into a pocket")

      (Beat "fill-pocket" "fill-pocket" tabs
       "You slide the letters into the paper pocket, a few at a time. Tom points out the one Rin turned so its top stays up. The ends of the letters show above the folded edge, easy to see without opening the pocket. None remains loose on the tray. Moss keeps the screen in place while you bring the last letter over."
       "The letters are in the paper pocket."
       :after #("fold-pocket")
       :reveal #(#(tabs paper))
       :pattern "slide ?thing into the paper pocket")

      (Beat "press-pocket" "press-pocket" moss.id
       "Moss holds the pocket while you press its side folds down. The paper stays open enough for the ends of the letters to show, but the sides no longer spring flat. Tom tests the edge with a fingertip instead of pressing on the letters. ‘That will do for the short walk,’ he says. The pocket remains on the tray for now."
       "The side folds of the pocket were pressed."
       :after #("fill-pocket")
       :pattern "press the pocket edge with ?thing")

      (Beat "return-end" "return-end" rin.id
       "Rin slips the stone into their tin and gives it a small shake. There is a neat little clink. Moss bends to hear it again, and Tom keeps one finger by the paper pocket so the breeze cannot catch an edge. Rin listens with a straight face. ‘My stone has learned to talk,’ they say quietly. Then they smile."
       "Rin put their stone in their returned tin."
       :after #("press-pocket")
       :reveal #(#(stone tin.id))
       :pattern "hear the stone in the tin with ?thing")

      (Beat "request-time" "request-time" tom.id
       "You suggest that Tom ask Rin for more time. He turns to them. ‘Could I use your tin until I can check the letters in it?’ he asks. ‘Then I'll give it back. You can say no.’ Rin looks from his face to the tin on the tray. Their stone is still in their hand. They have not answered his request yet."
       "Tom asked Rin for time to gather and check the letters."
       :after #("compare-plans") :group "tin-choice"
       :pattern "suggest asking for time to ?thing")

      (Beat "agree-time" "agree-time" rin.id
       "Rin turns the stone over in their palm. ‘All right, until you can check them,’ they say. ‘Then I want my tin.’ Tom nods. Moss asks Rin if they want to keep hold of the stone while they wait. Rin closes their hand around it. The tin has not moved; Tom still has to gather every letter."
       "Rin agreed to lend the tin until Tom can check the letters."
       :after #("request-time")
       :pattern "hear the time answer from ?thing")

      (Beat "lift-tin" "lift-tin" tom.id
       "Tom lifts the empty tin from the tray and holds it open beside the letters. He keeps the lid well away from the paper this time. ‘I won't ask it to close before it's ready,’ he says. The tin is in his hand, not on the tray. Rin watches the gap inside it, with the stone safe in their own hand."
       "Tom lifted the tin and holds it open."
       :after #("agree-time")
       :reveal #(#(tin.id tom.id))
       :pattern "hold the tin open with ?thing")

      (Beat "refill-tin" "refill-tin" tabs
       "You gather the paper letters from the tray and slide them into the tin Tom holds. He keeps his hand still while you check the tray for the last one. Rin spots it close to the screen and points. You add it on top, clear of the lid. Tom has the tin; the letters are no longer loose on the tray."
       "The letters went back into the tin Tom holds."
       :after #("lift-tin")
       :reveal #(#(tabs tin.id))
       :pattern "slide ?thing back into the tin")

      (Beat "rest-tin" "rest-tin" tom.id
       "Tom lowers the open tin onto the tray, with the letters inside and the lid clear of their edges. ‘Now I can see every one,’ he says. He does not close it yet. Rin brings their face close and points out the letter that was standing on its head. This time its top is up, and the screen keeps the breeze off the tray."
       "Tom set the open tin and its letters on the tray."
       :after #("refill-tin")
       :reveal #(#(tin.id tray))
       :pattern "rest the open tin with ?thing")

      (Beat "loan-end" "loan-end" rin.id
       "Rin holds up their stone beside the open tin. ‘Next it's my turn,’ they say. Tom agrees and leaves the tin on the tray while he checks the letters. Moss leans on the edge of the card screen. Rin gives the stone a small shake in their hand and listens. ‘Still thinking,’ they say quietly."
       "The open tin remains on the tray while Tom checks the letters."
       :after #("rest-tin")
       :pattern "finish the borrowed time with ?thing")

      (Beat "remember-slip" "remember-slip" tom.id
       "Tom shows you with two fingers how the corner of the letter caught at the lid. ‘I saw a little bit sticking out, but I thought a quick press would make it go in,’ he says. He shakes his head and smiles at himself. He is describing the moment before the letters fell, not saying where they are now."
       "Tom described the mistake he saw earlier."
       :after #("catch-slip")
       :pattern "ask ?thing about the caught corner")

      (Beat "hear-stone" "hear-stone" rin.id
       "Rin tells you how they found the smooth stone. ‘It was by the path. I liked the pale side,’ they say. They wanted to hear it tap against the tin rather than against their hand. Moss remembers Rin showing them the pale side before Tom arrived. Rin's story is about that earlier find, not a claim about where the stone is now."
       "Rin described finding the stone."
       :after #("hear-rin")
       :pattern "ask ?thing about finding the stone"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {rin.id street.id tom.id street.id moss.id street.id}
    :props {tin.id tom.id tray street.id tabs tin.id paper tray
            screen street.id stone rin.id}
    :local {tray (Entity "feature" "the small tray" #("tray")
                   "A small tray with room for paper and a pocket tin.")
            tabs (Entity "feature" "the paper letters" #("letters")
                   "Small letters cut from squares of paper.")
            paper (Entity "feature" "the paper sheet" #("paper" "sheet")
                    "A clean sheet of paper, large enough to fold around the letters.")
            screen (Entity "feature" "the card screen" #("screen" "card")
                     "A piece of card that can stand on its edge.")
            stone (Entity "feature" "Rin's stone" #("stone")
                    "A smooth stone with a pale side.")}
    :details {tin.id "Rin's small oval pocket tin is cream, with a dull face and a round edge."
              street.id "The paved street runs past 23 Red Sill. A small tray stands outside, with room to gather around it."}
    :aliases {rin.id #("rin") tom.id #("tom") moss.id #("moss")
              tin.id #("tin" "pocket tin")}
    :fixtures [tin.id tray tabs paper screen stone]
    :open-holders {tray "on" tin.id "in" paper "in"}
    :answers {"where is rins pocket tin" tin-place
              "where are the paper letters" letters-place
              "where is the paper sheet" paper-place
              "where is rins stone" stone-place
              "what is the loan agreement" loan-state
              "what happened at the lid" slip-state
              "where is the screen" screen-state
              "what happened to the paper pocket" pocket-state}
    :village v))

(setv common
  #("catch the slipping letter with tom"
    "what happened at the lid"
    "where is rins pocket tin"
    "screen the letters with moss"
    "sort the loose letters with rin"
    "hear the stone plan from rin"
    "hear the letter job from tom"
    "test the flat sheet with tom"
    "compare the two plans with moss"))

(setv walkthroughs
  {"return-end"
   (+ common
      #("suggest returning the tin to rin"
        "where is rins pocket tin"
        "return the tin with tom"
        "where is rins pocket tin"
        "fold paper into a pocket"
        "what happened to the paper pocket"
        "slide letters into the paper pocket"
        "where are the paper letters"
        "press the pocket edge with moss"
        "hear the stone in the tin with rin"))

   "loan-end"
   (+ common
      #("suggest asking for time to tom"
        "what is the loan agreement"
        "hear the time answer from rin"
        "what is the loan agreement"
        "hold the tin open with tom"
        "where is rins pocket tin"
        "slide letters back into the tin"
        "rest the open tin with tom"
        "where is rins pocket tin"
        "finish the borrowed time with rin"))})

(setv optional-walkthroughs
  {"return-end"
   (+ common
      #("ask tom about the caught corner"
        "ask rin about finding the stone"
        "suggest returning the tin to rin"
        "return the tin with tom"
        "fold paper into a pocket"
        "slide letters into the paper pocket"
        "press the pocket edge with moss"
        "hear the stone in the tin with rin"))
   "loan-end"
   (+ common
      #("suggest asking for time to tom"
        "hear the time answer from rin"
        "hold the tin open with tom"
        "slide letters back into the tin"
        "rest the open tin with tom"
        "ask tom about the caught corner"
        "ask rin about finding the stone"
        "finish the borrowed time with rin"))})
