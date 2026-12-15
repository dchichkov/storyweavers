"The Forked Stem"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) twig (v.fact "fernwick-twig") hal (v.one twig.id "owner") home (v.one twig.id "home") street (v.one home.id "street") ivy (v.fact "ivy-amin") lena (v.fact "lena-amin") basket (v.fact "fernwick-twig-hay-basket") a "twig-hay-first" b "twig-hay-second" c "twig-hay-third" fork "twig-hay-forked" under "twig-basket-under" dish "twig-fork-dish" bin "twig-hay-bin" window "twig-view-window" note "twig-hay-note" cover "twig-dish-cover")
(assert (= "rabbit" (get twig.fields "species")))
(assert (= hal.id (ivy.one "parent") (lena.one "parent")))
(assert (= home.id (ivy.one "home") (lena.one "home")))
(assert (= "family" (get home.fields "access")))
(assert (= hal.id (basket.one "owner")))
(assert (= twig.id (basket.one "used-with")))
(assert (= home.id (get (v.initial-placement basket.id) 0)))
(assert (basket.allowed? "shift" hal.id))
(defn result-answer [w] (cond (in "finish-save" w.story) "Hal and Lena kept the forked stem in a covered dish as a record of where it was found; Twig and the basket stayed at home." (in "finish-clear" w.story) "Hal put the found stem into the separate bin; Lena kept the note of where it was found." True "The group has not chosen what to do with the found stem."))
(defn evidence-answer [w] (if (in "compare-fork" w.story) "The stem found under the basket has the same forked end Hal noticed earlier. It shows this stem was outside the basket, not whether Twig ate anything else." "The group has not compared the found stem with Hal's earlier observation."))
(defn access-answer [w] "Twig and Hal's hay basket remain at the family home. The visitor stays on the public street while Hal checks inside.")
(setv story-type (connected-story "The Forked Stem" street.id
 "Outside their family home, Ivy notices three stems visible in Twig's hay basket. Hal remembers seeing four earlier, including one with a forked end. Ivy thinks Twig must have eaten the missing one. Lena asks whether they know that, and Hal offers to check around the basket while the children and visitor stay outside."
 "Compare the earlier observation with what Hal finds, then choose what to do with the found stem."
 {"finish-save" #("finish-save" "Lena keeps the found stem in a covered dish as a record.") "finish-clear" #("finish-clear" "Hal puts the found stem in the bin and Lena keeps a note.")}
 #((Beat "ask-ivy" "ask-ivy" ivy.id
   "Ivy points through the window toward Twig's hay basket. She can see three stems and says, ‘Twig ate the other one!’ Lena asks whether she saw Twig eat. Ivy shakes her head; she only noticed that there seem to be fewer. Twig stays inside the family home, and no one asks the visitor to enter."
   "Ivy noticed three visible stems but did not see Twig eat one." :pattern "ask ?thing about twigs hay" :reveal #(#(twig.id home.id) #(a basket.id) #(b basket.id) #(c basket.id) #(fork under) #(under home.id) #(bin home.id) #(window street.id) #(dish street.id) #(cover street.id) #(note street.id)))
   (Beat "ask-hal" "ask-hal" hal.id
   "Hal owns Twig and the hay basket, which are kept at the family home. He says that earlier he noticed four large stems in the basket, one with a forked end. Now three are visible from the window. He did not watch the basket the whole time and cannot say what happened in between."
   "Hal remembered four stems earlier but did not watch the basket the whole time." :pattern "ask ?thing about the earlier stems" :after #("ask-ivy"))
   (Beat "ask-lena" "ask-lena" lena.id
   "Lena says fewer visible stems could have more than one explanation. Twig might have eaten one, or one might be out of sight. She asks Hal to check around the basket before they choose words for the note. Hal agrees to look himself; the visitor and children will wait on the public side."
   "Lena asked for a check before deciding why one stem is not visible." :pattern "ask ?thing about the missing stem" :after #("ask-hal"))
   (Beat "check-window" "check-window" hal.id
   "Hal stands with Ivy and Lena at the window. They point to the three stems visible now in the basket. The window view does not show the area underneath it. Twig remains inside, and Hal says no one should move the rabbit or the basket merely by guessing where the fourth stem went."
   "The window shows three stems in the basket but not the space underneath." :pattern "check the window view with ?thing" :after #("ask-lena"))
   (Beat "check-earlier" "check-earlier" lena.id
   "Lena asks Hal to repeat the earlier detail. He says he saw four large stems, including one with a forked end, before leaving the room. The children did not make that earlier observation themselves. Hal says his memory is useful for a comparison, but it does not record what Twig did while no one watched."
   "Lena recorded Hal's earlier report and its limit." :pattern "check the earlier report with ?thing" :after #("check-window"))
   (Beat "compare-ideas" "compare-ideas" ivy.id
   "Ivy points to Twig and then under the basket in Hal's drawing of the room. Hal says they do not yet know which idea fits: a stem might have been eaten, or might be hidden from the window. Ivy agrees to wait while Hal looks underneath. The three visible stems remain in the basket."
   "Ivy considered two possible places for the missing stem without choosing one yet." :pattern "compare the two ideas with ?thing" :after #("check-earlier"))
   (Beat "check-under" "check-under" hal.id
   "Hal goes inside and carefully lifts his own basket just enough to check underneath. He finds a loose stem with a forked end there. He returns the basket to its place with the three visible stems still inside, and brings the found stem outside in a separate clear dish. Twig stays at home and is not picked up."
   "Hal found a forked stem under the basket and brought it out in a separate dish." :pattern "check under the basket with ?thing" :after #("compare-ideas") :reveal #(#(fork dish)))
   (Beat "compare-fork" "compare-fork" lena.id
   "Lena looks at the forked end in the dish while Hal repeats what he noticed earlier. The visible fork matches that detail. Ivy says, ‘It was under there,’ and stops saying she saw Twig eat it. Hal agrees that this stem was found outside the basket; the check does not establish whether Twig ate any other hay."
   "The found stem matched Hal's earlier fork detail without proving Twig ate nothing else." :pattern "compare the forked end with ?thing" :after #("check-under"))
   (Beat "compare-plans" "compare-plans" hal.id
   "Hal offers two plans for the found stem. Lena can keep it in the separate covered dish as a short record for the family, while Hal keeps the basket at home. Or Hal can put the fallen stem into the separate bin and Lena can keep a written note. Neither plan puts the floor stem back into Twig's basket."
   "Hal compared keeping the found stem as a record with clearing it to the bin." :pattern "compare the stem plans with ?thing" :after #("compare-fork"))
   (Beat "choose-save" "choose-save" lena.id
   "Lena chooses to keep the found stem in the separate dish for a short family record. Ivy wants to show the forked end when they discuss what they saw. Hal agrees, provided the dish stays separate from Twig's hay basket and the note does not claim to describe Twig's whole meal."
   "Lena chose to keep the found stem separately as a limited record." :pattern "choose the stem record with ?thing" :after #("compare-plans") :group "plan")
   (Beat "cover-dish" "cover-dish" hal.id
   "Hal puts the clear cover on the separate dish with the forked stem inside. Lena can still see its end through the cover. The dish is on the public-side work place, not inside Twig's basket. Hal asks Lena to carry it by the dish rather than touch the loose stem."
   "Hal covered the separate dish while keeping the forked end visible." :pattern "cover the stem dish with ?thing" :after #("choose-save") :reveal #(#(cover dish)))
   (Beat "write-save" "write-save" lena.id
   "Lena writes ‘forked stem found under basket’ on the note. She adds that Hal saw four stems earlier, but nobody watched what Twig did between the two looks. Ivy points at the fork in the dish. The note does not say that Twig never ate any hay."
   "Lena recorded where the forked stem was found and left the unseen interval open." :pattern "write the stem record with ?thing" :after #("cover-dish") :reveal #(#(note lena.id)))
   (Beat "finish-save" "finish-save" lena.id
   "Lena keeps the covered dish and the note to show the family. Hal leaves Twig and the hay basket at home, with the three visible stems still in the basket. The found forked stem remains separate in the dish. Ivy now says Hal found it under the basket, rather than saying she saw Twig eat it."
   "Lena keeps the separate covered dish and the observation note." :pattern "finish the stem record with ?thing" :after #("write-save") :group "ending" :reveal #(#(dish lena.id)))
   (Beat "choose-clear" "choose-clear" lena.id
   "Lena chooses to keep a written note and let Hal clear the found stem away. Ivy agrees that they can remember the fork and where it was found without keeping the loose stem. Hal will put it into the separate bin, not back into Twig's hay basket."
   "Lena chose a written record while Hal clears the found stem." :pattern "choose to clear the stem with ?thing" :after #("compare-plans") :group "plan")
   (Beat "write-clear" "write-clear" lena.id
   "Lena writes ‘forked stem found under basket’ on the note. Hal checks that she has not written ‘Twig ate none’ or claimed anyone watched the whole interval. Ivy repeats that the found stem was under the basket. Lena keeps the note while Hal takes the dish."
   "Lena recorded the finding without claiming what happened during the unseen interval." :pattern "write the finding with ?thing" :after #("choose-clear") :reveal #(#(note lena.id) #(dish hal.id)))
   (Beat "clear-stem" "clear-stem" hal.id
   "Hal carries the dish inside and puts the found stem into the separate bin. He does not put it back into Twig's basket. He returns outside with the empty dish and tells Ivy and Lena what he did. The three visible stems remain in the basket at home."
   "Hal placed the found stem in the separate bin and returned the empty dish." :pattern "clear the found stem with ?thing" :after #("write-clear") :reveal #(#(fork bin) #(dish street.id)))
   (Beat "finish-clear" "finish-clear" lena.id
   "Lena keeps the written note and Hal keeps the empty dish. The found forked stem is in the separate bin, not in Twig's basket. Ivy says the window count alone did not show that she had seen Twig eat the missing stem. The visitor has remained outside the family home."
   "The found stem is in the bin and Lena keeps the observation note." :pattern "finish the cleared stem plan with ?thing" :after #("clear-stem") :group "ending" :reveal #(#(dish hal.id)))
   (Beat "ask-home" "ask-home" hal.id
   "Hal and the children live at this family home; Twig and the basket stay there. The visitor can look from the public street but is not invited inside. Hal can check his own basket and bring a separate finding outside without moving the rabbit or opening the home to visitors."
   "Hal kept the visitor outside while offering an owner check inside." :pattern "ask ?thing about the home" :after #("ask-hal"))
   (Beat "ask-basket" "ask-basket" hal.id
   "The hay basket belongs to Hal and is used with Twig. Hal may shift it and will return it to its place after looking underneath. Ivy and Lena can watch from outside and ask questions; neither needs to take the basket or reach toward Twig."
   "Hal retained responsibility for Twig's basket and its position." :pattern "ask ?thing about the basket" :after #("ask-hal"))
   (Beat "ask-count" "ask-count" ivy.id
   "Ivy points to the three large stems she can see now. Lena counts them with her. Hal says a count from the window is a count of what is visible from that place, not a count of every bit of hay in the room. They have not looked under the basket yet."
   "Ivy and Lena counted only the three stems visible from the window." :pattern "ask ?thing about the three stems" :after #("check-window"))
   (Beat "ask-memory" "ask-memory" hal.id
   "Hal says he noticed the forked end because it looked different from the other three large stems in that look. He did not make a mark on any hay or watch the basket afterward. A later matching fork is useful evidence about the found stem, but does not give a complete account of the unseen time."
   "Hal described his earlier fork observation without claiming continuous watching." :pattern "ask ?thing about the fork" :after #("check-earlier"))
   (Beat "ask-twig" "ask-twig" ivy.id
   "Ivy says she likes Twig and does not want to blame the rabbit for something she did not see. Hal says animals can move and eat, but in this case the group needs to check the missing stem rather than decide from a lower visible count. Twig stays in its own home throughout."
   "Ivy agreed not to claim she saw Twig eat the missing stem." :pattern "ask ?thing about twig" :after #("compare-ideas"))
   (Beat "ask-fork" "ask-fork" lena.id
   "Lena points to the forked end in Hal's clear dish. It matches the detail in his earlier report. She says the finding explains where this particular stem was found, while the earlier count and window view do not establish what every other stem did. Hal agrees with her limited account."
   "Lena limited the fork match to the found stem." :pattern "ask ?thing about the found stem" :after #("compare-fork"))
   (Beat "ask-dish" "ask-dish" hal.id
   "Hal says the clear dish is separate from the hay basket. If Lena keeps the found stem as a record, the cover will keep it in that dish for the short family discussion. If they clear it instead, Hal will put the stem in a separate bin and bring the empty dish back."
   "Hal explained the separate dish and its two possible uses." :pattern "ask ?thing about the dish" :after #("compare-plans"))
   (Beat "ask-note" "ask-note" lena.id
   "Lena wants the note to name what Hal actually found and where. She will not turn a missing interval into a story about what Twig ate. The family can keep a clear account whether the stem stays in a covered dish or goes into the separate bin."
   "Lena planned a note that distinguishes the finding from the unseen interval." :pattern "ask ?thing about the note" :after #("compare-plans")))
 :rooms [street.id home.id] :cast {hal.id street.id ivy.id street.id lena.id street.id twig.id home.id}
 :props {basket.id None a None b None c None fork None under None dish None bin None window None note None cover None}
 :local {a (Entity "feature" "the first visible hay stem" #("first stem") "One of the three large stems visible in Twig's basket.") b (Entity "feature" "the second visible hay stem" #("second stem") "One of the three large stems visible in Twig's basket.") c (Entity "feature" "the third visible hay stem" #("third stem") "One of the three large stems visible in Twig's basket.") fork (Entity "feature" "the forked hay stem" #("forked stem") "The stem with a forked end found by Hal under the basket.") under (Entity "feature" "the space under the basket" #("under basket") "The space below Hal's basket that the window cannot show.") dish (Entity "feature" "the separate clear dish" #("dish") "A clear dish for the found stem, separate from Twig's basket.") bin (Entity "feature" "the separate hay bin" #("bin") "A separate bin for the found stem if Hal clears it away.") window (Entity "feature" "the public-side window" #("window") "A view from the street of the basket, but not the area underneath it.") note (Entity "feature" "Lena's observation note" #("note") "A note of where Hal found the forked stem and what remains unknown.") cover (Entity "feature" "the clear dish cover" #("cover") "A cover for the separate clear dish.")}
 :fixtures [basket.id a b c fork under dish bin window note cover] :closed [home.id] :open-holders {basket.id "in" dish "in" bin "in"} :aliases {hal.id #("hal") ivy.id #("ivy") lena.id #("lena") twig.id #("twig")}
 :answers {"what happened to the forked stem" result-answer "what did the forked stem show" evidence-answer "where are twig and the hay basket" access-answer} :village v))
(setv entry-room street.id anchor-facts #("fernwick-twig" "fernwick-twig-hay-basket" "fernwick-21-fern-road" "fern-road" "hal-amin" "ivy-amin" "lena-amin")
 walkthroughs {"finish-save" #("ask ivy about twigs hay" "ask hal about the earlier stems" "ask lena about the missing stem" "check the window view with hal" "check the earlier report with lena" "compare the two ideas with ivy" "check under the basket with hal" "compare the forked end with lena" "compare the stem plans with hal" "choose the stem record with lena" "cover the stem dish with hal" "write the stem record with lena" "finish the stem record with lena") "finish-clear" #("ask ivy about twigs hay" "ask hal about the earlier stems" "ask lena about the missing stem" "check the window view with hal" "check the earlier report with lena" "compare the two ideas with ivy" "check under the basket with hal" "compare the forked end with lena" "compare the stem plans with hal" "choose to clear the stem with lena" "write the finding with lena" "clear the found stem with hal" "finish the cleared stem plan with lena")})
(setv optional-walkthroughs {"finish-save" #("ask ivy about twigs hay" "ask hal about the earlier stems" "ask hal about the home" "ask hal about the basket" "ask lena about the missing stem" "check the window view with hal" "ask ivy about the three stems" "check the earlier report with lena" "ask hal about the fork" "compare the two ideas with ivy" "ask ivy about twig" "check under the basket with hal" "compare the forked end with lena" "ask lena about the found stem" "compare the stem plans with hal" "ask hal about the dish" "ask lena about the note" "choose the stem record with lena" "cover the stem dish with hal" "write the stem record with lena" "finish the stem record with lena")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
