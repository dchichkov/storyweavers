"The Little Play on the Steps"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) steps (v.fact "birchfield-reading-room-reading-steps") library (v.one steps.id "building") road (v.one library.id "street") iona (v.one library.id "stewards") lee (v.fact "lee-bell") oona (v.fact "oona-bell") marker (v.fact "birchfield-reading-room-reading-steps-location-marker") high "play-high-place" low "play-low-place" audience "play-audience-place" path "play-passing-place" sun "play-sun-card" rain "play-rain-card" pot "play-paper-pot" sprout "play-paper-sprout" note "play-cast-note")
(assert (= "public" (get steps.fields "access")))
(assert (= "outside" (get steps.fields "setting")))
(assert (library.allowed? "manage" iona.id))
(assert (marker.allowed? "shift" iona.id))
(assert (= steps.id (get (v.initial-placement marker.id) 0)))
(assert (in lee.id (iona.targets "child")))
(assert (in oona.id (iona.targets "child")))
(defn play-answer [w] (cond (in "finish-oona" w.story) "Oona showed the sun, Lee showed the rain, and the paper green leaf came out after both lines." (in "finish-lee" w.story) "Lee showed the sun, Oona showed the rain, and the paper green leaf came out after both lines." True "The children have not yet completed their chosen little play."))
(defn order-answer [w] (if (in "agree-order" w.story) "First the sun appears, then the rain; the audience says grow, and the green leaf appears from the pot." "The group has not yet agreed the order of the play."))
(defn access-answer [w] "The group leaves a separate passing place clear on the public reading steps; the library marker stays at its place.")
(setv story-type (connected-story "The Little Play on the Steps" road.id
 "Outside the public Reading Room, Lee and Oona want to put on a short play about a seed. One child will show the sun, the other will show rain, and their audience can call for the seed to grow. Iona can help keep a way through the public steps clear. The children want to decide who plays each part before they actually perform."
 "Prepare the public steps, agree the order of the play, and watch the chosen cast perform."
 {"finish-oona" #("finish-oona" "Oona plays the sun and Lee the rain for the live play.") "finish-lee" #("finish-lee" "Lee plays the sun and Oona the rain for the live play.")}
 #((Beat "ask-iona" "ask-iona" iona.id
  "Iona welcomes the visitor outside the public Reading Room. ‘Lee and Oona have a little play, and we can use the reading steps if we leave room for people to pass,’ she says. The steps have their own location marker, which belongs here. The children have brought separate paper pieces for their play."
  "Iona offered a place for the play while keeping the public way clear." :pattern "ask ?thing about the steps")
 (Beat "ask-oona" "ask-oona" oona.id
  "Oona holds a paper sun and points to a paper pot. She says the play begins with a seed resting in the pot; the sun appears before the rain. She is happy to play either the sun or the rain. ‘Please ask Lee too, rather than giving me a part for him,’ she says."
  "Oona described the start and offered to take either part." :pattern "ask ?thing about the play" :after #("ask-iona"))
 (Beat "ask-lee" "ask-lee" lee.id
  "Lee has made a paper rain card and a small green green leaf. He would like the visitor to be the audience and say ‘grow’ after the sun and rain have both had their lines. He can play either part. The green leaf begins hidden inside the separate paper pot, and someone will move it only after the cue from the audience."
  "Lee proposed the audience cue and a green leaf hidden in the pot." :pattern "ask ?thing about the ending" :after #("ask-oona") :reveal #(#(iona.id steps.id) #(lee.id steps.id) #(oona.id steps.id)))
 (Beat "prepare-steps" "prepare-steps" iona.id
  "At the public Reading Steps Iona marks a high place and a low place for the two players, plus a place for the audience. A separate passing place remains clear for anyone using the steps. Oona sets the paper sun down, Lee sets the rain card down, and the green leaf goes inside the pot. The library marker stays where it belongs."
  "Iona prepared two player places, an audience place, and a clear passing place." :pattern "prepare the steps with ?thing" :after #("ask-lee") :reveal #(#(iona.id steps.id) #(lee.id steps.id) #(oona.id steps.id) #(high steps.id) #(low steps.id) #(audience steps.id) #(path steps.id) #(sun high) #(rain low) #(pot steps.id) #(sprout pot) #(marker.id steps.id) #(note audience)))
 (Beat "check-way" "check-way" iona.id
  "Iona walks the separate passing place while the children stand beside their cards. She can pass without stepping over the pot or asking the audience to move. She says she will pause the play if someone needs more room; the steps remain a public way as well as a place for this small performance."
  "Iona checked a clear way past the play on the public steps." :pattern "check the passing place with ?thing" :after #("prepare-steps"))
 (Beat "check-props" "check-props" lee.id
  "Lee points to the sun card at the high place, the rain card at the low place, and the green leaf tucked inside the paper pot. The cards are separate from the reading room's location marker. No one has played yet; Lee can show the audience where to watch without moving the green leaf out early."
  "Lee identified the actual cards and the green leaf inside the pot." :pattern "check the play pieces with ?thing" :after #("check-way"))
 (Beat "agree-order" "agree-order" oona.id
  "Oona says the little play in order: the sun player shows the sun and says ‘warm’; the rain player shows rain and says ‘water’; the audience says ‘grow’; then Iona lifts the paper green leaf out of the pot. Lee repeats the order. No one has to guess when to move, and the audience cue comes after both players have spoken."
  "Oona and Lee agreed the two lines, audience cue, and green leaf reveal." :pattern "agree the play order with ?thing" :after #("check-props"))
 (Beat "practice-cue" "practice-cue" iona.id
  "Iona asks the visitor to try the word ‘grow’ once. Lee raises a hand to show the practice is separate from the play. The visitor says the word, Iona repeats it, and the green leaf stays inside the pot. Oona says the real cue should wait until both sun and rain lines have happened."
  "The audience practiced grow without moving the green leaf early." :pattern "practice the audience cue with ?thing" :after #("agree-order"))
 (Beat "compare-cast" "compare-cast" lee.id
  "Lee and Oona compare the casts. Oona can stand at the high place with the sun while Lee takes the rain at the low place; or Lee can take the sun and Oona the rain. Iona will lift the green leaf after the visitor's cue either way. The children want the note to name the cast actually chosen, not both casts at once."
  "Lee compared two casts for the same agreed play." :pattern "compare the parts with ?thing" :after #("practice-cue"))
 (Beat "choose-oona" "choose-oona" oona.id
  "Oona chooses the sun and Lee agrees to take the rain. Oona goes to the high place and takes the sun card; Lee goes to the low place and takes the rain card. Iona stays by the pot. The visitor can see both players from the audience place, and the passing place remains clear."
  "Oona took the sun part and Lee the rain part." :pattern "choose oona for the sun with ?thing" :after #("compare-cast") :group "cast" :reveal #(#(oona.id high) #(lee.id low) #(sun oona.id) #(rain lee.id)))
 (Beat "oona-sun" "oona-sun" oona.id
  "Oona raises the sun card at the high place and says ‘warm’. Lee waits at the low place with his rain card down. The visitor has not yet given the real audience cue, and the green leaf remains inside the pot. Oona lowers the sun card after her line."
  "Oona played the sun line first." :pattern "play oonas sun with ?thing" :after #("choose-oona"))
 (Beat "lee-rain" "lee-rain" lee.id
  "Lee raises the rain card at the low place and says ‘water’. Oona has already spoken the sun line. Lee lowers the rain card and looks toward the audience; both players are ready for the word ‘grow’. The green leaf is still inside the pot."
  "Lee played the rain line after Oona's sun." :pattern "play lees rain with ?thing" :after #("oona-sun"))
 (Beat "grow-oona" "grow-oona" iona.id
  "The visitor says ‘grow’ after both lines. Iona lifts the green paper leaf from the pot and places it where the audience can see. Oona and Lee bow from their own places, then set their cards down beside them. This was a little play, not a claim that a real seed has grown in the pot."
  "The audience called for Iona to reveal the paper green leaf after both lines." :pattern "say grow for oonas cast with ?thing" :after #("lee-rain") :reveal #(#(sprout audience) #(sun high) #(rain low)))
 (Beat "finish-oona" "finish-oona" oona.id
  "Oona thanks the audience and Lee takes a second bow. The paper green leaf remains visible at the audience place; the two cards remain at their player places. Iona writes on the cast note that Oona played sun and Lee played rain. The public passing place stays open."
  "Oona's sun and Lee's rain led to the audience-called for reveal." :pattern "finish oonas cast with ?thing" :after #("grow-oona") :group "ending")
 (Beat "choose-lee" "choose-lee" lee.id
  "Lee chooses the sun and Oona agrees to take the rain. Lee goes to the high place and takes the sun card; Oona goes to the low place and takes the rain card. Iona stays by the pot. The visitor can see both players from the audience place, and the passing place remains clear."
  "Lee took the sun part and Oona the rain part." :pattern "choose lee for the sun with ?thing" :after #("compare-cast") :group "cast" :reveal #(#(lee.id high) #(oona.id low) #(sun lee.id) #(rain oona.id)))
 (Beat "lee-sun" "lee-sun" lee.id
  "Lee raises the sun card at the high place and says ‘warm’. Oona waits at the low place with her rain card down. The visitor has not yet given the real audience cue, and the green leaf remains inside the pot. Lee lowers the sun card after his line."
  "Lee played the sun line first." :pattern "play lees sun with ?thing" :after #("choose-lee"))
 (Beat "oona-rain" "oona-rain" oona.id
  "Oona raises the rain card at the low place and says ‘water’. Lee has already spoken the sun line. Oona lowers the rain card and looks toward the audience; both players are ready for the word ‘grow’. The green leaf is still inside the pot."
  "Oona played the rain line after Lee's sun." :pattern "play oonas rain with ?thing" :after #("lee-sun"))
 (Beat "grow-lee" "grow-lee" iona.id
  "The visitor says ‘grow’ after both lines. Iona lifts the green paper leaf from the pot and places it where the audience can see. Lee and Oona bow from their own places, then set their cards beside the pot. The green leaf is a paper play piece, not a real plant grown during the show."
  "The audience called for Iona to reveal the paper green leaf after both lines." :pattern "say grow for lees cast with ?thing" :after #("oona-rain") :reveal #(#(sprout audience) #(sun pot) #(rain pot)))
 (Beat "finish-lee" "finish-lee" lee.id
  "Lee thanks the audience and Oona takes a second bow. The paper green leaf remains visible at the audience place; both cards rest in the pot. Iona writes on the cast note that Lee played sun and Oona played rain. The public passing place stays open."
  "Lee's sun and Oona's rain led to the audience-called for reveal." :pattern "finish lees cast with ?thing" :after #("grow-lee") :group "ending")
 (Beat "ask-marker" "ask-marker" iona.id
  "Iona points out the reading steps location marker. It belongs to the library and identifies the place; it is not the sun or rain card. Although she may move it as steward, the play does not need it. She leaves it at the steps and uses the children's own separate paper pieces."
  "Iona kept the library marker separate from the play pieces." :pattern "ask ?thing about the marker" :after #("prepare-steps"))
 (Beat "ask-pause" "ask-pause" oona.id
  "Oona says any player can ask to pause. Iona can also pause if someone needs the passing place. When the group starts again, Lee will say which line came last so nobody has to guess whether the audience cue has already happened. The green leaf waits in the pot until the real cue."
  "Oona offered a pause and a clear way to resume." :pattern "ask ?thing about a pause" :after #("agree-order"))
 (Beat "ask-audience" "ask-audience" lee.id
  "Lee says the audience has one real job: wait for both lines, then say ‘grow’. Iona will respond by moving the green leaf. Practicing the word before the play does not count as the real cue. The audience does not need to touch the cards or block the passing place."
  "Lee explained the audience cue and its effect on the green leaf." :pattern "ask ?thing about the audience" :after #("practice-cue"))
 (Beat "ask-pot" "ask-pot" oona.id
  "Oona shows the paper pot. The green paper leaf fits inside and can be lifted out without changing the pot. It is their own play piece, separate from any library object. It starts out hidden, so the audience can see a real change when Iona places it at the audience place."
  "Oona explained the paper green leaf and its visible reveal." :pattern "ask ?thing about the pot" :after #("check-props"))
 (Beat "ask-cast" "ask-cast" iona.id
  "Iona says both casts have the same order and audience cue, but different children will speak the two lines and hold the cards. She will write the actual cast after the performance, so someone returning to the note can tell who played sun and who played rain."
  "Iona will record the cast that actually played." :pattern "ask ?thing about the cast" :after #("compare-cast")))
 :rooms [road.id library.id steps.id] :cast {iona.id road.id lee.id road.id oona.id road.id}
 :props {marker.id None high None low None audience None path None sun None rain None pot None sprout None note None}
 :local {high (Entity "feature" "the high player place" #("high place") "The place for the sun player.") low (Entity "feature" "the low player place" #("low place") "The place for the rain player.") audience (Entity "feature" "the audience place" #("audience place") "A place with a view of both players.") path (Entity "feature" "the clear passing place" #("passing place") "The clear public way beside the performance.") sun (Entity "feature" "the paper sun card" #("sun card") "Oona's paper sun for the play.") rain (Entity "feature" "the paper rain card" #("rain card") "Lee's paper rain for the play.") pot (Entity "feature" "the paper pot" #("pot") "The pot where the paper green leaf begins hidden.") sprout (Entity "feature" "the paper green leaf" #("green leaf") "A green paper leaf for Iona to reveal after the cue.") note (Entity "feature" "Iona's cast note" #("note") "A note for the cast that plays the little play.")}
 :fixtures [marker.id high low audience path sun rain pot sprout note] :open-holders {high "on" low "on" audience "on" path "on" pot "in"} :aliases {iona.id #("iona") lee.id #("lee") oona.id #("oona")}
 :answers {"who played the play" play-answer "what was the play order" order-answer "is the public way clear" access-answer} :village v))
(defclass StepsPlay [story-type]
 (defn description [self item]
  (if (= item note)
   (cond (in "finish-oona" self.story) "Iona's note says Oona played sun, Lee played rain, and the audience called for the paper green leaf."
         (in "finish-lee" self.story) "Iona's note says Lee played sun, Oona played rain, and the audience called for the paper green leaf."
         True "Iona's note is ready for the cast that actually plays.")
   (.description (super) item))))
(setv story-type StepsPlay entry-room road.id anchor-facts #("birchfield-reading-room-reading-steps" "birchfield-reading-room" "birch-walk" "iona-bell" "lee-bell" "oona-bell" "birchfield-reading-room-reading-steps-location-marker")
 walkthroughs {"finish-oona" #("ask iona about the steps" "ask oona about the play" "ask lee about the ending" "go to reading steps" "prepare the steps with iona" "check the passing place with iona" "check the play pieces with lee" "agree the play order with oona" "practice the audience cue with iona" "compare the parts with lee" "choose oona for the sun with oona" "play oonas sun with oona" "play lees rain with lee" "say grow for oonas cast with iona" "finish oonas cast with oona")
 "finish-lee" #("ask iona about the steps" "ask oona about the play" "ask lee about the ending" "go to reading steps" "prepare the steps with iona" "check the passing place with iona" "check the play pieces with lee" "agree the play order with oona" "practice the audience cue with iona" "compare the parts with lee" "choose lee for the sun with lee" "play lees sun with lee" "play oonas rain with oona" "say grow for lees cast with iona" "finish lees cast with lee")})
(setv optional-walkthroughs {"finish-oona" #("ask iona about the steps" "ask oona about the play" "ask lee about the ending" "go to reading steps" "prepare the steps with iona" "ask iona about the marker" "check the passing place with iona" "check the play pieces with lee" "ask oona about the pot" "agree the play order with oona" "ask oona about a pause" "practice the audience cue with iona" "ask lee about the audience" "compare the parts with lee" "ask iona about the cast" "choose oona for the sun with oona" "play oonas sun with oona" "play lees rain with lee" "say grow for oonas cast with iona" "finish oonas cast with oona")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
