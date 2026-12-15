"A Green Shape or Two Lines"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) will (v.fact "will-day") tari (v.fact "tari-day") home (v.one will.id "home") street (v.one home.id "street") card "will-colour-card" sample "will-colour-sample" sample-green "will-sample-green" blue "will-blue-paint" yellow "will-yellow-paint" mixed "will-mixed-paint" cup "will-mix-cup" blue-place "will-blue-place" yellow-place "will-yellow-place" green-place "will-green-place" blue-mark "will-blue-mark" yellow-mark "will-yellow-mark" green-mark "will-green-mark" brush "will-practice-brush" note "will-colour-note" work "will-paint-work-place")
(assert (= "painter" (get will.fields "role")))
(assert (in tari.id (will.targets "housemate")))
(assert (= home.id (tari.one "home")))
(assert (= "family" (get home.fields "access")))
(defn result-answer [w] (cond (in "finish-green" w.story) "Tari keeps the card with one green shape made from Will's mixed paints." (in "finish-lines" w.story) "Tari keeps the card with separate blue and yellow lines, painted without mixing the two portions." True "Tari has not chosen a finished card."))
(defn paint-answer [w] (cond (in "mix-paints" w.story) "Will mixed the particular blue and yellow paint portions in the cup; they made green in this test." (in "paint-yellow" w.story) "Will kept the two paint portions apart and made separate blue and yellow marks." True "The group has not completed a chosen paint method."))
(defn sample-answer [w] (if (in "test-sample" w.story) "A small test of these blue and yellow paints made green; it does not establish the result of every other pair of paints." "The small paint test has not been made."))
(setv story-type (connected-story "A Green Shape or Two Lines" street.id
 "Outside their home on Rose Bend, Will is painting a small card for Tari. Tari likes the blue and yellow paints separately, but wonders what these two paints make together. Will can mix them for one green shape or keep them apart for two lines. Tari gets to choose which card they want to keep."
 "Test a small paint mix, then make the card Tari chooses."
 {"finish-green" #("finish-green" "Tari keeps a card with one green shape.") "finish-lines" #("finish-lines" "Tari keeps a card with separate blue and yellow lines.")}
 #((Beat "ask-will" "ask-will" will.id
   "Will brings a small card and two portions of paint outside. ‘This is blue, and this is yellow,’ he says. ‘I can keep them apart for two lines, or mix them for a different mark. We can try a small separate sample first so Tari sees what this pair does.’ The visitor stays on the public street, outside their family home."
   "Will offered a small test before making Tari's card." :pattern "ask ?thing about the card" :reveal #(#(card work) #(sample work) #(blue blue-place) #(yellow yellow-place) #(cup work) #(blue-place work) #(yellow-place work) #(green-place work) #(brush work) #(work street.id) #(note will.id)))
   (Beat "ask-tari" "ask-tari" tari.id
   "Tari says the card is for a small welcome and they would like to keep it after the paint is dry. ‘I like seeing two clear colors, but I also want to know what happens if they meet,’ they say. Will agrees to leave the final card blank until Tari has seen the separate test."
   "Tari wants to compare two clear colors with a mixed mark before choosing." :pattern "ask ?thing about the welcome" :after #("ask-will"))
   (Beat "check-work" "check-work" will.id
   "Will puts the work place beside Rose Bend, clear of the walking path. The two paint portions have separate places, and the card is separate from a small sample sheet. He points to the mixing cup and the brush. Their family home stays private; the card can be made here without entering it."
   "Will prepared separate paints, a sample, and a blank card beside the clear path." :pattern "check the work place with ?thing" :after #("ask-tari"))
   (Beat "check-colors" "check-colors" tari.id
   "Tari looks at the blue and yellow portions in their separate places. Will says they are particular paints, not a promise about every blue or yellow material. Tari names the colors as they appear now and asks whether a little of each can be used on the sample while keeping the final card blank. Will agrees."
   "Tari checked the separate colors and requested a small test." :pattern "check the separate colors with ?thing" :after #("check-work"))
   (Beat "test-sample" "test-sample" will.id
   "Will puts a small bit of each paint on the separate sample sheet, then works them together. The two become green in this test. He leaves the larger portions in their own places for the final card. Tari sees the green beside the original blue and yellow and says the small test has not yet decided which card to make."
   "Will's small sample of these two paints became green while the final portions stayed apart." :pattern "test the paint sample with ?thing" :after #("check-colors") :reveal #(#(sample-green sample)))
   (Beat "compare-choices" "compare-choices" tari.id
   "Tari compares the green sample with the two separate colors. One card could have a single green shape made by mixing the final portions; the other could have a blue line and a yellow line kept apart. Will says he will use separate clean passes for the lines, or mix the paints first for green. Tari can choose either result."
   "Tari compared the single mixed shape with two separate lines." :pattern "compare the card choices with ?thing" :after #("test-sample"))
   (Beat "choose-green" "choose-green" tari.id
   "Tari chooses one green shape. Will says using the two final portions together means they will no longer remain separate blue and yellow portions. Tari accepts that and asks to see the actual mix before Will paints the card. The other card plan remains unmade."
   "Tari chose a green shape and understood the two portions will be mixed." :pattern "choose the green shape with ?thing" :after #("compare-choices") :group "choice")
   (Beat "pour-paints" "pour-paints" will.id
   "Will puts the blue portion and the yellow portion into the separate mixing cup. Tari watches them sit together before they are mixed. Will has not yet claimed a finished green mix or made a mark on the final card. The sample sheet stays separate from this cup."
   "Will put the two final paint portions together in the mixing cup." :pattern "put the paints in the cup with ?thing" :after #("choose-green") :reveal #(#(blue cup) #(yellow cup)))
   (Beat "mix-paints" "mix-paints" will.id
   "Will works the two portions together in the cup until the color is green throughout. Tari compares it with the small green sample: the two look alike in this light. The original portions have been mixed; they cannot now be treated as separate blue and yellow paint for two clean lines."
   "Will mixed the two final portions into green paint." :pattern "mix the paints with ?thing" :after #("pour-paints") :reveal #(#(mixed cup) #(blue mixed) #(yellow mixed)))
   (Beat "paint-green" "paint-green" will.id
   "Will uses the mixed paint to make one green shape on the card, leaving the edge clear for Tari to hold after it dries. Tari points to the wet mark and waits rather than touching it. Will places the card at the separate dry place while the mark settles."
   "Will painted the chosen green shape on the card." :pattern "paint the green shape with ?thing" :after #("mix-paints") :reveal #(#(green-mark card) #(card green-place)))
   (Beat "check-green" "check-green" tari.id
   "When the small mark is dry, Tari compares it with the test sheet. The card has one green shape, not separate blue and yellow lines. Will writes ‘mixed from these blue and yellow paints’ on the note and gives it to Tari. He does not claim the paint can be separated again."
   "Tari checked the dry green shape and kept a note of its mix." :pattern "check the green card with ?thing" :after #("paint-green") :reveal #(#(note tari.id)))
   (Beat "finish-green" "finish-green" tari.id
   "Tari takes the dry card and the note for the welcome. Will keeps the cup with the remaining mixed green paint at the work place. The blue and yellow portions are together in that cup; the two separate lines were not made. The group leaves the public path clear."
   "Tari keeps the green card; Will keeps the mixed paint." :pattern "finish the green card with ?thing" :after #("check-green") :group "ending" :reveal #(#(card tari.id)))
   (Beat "choose-lines" "choose-lines" tari.id
   "Tari chooses two separate lines. Will agrees to keep the portions apart and use a clean brush for the second color, so the card will not rely on an accidental mix. Tari asks for space between the lines and will check both colors before taking the card."
   "Tari chose two separate lines and asked that the colors stay apart." :pattern "choose the two lines with ?thing" :after #("compare-choices") :group "choice")
   (Beat "paint-blue" "paint-blue" will.id
   "Will paints the first line with the blue portion on one side of the card. He leaves space beside it for the yellow line and sets the brush down to clean it. Tari checks that the yellow portion is still in its separate place and has not been mixed into the blue."
   "Will painted the blue line and kept the yellow portion separate." :pattern "paint the blue line with ?thing" :after #("choose-lines") :reveal #(#(blue-mark card)))
   (Beat "change-brush" "change-brush" will.id
   "Will cleans the brush in a separate water cup and checks it on a spare piece of paper until no blue comes away in this check. He dries it before going to the yellow paint. Tari sees that the two paint portions remain in their own places; the green sample is still a separate test."
   "Will cleaned and checked the brush before the yellow line." :pattern "prepare the brush for yellow with ?thing" :after #("paint-blue"))
   (Beat "paint-yellow" "paint-yellow" will.id
   "Will paints a yellow line beside the blue one, leaving a clear space between them. He puts the brush down and moves the card to the dry place. Tari can see both colors separately; Will has not poured the two final paint portions into the mixing cup."
   "Will painted a separate yellow line beside the blue one." :pattern "paint the yellow line with ?thing" :after #("change-brush") :reveal #(#(yellow-mark card) #(card green-place)))
   (Beat "check-lines" "check-lines" tari.id
   "When the lines are dry, Tari checks that the blue and yellow marks are separate. They point to the space between them and say the card does not show the green sample. Will writes ‘blue and yellow kept apart’ on the note and gives it to Tari."
   "Tari checked the two dry lines and kept a note of the separate colors." :pattern "check the two lines with ?thing" :after #("paint-yellow") :reveal #(#(note tari.id)))
   (Beat "finish-lines" "finish-lines" tari.id
   "Tari takes the dry card and the note for the welcome. Will keeps the remaining blue and yellow portions at their separate places. The green sample is still only a sample, and the mixing cup has not received the final portions. The public path stays clear."
   "Tari keeps the two-line card; Will keeps the paint portions apart." :pattern "finish the two-line card with ?thing" :after #("check-lines") :group "ending" :reveal #(#(card tari.id)))
   (Beat "ask-home" "ask-home" will.id
   "Will and Tari live at this Rose Bend house, but their home is for family. They brought the separate work outside for the visitor. Will can carry their materials back in afterward; an invitation to look at paint on the street does not open the house to the visitor."
   "Will kept the visit on the public street outside the family home." :pattern "ask ?thing about the house" :after #("ask-will"))
   (Beat "ask-paints" "ask-paints" will.id
   "Will says these are his particular blue and yellow paints. A small actual test can show what this pair does together. He will not claim that every material with those color names behaves the same way. The small test uses separate bits so the two larger portions remain available for Tari's choice."
   "Will limited the mix claim to these particular paints." :pattern "ask ?thing about the paints" :after #("check-colors"))
   (Beat "ask-sample" "ask-sample" tari.id
   "Tari points to the small green test and then to the blank final card. The test shows the color these paints made together; it is not yet the card Tari will keep. Will agrees to wait for Tari's choice before using the two larger paint portions."
   "Tari distinguished the green test from the still-blank card." :pattern "ask ?thing about the sample" :after #("test-sample"))
   (Beat "ask-mix" "ask-mix" will.id
   "Will says mixing both final portions would leave one green mix in the cup. He cannot promise to recover the two original portions afterward. If Tari wants two clear lines, Will can keep the paint apart and clean the brush between colors instead."
   "Will explained the lasting difference between mixing and keeping portions apart." :pattern "ask ?thing about mixing" :after #("compare-choices"))
   (Beat "ask-lines" "ask-lines" tari.id
   "Tari points to two spaces on the blank card. They want the lines side by side with a visible gap, not one painted over the other. Will says he can check his brush between colors and leave the card flat to dry before Tari picks it up."
   "Tari described two separate lines with a gap between them." :pattern "ask ?thing about the lines" :after #("compare-choices"))
   (Beat "ask-shape" "ask-shape" tari.id
   "Tari draws a small shape in the air with a finger. If they choose green, one continuous shape is enough; they do not also expect a separate blue line and yellow line from the paint that was mixed. Will says they can look at the actual green mix before he paints it."
   "Tari described one continuous green shape for the mixed option." :pattern "ask ?thing about the shape" :after #("compare-choices"))
   (Beat "ask-dry" "ask-dry" will.id
   "Will says the card must stay flat until its small painted mark is dry enough to touch. Tari can hold the clear edge afterward. He will not give Tari a wet card and call it ready; the card's final place changes only after the chosen marks have been checked."
   "Will agreed to dry the chosen card before giving it to Tari." :pattern "ask ?thing about drying" :after #("compare-choices"))
   (Beat "ask-note" "ask-note" tari.id
   "Tari wants the note to say what Will actually did. A green mark will be labeled as mixed from these two paints; separate lines will be labeled as kept apart. Neither note claims how other paint behaves. Tari will keep the note with the card."
   "Tari asked for a note matching the chosen paint method." :pattern "ask ?thing about the note" :after #("compare-choices")))
 :rooms [street.id home.id] :cast {will.id street.id tari.id street.id}
 :props {card None sample None sample-green None blue None yellow None mixed None cup None blue-place None yellow-place None green-place None blue-mark None yellow-mark None green-mark None brush None note None work None}
 :local {sample-green (Entity "feature" "the green test mark" #("green sample" "test mark") "A small green mark made from bits of these blue and yellow paints.") work (Entity "feature" "the outside work place" #("work place") "A separate paint work place beside the clear street path.") card (Entity "feature" "Tari's welcome card" #("card") "A small card for the chosen paint mark.") sample (Entity "feature" "the paint test sheet" #("sample" "test sheet") "A separate small sheet for testing these two paints.") blue (Entity "feature" "the blue paint portion" #("blue paint") "Will's blue paint portion, separate until a mix is chosen.") yellow (Entity "feature" "the yellow paint portion" #("yellow paint") "Will's yellow paint portion, separate until a mix is chosen.") mixed (Entity "feature" "the green mix" #("green paint" "mix") "The green mix made from Will's blue and yellow portions.") cup (Entity "feature" "the mixing cup" #("mixing cup" "cup") "A separate cup for mixing the two final portions.") blue-place (Entity "feature" "the blue paint place" #("blue place") "A separate place for the blue paint portion.") yellow-place (Entity "feature" "the yellow paint place" #("yellow place") "A separate place for the yellow paint portion.") green-place (Entity "feature" "the card drying place" #("dry place") "A clear place to leave the chosen card flat to dry.") blue-mark (Entity "feature" "the blue line" #("blue line") "A separate blue line on the card.") yellow-mark (Entity "feature" "the yellow line" #("yellow line") "A separate yellow line on the card.") green-mark (Entity "feature" "the green shape" #("green shape") "One green shape made from the mixed paints.") brush (Entity "feature" "Will's small brush" #("brush") "A small brush for the chosen paint method.") note (Entity "feature" "Will's paint note" #("note") "A note naming the paint method used on Tari's card.")}
 :fixtures [work card sample sample-green blue yellow mixed cup blue-place yellow-place green-place blue-mark yellow-mark green-mark brush note] :closed [home.id] :open-holders {work "on" card "on" sample "on" mixed "in" cup "in" blue-place "on" yellow-place "on" green-place "on"} :aliases {will.id #("will") tari.id #("tari")}
 :answers {"what is on tari's card" result-answer "what happened to the paint" paint-answer "what did the paint test show" sample-answer} :village v))
(setv entry-room street.id anchor-facts #("will-day" "tari-day" "primrose-27-rose-bend" "rose-bend")
 walkthroughs {"finish-green" #("ask will about the card" "ask tari about the welcome" "check the work place with will" "check the separate colors with tari" "test the paint sample with will" "compare the card choices with tari" "choose the green shape with tari" "put the paints in the cup with will" "mix the paints with will" "paint the green shape with will" "check the green card with tari" "finish the green card with tari") "finish-lines" #("ask will about the card" "ask tari about the welcome" "check the work place with will" "check the separate colors with tari" "test the paint sample with will" "compare the card choices with tari" "choose the two lines with tari" "paint the blue line with will" "prepare the brush for yellow with will" "paint the yellow line with will" "check the two lines with tari" "finish the two-line card with tari")})
(setv optional-walkthroughs {"finish-green" #("ask will about the card" "ask will about the house" "ask tari about the welcome" "check the work place with will" "check the separate colors with tari" "ask will about the paints" "test the paint sample with will" "ask tari about the sample" "compare the card choices with tari" "ask will about mixing" "ask tari about the lines" "ask tari about the shape" "ask will about drying" "ask tari about the note" "choose the green shape with tari" "put the paints in the cup with will" "mix the paints with will" "paint the green shape with will" "check the green card with tari" "finish the green card with tari")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
