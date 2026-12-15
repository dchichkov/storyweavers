"Basil Chooses a Place"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) basil (v.fact "birchfield-basil") iona (v.one basil.id "owner") home (v.one basil.id "home") road (v.one home.id "street") brush (v.fact "birchfield-basil-brush") lee (v.fact "lee-bell") oona (v.fact "oona-bell") pen "basil-visit-pen" carrier "basil-visit-carrier" mat "basil-near-mat" box "basil-quiet-box" rest "basil-rest-place" note "basil-choice-note")
(assert (= "cat" (get basil.fields "species")))
(assert (= iona.id (brush.one "owner")))
(assert (= basil.id (brush.one "used-with")))
(assert (= home.id (get (v.initial-placement brush.id) 0)))
(assert (brush.allowed? "shift" iona.id))
(assert (in lee.id (iona.targets "child")))
(assert (in oona.id (iona.targets "child")))
(defn choice-answer [w] (cond (in "finish-near" w.story) "Basil came to the near mat, accepted a brief brush from Iona, and stayed near her." (in "finish-quiet" w.story) "Basil went into the quiet box; Iona left the brush aside and let Basil rest." True "Basil has not yet settled in either place."))
(defn brush-answer [w] (cond (in "finish-near" w.story) "Iona used Basil's own brush briefly when Basil approached, then put it away in the carrier." (in "finish-quiet" w.story) "Iona left Basil's brush in the carrier; she did not brush Basil in the box." True "Iona has not yet used the brush for this visit."))
(defn limit-answer [w] "Basil's movements show what happened during this visit. They do not prove what Basil will choose at another time.")
(setv story-type (connected-story "Basil Chooses a Place" road.id
 "Iona has brought her cat Basil outside in a carrier for a short visit on public Birch Walk. She sets a small closed pen beside her so Basil has room to move safely. Lee wants to show Basil a soft mat; Oona thinks a quiet box may be welcome. Iona wants Basil to be able to approach or rest, and will watch before offering the cat's brush."
 "Help the family prepare the two places and choose how to have the visit."
 {"finish-near" #("finish-near" "Basil approaches the near mat and Iona offers a brief brush.") "finish-quiet" #("finish-quiet" "Basil enters the quiet box and the family leaves the cat to rest.")}
 #((Beat "ask-iona" "ask-iona" iona.id
  "Iona shows Basil, her young cat, in the carrier beside the public walk. ‘We can have a short visit here without taking you into our family home,’ she says. She has a small closed pen ready and Basil's own brush in the carrier. The family will let the cat move at its own pace, and Iona will handle the brush herself."
  "Iona brought Basil outside and offered a short public visit." :pattern "ask ?thing about basil")
 (Beat "ask-lee" "ask-lee" lee.id
  "Lee has a soft mat to place near Iona inside the pen. He hopes Basil may come over where Iona can see the cat's face and offer a little attention. He agrees that putting down a mat is an invitation, not a promise that Basil will sit on it. He will keep his hands still until Iona has watched Basil."
  "Lee proposed a near mat without making Basil approach." :pattern "ask ?thing about the mat" :after #("ask-iona"))
 (Beat "ask-oona" "ask-oona" oona.id
  "Oona offers a low open box for a quieter place at the far side of the pen. Basil can go in and come out without anyone closing the opening. ‘If Basil goes in, I don't want us reaching inside,’ she says. Iona agrees; the box is a choice for the cat, not a hiding place the children will empty."
  "Oona proposed an open quiet box that Basil can leave." :pattern "ask ?thing about the box" :after #("ask-lee"))
 (Beat "set-pen" "set-pen" iona.id
  "Iona sets the small closed pen beside the walk and checks that the door is closed. She puts the carrier inside, its opening facing into the pen, with the brush still inside the carrier. Lee places the mat near Iona; Oona puts the open box at the farther side. The passing way remains clear and no one enters the private house."
  "Iona prepared a closed pen with a carrier, near mat, and open quiet box." :pattern "set the pen with ?thing" :after #("ask-oona") :reveal #(#(pen road.id) #(carrier pen) #(mat pen) #(box pen) #(rest pen) #(basil.id carrier) #(brush.id carrier) #(note road.id)))
 (Beat "check-places" "check-places" lee.id
  "Lee points to the near mat and Oona points to the quiet box. The two are inside the same pen, with an open space between them. The box opening is clear; the mat has room for Basil to step away. Iona checks that the carrier opening will lead inside the pen, then waits before letting Basil out."
  "Lee and Oona checked both distinct places inside the pen." :pattern "check the places with ?thing" :after #("set-pen"))
 (Beat "open-carrier" "open-carrier" iona.id
  "Iona opens the carrier into the closed pen and waits. Basil steps out onto the open middle place, sniffs the mat, then turns toward the box without entering it. Lee stays still. Oona notices that Basil can move away from either place; nobody picks the cat up to make the first choice."
  "Basil stepped from the carrier into the open middle of the pen." :pattern "open the carrier with ?thing" :after #("check-places") :reveal #(#(basil.id rest)))
 (Beat "watch-basil" "watch-basil" oona.id
  "Oona watches from outside the pen. Basil pauses in the middle, looks toward the quiet box and then toward Iona. ‘Both places are still available,’ Oona says. Lee agrees not to follow the cat's nose with his hand. Iona says the group can now decide whether to sit quietly by the near mat or give the box more space."
  "Oona observed Basil pause between the two available places." :pattern "watch basil with ?thing" :after #("open-carrier"))
 (Beat "agree-choice" "agree-choice" iona.id
  "Iona asks the children to treat Basil's movement as the answer. They may sit quietly and see whether Basil comes to Iona near the mat, or give the box space and see whether Basil enters it. If Basil does not approach, Iona will not reach into the box with the brush. Both children agree to let the cat leave either place."
  "Iona agreed to follow Basil's movement and keep both ways out clear." :pattern "agree the visit with ?thing" :after #("watch-basil"))
 (Beat "compare-visits" "compare-visits" lee.id
  "Lee names the two ways to continue. Sitting by the mat gives Basil a chance to approach Iona and, if Basil stays, Iona may offer a brief brush. Giving the box space leaves Basil undisturbed if the cat goes inside, and the brush remains in the carrier. Both plans start with the same two available places; neither makes Basil take a particular one."
  "Lee compared a quiet near invitation with space for the box." :pattern "compare the visits with ?thing" :after #("agree-choice"))
 (Beat "choose-near" "choose-near" lee.id
  "Lee chooses to sit quietly by Iona near the mat. Oona stays back from the box and keeps the opening clear. Iona holds her empty hand still beside the mat; Basil can approach or stay away. The brush remains in the carrier while the family waits to see what the cat actually does."
  "Lee chose the quiet near invitation while leaving the box available." :pattern "choose the near visit with ?thing" :after #("compare-visits") :group "choice")
 (Beat "basil-approaches" "basil-approaches" iona.id
  "Basil walks from the middle to the near mat, sniffs Iona's still hand, and remains there. Iona tells Lee what she sees instead of claiming Basil has agreed to a long visit. The box is still open at the other side. She asks everyone to stay quiet while she offers the brush for one brief pass."
  "Basil voluntarily approached Iona on the near mat." :pattern "watch the near mat with ?thing" :after #("choose-near") :reveal #(#(basil.id mat)))
 (Beat "brush-near" "brush-near" iona.id
  "Iona takes Basil's own brush from the carrier and offers it near the cat. Basil stays on the mat as Iona makes one gentle pass, then turns its head toward her hand. Iona stops and puts the brush back in the carrier. Lee says he saw one pass, not an entire grooming session. Basil remains free to move."
  "Iona made one gentle brush pass after Basil approached, then returned the brush." :pattern "offer the brush with ?thing" :after #("basil-approaches"))
 (Beat "finish-near" "finish-near" iona.id
  "Basil remains on the near mat beside Iona. The cat's brush is back in the carrier, and the quiet box remains open on the far side. Iona writes on the small note that Basil came near and accepted one pass today. She does not write that Basil must choose the same place next time."
  "Basil stayed on the near mat after one gentle brush pass." :pattern "finish the near visit with ?thing" :after #("brush-near") :group "ending")
 (Beat "choose-quiet" "choose-quiet" oona.id
  "Oona chooses to give the quiet box more space. The family steps back from its opening, leaving the near mat available too. The brush stays in the carrier. Iona watches Basil rather than carrying the cat into the box; Lee agrees that a quiet visit can be complete without touching Basil."
  "Oona chose to give the open box space without moving Basil." :pattern "choose the quiet visit with ?thing" :after #("compare-visits") :group "choice")
 (Beat "basil-enters" "basil-enters" iona.id
  "Basil walks across the pen and enters the open box, then settles just inside. Iona points out that the opening remains clear and the cat can leave. Lee sees only the part of Basil visible at the entrance; he does not reach inside to check the rest. Nobody closes the box or takes out the brush."
  "Basil voluntarily entered the quiet box and settled inside." :pattern "watch the quiet box with ?thing" :after #("choose-quiet") :reveal #(#(basil.id box)))
 (Beat "leave-space" "leave-space" oona.id
  "Oona moves her own chair back a little and asks Lee to leave the box entrance clear. He agrees and keeps his hands outside the pen. Iona watches from beside the near mat. Basil remains in the box during this short check, with a clear way out to the middle of the pen."
  "Oona kept the box entrance clear while Basil rested inside." :pattern "leave the box clear with ?thing" :after #("basil-enters"))
 (Beat "finish-quiet" "finish-quiet" iona.id
  "Basil rests in the open box. The near mat remains empty and the cat's brush stays in the carrier. Iona writes that Basil entered the box during this visit and the family gave the cat space. She leaves the opening clear and does not claim a brush happened or predict the next visit."
  "Basil rested in the quiet box while the brush stayed in the carrier." :pattern "finish the quiet visit with ?thing" :after #("leave-space") :group "ending")
 (Beat "ask-home" "ask-home" iona.id
  "Iona says the family home is on Birch Walk, but the visitor can meet Basil here on the public walk. She brought the carrier and brush out herself. The small pen keeps the visit separate from the public passing way and the visitor does not need to enter the home."
  "Iona kept the visit public and brought Basil's things outside herself." :pattern "ask ?thing about the home" :after #("ask-iona"))
 (Beat "ask-brush" "ask-brush" iona.id
  "Iona shows Basil's brush in the carrier. It is hers and is kept at the family home when not in use. She brought it for Basil, but bringing it does not mean it must be used. Only Iona will handle it during this visit, and she will not brush a cat that has gone into the quiet box."
  "Iona retained Basil's brush and explained that its use depends on the visit." :pattern "ask ?thing about the brush" :after #("set-pen"))
 (Beat "ask-exit" "ask-exit" oona.id
  "Oona points to the open side of the box and the space leading back to the middle. She can see that nothing blocks Basil's way out. She will not move the box around the cat or put her hand inside to make Basil leave. The family can observe from outside instead."
  "Oona checked the box opening and Basil's path back to the middle." :pattern "ask ?thing about the exit" :after #("check-places"))
 (Beat "ask-middle" "ask-middle" lee.id
  "Lee says Basil paused in the middle after coming out of the carrier. A look toward a place is not the same as entering it, and Lee will not write a choice before it happens. The family can keep both places open while they settle on how much space to give the cat."
  "Lee distinguished Basil looking toward a place from choosing it." :pattern "ask ?thing about the middle" :after #("watch-basil"))
 (Beat "ask-next" "ask-next" iona.id
  "Iona says Basil may choose differently another day. The note can help the children remember what they saw today, but cannot promise that a mat or a box will always be preferred. She asks Lee to name actions rather than decide what Basil feels."
  "Iona limited the visit note to today's observed actions." :pattern "ask ?thing about next time" :after #("compare-visits")))
 :rooms [road.id home.id] :cast {iona.id road.id lee.id road.id oona.id road.id basil.id home.id} :props {brush.id None pen None carrier None mat None box None rest None note None}
 :local {pen (Entity "feature" "Iona's visit pen" #("pen") "A small closed pen with two available places for Basil.") carrier (Entity "feature" "Basil's carrier" #("carrier") "A carrier opening into the closed pen.") mat (Entity "feature" "the near mat" #("mat") "Lee's soft mat near Iona.") box (Entity "feature" "the quiet box" #("box") "Oona's open box with a clear exit.") rest (Entity "feature" "the middle place" #("middle") "An open place between the mat and the box.") note (Entity "feature" "Iona's visit note" #("note") "A note for what Basil actually does during this visit.")}
 :fixtures [brush.id pen carrier mat box rest note] :closed [home.id] :open-holders {pen "in" carrier "in" mat "on" box "in" rest "on"} :aliases {iona.id #("iona") basil.id #("basil") lee.id #("lee") oona.id #("oona")}
 :answers {"where did basil settle" choice-answer "what happened to basils brush" brush-answer "what does the visit prove" limit-answer} :village v))
(defclass BasilPlaces [story-type]
 (defn description [self item]
  (if (= item note)
   (cond (in "finish-near" self.story) "Iona's note says Basil came to the near mat and stayed for one brush pass."
         (in "finish-quiet" self.story) "Iona's note says Basil entered the quiet box and the family gave the cat space; the brush stayed in the carrier."
         True "Iona's note is ready for the movements the family sees.")
   (.description (super) item))))
(setv story-type BasilPlaces entry-room road.id anchor-facts #("birchfield-basil" "birchfield-basil-brush" "birchfield-21-birch-walk" "birch-walk" "iona-bell" "lee-bell" "oona-bell")
 walkthroughs {"finish-near" #("ask iona about basil" "ask lee about the mat" "ask oona about the box" "set the pen with iona" "check the places with lee" "open the carrier with iona" "watch basil with oona" "agree the visit with iona" "compare the visits with lee" "choose the near visit with lee" "watch the near mat with iona" "offer the brush with iona" "finish the near visit with iona")
 "finish-quiet" #("ask iona about basil" "ask lee about the mat" "ask oona about the box" "set the pen with iona" "check the places with lee" "open the carrier with iona" "watch basil with oona" "agree the visit with iona" "compare the visits with lee" "choose the quiet visit with oona" "watch the quiet box with iona" "leave the box clear with oona" "finish the quiet visit with iona")})
(setv optional-walkthroughs {"finish-quiet" #("ask iona about basil" "ask iona about the home" "ask lee about the mat" "ask oona about the box" "set the pen with iona" "ask iona about the brush" "check the places with lee" "ask oona about the exit" "open the carrier with iona" "watch basil with oona" "ask lee about the middle" "agree the visit with iona" "compare the visits with lee" "ask iona about next time" "choose the quiet visit with oona" "watch the quiet box with iona" "leave the box clear with oona" "finish the quiet visit with iona")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
