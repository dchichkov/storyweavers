"The Arrow from the Other Side"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) chalk (village.fact "naji-hess-chalk-box") naji (village.one chalk.id "owner") home (village.one chalk.id "kept-at") fold (village.one home.id "street") anwar (village.fact "anwar-hess") oona (village.fact "oona-bell") arrow "naji-first-chalk-arrow" label "naji-chalk-label" fresh "naji-new-chalk-sign" cloth "naji-wiping-cloth")
(assert (= home.id (get (village.initial-placement chalk.id) 0)))
(assert (= "draw" (get chalk.fields "use")))
(assert (chalk.allowed? "lend" naji.id))
(assert (= anwar.id (naji.one "parent")))
(defn result-answer [w] (cond (in "finish-label" w.story) "Naji left the first arrow with a new label naming the gate; Oona checked it from the other side." (in "finish-fresh" w.story) "Naji cleared the first arrow and drew a new gate sign; Oona checked it from the other side." True "The group has not chosen how to correct the chalk sign."))
(defn evidence-answer [w] (if (in "test-other" w.story) "From the other side Oona read the first arrow toward the wrong gate; the bare arrow did not name its destination." "The first arrow has not been checked from the other side."))
(defn space-answer [w] (if (in "check-space" w.story) "Anwar checked a drawing place beside the clear path on Lime Fold." "The drawing place has not yet been checked."))
(setv story-type
 (connected-story "The Arrow from the Other Side" fold.id
 "On Lime Fold, Naji wants to draw a chalk sign for a small game: it should lead Oona to the gate he has chosen. Oona will approach from the other side. Anwar asks them to keep the path clear, and Naji wants to find out whether a bare arrow says enough before leaving it for the game."
 "Test the chalk clue from both sides and make the destination clear."
 {"finish-label" #("finish-label" "The first arrow stays with a gate label.") "finish-fresh" #("finish-fresh" "A new chalk sign replaces the first arrow.")}
 #((Beat "ask-naji" "ask-naji" naji.id
    "Naji opens his chalk box beside Lime Fold. ‘I want Oona to find the blue gate in our game,’ he says. ‘I thought I could draw an arrow here.’ He points toward the gate from where he stands. The chalk box is his; he will do the drawing unless he offers it to someone. Oona asks to see whether she reads it the same way when she comes from the opposite side."
    "Naji proposed a chalk arrow to the blue gate and Oona offered to test it." :pattern "ask ?thing about the chalk clue" :reveal #(#(chalk.id naji.id)))
   (Beat "ask-oona" "ask-oona" oona.id
    "Oona points out that two gate places can be seen from the path. ‘If I don't know which one you mean, I might follow the line to the other gate,’ she says. Naji says the arrow seems plain from his place, but agrees she should try it without being told the answer. Anwar asks them to choose a place for the drawing that leaves the walking path clear."
    "Oona identified two visible gate places and asked for a test without being told the answer." :pattern "ask ?thing about the two gate places" :after #("ask-naji"))
   (Beat "check-space" "check-space" anwar.id
    "Anwar walks along the clear path on Lime Fold. Naji points to a small space beside it where he can draw without making people step over the sign. Oona can stand on either side and still leave the path open. Anwar asks them to keep the chalk box at the side too. They agree that anyone using the path has room to pass."
    "Anwar checked a drawing space beside the clear path." :pattern "check the drawing space with ?thing" :after #("ask-oona"))
   (Beat "draw-arrow" "draw-arrow" naji.id
    "Naji draws a short arrow from his side of the space, pointing toward the blue gate. The arrow head is small, and one line at the tail is almost the same length. He does not write a name yet. He asks Oona to wait until he has moved back so she can see the whole drawing. The chalk box stays with him. Anwar looks at the mark and says it shows a direction from this position, but does not name either gate."
    "Naji drew a bare arrow toward the blue gate from his side." :pattern "draw the arrow with ?thing" :after #("check-space") :reveal #(#(arrow fold.id)))
   (Beat "test-first" "test-first" naji.id
    "Standing beside Naji, you follow the arrow toward the blue gate he intended. Naji asks Anwar what he sees. Anwar follows it from the same side and names that gate. Oona waits at the opposite side without hearing which gate they named. The first check shows that the drawing works from Naji's position, not that it works for every reader."
    "Naji and Anwar read the arrow toward the intended gate from Naji's side." :pattern "test the first side with ?thing" :after #("draw-arrow"))
   (Beat "test-other" "test-other" oona.id
    "Oona approaches from the other side and takes the tail for the arrow head and follows it toward the green gate. Naji starts to correct her, then stops and asks her to show him what she read. She points to the arrow and then to the gate in front of her. Naji sees that he counted on knowing the intended destination; the small head can be confused with the tail and the drawing does not name the gate. Oona has found a real unclear mark, not failed a test."
    "Oona read the bare arrow toward the other gate from the opposite side." :pattern "test the other side with ?thing" :after #("test-first"))
   (Beat "compare" "compare" anwar.id
    "Anwar asks each player to describe what they saw before naming a fix. Naji points from his side toward the blue gate; Oona points from hers toward the green gate. The arrow has a small head and no gate name. Naji can keep it and add a clear label naming the blue gate, or clear it and make a new sign that joins a gate drawing with a label. Oona agrees to test the result from her side."
    "The group compared the readings and proposed a label or a new sign." :pattern "compare the readings with ?thing" :after #("test-other"))
   (Beat "agree-test" "agree-test" oona.id
    "Oona asks Naji not to tell her the destination again during the final test. He agrees to step back after drawing. She will read the new words or picture from her side and point to the gate she thinks is meant. Anwar will keep the path clear. A correct answer will show what this reader understood here, not prove the sign works for everyone."
    "Oona will independently test the chosen correction from the other side." :pattern "agree the final test with ?thing" :after #("compare"))
   (Beat "choose-label" "choose-label" naji.id
    "You choose to keep the first arrow. Naji writes ‘blue gate’ beside it in the checked space and moves back. The original arrow remains visible; the added words name the destination that was missing. Anwar keeps the chalk box beside the path while Naji asks Oona to read from her side."
    "Naji added a blue gate label beside the original arrow." :pattern "choose the label with ?thing" :after #("agree-test") :group "plan" :reveal #(#(label fold.id) #(chalk.id anwar.id)))
   (Beat "finish-label" "finish-label" oona.id
    "Oona reads ‘blue gate’ from her side and points to the intended gate. Naji confirms that this is where the game will start. The first arrow stays on the ground with the added label, and Oona can show the group which gate the words name. Anwar gives Naji back his chalk box; the path remains clear."
    "Oona read the added label and found the intended gate; the first arrow remains." :pattern "finish the label test with ?thing" :after #("choose-label") :group "ending" :reveal #(#(chalk.id naji.id)))
   (Beat "choose-fresh" "choose-fresh" naji.id
    "You choose a fresh sign. Naji wipes the first arrow from the small drawing space onto a damp cloth and draws a gate with the words ‘blue gate’ beside it. He moves back, leaving the new picture and words for Oona to read. Anwar keeps the chalk box beside the path during the test."
    "Naji cleared the first arrow and drew a new gate picture and label." :pattern "choose the new sign with ?thing" :after #("agree-test") :group "plan" :reveal #(#(arrow cloth) #(fresh fold.id) #(chalk.id anwar.id)))
   (Beat "finish-fresh" "finish-fresh" oona.id
    "Oona reads the words beside the new gate picture and points to the intended gate. Naji confirms that this is where the game will start. The first arrow is gone; the new picture and label remain in the checked space. Anwar gives Naji back his chalk box, and the path remains clear."
    "Oona read the new sign and found the intended gate; the first arrow was cleared." :pattern "finish the new sign test with ?thing" :after #("choose-fresh") :group "ending" :reveal #(#(chalk.id naji.id)))
   (Beat "ask-path" "ask-path" anwar.id
    "Anwar shows Oona the edge of the space they checked. The public path remains open beside it, so someone walking along Lime Fold need not step through the drawing. Naji sets his chalk box and the wiping cloth away from that path too. If more people arrive, the group can pause and give them room before continuing the test."
    "Anwar kept the drawing and tools beside the clear path." :pattern "ask ?thing about the path" :after #("check-space"))
   (Beat "ask-colors" "ask-colors" oona.id
    "Oona points first to the blue gate and then to the green gate. Naji confirms that blue is the one he intends for the game. Oona asks Anwar to remember which one Naji named before she looks at the drawing. Anwar agrees. The names distinguish these two places without saying that every gate has a different color."
    "Oona and Anwar confirmed which of the two gate places Naji meant." :pattern "ask ?thing about the gate colors" :after #("check-space"))
   (Beat "ask-head" "ask-head" naji.id
    "Naji points to the small head of his arrow and then to the short line at its tail. From his side he can tell them apart because he just drew the mark. Oona has not seen him make it. Anwar asks Naji to leave the mark as it is until she has tried, so her reading will test the actual first drawing."
    "Naji identified the small arrow head and left it unchanged for Oona's test." :pattern "ask ?thing about the arrow head" :after #("draw-arrow"))
   (Beat "ask-first" "ask-first" anwar.id
    "Anwar stands beside Naji and points from the chalk drawing toward the blue gate. He explains that he watched Naji draw and heard which gate was meant. Oona has not had those clues. His correct reading is useful, but it does not establish that the drawing alone will lead a new reader to the same place."
    "Anwar's first reading used what he knew about the intended gate." :pattern "ask ?thing about the first reading" :after #("test-first"))
   (Beat "ask-tail" "ask-tail" oona.id
    "Oona points to the end she took for the arrow head. It is the short line at the tail. Naji moves to her side and sees how similar the two ends look from there. He thanks her for showing the exact part she read, instead of simply saying the clue was wrong. They can now change that detail or add a name to the drawing."
    "Oona showed Naji which end she read as the arrow head." :pattern "ask ?thing about the arrow ends" :after #("test-other"))
   (Beat "ask-knowing" "ask-knowing" naji.id
    "Naji says he knew the blue gate before drawing the arrow, so he supplied that information in his own head. Oona did not know it and read the small end differently. Anwar suggests separating the mark on the ground from what the maker already knows. Naji agrees that a reader needs a way to identify the destination."
    "Naji recognized that he knew the destination before reading the drawing." :pattern "ask ?thing what he already knew" :after #("test-other"))
   (Beat "ask-label" "ask-label" naji.id
    "Naji tries saying ‘blue gate’ beside the first arrow without writing it. Oona points to the blue gate. Anwar asks what someone would see after Naji has stepped away. Naji agrees the words need to be on the ground, large enough for Oona to read, if the label is the chosen correction. The spoken test does not itself change the drawing."
    "Naji tested the proposed destination words aloud without changing the arrow." :pattern "ask ?thing about adding words" :after #("compare"))
   (Beat "ask-picture" "ask-picture" oona.id
    "Oona sketches a gate in the air and asks Naji whether a picture alone will name the blue gate. He says the two gate places have similar shapes, so a picture without a color or name might not settle the question. They agree the fresh sign should include both a gate picture and the words ‘blue gate.’ The idea remains a plan until chosen."
    "Oona and Naji planned a picture plus words for the fresh sign." :pattern "ask ?thing about a gate picture" :after #("compare"))
   (Beat "ask-cloth" "ask-cloth" anwar.id
    "Anwar holds up the damp cloth. If Naji chooses the new sign, he can wipe away the first chalk arrow in the checked space before drawing again; the old chalk will be on the cloth. If he chooses a label, the arrow stays and the cloth is not needed. Anwar keeps it away from the public path while they decide."
    "Anwar offered a damp cloth to clear the arrow if the group chooses a fresh sign." :pattern "ask ?thing about the cloth" :after #("compare"))
   (Beat "ask-order" "ask-order" oona.id
    "Oona repeats the final test: Naji makes the chosen change and steps back; she approaches from her side, reads the sign, and points to a gate. Only then will Naji say whether it is the intended one. Anwar will watch that people can still pass. Naji agrees not to guide her hand or give the answer during the test."
    "Oona described an independent reading before Naji confirms the destination." :pattern "ask ?thing about the test order" :after #("agree-test"))
   (Beat "ask-different" "ask-different" anwar.id
    "You ask whether the two endings leave the same drawing. Anwar says no: adding words preserves the first arrow, while a fresh sign removes that arrow and leaves a gate picture with words. Both plans name the blue gate and leave the path open. Naji can choose either only after Oona has shown what went wrong with the first drawing."
    "Anwar distinguished preserving the arrow from replacing it with a new sign." :pattern "ask ?thing about the two changes" :after #("agree-test"))
   (Beat "ask-reader" "ask-reader" oona.id
    "Oona says she can read ‘blue gate’ today, but another player might need a picture or a spoken explanation. Naji agrees that a successful test with her will show what she understood, not what every future reader will see. They can ask another reader and change the sign again if the game needs it."
    "Oona limited the final test to her own reading from this position." :pattern "ask ?thing about another reader" :after #("agree-test"))
   (Beat "ask-box" "ask-box" naji.id
    "You ask to take the chalk box. Naji says it is his and he brought it to draw this clue. He may lend it, but has not offered it for someone else to take home. He will do the drawing and close the box afterward. Oona can describe what she reads and suggest a change without taking his chalk."
    "Naji retained his chalk box while inviting Oona to suggest a correction." :pattern "ask ?thing about the chalk box" :after #("ask-naji")))
 :rooms [fold.id home.id] :cast {naji.id fold.id anwar.id fold.id oona.id fold.id}
 :props {chalk.id None arrow None label None fresh None cloth fold.id}
 :local {cloth (Entity "feature" "the damp wiping cloth" #("cloth") "A cloth for wiping chalk from the drawing space.") arrow (Entity "feature" "the first chalk arrow" #("arrow") "A short chalk arrow with a small head, drawn from Naji's side.") label (Entity "feature" "the blue gate label" #("label") "Words naming the blue gate beside the first arrow.") fresh (Entity "feature" "the new gate sign" #("sign") "A chalk gate picture with words naming the blue gate.")}
 :fixtures [chalk.id arrow label fresh cloth] :closed [home.id] :aliases {naji.id #("naji") anwar.id #("anwar") oona.id #("oona")}
 :answers {"how was the chalk clue changed" result-answer "what did oona read" evidence-answer "where is the drawing" space-answer} :village village))
(defclass ChalkClue [story-type]
  (defn description [self item]
    (if (and (= item cloth) (= (.get self.positions arrow) cloth))
      "The cloth holds chalk from the arrow Naji wiped away."
      (.description (super) item))))
(setv story-type ChalkClue)
(setv entry-room fold.id anchor-facts #("naji-hess-chalk-box" "naji-hess" "anwar-hess" "oona-bell" "birchfield-25-lime-fold" "lime-fold")
 walkthroughs {"finish-label" #("ask naji about the chalk clue" "ask oona about the two gate places" "check the drawing space with anwar" "draw the arrow with naji" "test the first side with naji" "test the other side with oona" "compare the readings with anwar" "agree the final test with oona" "choose the label with naji" "finish the label test with oona") "finish-fresh" #("ask naji about the chalk clue" "ask oona about the two gate places" "check the drawing space with anwar" "draw the arrow with naji" "test the first side with naji" "test the other side with oona" "compare the readings with anwar" "agree the final test with oona" "choose the new sign with naji" "finish the new sign test with oona")})
(setv optional-walkthroughs {"finish-label" #("ask naji about the chalk clue" "ask naji about the chalk box" "ask oona about the two gate places" "check the drawing space with anwar" "ask anwar about the path" "ask oona about the gate colors" "draw the arrow with naji" "ask naji about the arrow head" "test the first side with naji" "ask anwar about the first reading" "test the other side with oona" "ask oona about the arrow ends" "ask naji what he already knew" "compare the readings with anwar" "ask naji about adding words" "ask oona about a gate picture" "ask anwar about the cloth" "agree the final test with oona" "ask oona about the test order" "ask anwar about the two changes" "ask oona about another reader" "choose the label with naji" "finish the label test with oona")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
