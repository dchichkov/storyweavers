"Four Cups for Two Tables"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) beads (village.fact "mel-kent-tally-beads") mel (village.one beads.id "owner") home (village.one beads.id "kept-at") row (village.one home.id "street") lia (village.fact "lia-kent") first "mel-cup-one" second "mel-cup-two" third "mel-cup-three" fourth "mel-cup-four" table-a "mel-first-table" table-b "mel-second-table" record "mel-cup-record")
(assert (= 4 (get beads.fields "count")))
(assert (= "count" (get beads.fields "use")))
(assert (= home.id (get (village.initial-placement beads.id) 0)))
(assert (= lia.id (mel.one "parent")))
(defn result-answer [w] (cond (in "finish-even" w.story) "Mel and Lia placed two cups at each table and kept the four-bead check." (in "finish-three" w.story) "Mel and Lia placed three cups at the first table and one at the second and kept the four-bead check." True "The cups have not been assigned to the two tables."))
(defn count-answer [w] (if (in "check-total" w.story) "Mel counted four cups once each with the four tally beads; a moved cup was not counted twice." "Mel has not completed the four-cup count."))
(defn tool-answer [w] "The tally beads belong to Mel; they used them to count and kept them after the check.")
(setv story-type
 (connected-story "Four Cups for Two Tables" row.id
 "On Milk Row, Mel and Lia are setting out four cups for two small tables. One table may need three, or the cups can be shared evenly. Mel has brought their four tally beads to keep track of the cups while they move them; they want to avoid counting a moved cup twice."
 "Count the cups, check both possible shares, and choose the arrangement."
 {"finish-even" #("finish-even" "Two cups go to each table.") "finish-three" #("finish-three" "Three cups go to the first table and one to the second.")}
 #((Beat "ask-mel" "ask-mel" mel.id
    "Mel holds their tally beads beside four cups on Milk Row. ‘One bead for each cup,’ they say. ‘If we move a cup and count it again, the total will be wrong.’ Mel owns the beads and will handle them while Lia moves the cups. They ask to count before deciding where the cups should go."
    "Mel offered their four tally beads for a one-cup-per-bead check." :pattern "ask ?thing about the cups" :reveal #(#(beads.id mel.id) #(first row.id) #(second row.id) #(third row.id) #(fourth row.id)))
   (Beat "ask-lia" "ask-lia" lia.id
    "Lia points to two tables beside the path. ‘The first group may need three cups; the other needs one or more. Or both groups can have two,’ she says. She has not promised a fifth cup. Mel asks her to keep the cups in sight while they count and to leave the walking path clear. Lia agrees."
    "Lia described shares of three and one or two and two from four cups." :pattern "ask ?thing about the tables" :after #("ask-mel"))
   (Beat "count-first" "count-first" mel.id
    "Mel lines the cups up and moves one bead for each cup, pointing from left to right. They stop after the fourth cup and show Lia all four beads. Lia moves the first cup to one table. Mel keeps its bead in the counted group: the cup has changed place but has not become a new cup."
    "Mel matched four beads to four cups and kept a moved cup in the count." :pattern "count the cups with ?thing" :after #("ask-lia") :reveal #(#(first table-a)))
   (Beat "check-total" "check-total" lia.id
    "Lia points to the cup on the table and the three still beside Mel. ‘One here and three there makes four,’ she says. Mel checks each against a bead without moving an extra bead for the first cup. The count follows the objects across the move. They can now try a share without inventing a fifth cup."
    "Lia and Mel checked one moved cup plus three remaining cups against four beads." :pattern "check the total with ?thing" :after #("count-first"))
   (Beat "try-even" "try-even" lia.id
    "Lia sets a second cup beside the first, then puts two cups at the other table. Mel counts two and two with the same four beads. Both tables have two, and no cup has disappeared. Lia brings the cups together again after the trial so the group can compare the other plan before choosing."
    "Lia tried two cups at each table and returned them for comparison." :pattern "try two and two with ?thing" :after #("check-total") :reveal #(#(first row.id)))
   (Beat "try-three" "try-three" mel.id
    "Mel asks Lia to put three cups at the first table and one at the second. They move three beads as Lia points to the first group and the last bead for the other cup. The total remains four. The first table has one more than in the even plan; the second has one fewer. Lia gathers the cups again without changing their number."
    "Mel checked a three-and-one share against the same four beads." :pattern "try three and one with ?thing" :after #("try-even"))
   (Beat "compare" "compare" lia.id
    "Lia says the even plan gives each table two cups. The other plan gives the first table three and leaves one for the second. Both use all four. Mel asks what the groups need before choosing; Lia says they can make either arrangement today, so the visitor may choose the plan to set out."
    "Lia compared the shares and offered either four-cup plan." :pattern "compare the shares with ?thing" :after #("try-three"))
   (Beat "agree-record" "agree-record" mel.id
    "Mel writes four on a small record and leaves room for the two table counts. They repeat that the beads count cups, not people or drinks. Lia will move the cups to the chosen tables and Mel will record each group once. The record stays with Mel so it can be checked after the move."
    "Mel prepared a record of the total and the chosen table counts." :pattern "agree the count with ?thing" :after #("compare") :reveal #(#(record mel.id)))
   (Beat "choose-even" "choose-even" lia.id
    "You choose two cups for each table. Lia places two at the first and two at the second. Mel records two and two and checks the four beads against the cups, pointing once to each. The arrangement shares the cups evenly; it does not add any cups for a later arrival."
    "Lia placed two cups at each table and Mel recorded two and two." :pattern "choose two at each with ?thing" :after #("agree-record") :group "plan" :reveal #(#(first table-a) #(second table-a) #(third table-b) #(fourth table-b)))
   (Beat "finish-even" "finish-even" mel.id
    "Mel reads the record aloud: two at the first table, two at the second, four in all. Lia points to the four actual cups and agrees. Mel keeps the beads and the record; the two tables remain set with two cups each."
    "Two cups remain at each table; Mel keeps the count record and beads." :pattern "finish the even share with ?thing" :after #("choose-even") :group "ending")
   (Beat "choose-three" "choose-three" lia.id
    "You choose three cups for the first table and one for the second. Lia places them in those groups. Mel records three and one and checks the four beads against the cups, pointing once to each. The first table has an extra cup compared with the even plan, while the second has one."
    "Lia placed three cups at the first table and one at the second." :pattern "choose three and one with ?thing" :after #("agree-record") :group "plan" :reveal #(#(first table-a) #(second table-a) #(third table-a) #(fourth table-b)))
   (Beat "finish-three" "finish-three" mel.id
    "Mel reads the record aloud: three at the first table, one at the second, four in all. Lia points to the four actual cups and agrees. Mel keeps the beads and the record; the first table remains set with three cups and the second with one."
    "Three cups remain at the first table and one at the second; Mel keeps the count record and beads." :pattern "finish the three and one share with ?thing" :after #("choose-three") :group "ending")
   (Beat "ask-path" "ask-path" lia.id
    "Lia shows Mel the space beside Milk Row where the two tables can stand. Someone can walk along the path without stepping between them or reaching over a cup. Mel keeps the beads in hand while Lia moves a table a little farther from the path. They agree to check the way again after setting the cups out."
    "Lia left a clear walking path beside the two tables." :pattern "ask ?thing about the path" :after #("ask-lia"))
   (Beat "ask-one" "ask-one" mel.id
    "Mel points to the first cup and moves one bead. They point to the second and move one more. Lia asks what a bead means. ‘One cup counted once,’ Mel says. It does not mean a person has arrived or a drink has been poured. They put the beads back to the start before counting all four cups."
    "Mel explained that each moved bead represents one counted cup." :pattern "ask ?thing what a bead means" :after #("ask-lia"))
   (Beat "ask-moved" "ask-moved" mel.id
    "Mel follows the first cup with a finger as Lia moves it to the table. Its bead stays in the counted group. Lia asks whether a new bead should move when the cup changes places. Mel says no: they are counting cups, and this is the same cup. They will only move a new bead for an uncounted cup."
    "Mel kept the same bead for the cup after it moved." :pattern "ask ?thing about the moved cup" :after #("count-first"))
   (Beat "ask-again" "ask-again" lia.id
    "Lia asks Mel to count the cup on the first table and the three still beside it. Mel points once to each, following the same four beads. Lia points to the first cup again by mistake; Mel explains that pointing twice does not make a second cup. They start again and finish with four distinct cups."
    "Mel and Lia checked all four cups once despite a repeated point." :pattern "ask ?thing to count again" :after #("check-total"))
   (Beat "ask-fifth" "ask-fifth" lia.id
    "You ask where a fifth cup would go. Lia says there are only four in this task and she has not offered another. Mel shows the four beads and the four cups. If another cup arrives later, they can make a new count and ask the two groups what they need. It would not be part of today's checked share."
    "Lia has offered four cups, and a later cup would need a new count." :pattern "ask ?thing about another cup" :after #("check-total"))
   (Beat "ask-even" "ask-even" mel.id
    "Mel checks the even trial by pointing to the first table twice and the second table twice. Lia asks whether ‘even’ means four cups at each. Mel shows the same four cups split between two places: two and two make four, not eight. They return the beads to the start before the next trial."
    "Mel checked that two at each table uses four cups in all." :pattern "ask ?thing about the even share" :after #("try-even"))
   (Beat "ask-three" "ask-three" lia.id
    "Lia points to the three cups in the first group and then the single cup in the other. Mel counts the groups separately and checks the total once. Lia asks whether the single cup is left over. Mel says it has a place at the second table; all four cups are assigned in this plan."
    "The three-and-one trial assigned every cup to a table." :pattern "ask ?thing about the single cup" :after #("try-three"))
   (Beat "ask-difference" "ask-difference" mel.id
    "Mel compares the first table in the two trials. It had two cups in the even plan and three in the other, so it gains one. The second table goes from two to one and loses one. Lia points out that moving a cup between tables changes the shares but not the total. Mel agrees and keeps all four beads."
    "Mel found that moving one cup changes the shares without changing the total." :pattern "ask ?thing about the difference" :after #("try-three"))
   (Beat "ask-people" "ask-people" lia.id
    "Lia asks whether four cups prove four people will come. Mel says no: the beads count the cups in front of them. A person might need more than one cup, or some cups might remain unused. They are arranging the objects Lia offered; they have not counted the people or promised how many will arrive."
    "Mel distinguished four cups from an unknown number of people." :pattern "ask ?thing about the people" :after #("compare"))
   (Beat "ask-record" "ask-record" mel.id
    "Mel points to the total on their record and the two blank places for table counts. They will write the chosen counts only after Lia has set the cups down. Lia agrees to point to each cup once so the record can be checked against the arrangement rather than just copied from the plan."
    "Mel will fill in the table counts after checking the actual cups." :pattern "ask ?thing about the record" :after #("agree-record"))
   (Beat "ask-change" "ask-change" lia.id
    "You ask whether the share can change if a group needs another cup. Lia says the people at the tables can ask, then she and Mel can move a cup and change the record. The original total remains four unless a cup is added or removed. They will not silently change the written counts and leave the cups elsewhere."
    "Lia will change the record if a cup moves between tables." :pattern "ask ?thing about changing the share" :after #("agree-record"))
   (Beat "ask-choice" "ask-choice" mel.id
    "Mel names both arrangements once more: two and two, or three and one. Lia confirms she can set out either and that both use the same four cups. The visitor may choose; afterward Mel will point to each cup and keep the beads. Neither arrangement claims to know how many people will come."
    "Mel and Lia accepted either share and will check the actual cups." :pattern "ask ?thing which share to use" :after #("agree-record"))
   (Beat "ask-beads" "ask-beads" mel.id
    "You ask to take the tally beads. Mel says they are theirs and they brought them to count the cups. They may lend them, but have not offered them for someone else to take home. Lia can move the cups while Mel handles the beads. After the check Mel will keep the beads and their record."
    "Mel retained their tally beads and offered to use them for the count." :pattern "ask ?thing about the beads" :after #("ask-mel")))
 :rooms [row.id home.id] :cast {mel.id row.id lia.id row.id}
 :props {beads.id None first None second None third None fourth None table-a row.id table-b row.id record None}
 :local {first (Entity "feature" "the first cup" #("first cup") "One of four cups for the two tables.") second (Entity "feature" "the second cup" #("second cup") "One of four cups for the two tables.") third (Entity "feature" "the third cup" #("third cup") "One of four cups for the two tables.") fourth (Entity "feature" "the fourth cup" #("fourth cup") "One of four cups for the two tables.") table-a (Entity "feature" "the first table" #("first table") "One of the two tables beside Milk Row.") table-b (Entity "feature" "the second table" #("second table") "The other table beside Milk Row.") record (Entity "feature" "Mel's cup record" #("record") "The total and the two chosen table counts.")}
 :fixtures [beads.id first second third fourth table-a table-b record] :closed [home.id] :open-holders {table-a "on" table-b "on"} :aliases {mel.id #("mel") lia.id #("lia")}
 :answers {"how were the cups shared" result-answer "how did mel count the cups" count-answer "who keeps the tally beads" tool-answer} :village village))
(setv entry-room row.id anchor-facts #("mel-kent-tally-beads" "mel-kent" "lia-kent" "eastgate-25-milk-row" "milk-row")
 walkthroughs {"finish-even" #("ask mel about the cups" "ask lia about the tables" "count the cups with mel" "check the total with lia" "try two and two with lia" "try three and one with mel" "compare the shares with lia" "agree the count with mel" "choose two at each with lia" "finish the even share with mel") "finish-three" #("ask mel about the cups" "ask lia about the tables" "count the cups with mel" "check the total with lia" "try two and two with lia" "try three and one with mel" "compare the shares with lia" "agree the count with mel" "choose three and one with lia" "finish the three and one share with mel")})
(setv optional-walkthroughs {"finish-even" #("ask mel about the cups" "ask mel about the beads" "ask lia about the tables" "ask lia about the path" "ask mel what a bead means" "count the cups with mel" "ask mel about the moved cup" "check the total with lia" "ask lia to count again" "ask lia about another cup" "try two and two with lia" "ask mel about the even share" "try three and one with mel" "ask lia about the single cup" "ask mel about the difference" "compare the shares with lia" "ask lia about the people" "agree the count with mel" "ask mel about the record" "ask lia about changing the share" "ask mel which share to use" "choose two at each with lia" "finish the even share with mel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
