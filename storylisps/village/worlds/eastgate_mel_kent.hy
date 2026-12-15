"A paper arrow and a pet choose different places."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mel (v.fact "mel-kent")
      lia (v.fact "lia-kent")
      enzo (v.fact "enzo-lane")
      home (v.fact "eastgate-25-milk-row")
      street (v.fact "milk-row")
      road (v.fact "market-walk")
      pet (v.fact "eastgate-cob")
      cob pet.id
      mat "kent-arrow-sun-mat"
      board "kent-arrow-turning-board"
      shade "kent-arrow-shade-patch"
      tray "kent-arrow-low-tray"
      foot "kent-arrow-near-edge-patch"
      wedge "kent-arrow-wedge"
      arrow "kent-arrow-paper")

(assert (= (get mel.fields "pronouns") "they"))
(assert (= (get lia.fields "pronouns") "she"))
(assert (in mel.id (lia.targets "child")))
(assert (= (street.attribute "access") "open"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("mel-kent" "lia-kent" "milk-row"
                     "eastgate-25-milk-row" "enzo-lane"
                     "market-walk" "eastgate-cob"))

(defn arrow-place [w]
  (+ (at-item w arrow)
     (if (not (in "invite-cob" w.story))
       " Cob is over it, so most of the paper is hidden."
       "")))

(defn cob-place [w] (at-item w cob))

(defn arrow-side [w]
  (if (in "turn-arrow" w.story)
    "The patch that shines on the back is facing up. The first side has the arrow drawn on it."
    "The drawn arrow faces up. Its back has not been turned over yet."))

(defn lia-view [w]
  (cond
    (in "show-shine" w.story)
      "Lia has changed her mind about making the arrow bigger. She wants to change the place or support first, then see what Cob does."
    (in "turn-arrow" w.story)
      "The back that shines has been found, but Lia has not yet considered it with the visitor."
    True
      "Lia thinks a bigger arrow might be easier to notice. She has not seen the shine on its back."))

(defn plan-state [w]
  (cond
    (in "shade-end" w.story)
      "The next try is ready with the arrow in the shade."
    (in "tray-end" w.story)
      "The next try is ready with the arrow on the braced tray."
    (in "settle-edge" w.story)
      "The arrow is in the shade, with its bent edge smoothed."
    (in "brace-tray" w.story)
      "The arrow is on the tray, and the wedge is under its near edge."
    (in "slide-shade" w.story)
      "The arrow is in the shade; Mel still wants to settle the edge."
    (in "lay-tray" w.story)
      "The arrow is on the tray; the tray still needs its wedge."
    (in "choose-shade" w.story)
      "Mel chose the shade, but the arrow is still on the turning board."
    (in "choose-tray" w.story)
      "Mel chose the tray, but the arrow is still on the turning board."
    (in "compare-places" w.story)
      "Mel is thinking about the shade and the tray. The arrow is still on the turning board."
    True
      "There is no new plan for the arrow yet."))

(defn first-try [w]
  (cond
    (in "feel-air" w.story)
      "Cob settled over the arrow on the sun mat. The free corner fluttered when the air came along the street; nobody knows why Cob chose that spot."
    (in "notice-cob" w.story)
      "Cob settled over the arrow on the sun mat. Nobody knows why Cob chose that spot."
    True
      "Cob has just settled over the arrow on the sun mat."))

(defn wedge-place [w] (at-item w wedge))

(setv story-type
 (connected-story
  "Mel and the Arrow Under Cob"
  street.id
  "Cob settles right on Mel's paper arrow, leaving only a white corner showing. Mel had set it on a mat in the sunlight beside the public path, pointing toward a low tray. ‘That wasn't the choice I expected,’ they say. Lia crouches beside them, looking at the covered arrow. Enzo is nearby on Market Walk. A turning board, a shaded patch and a small wedge lie ready on Milk Row."
  "Find out what the first try has shown, then help Mel prepare a different next try."
  {"shade-end" #("arrow-in-shade" "The paper arrow stays on the shaded patch, ready for another try.")
   "tray-end" #("arrow-on-tray" "The paper arrow stays on the braced tray, ready for another try.")}
  #(
   (Beat "notice-cob" "notice-cob" mel.id
    "Mel points at the corner under Cob. ‘I put the arrow there to show the way to the tray. Cob came out, looked at it, and sat on it instead.’ Their quick smile returns, though they keep looking at the hidden paper. Lia says, ‘Perhaps the arrow needs to be bigger.’ Mel isn't sure that a bigger arrow would have stayed visible either."
    "Mel saw Cob settle over the arrow instead of following it."
    :pattern "notice the surprise with ?thing")
   (Beat "feel-air" "feel-air" mel.id
    "You hold your hand near the free corner without pulling the paper. A breath of air comes along the curb, and the corner gives a little flutter. Mel watches it lift and settle. ‘I thought I had put it flat,’ they say. Lia had not noticed the moving edge. Cob stays where Cob is; the arrow has not been uncovered."
    "The free corner fluttered in the air along the curb."
    :after #("notice-cob") :pattern "feel the air with ?thing")
   (Beat "invite-cob" "invite-cob" cob
    "Lia calls Cob beside her, and you give them room. Cob steps off the mat and comes to her on the path. The arrow is uncovered, with one corner bent up. Mel reaches toward it, then waits for you to look first. ‘Please don't make a new one yet,’ they say. Lia agrees to wait, although she still thinks the arrow was too small."
    "Cob stepped off the mat, leaving the arrow uncovered."
    :after #("feel-air") :reveal #(#(cob street.id))
    :pattern "invite ?thing beside lia")
   (Beat "turn-arrow" "turn-arrow" arrow
    "You lift the arrow from the mat and turn it over on the board. A patch that shines on the back catches the light as your hand moves. Mel blinks at the bright flash. ‘I used the back of an old sheet,’ they say. ‘I didn't see that patch when I drew the arrow.’ The side that shines is now up; the drawing is against the board."
    "The arrow was turned with the side that shines facing up on the board."
    :after #("invite-cob") :reveal #(#(arrow board))
    :pattern "turn ?thing over")
   (Beat "ask-enzo" "ask-enzo" enzo.id
    "On Market Walk, Enzo listens to your account of the corner as it fluttered and the back that shines. He hasn't seen the paper himself. ‘A bright patch can catch the light, and a loose edge can move,’ he says. ‘I'd change one part of the setup and watch, not guess what Cob was thinking.’ He points back toward Milk Row. ‘Tell Mel what you found.’"
    "Enzo suggested changing the setup without guessing Cob's reason."
    :after #("turn-arrow") :pattern "tell ?thing about the shine")
   (Beat "show-shine" "show-shine" lia.id
    "Back on Milk Row, you show Lia the patch that shines and tell her what Enzo said. She moves her head, and the light catches it again. ‘Oh. I was ready to make the arrow bigger,’ she says. ‘That might only make more shine. Let's change where it rests first.’ Mel gives her the board to see, then leaves the arrow on it."
    "Lia changed her mind after seeing the back that shines."
    :after #("ask-enzo") :pattern "show the shine to ?thing")
   (Beat "compare-places" "compare-places" mel.id
    "Mel looks from the shaded patch to the low tray. ‘We could put the paper in the shade, away from that bright light. Or we could lay it on the tray and brace the tray with the wedge.’ Lia likes that each would change the setup without making a bigger arrow. Mel asks you to choose which one to prepare. The paper remains on the board."
    "Mel offered a shaded place or a braced tray for the next try."
    :after #("show-shine") :pattern "compare the places with ?thing")
   (Beat "ask-first" "ask-first" mel.id
    "‘I wanted Cob to go toward the tray,’ Mel says. ‘I thought the point of the arrow would help show the way. I didn't ask Cob to sit on the paper, but that's what happened.’ They laugh quietly. ‘Next time I want to see what happens before I decide what it means.’ Their finger traces an arrow in the air, not on the paper."
    "Mel described what they had hoped the first arrow would do."
    :after #("notice-cob") :pattern "ask ?thing about the first plan")
   (Beat "ask-saw" "ask-saw" lia.id
    "Lia holds out her hands to show the small distance she saw the corner move. ‘Just a flutter, not the whole sheet flying away. And I saw Cob settle over the arrow before we looked at that edge.’ She does not say the flutter caused the choice. ‘I was watching the paper after that, not Cob's face the whole time.’"
    "Lia distinguished the flutter she saw from Cob's unknown reason."
    :after #("feel-air") :pattern "ask ?thing what she saw")
   (Beat "ask-paper" "ask-paper" mel.id
    "‘I drew the arrow on the plain side,’ Mel says. ‘The other side already had a patch that shines. I picked up the sheet because it was close, and I didn't turn it over.’ They rub a thumb against a pencil mark on their hand. ‘I thought the important part was the point. I hadn't thought about the back at all.’"
    "Mel explained how the back that shines went unnoticed."
    :after #("turn-arrow") :pattern "ask ?thing about the paper")
   (Beat "ask-breeze" "ask-breeze" enzo.id
    "Enzo holds his palm up beside the street, then turns it toward Milk Row. ‘The air doesn't have to be strong to lift a paper corner,’ he says. ‘But I wasn't there for Cob's choice. You saw the corner move afterward, and that's all I can add to it from here.’ He lowers his hand and smiles. ‘A small test is still worth making.’"
    "Enzo separated his suggestion from what he did not witness."
    :after #("ask-enzo") :pattern "ask ?thing about the breeze")
   (Beat "ask-next" "ask-next" lia.id
    "‘The shade and the tray do different things,’ Lia says. ‘Shade changes the light on the paper. A braced tray gives it a different support. Neither tells us in advance where Cob will go.’ She looks pleased at the thought of trying rather than guessing. ‘Mel can watch, and we can leave enough time for Cob to make a choice.’"
    "Lia described what the two ways to prepare would change."
    :after #("compare-places") :pattern "ask ?thing about another try")
   (Beat "ask-point" "ask-point" mel.id
    "Mel makes a point with two fingers. ‘It was meant to point toward the tray, not tell Cob where to sit. I can draw another arrow another day, but I want to use this one to find out what a change of place does first.’ They open their hand again. ‘The back that shines was a surprise to me, too.’"
    "Mel wants to use the same paper for another try."
    :after #("show-shine") :pattern "ask ?thing about the point")
   (Beat "choose-shade" "choose-shade" mel.id
    "‘The shade, then,’ Mel says. They look at the dark patch beside the path and judge that the paper will fit there. Lia agrees to watch from a little way back. The choice hasn't moved the arrow: its side that shines is still up on the turning board. Mel asks you to slide it across when you are ready, keeping that side up."
    "Mel chose the shaded patch; the arrow stayed on the board."
    :after #("compare-places") :group "arrow-place-choice"
    :pattern "choose the shade with ?thing")
   (Beat "slide-shade" "slide-shade" arrow
    "You lift the same arrow from the board and slide it onto the shaded patch, with the side that shines up. The bright flash is gone from the patch, though you can still see the shine when you lean close. Mel crouches to look along the paper. The bent corner is raised a little. ‘Let's settle that edge before we ask Cob to come over,’ they say."
    "The arrow moved from the board to the shaded patch."
    :after #("choose-shade") :reveal #(#(arrow shade))
    :pattern "slide ?thing into shade")
   (Beat "settle-edge" "settle-edge" mel.id
    "You and Mel smooth the bent corner with your fingertips. It lies flatter on the shaded patch, although a pencil crease remains. Lia watches from the path and keeps her hands to herself. ‘Now the light on it is different,’ Mel says. ‘I want to see whether Cob comes to this place or chooses somewhere else.’ The arrow stays where you laid it."
    "Mel and the visitor smoothed the arrow's corner in the shade."
    :after #("slide-shade") :pattern "smooth the corner with ?thing")
   (Beat "shade-end" "shade-end" lia.id
    "Lia steps back beside Mel. ‘Ready when Cob is,’ she says, not calling across the paper. Cob has room to approach or stay beside her. Mel watches the shaded patch, with the same arrow lying flat and its side that shines up. ‘I like that we can see it now,’ they say. The next try is prepared; Cob hasn't made another choice yet."
    "The shaded arrow is ready for another try."
    :after #("settle-edge") :pattern "leave the shade ready with ?thing")
   (Beat "choose-tray" "choose-tray" mel.id
    "‘The tray, then,’ Mel says. They point to its low rim and the wedge on the path. Lia thinks the wedge may stop the tray from rocking when the paper is laid on it. The choice hasn't moved either object: the arrow is still on the turning board and the wedge is on the path. Mel asks you to move the paper first."
    "Mel chose the tray; the arrow and wedge stayed where they were."
    :after #("compare-places") :group "arrow-place-choice"
    :pattern "choose the tray with ?thing")
   (Beat "lay-tray" "lay-tray" arrow
    "You lift the arrow from the board and lay it with the side that shines up on the low tray. The tray rocks a little against the paving, and the bent corner rises. Mel catches the rim before the paper can slide. ‘That's not quite ready,’ they say. The wedge is still on the path. Lia points to the gap under the tray's near edge."
    "The arrow moved from the board to the tray, which moved back and forth."
    :after #("choose-tray") :reveal #(#(arrow tray))
    :pattern "lay ?thing on the tray")
   (Beat "brace-tray" "brace-tray" wedge
    "You slide the wedge under the near edge of the tray. Mel lets go of the rim and taps it once; this time it doesn't move back and forth. The paper remains with the side that shines up on the tray, with the crease still in its corner. ‘I nearly left the wedge on the path,’ Mel says. ‘Then we might have thought the paper was responsible for the tray moving.’"
    "The wedge moved under the tray and stopped its rocking."
    :after #("lay-tray") :reveal #(#(wedge foot))
    :pattern "brace the tray with ?thing")
   (Beat "tray-end" "tray-end" mel.id
    "Mel draws their hand back from the steady tray. ‘I'd like to see what Cob makes of this,’ they say. Lia stands beside Cob without sending the pet toward it. The arrow is still on the tray, with the side that shines up, and the wedge stays under the rim. There is room around the setup for another choice, but the next try has not started."
    "The braced tray and arrow are ready for another try."
    :after #("brace-tray") :pattern "leave the tray ready with ?thing")
   )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {mel.id street.id lia.id street.id enzo.id road.id cob mat}
  :props {mat street.id board street.id shade street.id tray street.id
          foot street.id wedge street.id arrow mat}
  :local {
    cob (Entity "feature" "Cob" #("cob") "Lia's pet, Cob. Cob chose to settle over the paper arrow.")
    mat (Entity "feature" "the sun mat" #("sun mat" "mat") "A small mat in a sunny part of the public path.")
    board (Entity "feature" "the turning board" #("turning board" "board") "A flat board with room to turn the paper over.")
    shade (Entity "feature" "the shaded patch" #("shaded patch" "shade") "A patch beside the path, out of the bright light.")
    tray (Entity "feature" "the low tray" #("low tray" "tray") "A low tray with a rim and room for the paper.")
    foot (Entity "feature" "the near edge patch" #("near edge patch") "A small patch of paving just under the near edge of the tray.")
    wedge (Entity "feature" "the small wedge" #("small wedge" "wedge") "A small wedge that fits under the edge of the tray.")
    arrow (Entity "item" "the paper arrow" #("paper arrow" "arrow" "paper") "A sheet with an arrow on one side and a crease at one corner.")}
  :fixtures [cob mat board shade tray foot wedge arrow]
  :open-holders {mat "on" board "on" shade "on" tray "on" foot "on"}
  :holder-covers {mat cob}
  :aliases {mel.id #("mel") lia.id #("lia") enzo.id #("enzo")}
  :answers {"where is the arrow" arrow-place
            "where is cob" cob-place
            "which side of the arrow is up" arrow-side
            "what does lia think" lia-view
            "what is the next plan" plan-state
            "what happened in the first try" first-try
            "where is the wedge" wedge-place}
  :village v))

(setv common
 #("notice the surprise with mel"
   "feel the air with mel"
   "invite cob beside lia"
   "turn paper arrow over"
   "go to market walk"
   "tell enzo about the shine"
   "go to milk row"
   "show the shine to lia"
   "compare the places with mel"))

(setv walkthroughs
 {"shade-end"
  (+ common #("choose the shade with mel"
              "slide paper arrow into shade"
              "smooth the corner with mel"
              "leave the shade ready with lia"))
  "tray-end"
  (+ common #("choose the tray with mel"
              "lay paper arrow on the tray"
              "brace the tray with small wedge"
              "leave the tray ready with mel"))})

(setv optional-walkthroughs
 {"shade-end"
  #("notice the surprise with mel"
    "ask mel about the first plan"
    "feel the air with mel"
    "ask lia what she saw"
    "invite cob beside lia"
    "turn paper arrow over"
    "ask mel about the paper"
    "go to market walk"
    "tell enzo about the shine"
    "ask enzo about the breeze"
    "go to milk row"
    "show the shine to lia"
    "ask mel about the point"
    "compare the places with mel"
    "ask lia about another try"
    "choose the shade with mel"
    "slide paper arrow into shade"
    "smooth the corner with mel"
    "leave the shade ready with lia")
  "tray-end"
  (+ common #("ask lia about another try"
              "choose the tray with mel"
              "lay paper arrow on the tray"
              "brace the tray with small wedge"
              "ask mel about the paper"
              "leave the tray ready with mel"))})
