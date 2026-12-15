"Six Counters Two Games"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      table (village.fact "littlefield-store-weighing-table") store (village.one table.id "building")
      marker (village.fact "littlefield-store-weighing-table-place-marker") noel (village.one store.id "stewards")
      anwar (village.one store.id "workers") naji (village.fact "naji-hess") walk (village.one store.id "street")
      counters "six-paper-counters" pairs "three-pair-places" teams "two-team-places")
(assert (= "public" (get store.fields "access") (get table.fields "access")))
(assert (= store.id (marker.one "owner")))
(assert (= (get (village.initial-placement marker.id) 0) table.id))
(assert (store.allowed? "manage" noel.id))
(assert (marker.allowed? "shift" noel.id))
(assert (= store.id (anwar.one "works-at")))
(assert (= anwar.id (naji.one "parent")))
(defn game-answer [w]
  (cond (in "finish-pairs" w.story) "Three people made one pair each; all six counters were gathered." (in "finish-threes" w.story) "Two teams made groups of three; all six counters were gathered." (in "choose-pairs" w.story) "The counters are allocated as three individual pairs." (in "choose-threes" w.story) "The counters are allocated as two teams of three." True "The group has not chosen a game."))
(defn total-answer [w]
  (cond (in "test-six" w.story) "Three pairs and two groups of three both use the same total of six counters." True "The six counters have not been checked in both arrangements."))
(defn marker-answer [w]
  (cond (in "ask-marker" w.story) "The store marker stays on its shelf and is not a game counter." True "The store marker remains at its usual place."))
(defn customer-answer [w]
  (cond (in "ask-customer" w.story) "Noel will pause and gather the pieces if a customer needs the table." True "The group has not discussed a customer needing the table."))

