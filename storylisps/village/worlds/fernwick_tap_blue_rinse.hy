"The Blue in the Rinse Cup"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) tap (v.fact "bracken-bothy-water-tap") bothy (v.one tap.id "building") street (v.one bothy.id "street") mara (v.one bothy.id "stewards") tom (v.fact "tom-gill") sam (v.fact "sam-flint") cup (v.fact "bracken-bothy-water-tap-rinse-cup") trace "tap-blue-trace" clear-glass "tap-clean-glass" blue-glass "tap-blue-glass" clear-sample "tap-clear-sample" blue-sample "tap-blue-sample" drain "tap-rinse-drain" tray "tap-rinse-tray" label "tap-rinse-label" note "tap-rinse-note")
(assert (= "public" (get bothy.fields "access") (get tap.fields "access")))
(assert (bothy.allowed? "manage" mara.id))
(assert (= mara.id (tom.one "parent")))
(assert (in sam.id (mara.targets "neighbor")))
(assert (= bothy.id (cup.one "owner")))
(assert (= tap.id (get (v.initial-placement cup.id) 0)))
(assert (cup.allowed? "shift" mara.id))
(defn result-answer [w] (cond (in "finish-rinse" w.story) "Mara rinsed the blue trace from the Bothy cup into the drain and returned the cup to the Water Tap." (in "finish-hold" w.story) "Mara kept the cup with its blue trace on the labeled tray for a later rinse; Tom kept the comparison note." True "The group has not chosen what to do with the rinse cup."))
(defn test-answer [w] (if (in "compare-samples" w.story) "Water collected directly in the clean glass looked clear; the same tap water became blue after touching the cup's blue trace." "The two separate samples have not yet been compared."))
(defn limit-answer [w] "The color comparison concerns these samples and the cup's visible trace. A clear appearance alone does not establish that water is safe to drink.")
(setv story-type (connected-story "The Blue in the Rinse Cup" street.id
 "At Bracken Bothy, Tom sees blue water in the rinse cup and wonders whether the water from the tap is blue. Mara remembers that the cup held a blue paint rinse. Sam offers a clean glass so they can compare water collected directly from the tap with water that has touched the cup before deciding whether to rinse it now or keep the evidence for a later check."
 "Compare the two water samples, then choose whether to rinse the cup or hold it for a later check."
 {"finish-rinse" #("finish-rinse" "Mara rinses the cup and returns it to the Water Tap.") "finish-hold" #("finish-hold" "Mara labels the cup and holds it for a later rinse.")}
 #((Beat "ask-tom" "ask-tom" tom.id
   "Tom says he saw blue water in the Bothy's rinse cup. ‘Is the water from the tap blue?’ he asks. He has not checked water in a different container. Mara says the cup was used for a blue paint rinse and asks him not to decide whether the tap itself caused the color yet."
   "Tom noticed blue water in the rinse cup but has not checked the tap separately." :pattern "ask ?thing about the blue water")
   (Beat "ask-mara" "ask-mara" mara.id
   "Mara manages Bracken Bothy and its public Water Tap. The rinse cup belongs to the Bothy; she may shift it and will return it after the work. She used the cup for a blue paint rinse, leaving a visible blue trace inside. She offers to compare it with a clean separate glass before deciding what to do."
   "Mara identified the Bothy cup and its earlier blue paint rinse." :pattern "ask ?thing about the rinse cup" :after #("ask-tom"))
   (Beat "ask-sam" "ask-sam" sam.id
   "Sam, Mara's neighbor, offers two clear glasses for this test. One will receive water directly from the tap; the other will receive water after it touches the blue trace in the rinse cup. ‘If both samples go through the same cup first, we won't know what the cup changed,’ Sam says. Tom agrees to keep the glasses apart."
   "Sam offered separate glasses for direct water and water from the rinse cup." :pattern "ask ?thing about the comparison" :after #("ask-mara"))
   (Beat "visit-tap" "visit-tap" mara.id
   "Mara, Tom and Sam enter the public Bothy and go to the Water Tap with you. Mara leaves its rinse cup at the tap and places Sam's two separate glasses on a low tray. The group keeps the way past the tap clear. The cup is not given away, and no one has used it as a drinking glass."
   "The group reached the public tap with the cup and separate test glasses." :pattern "visit the water tap with ?thing" :after #("ask-sam") :reveal #(#(mara.id tap.id) #(tom.id tap.id) #(sam.id tap.id) #(tray tap.id) #(clear-glass tray) #(blue-glass tray) #(trace cup.id) #(drain tap.id) #(label tray) #(note tom.id)))
   (Beat "check-cup" "check-cup" tom.id
   "Tom looks inside the rinse cup with Mara. A blue paint trace is visible on the inner side. Sam asks whether that alone proves what color the tap water is. Tom says no: it shows something in the cup, and they need a direct sample from the tap to compare."
   "Tom saw the blue trace in the cup without calling it a tap result." :pattern "check the cup trace with ?thing" :after #("visit-tap"))
   (Beat "check-glasses" "check-glasses" sam.id
   "Sam shows Tom the two empty, clean clear glasses. The direct glass has not touched the rinse cup. The second glass is ready to receive water from the cup after that water touches the blue trace. Mara asks Sam to keep the glasses on their own marked places so the samples do not get swapped."
   "Sam checked two separate clean glasses and kept their roles clear." :pattern "check the two glasses with ?thing" :after #("check-cup"))
   (Beat "take-direct" "take-direct" mara.id
   "Mara lets a little water from the Water Tap run directly into the first clean glass, without using the rinse cup. Tom looks through it against the light and sees no blue color in this sample. Sam leaves that glass on its marked place and does not pour it into the other sample."
   "Mara collected a direct tap sample that looked clear." :pattern "collect the direct sample with ?thing" :after #("check-glasses") :reveal #(#(clear-sample clear-glass)))
   (Beat "take-cup" "take-cup" mara.id
   "Mara puts a little tap water into the rinse cup and turns it so the water touches the visible blue trace. She pours that water into the second clear glass. It appears blue. Some blue trace remains in the cup for now. Sam keeps the direct glass separate; no one calls the cup fully rinsed yet."
   "Water touching the cup's blue trace made a separate blue sample." :pattern "collect the cup sample with ?thing" :after #("take-direct") :reveal #(#(blue-sample blue-glass)))
   (Beat "compare-samples" "compare-samples" tom.id
   "Tom compares the two glasses side by side. The water collected directly in the clean glass looked clear; the water that touched the cup's blue trace looked blue. Tom says this comparison supports the cup as the source of this sample's color. Sam agrees it is not a test of every future sample or of whether the water is safe to drink."
   "Tom compared the clear direct sample with the blue cup sample." :pattern "compare the two samples with ?thing" :after #("take-cup"))
   (Beat "compare-plans" "compare-plans" mara.id
   "Mara offers to rinse the remaining blue trace from the Bothy cup now and put the cup back at the tap. Or she can keep the cup on a labeled tray for another person to see before rinsing it later. Tom can keep a note of what they actually compared. Neither plan changes the already collected samples."
   "Mara compared rinsing now with keeping the cup labeled for a later check." :pattern "compare the cup plans with ?thing" :after #("compare-samples"))
   (Beat "choose-rinse" "choose-rinse" tom.id
   "Tom chooses to have the cup rinsed now. Mara agrees to use the tap and check the inside afterward. Sam keeps the two sample glasses apart so they remain a record of the comparison; the group will not call the cup clean until Mara actually checks it."
   "Tom chose a rinse and a check before the cup is put back." :pattern "choose to rinse the cup with ?thing" :after #("compare-plans") :group "plan")
   (Beat "rinse-cup" "rinse-cup" mara.id
   "Mara holds the Bothy rinse cup under the Water Tap and turns it so water runs across the remaining blue trace and into the drain. The visible trace comes away. She places the cup on the tray for a close check; the blue sample remains in its own glass and has not been poured back into the cup."
   "Mara rinsed the visible blue trace from the cup into the drain." :pattern "rinse the cup with ?thing" :after #("choose-rinse") :reveal #(#(trace drain) #(cup.id tray)))
   (Beat "check-rinse" "check-rinse" sam.id
   "Sam and Tom look inside the cup under the same light. They see no blue trace in this check. Mara says that is a visual observation about the trace they were following, not proof about anything they cannot see. Tom writes ‘visible blue rinsed; samples kept apart’ on his note."
   "Sam and Tom checked that the visible blue trace was gone." :pattern "check the rinsed cup with ?thing" :after #("rinse-cup") :reveal #(#(note tom.id)))
   (Beat "finish-rinse" "finish-rinse" mara.id
   "Mara returns the Bothy rinse cup to its Water Tap place. The blue material that came away went down the drain; the direct and blue samples stay in their separate glasses on the tray. Tom keeps the note, and the group leaves the public way clear."
   "The cup returned to the Water Tap after its visible blue trace was rinsed." :pattern "finish the cup rinse with ?thing" :after #("check-rinse") :group "ending" :reveal #(#(cup.id tap.id)))
   (Beat "choose-hold" "choose-hold" tom.id
   "Tom chooses to keep the cup with its remaining blue trace for another person to see. Mara agrees to set it aside at the tap with a clear label so it is not mistaken for a already rinsed cup. Sam will keep the two sample glasses separate for that later check."
   "Tom chose to hold the cup and samples for a later check." :pattern "choose to hold the cup with ?thing" :after #("compare-plans") :group "plan")
   (Beat "label-cup" "label-cup" mara.id
   "Mara moves the Bothy cup to the separate tray and puts beside it a label reading ‘blue paint trace; rinse later.’ The trace remains in the cup. She keeps the direct and blue samples in their own glasses. The label names the unfinished task rather than claiming the cup was rinsed."
   "Mara placed the still-marked cup on the tray with a rinse-later label." :pattern "label the cup for later with ?thing" :after #("choose-hold") :reveal #(#(cup.id tray) #(label tray)))
   (Beat "check-hold" "check-hold" sam.id
   "Sam checks that the cup, label, and two glasses are distinct. The blue trace is still inside the cup; the note can say the direct sample looked clear and the cup sample blue. Tom writes that account without giving a new time for the later rinse. Mara agrees to keep the labeled tray at the tap."
   "Sam checked the held cup and Tom recorded the comparison." :pattern "check the held cup with ?thing" :after #("label-cup") :reveal #(#(note tom.id)))
   (Beat "finish-hold" "finish-hold" mara.id
   "Mara leaves the cup with its blue trace on the labeled tray at the Water Tap for the later check. The two glasses remain separate, and Tom keeps the comparison note. The cup has not yet been rinsed; the label says so rather than calling it ready for another rinse."
   "The marked cup remains labeled on the tray for a later rinse." :pattern "finish the later cup check with ?thing" :after #("check-hold") :group "ending")
   (Beat "ask-bothy" "ask-bothy" mara.id
   "Mara manages the public Bracken Bothy. The Water Tap is a public place inside it, so the group can go there together. The rinse cup belongs to the Bothy and stays with its work, rather than becoming a gift to the visitor. Mara can shift it and will account for where she leaves it."
   "Mara welcomed the group to the public tap and retained the Bothy cup." :pattern "ask ?thing about the bothy" :after #("ask-mara"))
   (Beat "ask-paint" "ask-paint" mara.id
   "Mara says the cup was used for rinsing blue paint, and the visible blue trace remained afterward. That is her account of the cup's earlier use. The current comparison still matters: the group can check a direct sample and a cup sample rather than infer the color of the tap water from the cup alone."
   "Mara described the earlier paint rinse and offered a current comparison." :pattern "ask ?thing about the paint" :after #("check-cup"))
   (Beat "ask-control" "ask-control" sam.id
   "Sam says a direct sample in a clean glass gives a useful comparison for water that first touches the cup. It is not a test of a different tap or a promise about future water. Tom repeats that both samples come from this tap, but only one goes through the paint-marked cup."
   "Sam explained why the direct glass stays separate from the marked cup." :pattern "ask ?thing about the direct glass" :after #("check-glasses"))
   (Beat "ask-swap" "ask-swap" tom.id
   "Tom points to the direct glass and the cup-sample glass. Sam asks him to say which is which before looking at the colors. Tom names the marked places: direct first, cup second. They will not pour either sample into the other glass while comparing them."
   "Tom identified the sample glasses by their separate places." :pattern "ask ?thing about the glass places" :after #("check-glasses"))
   (Beat "ask-clear" "ask-clear" sam.id
   "Sam says the direct sample looks clear in this light. That supports a comparison of visible color with the blue cup sample; it does not establish anything that cannot be seen. They are using these as rinse samples and are not deciding whether anyone should drink the water."
   "Sam limited the clear appearance to visible color in the sample." :pattern "ask ?thing about the clear sample" :after #("take-direct"))
   (Beat "ask-blue" "ask-blue" tom.id
   "Tom points to the blue sample and then to the remaining blue trace in the cup. He says the water became blue after it touched that trace. Mara agrees this is what they saw in this particular sample, while the direct sample stayed separate and looked clear."
   "Tom connected the blue sample with the cup contact in this test." :pattern "ask ?thing about the blue sample" :after #("take-cup"))
   (Beat "ask-later" "ask-later" mara.id
   "Mara says a labeled cup can help another person inspect the blue trace before it is rinsed. The label must say that work is still due; otherwise someone could mistake the tray for a finished return. She will keep the cup at the Water Tap rather than give it away."
   "Mara explained why the held cup needs a rinse-later label." :pattern "ask ?thing about holding the cup" :after #("compare-plans"))
   (Beat "ask-note" "ask-note" tom.id
   "Tom wants the note to describe both samples and the chosen cup plan. Sam says it should not claim a water test beyond visible color or say the cup was rinsed if it was held. Tom agrees to write what they actually did and keep the note with him."
   "Tom agreed to record the comparison and actual cup plan." :pattern "ask ?thing about the note" :after #("compare-plans")))
 :rooms [street.id bothy.id tap.id] :cast {mara.id street.id tom.id street.id sam.id street.id}
 :props {cup.id None trace None clear-glass None blue-glass None clear-sample None blue-sample None drain None tray None label None note None}
 :local {trace (Entity "feature" "the blue paint trace" #("blue trace" "paint trace") "The visible blue material followed from the rinse cup into the drain if Mara rinses it.") clear-glass (Entity "feature" "the direct-sample glass" #("direct glass") "A clean clear glass for water taken directly from the tap.") blue-glass (Entity "feature" "the cup-sample glass" #("cup glass") "A separate clear glass for water that touched the rinse cup.") clear-sample (Entity "feature" "the direct water sample" #("direct sample") "Water collected directly in the clean glass; it looked clear in this test.") blue-sample (Entity "feature" "the blue cup sample" #("blue sample") "Water that looked blue after touching the cup's paint trace.") drain (Entity "feature" "the rinse drain" #("drain") "The drain receiving the visible blue material if the cup is rinsed.") tray (Entity "feature" "the separate test tray" #("tray") "A low tray for the two glasses and, if held, the labeled cup.") label (Entity "feature" "the rinse-later label" #("label") "A separate label for the cup if its rinse remains to do.") note (Entity "feature" "Tom's comparison note" #("note") "A note of the two observed samples and the cup plan.")}
 :fixtures [cup.id trace clear-glass blue-glass clear-sample blue-sample drain tray label note] :open-holders {cup.id "in" clear-glass "in" blue-glass "in" drain "in" tray "on"} :aliases {mara.id #("mara") tom.id #("tom") sam.id #("sam")}
 :answers {"what happened to the rinse cup" result-answer "what did the two samples show" test-answer "what does the color test prove" limit-answer} :village v))
(setv entry-room street.id anchor-facts #("bracken-bothy-water-tap" "bracken-bothy-water-tap-rinse-cup" "bracken-bothy" "school-brae" "mara-gill" "tom-gill" "sam-flint")
 walkthroughs {"finish-rinse" #("ask tom about the blue water" "ask mara about the rinse cup" "ask sam about the comparison" "visit the water tap with mara" "go to bracken bothy" "go to water tap" "check the cup trace with tom" "check the two glasses with sam" "collect the direct sample with mara" "collect the cup sample with mara" "compare the two samples with tom" "compare the cup plans with mara" "choose to rinse the cup with tom" "rinse the cup with mara" "check the rinsed cup with sam" "finish the cup rinse with mara") "finish-hold" #("ask tom about the blue water" "ask mara about the rinse cup" "ask sam about the comparison" "visit the water tap with mara" "go to bracken bothy" "go to water tap" "check the cup trace with tom" "check the two glasses with sam" "collect the direct sample with mara" "collect the cup sample with mara" "compare the two samples with tom" "compare the cup plans with mara" "choose to hold the cup with tom" "label the cup for later with mara" "check the held cup with sam" "finish the later cup check with mara")})
(setv optional-walkthroughs {"finish-rinse" #("ask tom about the blue water" "ask mara about the rinse cup" "ask mara about the bothy" "ask sam about the comparison" "visit the water tap with mara" "go to bracken bothy" "go to water tap" "check the cup trace with tom" "ask mara about the paint" "check the two glasses with sam" "ask sam about the direct glass" "ask tom about the glass places" "collect the direct sample with mara" "ask sam about the clear sample" "collect the cup sample with mara" "ask tom about the blue sample" "compare the two samples with tom" "compare the cup plans with mara" "ask mara about holding the cup" "ask tom about the note" "choose to rinse the cup with tom" "rinse the cup with mara" "check the rinsed cup with sam" "finish the cup rinse with mara")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
