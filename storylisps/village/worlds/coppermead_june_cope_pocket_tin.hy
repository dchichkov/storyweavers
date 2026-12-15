"A joke on Bell Green leaves two people looking at the same tin."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "june-cope-pocket-tin")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      zaki (v.fact "zaki-ames")
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green"))

(assert (= (tin.one "owner") june.id))
(assert (tin.allowed? "shift" june.id))
(assert (= #((get june.fields "pronouns") (get lew.fields "pronouns") (get zaki.fields "pronouns"))
           #("she" "he" "he")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("june-cope-pocket-tin" "june-cope" "lew-cope"
                     "zaki-ames" "coppermead-23-bell-green" "bell-green")
      tray "tin-joke-tray"
      cover "tin-joke-cover"
      stone "tin-joke-stone"
      stand "tin-joke-stand"
      card "tin-joke-card"
      paper "tin-joke-paper")

(defn tin-place [w]
  (if (.get w.story "uncover")
    (at-item w tin.id)
    "There is something under Lew's paper, but you haven't seen what it is."))

(defn paper-place [w]
  (cond
    (not (.get w.story "open-tin")) "You haven't seen anything inside the tin."
    (= (.get w.positions tin.id) june.id)
      "The red paper is inside the tin, which June has."
    True (+ "The red paper is inside the tin. " (at-item w tin.id))))

(defn card-place [w]
  (cond
    (.get w.story "compare") "Lew has the card with Zaki's name; he took it off the tray."
    (.get w.story "label") "The card with Zaki's name is on the tray."
    True "The name card hasn't been put on the tray."))

(defn claim-state [w]
  (cond
    (.get w.story "compare")
      "June named the two folds before the tin was opened. Zaki expected green thread. Both agree the paper supports June's claim, but neither can account for every moment the tin was outside."
    (.get w.story "open-tin")
      "June expected red paper with two folds; Zaki expected green thread. There is red paper in the tin, ready to compare."
    (.get w.story "zaki-detail")
      "June expects red paper with two folds. Zaki expects green thread. They haven't checked inside."
    (.get w.story "june-detail")
      "June expects red paper with two folds. Zaki hasn't yet said what he expects inside."
    (.get w.story "claim")
      "Zaki thinks the tin might be his. June isn't sure it is the one she brought outside."
    (.get w.story "offer")
      "June isn't sure that the tin is hers, and she hasn't taken it."
    (.get w.story "uncover")
      "The tin has come into view, but the two claims haven't yet been discussed."
    True "The paper marked treasure is still over whatever is on the tray."))

(defn plan-state [w]
  (cond
    (.get w.story "hand-end")
      "June has the tin and will keep it with her."
    (.get w.story "stand-end")
      "The tin is on the stand for June and Zaki to look at together."
    (.get w.story "hand-move")
      "June has taken the tin; the paper remains inside."
    (.get w.story "stand-move")
      "June has moved the tin to the stand; the paper remains inside."
    (.get w.story "choose-hand")
      "June has agreed to take the tin, but it is still on the tray."
    (.get w.story "choose-stand")
      "June has agreed to move the tin to the stand, but it is still on the tray."
    (.get w.story "plans")
      "June can take the tin or place it on the stand for another look. Neither has happened yet."
    True "No plan for the tin has been chosen."))

(defn joke-state [w]
  (if (.get w.story "uncover")
    "Lew's paper is on the stone. The tin it covered is no longer hidden by it."
    "Lew's paper marked treasure covers the tray."))