(setv story-type
 (connected-story "Six Counters Two Games" table.id
 "At the Weighing Table in Littlefield Store, Noel has six paper counters for a game. Naji can arrange them as three pairs for three people or two groups of three for two teams. Anwar offers to check the count. The table is public, and one side must remain available for customers."
 "Compare the arrangements and choose one game for the six counters."
 {"finish-pairs" #("finish-pairs" "Three people each make one pair.") "finish-threes" #("finish-threes" "Two teams each make a group of three.")}
 #(
  (Beat "ask-noel" "ask-noel" noel.id
   "Noel has set six paper counters beside the Weighing Table at Littlefield Store. ‘They are for a game, not for buying food,’ he tells Naji. ‘We can make three pairs for three people, or two groups of three for two teams. We have only six counters, so we must agree which game we are playing before anyone takes a turn.’ Anwar is working nearby and offers to be the checker."
   "Noel offers three pairs or two groups of three from the same six counters." :pattern "ask ?thing about the counters")
  (Beat "ask-naji" "ask-naji" naji.id
   "Naji puts the counters in a line. ‘If three people each get two, everyone can make their own pair. If two teams get three, each team must agree before moving its group,’ he says. Noel asks which he prefers. ‘I'd like to try how the groups look first. A pile can hide a missing counter.’ He suggests arranging them on the table without taking any away."
   "Naji wants to compare the arrangements before selecting a game." :pattern "ask ?thing about the groups" :after #("ask-noel"))
  (Beat "test-six" "test-six" anwar.id
   "Anwar counts six counters into one row, touching each once. Naji makes three pairs, then brings them back into one row and makes two groups of three. Noel checks that the same six are present each time. ‘Nothing has been added. The number of groups and the number in each group changed,’ Anwar says. Naji points to one counter that was nearly counted twice when it overlapped another. They separate the edges before deciding."
   "The same six counters made three pairs or two groups of three." :pattern "test the six counters with ?thing" :after #("ask-naji"))
  (Beat "check-table" "check-table" noel.id
   "Noel shows you the Weighing Table place marker. It belongs to the store and tells workers which table is which; it is not one of the counters. He may shift the marker, but leaves it on its shelf while the game is prepared. Naji asks whether a customer can still use the table. Noel clears one side and says the game will pause if the space is needed. The paper counters are their own game pieces, separate from the store fixture."
   "Noel kept the store marker on its shelf and left part of the table clear." :pattern "check the table with ?thing" :after #("test-six"))
  (Beat "ask-boundary" "ask-boundary" naji.id
   "Naji uses a finger to trace the open side of the table and the game side. A customer can reach the open side without crossing a row of pieces. You ask whether the boundary has to be marked on the table. Noel says no; he can move the game if someone needs more room. Naji practices gathering all six into his hand, leaving the store marker where it belongs. They set the pieces back in one row before choosing the arrangement."
   "Naji practiced gathering the game pieces to leave the customer side clear." :pattern "ask ?thing about the open side" :after #("check-table"))
  (Beat "ask-compare" "ask-compare" anwar.id
   "You ask Anwar whether a team of three counters is a better game than a pair. ‘It asks a different question,’ he says. ‘With pairs we can see three people each make two. With teams we can see two groups each make three and agree on the shape.’ Naji says he wants both questions eventually, but Noel reminds him that there is time for one game before the table may be needed. The six pieces have not yet been assigned."
   "Anwar explained the different question each grouping can show." :pattern "ask ?thing to compare the games" :after #("check-table"))
  (Beat "choose-pairs" "choose-pairs" naji.id
   "The group chooses three pairs. Noel gives Naji two counters, keeps two for himself, and offers the last two to Anwar. Each person will build a pair separately, and Anwar will check the whole set after all three turns. This early choice gives three individual places, but no team gets a group of three. The counters stay on the game side of the table while the customer side remains clear."
   "The six counters were allocated as three individual pairs." :pattern "choose three pairs with ?thing" :after #("check-table") :group "game" :reveal #(#(counters pairs)))
  (Beat "choose-threes" "choose-threes" naji.id
   "The group chooses two teams of three. Naji and Anwar will agree on one group; Noel will make the other and check it with them. Each team receives three counters. This early choice gives the teams larger groups to compare, but not a separate pair for each person. The counters stay on the game side of the table and Noel keeps the other side clear for a customer."
   "The six counters were allocated as two teams of three." :pattern "choose two threes with ?thing" :after #("check-table") :group "game" :reveal #(#(counters teams)))
  (Beat "try-pairs" "try-pairs" anwar.id
   "Naji places his two counters side by side. Noel makes a second pair, then Anwar a third. They leave gaps between pairs so no counter seems to belong to two people. Anwar counts two in each pair and six altogether. Naji moves his pair slightly closer together without touching anyone else's. The arrangement gives each person a turn, and the total stays six even though there are three separate groups."
   "Three people made one pair each; Anwar confirmed all six counters." :pattern "play the pair game with ?thing" :after #("choose-pairs"))
  (Beat "try-threes" "try-threes" anwar.id
   "Naji and Anwar discuss where to put their three counters. Naji makes a row; Anwar asks if they can spread the edges so all three are visible. They agree and move them together. Noel makes a second row of three. Anwar counts three in each and six altogether. The arrangement gives two teams something equal to compare, but Naji and Anwar share one group's decisions instead of each controlling a separate pair."
   "Two teams made groups of three and confirmed six counters altogether." :pattern "play the team game with ?thing" :after #("choose-threes"))
  (Beat "finish-pairs" "finish-pairs" noel.id
   "Noel gathers the three pairs back into one row and counts six. He keeps the paper counters with the game for another time. Naji says he liked having a pair he could move without asking a team. Anwar says the three spaces made it easy to see that each person had a turn. The game ends with the table clear for a customer and the store marker still on its shelf."
   "Three individual pairs were played and all six counters were gathered." :pattern "finish the pair game with ?thing" :after #("try-pairs") :group "ending" :reveal #(#(counters noel.id)))
  (Beat "finish-threes" "finish-threes" noel.id
   "Noel gathers the two groups back into one row and counts six. He keeps the paper counters with the game for another time. Naji says the team had to agree about spacing before moving its group; Anwar says both groups had the same count even though different people made them. The game ends with the table clear for a customer and the store marker still on its shelf."
   "Two team groups of three were played and all six counters were gathered." :pattern "finish the team game with ?thing" :after #("try-threes") :group "ending" :reveal #(#(counters noel.id)))
  (Beat "ask-marker" "ask-marker" noel.id
   "You ask whether the store marker can stand in as a seventh counter. Noel says no. ‘It marks this table. It isn't a piece that someone can win or move into a game.’ He points to its shelf and checks that the six paper counters are separate. Naji understands that the two things can sit near one another without having the same owner or purpose. Noel leaves the marker where the next worker can find it."
   "Noel kept the store marker separate from the six game counters." :pattern "ask ?thing about the marker" :after #("ask-noel"))
  (Beat "ask-overlap" "ask-overlap" anwar.id
   "Anwar places two paper counters with one edge over the other. From one side you can see only one whole circle. He separates them and you see two. ‘A pile can be correct, but it makes the count harder to check,’ he says. Naji tries placing all six without overlaps, then returns them to the row. The group has not chosen how many sets to make; they have only made the pieces easier to count."
   "Anwar showed how overlapping counters can hide part of a count." :pattern "ask ?thing about overlapping pieces" :after #("test-six"))
  (Beat "ask-pair" "ask-pair" naji.id
   "You ask whether a pair must be close together. Naji puts one counter at either end of the table and says they could belong to the same person, but a viewer might not know that. He brings them close and leaves a gap before the next pair. ‘The space between groups tells us which two go together,’ he says. Noel agrees that the gap is a way to show the grouping, not an extra counter."
   "Naji used spaces to show which two counters form a pair." :pattern "ask ?thing about a pair" :after #("test-six"))
  (Beat "ask-team" "ask-team" anwar.id
   "Anwar asks Naji what happens if two teammates want their three counters in different orders. Naji suggests each person explain why before moving the group. They practice with a row and a triangle. Both have three counters, so the choice of shape does not change the count. Anwar agrees to ask which arrangement the team wants. The team option would need agreement about the shape as well as a shared count."
   "Naji and Anwar practiced agreeing on a team arrangement without changing its count." :pattern "ask ?thing about a team" :after #("test-six"))
  (Beat "ask-customer" "ask-customer" noel.id
   "You ask what happens if a customer needs the game side of the table. Noel says he will ask the players to pause and gather the pieces, then leave the place marker alone. Naji offers to remember the groups while Anwar counts the counters into a row. Noel says the game can resume after the table is free; a customer should not have to step over pieces to reach a public shop table."
   "Noel will pause the game and gather the counters if a customer needs the table." :pattern "ask ?thing about a customer" :after #("check-table"))
  (Beat "ask-total" "ask-total" naji.id
   "Naji counts the counters as two, four, six in pairs. Then Anwar counts three and three. You ask whether those counts describe the same set. Naji puts all six back in one row to show that no piece was added or removed. ‘The groups changed, not the total,’ he says. Noel asks him to keep the two counts separate when explaining, so a listener knows whether he means the number in a group or the total."
   "Naji showed that two-three grouping methods keep the same total of six." :pattern "ask ?thing about the total" :after #("test-six"))
  (Beat "ask-return" "ask-return" noel.id
   "Noel takes an empty envelope for the counters. ‘At the end we count six into this, and I keep it with the game,’ he says. Anwar asks what happens if one is missing. Noel says they will look while they still know which table they used, rather than borrowing the store marker as a replacement. Naji counts the six again and leaves them on the game side until the group chooses."
   "Noel will count six counters into the game envelope afterward." :pattern "ask ?thing where the counters go afterward" :after #("check-table"))
  (Beat "ask-check" "ask-check" anwar.id
   "You ask Anwar how he will check without moving another player's pieces. He points from the open edge of the table and counts each piece once. Naji asks whether he can touch them if two overlap. ‘I'll ask first,’ Anwar says. Naji agrees for this practice and separates them himself. The checker can make the count visible without taking over someone else's turn."
   "Anwar will ask before moving another player’s counters during a check." :pattern "ask ?thing about checking" :after #("check-table")))
 :rooms [table.id store.id walk.id]
 :cast {noel.id table.id naji.id table.id anwar.id table.id}
 :props {marker.id None counters table.id pairs table.id teams table.id}
 :local {counters (Entity "feature" "the six paper counters" #("counters") "Six paper pieces for the counting game.") pairs (Entity "feature" "the three pair places" #("pair places") "Three spaces for two counters each.") teams (Entity "feature" "the two team places" #("team places") "Two spaces for three counters each.")}
 :fixtures [marker.id counters pairs teams]
 :aliases {noel.id #("noel") naji.id #("naji") anwar.id #("anwar")}
 :answers {"game" game-answer "total" total-answer "marker" marker-answer "customer" customer-answer}
 :village village))
(setv entry-room table.id anchor-facts #("littlefield-store-weighing-table" "littlefield-store" "littlefield-store-weighing-table-place-marker" "noel-kim" "anwar-hess" "naji-hess" "birch-walk")
 walkthroughs {"finish-pairs" #("ask noel about the counters" "ask naji about the groups" "test the six counters with anwar" "check the table with noel" "choose three pairs with naji" "play the pair game with anwar" "finish the pair game with noel") "finish-threes" #("ask noel about the counters" "ask naji about the groups" "test the six counters with anwar" "check the table with noel" "choose two threes with naji" "play the team game with anwar" "finish the team game with noel")})
(setv optional-walkthroughs {"finish-threes" #("ask noel about the counters" "ask noel about the marker" "ask naji about the groups" "test the six counters with anwar" "ask anwar about overlapping pieces" "ask naji about a pair" "ask anwar about a team" "ask naji about the total" "check the table with noel" "ask noel about a customer" "ask noel where the counters go afterward" "ask anwar about checking" "ask naji about the open side" "ask anwar to compare the games" "choose two threes with naji" "play the team game with anwar" "finish the team game with noel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
