"Two Measures in Different Cups"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) place (v.fact "stone-arch-florist-water-pails") shop (v.one place.id "building") street (v.one shop.id "street") em (v.one shop.id "stewards") ivo (v.fact "ivo-daw") marker (v.fact "stone-arch-florist-water-pails-location-marker") narrow "pail-narrow-cup" wide "pail-wide-cup" cup "pail-measure-cup" first "pail-first-display" second "pail-second-display" source "pail-water-source" a "pail-water-a" b "pail-water-b" c "pail-water-c" d "pail-water-d" flower-a "pail-flower-a" flower-b "pail-flower-b" flower-c "pail-flower-c" flower-d "pail-flower-d" note "pail-water-note")
(assert (= "public" (get shop.fields "access") (get place.fields "access")))
(assert (shop.allowed? "manage" em.id))
(assert (= em.id (ivo.one "parent")))
(assert (= place.id (get (v.initial-placement marker.id) 0)))
(defn result-answer [w] (cond (in "finish-two" w.story) "The first and second display pails each have two measures of water." (in "finish-one" w.story) "The first display pail has all four measures; the second display pail remains empty." True "The water has not been placed in the final display pails."))
(defn measure-answer [w] (if (in "check-count" w.story) "Two equal measures went into each differently shaped cup; the narrow cup's higher level did not mean it held more." "The equal pours have not yet been checked."))
(defn limit-answer [w] "The count concerns these measures, with no spill in this test. Height alone does not establish equal amounts in differently shaped cups.")
(setv story-type (connected-story "Two Measures in Different Cups" street.id
 "Em and Ivo are preparing water for displays at Stone Arch Florist. Ivo sees a high level in a narrow cup and a lower level in a wide one, and thinks the narrow cup must contain more. Em asks him to check how much actually went into each before they decide whether to fill one display pail or share the water between two."
 "Measure the water, compare the two levels, and choose the display arrangement."
 {"finish-two" #("finish-two" "Two display pails each receive two measures.") "finish-one" #("finish-one" "One display pail receives all four measures.")}
 #((Beat "ask-em" "ask-em" em.id
   "Em manages Stone Arch Florist. She has a small measured amount of water ready for two possible displays, and Ivo has brought a narrow and a wide clear cup. ‘The cups are different shapes,’ she says. ‘Before we decide what the levels mean, let's count equal pours.’ The visitor is welcome at the public Water Pails place inside the shop."
   "Em offered a measured water comparison at the public florist." :pattern "ask ?thing about the water" :reveal #(#(source em.id) #(cup em.id) #(narrow ivo.id) #(wide ivo.id) #(note ivo.id)))
   (Beat "ask-ivo" "ask-ivo" ivo.id
   "Ivo thinks a higher water level means more water. Em says that might be true in two matching cups, but these cups do not match. Ivo wants to see the comparison rather than accept an answer. He agrees to use the same small measure for every pour and to notice if any water is lost."
   "Ivo offered a prediction and agreed to compare equal measures." :pattern "ask ?thing about the cups" :after #("ask-em"))
   (Beat "agree-plan" "agree-plan" em.id
   "Em says both displays can wait until they choose. Two equal portions would let each pail hold some water; all four measures in one pail would support a single display while the second remains empty. Neither choice changes what was measured. Em will not treat the height of a level in a different-shaped cup as the amount."
   "Em compared a one-display arrangement with equal water for two displays." :pattern "agree the water plan with ?thing" :after #("ask-ivo"))
   (Beat "visit" "visit" em.id
   "Em and Ivo enter the public florist and go to Water Pails with you. Em puts the four measured portions beside the two empty clear cups. The narrow cup is taller and the wide cup has a wider bottom. She also brings two separate empty display pails. The shop marker stays at Water Pails and is not one of their cups."
   "Em prepared four portions, differently shaped cups, and two empty display pails." :pattern "visit the water pails with ?thing" :after #("agree-plan") :reveal #(#(em.id place.id) #(ivo.id place.id) #(source place.id) #(cup place.id) #(narrow place.id) #(wide place.id) #(first place.id) #(second place.id) #(a source) #(b source) #(c source) #(d source) #(flower-a place.id) #(flower-b place.id) #(flower-c place.id) #(flower-d place.id)))
   (Beat "check-empty" "check-empty" ivo.id
   "Ivo looks into both clear cups. They are empty before the test. He checks the measuring cup too: it has one marked filling level, and Em agrees to use that same level each time. The water portions are separate from the florist's location marker and from the two empty display pails."
   "Ivo checked both cups were empty and identified one repeatable measure." :pattern "check the empty cups with ?thing" :after #("visit"))
   (Beat "fill-narrow" "fill-narrow" ivo.id
   "Ivo uses the small measure at its marked level twice, pouring both measures into the narrow cup. Em watches the pours: no water is lost. Ivo points to the water line after the pours and says it is quite high. They leave that water in the narrow cup while filling the other one."
   "Ivo put two equal measures in the narrow cup without a spill." :pattern "fill the narrow cup with ?thing" :after #("check-empty") :reveal #(#(a narrow) #(b narrow)))
   (Beat "fill-wide" "fill-wide" ivo.id
   "Ivo fills the same measure to the same mark twice more and pours those two measures into the wide cup. Again, no water is lost. The water line is lower than the line in the narrow cup. Em asks Ivo to leave both cups in place so they can compare what happened, not just how the lines look."
   "Ivo put two equal measures in the wide cup without a spill." :pattern "fill the wide cup with ?thing" :after #("fill-narrow") :reveal #(#(c wide) #(d wide)))
   (Beat "check-count" "check-count" em.id
   "Em asks Ivo to count the pours into each cup. He counts two equal measures in the narrow cup and two equal measures in the wide cup. The narrower cup has the higher water line even though the measured amounts are equal. Ivo says his first guess from height alone was not supported by this test."
   "Em and Ivo checked equal measured amounts despite different water levels." :pattern "check the two counts with ?thing" :after #("fill-wide"))
   (Beat "check-return" "check-return" ivo.id
   "Ivo pours the narrow cup back through the same small measure: it gives two full measures. He repeats with the wide cup and gets two full measures again. Em catches each pour and returns each amount to its original clear cup with no water lost. The water is still two measures in each cup after the check."
   "Ivo checked each clear cup against the same measure and returned both amounts." :pattern "check the amounts again with ?thing" :after #("check-count"))
   (Beat "choose-two" "choose-two" em.id
   "You choose to supply both displays. Em agrees because two small displays are wanted today. Ivo pours the two measures from the narrow cup into the first display pail and the two measures from the wide cup into the second. Neither cup loses water in the pour. Both pails now have the same measured amount, even though the test cups had different levels."
   "Ivo gave each display pail two measures." :pattern "share the water with ?thing" :after #("check-return") :group "choice" :reveal #(#(a first) #(b first) #(c second) #(d second)))
   (Beat "set-two" "set-two" ivo.id
   "Ivo places two prepared stems in each watered display pail. Em checks that their cut ends reach the water in both pails and that each display can be carried separately. They will set out two small displays; neither pail has been left dry."
   "Ivo placed two stems in each of the two watered display pails." :pattern "set the two displays with ?thing" :after #("choose-two") :reveal #(#(flower-a first) #(flower-b first) #(flower-c second) #(flower-d second)))
   (Beat "finish-two" "finish-two" ivo.id
   "Em and Ivo leave the two display pails at Water Pails, each with two measures. Ivo writes the count on a separate note and keeps it. The clear test cups are empty. Em can set out both small displays; neither is described as having more water merely because a test cup had a higher line."
   "Both display pails contain equal measured water and Ivo keeps the count note." :pattern "finish the two displays with ?thing" :after #("set-two") :group "ending" :reveal #(#(note ivo.id)))
   (Beat "choose-one" "choose-one" em.id
   "You choose one display. Em says a single larger display is useful today and agrees to leave the second pail empty. Ivo pours both measured amounts into the first display pail: four measures in all. The two clear test cups are empty, and no one calls the second display ready for water."
   "Ivo put all four measures in the first display pail." :pattern "keep one display with ?thing" :after #("check-return") :group "choice" :reveal #(#(a first) #(b first) #(c first) #(d first)))
   (Beat "set-one" "set-one" ivo.id
   "Ivo places all four prepared stems in the first, watered pail. Em checks that their cut ends reach the water and turns the four stems into one display. The second pail is still empty, with no stems in it. They have one larger display ready and no second display yet."
   "Ivo set all four stems in the one watered display pail." :pattern "set the one display with ?thing" :after #("choose-one") :reveal #(#(flower-a first) #(flower-b first) #(flower-c first) #(flower-d first)))
   (Beat "finish-one" "finish-one" ivo.id
   "Em and Ivo leave the first display pail with all four measures and the second empty. Ivo writes that arrangement on the separate note and keeps it. Em can prepare one larger display now; the second will need water before it can be used. The measured comparison remains true regardless of the chosen display."
   "The first pail has four measures; the second remains empty and Ivo keeps the note." :pattern "finish the one display with ?thing" :after #("set-one") :group "ending" :reveal #(#(note ivo.id)))
   (Beat "ask-level" "ask-level" ivo.id
   "Ivo points to the higher line in the narrow cup and the lower one in the wide cup. Em asks him to describe only what he can see: one line is higher. How much water went in is a separate question. He can count equal pours and check them with the same measure instead of deciding from the line alone."
   "Ivo separated the visible water level from the amount poured." :pattern "ask ?thing about the water lines" :after #("fill-wide"))
   (Beat "ask-shape" "ask-shape" em.id
   "Em places the two clear cups side by side. The narrow cup has less room across at its bottom; the wide cup spreads water over more room. A higher level in one is not enough to compare amounts when the shapes differ. They are comparing only these two cups, not guessing about a third cup."
   "Em compared the shapes without claiming a measurement for other cups." :pattern "ask ?thing about the shapes" :after #("check-empty"))
   (Beat "ask-measure" "ask-measure" ivo.id
   "Ivo checks the mark on the small measure. To make the count fair he must fill it to the same mark every time; a half measure and a full measure would not be equal pours. Em says to stop and repeat a pour if water is spilled, because the count would then need another check."
   "Ivo agreed to use the same mark and account for any water lost." :pattern "ask ?thing about the measure" :after #("check-empty"))
   (Beat "ask-spill" "ask-spill" em.id
   "Em says that counting two pours would not establish the amount left if some water ran away. In their actual test they watched all four pours and saw no spill. Ivo will also return the water through the same measure to check; they do not use the test to claim that every future pour will be exact."
   "Em explained why their no-spill observation matters for this test." :pattern "ask ?thing about a spill" :after #("check-count"))
   (Beat "ask-pails" "ask-pails" em.id
   "Em has two separate display pails here. Sharing gives each two measures, enough for the two small displays planned today. Putting all the water together gives one pail four and leaves the other empty for a larger display. The decision is about the display plan, not a change in how much water the group measured."
   "Em described the practical difference between the display arrangements." :pattern "ask ?thing about the displays" :after #("check-return"))
   (Beat "ask-marker" "ask-marker" em.id
   "Em points to the Water Pails location marker. It belongs to the florist and remains at its own place. The test cups, measuring cup, four portions, and display pails are separate things she brought for this work; none is the marker. The visitor may be here because this part of the florist is public."
   "Em kept the florist marker at Water Pails throughout the test." :pattern "ask ?thing about the marker" :after #("visit"))
   (Beat "ask-first" "ask-first" ivo.id
   "Ivo says that before counting, the high line made him expect more water in the narrow cup. The count gave him a reason to change his answer. Em says the first guess was useful because they could test it; Ivo does not need to pretend he knew the result before doing the pours."
   "Ivo revised his initial prediction after checking the measured pours." :pattern "ask ?thing about the first guess" :after #("check-count"))
   (Beat "ask-note" "ask-note" ivo.id
   "Ivo plans to write what he measured and which display arrangement they chose. He will not write that a high level always means less water, either: this test compares two particular shapes with equal measured amounts. The note will stay with him while Em keeps the water at the florist."
   "Ivo will record the tested comparison and the chosen display." :pattern "ask ?thing about the note" :after #("check-return"))
   (Beat "ask-return" "ask-return" em.id
   "Em explains the return check: pour one cup into the same measure, count the full measures, and return them to that cup before starting the other. Keeping the two amounts apart avoids adding water from one to the other. If either gave less than two, they would need to look for a spill or a missed pour."
   "Em described how the repeat check keeps the two amounts apart." :pattern "ask ?thing about checking again" :after #("check-count")))
 :rooms [street.id shop.id place.id] :cast {em.id street.id ivo.id street.id}
 :props {marker.id None source None cup None narrow None wide None first None second None a None b None c None d None flower-a None flower-b None flower-c None flower-d None note None}
 :local {flower-a (Entity "feature" "the first display stem" #("first stem") "One of four prepared stems for the display.") flower-b (Entity "feature" "the second display stem" #("second stem") "One of four prepared stems for the display.") flower-c (Entity "feature" "the third display stem" #("third stem") "One of four prepared stems for the display.") flower-d (Entity "feature" "the fourth display stem" #("fourth stem") "One of four prepared stems for the display.") source (Entity "feature" "the water source" #("source") "The starting place of the four equal measured portions.") cup (Entity "feature" "the small measure" #("measure") "A small cup with one marked filling level.") narrow (Entity "feature" "the narrow clear cup" #("narrow cup") "A tall narrow clear cup for the comparison.") wide (Entity "feature" "the wide clear cup" #("wide cup") "A clear cup with a wider bottom for the comparison.") first (Entity "feature" "the first display pail" #("first pail") "The first separate display pail.") second (Entity "feature" "the second display pail" #("second pail") "The second separate display pail.") a (Entity "feature" "the first measured portion" #("first portion") "One measure measured to the mark.") b (Entity "feature" "the second measured portion" #("second portion") "One measure measured to the mark.") c (Entity "feature" "the third measured portion" #("third portion") "One measure measured to the mark.") d (Entity "feature" "the fourth measured portion" #("fourth portion") "One measure measured to the mark.") note (Entity "feature" "Ivo's water note" #("water note" "note") "A note of the comparison and chosen display arrangement.")}
 :fixtures [marker.id source cup narrow wide first second a b c d flower-a flower-b flower-c flower-d note] :open-holders {source "in" narrow "in" wide "in" first "in" second "in"} :aliases {em.id #("em") ivo.id #("ivo")}
 :answers {"where did the water go" result-answer "what did the cup comparison show" measure-answer "what does the count prove" limit-answer} :village v))
(setv entry-room street.id anchor-facts #("stone-arch-florist-water-pails" "stone-arch-florist-water-pails-location-marker" "stone-arch-florist" "pear-tree-row" "em-daw" "ivo-daw")
 walkthroughs {"finish-two" #("ask em about the water" "ask ivo about the cups" "agree the water plan with em" "visit the water pails with em" "go to stone arch florist" "go to water pails" "check the empty cups with ivo" "fill the narrow cup with ivo" "fill the wide cup with ivo" "check the two counts with em" "check the amounts again with ivo" "share the water with em" "set the two displays with ivo" "finish the two displays with ivo") "finish-one" #("ask em about the water" "ask ivo about the cups" "agree the water plan with em" "visit the water pails with em" "go to stone arch florist" "go to water pails" "check the empty cups with ivo" "fill the narrow cup with ivo" "fill the wide cup with ivo" "check the two counts with em" "check the amounts again with ivo" "keep one display with em" "set the one display with ivo" "finish the one display with ivo")})
(setv optional-walkthroughs {"finish-two" #("ask em about the water" "ask ivo about the cups" "agree the water plan with em" "visit the water pails with em" "go to stone arch florist" "go to water pails" "ask em about the marker" "check the empty cups with ivo" "ask em about the shapes" "ask ivo about the measure" "fill the narrow cup with ivo" "fill the wide cup with ivo" "ask ivo about the water lines" "check the two counts with em" "ask em about a spill" "ask ivo about the first guess" "ask em about checking again" "check the amounts again with ivo" "ask em about the displays" "ask ivo about the note" "share the water with em" "set the two displays with ivo" "finish the two displays with ivo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