(setv story-type
  (connected-story
    "Lew's Treasure on Bell Green"
    street.id
    "A paper sign marked TREASURE jumps in the breeze on a tray at the edge of Bell Green. Lew stands beside it, trying not to laugh. June has stopped to see what he has done, and Zaki is coming up the street with a worried look. Lew says the treasure is a joke. Then the paper lifts at one corner, and something tan shows underneath."
    "Find out what the joke has covered, test the two claims, and help June decide what to do with the tin."
    {"hand-end" #("tin-with-june" "June keeps the tin with her, and Zaki knows why she chose to take it.")
     "stand-end" #("tin-on-stand" "The tin stays in sight on the stand while June and Zaki make time for another look.")}
    #((Beat "joke-why" "explain-treasure" lew.id
       "Lew's smile comes back when you ask about the sign. ‘I wrote treasure because I thought June would expect something great. I didn't look under the paper when I put it on the tray.’ He had meant to lift it with a great bow. ‘Now I don't know if I want to do the bow. Zaki looks as if he's lost something for real.’"
       "Lew explained the joke without claiming to know what was covered."
       :pattern "ask ?thing why he wrote treasure")

      (Beat "uncover" "uncover-joke" lew.id
       "Lew gives the paper a quick lift and a bow anyway. The breeze takes the paper from his fingers and drops it on a flat stone. Under it sits a tan oval tin. June's smile goes still. Zaki comes closer. ‘Oh,’ he says. ‘I've been looking for a tin.’ Lew's bow ends with his hands at his sides."
       "Lew's paper moved to the stone, leaving the tin uncovered."
       :reveal #(#(cover stone))
       :pattern "uncover the joke with ?thing")

      (Beat "offer" "offer-return" june.id
       "You point to the tin and offer to return it to June. She reaches out, then stops short of touching it. ‘I did bring a tin outside, but I can't say this is it just from here.’ Zaki has stopped too. June lets her hand fall. The tin stays on the tray; your offer has not settled who should take it."
       "June declined the return until the tin could be identified."
       :after #("uncover") :pattern "offer the tin to ?thing")

      (Beat "claim" "hear-claim" zaki.id
       "Zaki bends to see the plain face. ‘That looks like mine,’ he says. ‘I missed my tin when I was getting ready for work. I thought I might have left it outside.’ He wants to take it with him, but June's hand held over the tray makes him pause. ‘You lost one too? Then let's not be quick about this.’"
       "Zaki said the tin looked like one he had missed."
       :after #("offer") :pattern "hear the claim from ?thing")

      (Beat "label" "label-tray" lew.id
       "Lew pulls a small card from his pocket and writes Zaki on it. At your help, he sets it beside the tin. ‘There. If it looks like his, that's easy.’ June's eyes open wider. Zaki looks pleased for a moment, then sees that June has not agreed. The card is a guess made visible, not a name found on the tin."
       "Lew put a card naming Zaki beside the tin."
       :after #("claim") :reveal #(#(card tray))
       :pattern "label the tray with ?thing")

      (Beat "june-detail" "ask-june-detail" june.id
       "‘Wait before the name stays there,’ June says quietly. She points to the tin without lifting it. ‘I put a little red piece of paper in mine. I folded it twice, once across and once the other way.’ She shows the two folds in the air with her fingers. ‘I might be wrong about where I left the tin, but I remember doing that.’"
       "June described red paper with two folds before looking inside."
       :after #("label") :pattern "ask ?thing for a detail")

      (Beat "zaki-detail" "ask-zaki-detail" zaki.id
       "Zaki rubs his chin. ‘I thought I'd find green thread in mine. A short bit, not a whole roll.’ He glances at Lew's card. ‘I was pleased to see my name, but that doesn't make the tin mine.’ June suggests opening it together. Zaki agrees to look; he would rather find his own tin than take hers by mistake."
       "Zaki described the green thread he expected and agreed to a look."
       :after #("june-detail") :pattern "ask ?thing what he expects")

      (Beat "open-tin" "open-together" june.id
       "June steadies the tin and lifts its lid while Zaki watches from the other side of the tray. Inside is a small piece of red paper. No green thread shows. June does not take the paper out; she holds the lid back so Lew can see its folds. The breeze has gone quiet, and the paper stays where it is."
       "June opened the tin, revealing red paper inside."
       :after #("zaki-detail") :reveal #(#(paper tin.id))
       :pattern "open the tin with ?thing")

      (Beat "compare" "compare-folds" lew.id
       "You ask Lew to compare the paper with June's account. He counts the folds without taking it out: one across, one the other way. ‘I got ahead of myself,’ he says. He picks up the card with Zaki's name and folds it into his hand. Zaki nods. ‘That sounds much more like June's. I still need to find mine.’"
       "The folds matched June's account; Lew removed his mistaken card."
       :after #("open-tin") :reveal #(#(card lew.id))
       :pattern "compare the folds with ?thing")

      (Beat "plans" "weigh-doubt" june.id
       "June looks at Zaki rather than at the card. ‘The paper sounds like mine, but we don't know every place either tin has been.’ She could take this one with her, or move it to the little stand while they give it another look. Zaki would like time to think, but won't insist that his first guess was right. June asks what you think."
       "June offered two ways to go on despite the remaining doubt."
       :after #("compare") :pattern "weigh the doubt with ?thing")

      (Beat "choose-hand" "choose-june" june.id
       "You suggest that June take the tin with her. She considers the paper and Zaki's account, then nods. ‘I think the folds are enough for me to keep it for now. If you remember something else, tell me.’ Zaki agrees; he wants to look for his own tin. June has not yet lifted this one from the tray."
       "June chose to take the tin; it remained on the tray."
       :after #("plans") :group "tin-plan"
       :pattern "choose the hand with ?thing")

      (Beat "hand-move" "lift-for-june" june.id
       "June closes the lid over the red paper, lifts the tin from the tray, and holds it in her left hand. Its round edge rests against her palm. Lew looks at the empty space where it sat. ‘That looks less like treasure from here,’ he says. June gives him a quick smile, but keeps hold of the tin herself."
       "June lifted the tin from the tray and holds it."
       :after #("choose-hand") :reveal #(#(tin.id june.id))
       :pattern "lift the tin with ?thing")

      (Beat "hand-word" "settle-with-zaki" zaki.id
       "Zaki looks once more at June's closed hand. ‘The green thread is what I remember, not what we found. I'll look for my tin again.’ He asks June to let him know if she finds anything in this one that doesn't seem familiar. She agrees. Lew offers to help him look, this time without writing a name first."
       "Zaki accepted June's keeping the tin while he looks for his own."
       :after #("hand-move") :pattern "settle the claim with ?thing")

      (Beat "hand-end" "finish-in-hand" june.id
       "June slips the tin into her hand again after showing Zaki its plain back. ‘I'll keep it with me,’ she says. Lew retrieves his paper from the stone and holds it up, this time with the blank side facing the street. June laughs. ‘A much smaller treasure sign.’ Zaki sets off to look, with Lew calling that he'll come too."
       "June kept the tin with her as Zaki began another search."
       :after #("hand-word") :reveal #(#(cover lew.id))
       :pattern "finish in hand with ?thing")

      (Beat "choose-stand" "choose-stand" june.id
       "You suggest leaving the tin in sight for a little longer. June points to the small stand beside the tray. ‘I can put it there. Then Zaki and I can look at it together without that name card telling us what to think.’ Zaki likes having another moment. The tin is still on the tray; June has only agreed to move it."
       "June chose the stand; the tin remained on the tray."
       :after #("plans") :group "tin-plan"
       :pattern "choose the stand with ?thing")

      (Beat "stand-move" "shift-to-stand" june.id
       "June closes the lid over the red paper and lifts the tin from the tray. She sets it on the small stand, where both she and Zaki can see it. The stand is a little higher than the tray; Lew bends his knees to look along its edge. ‘No great treasure room,’ he says. ‘Still a better place than under my sign.’"
       "June moved the tin from the tray to the stand."
       :after #("choose-stand") :reveal #(#(tin.id stand))
       :pattern "shift the tin with ?thing")

      (Beat "stand-word" "consider-again" zaki.id
       "Zaki walks around the stand. He recognizes the shape, but the plain back gives him no new clue. ‘I can't turn a shape into proof,’ he says. ‘June's folds are the best thing we've got.’ He asks her to stay for another look, and she agrees. Lew holds his folded name card tightly enough to crease it again."
       "Zaki found no new clue on the plain back of the tin."
       :after #("stand-move") :pattern "consider the shape with ?thing")

      (Beat "stand-end" "finish-on-stand" june.id
       "June leaves the tin on the stand and draws Zaki alongside her. ‘Let's give it a minute,’ she says. Lew lifts his paper from the stone and turns the word treasure toward himself. He traces a letter with his finger while the other two study the tin. The tray is clear, and the small tan box remains in their sight."
       "The tin stayed on the stand for June and Zaki to consider."
       :after #("stand-word") :reveal #(#(cover lew.id))
       :pattern "finish on the stand with ?thing")

      (Beat "shelf-talk" "remember-shelf" june.id
       "June says she usually keeps her pocket tin on a shelf at home. ‘That doesn't tell us where I put it after I came outside today,’ she adds. She remembers carrying things out, but not putting a name to each one as she set it down. The memory of the shelf is useful background, not a view of the tin now."
       "June described her usual shelf without claiming to see the tin there."
       :after #("uncover") :pattern "ask ?thing about the shelf")

      (Beat "work-talk" "hear-work" zaki.id
       "Zaki says he was getting ready for work at the cafe when he missed his tin. ‘I wanted to find it before I went on. I thought a quick look here would do it.’ He gives a small laugh at the word quick. He knows the difference between remembering his own errand and having watched what happened to this tin."
       "Zaki explained why he came looking on Bell Green."
       :after #("claim") :pattern "ask ?thing about work")

      (Beat "card-talk" "hear-card" lew.id
       "Lew runs a finger along the folded card in his hand. ‘I thought writing Zaki's name would help. It made the guess look much more settled than it was.’ He is not asking anyone to forget that he wrote it. He wants to keep the card as a reminder to leave a little space for another answer."
       "Lew noticed how his card made a guess look settled."
       :after #("compare") :pattern "ask ?thing about the card")

      (Beat "fold-talk" "hear-folds" june.id
       "June repeats the way she described the folds before the lid was lifted: across, then the other way. ‘That was a memory, not something I could see through the tin,’ she says. She is pleased it matched, although Zaki's missing tin still bothers her. She asks Lew not to call the red paper treasure; it is only paper."
       "June distinguished her earlier memory from the later sight of the paper."
       :after #("compare") :pattern "ask ?thing about the folds")

      (Beat "thread-talk" "hear-thread" zaki.id
       "‘The green thread is what I thought I'd find in my own tin,’ Zaki says. ‘I didn't see it in this one when June opened the lid.’ He does not pretend that looking once tells him where his tin is. Lew asks, ‘Maybe nearby?’ He hopes so. Zaki answers, ‘Maybe. That's a place to start, not an answer.’"
       "Zaki separated his memory of thread from what he saw in the tin."
       :after #("compare") :pattern "ask ?thing about the thread"))
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {june.id street.id lew.id street.id zaki.id street.id}
    :props {tin.id tray
            tray street.id
            cover tray
            stone street.id
            stand street.id
            card None
            paper None}
    :local {tray (Entity "feature" "the wooden tray" #("tray")
                   "A shallow wooden tray at the edge of the street.")
            cover (Entity "feature" "the treasure sign" #("sign")
                    "A sheet of paper with TREASURE written on one side.")
            stone (Entity "feature" "the flat stone" #("stone")
                    "A flat stone beside the paving.")
            stand (Entity "feature" "the small stand" #("stand")
                    "A low wooden stand beside the tray.")
            card (Entity "feature" "the name card" #("card")
                   "A small card with Zaki written on it.")
            paper (Entity "feature" "the red paper" #("red paper")
                    "A small piece of red paper, folded across and then the other way.")}
    :fixtures [tin.id tray cover stone stand card paper]
    :open-holders {tray "on" stone "on" stand "on" tin.id "in"}
    :holder-covers {tray cover}
    :aliases {june.id #("june") lew.id #("lew") zaki.id #("zaki")
              tin.id #("tin" "pocket tin")}
    :answers {"where is the tin" tin-place
              "where is the red paper" paper-place
              "where is the name card" card-place
              "what are the claims" claim-state
              "what is the plan" plan-state
              "what happened to the sign" joke-state}
    :village v))

(setv common
  #("ask lew why he wrote treasure"
    "where is the tin"
    "uncover the joke with lew"
    "where is the tin"
    "offer the tin to june"
    "hear the claim from zaki"
    "where is the name card"
    "label the tray with lew"
    "where is the name card"
    "ask june for a detail"
    "ask zaki what he expects"
    "where is the red paper"
    "open the tin with june"
    "where is the red paper"
    "where is the name card"
    "compare the folds with lew"
    "where is the name card"
    "weigh the doubt with june"))

(setv hand-route
  #("where is the tin"
    "choose the hand with june"
    "where is the tin"
    "lift the tin with june"
    "where is the tin"
    "settle the claim with zaki"
    "finish in hand with june"))

(setv stand-route
  #("where is the tin"
    "choose the stand with june"
    "where is the tin"
    "shift the tin with june"
    "where is the tin"
    "consider the shape with zaki"
    "finish on the stand with june"))

(setv walkthroughs
  {"hand-end" (+ common hand-route)
   "stand-end" (+ common stand-route)})

(setv optional-walkthroughs
  {"hand-end" (+ common
    #("ask june about the shelf" "ask zaki about work"
      "ask lew about the card" "ask june about the folds"
      "ask zaki about the thread")
    hand-route)
   "stand-end" (+ common
    #("ask zaki about the thread" "ask lew about the card"
      "ask june about the shelf" "ask june about the folds"
      "ask zaki about work")
    stand-route)})
