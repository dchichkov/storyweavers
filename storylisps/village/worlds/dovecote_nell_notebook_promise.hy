"Nell records Jo's request before Em arrives and asks to use a practice flower."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) nell (v.fact "nell-reed") jo (v.fact "jo-reed") em (v.fact "em-daw") book (v.fact "nell-reed-notebook") home (v.one nell.id "home") shop (v.fact "stone-arch-florist") road (v.one shop.id "street") table "nell-promise-table" page "nell-promise-page" entry "nell-promise-entry" rest "nell-promise-jo-rest" supply "nell-promise-supply" flower "nell-promise-jo-flower" spare "nell-promise-shop-flower" ribbon "nell-promise-ribbon" jig "nell-promise-test-mat" start "nell-promise-start" turned "nell-promise-turned" note-a "nell-promise-loan-note" note-b "nell-promise-spare-note")
(assert (= nell.id (book.one "owner")))
(assert (= home.id (book.one "kept-at")))
(assert (= #(home.id "desk") (v.initial-placement book.id)))
(assert (book.allowed? "take" nell.id))
(assert (book.allowed? "lend" nell.id))
(assert (not (book.allowed? "take" jo.id)))
(assert (= "public" (get shop.fields "access")))
(assert (shop.allowed? "manage" em.id))
(assert (in nell.id (shop.targets "workers")))
(assert (in jo.id (nell.targets "child")))
(assert (= "family" (get home.fields "access")))
(defn entry-answer [w]
 (if (in "record-keeping" w.story) "Nell's notebook records that Jo asked her to keep the paper flower until Jo asks for it." "Nell has not yet recorded a keeping request in her notebook."))
(defn em-answer [w]
 (cond (in "tell-em" w.story) "Nell told Em that Jo asked her to keep the flower until Jo asks for it; Em did not witness that agreement." (in "arrive-em" w.story) "Em sees Jo's flower but has not yet heard whether anyone made a keeping agreement." True "Em is not yet back at the florist after the agreement."))
(defn flower-answer [w]
 (cond (= (.get w.positions flower) jig) "Jo's flower is on the test mat under the agreed one-test loan." (= (.get w.positions flower) rest) "Jo's flower is at Jo's separate rest place." True "Jo's flower has not yet been set out."))
(defn plan-answer [w]
 (cond (in "finish-loan" w.story) "Em tested ribbon around Jo's flower under a one-test loan and returned the flower to Jo's rest." (in "finish-spare" w.story) "Jo kept their flower at the rest; Em tested ribbon around the separate shop practice flower." (in "return-flower" w.story) "The tested flower is back at Jo's rest; the final note remains." (in "check-loan" w.story) "Em checked the ribbon around Jo's flower; the flower has not yet been returned." (in "check-spare" w.story) "Em checked the ribbon around the shop flower; the final note remains." (in "turn-loan" w.story) "Jo's flower and ribbon remain on the mat after one turn; the result still needs to be checked." (in "set-loan" w.story) "Jo's flower and the ribbon are on the test mat; the turn has not yet happened." (in "turn-spare" w.story) "The shop flower and ribbon remain on the mat after one turn; the result still needs to be checked." (in "set-spare" w.story) "The shop flower and the ribbon are on the test mat; the turn has not yet happened." (in "choose-loan" w.story) "Jo agreed to a one-test loan; their flower remains at the rest until moved." (in "choose-spare" w.story) "Jo declined the loan; both flowers remain in their starting places." True "Jo has not yet decided whether Em may use their flower."))
(setv base (connected-story "Nell's Keeping Entry" road.id
 "Nell brings her own notebook to the public Stone Arch Florist. Jo has a paper flower and wants to ask Nell to keep it. Em will be outside while they talk; later, Em wants to discuss a short ribbon test. Jo will decide whether their flower can be used."
 "Record Jo's actual request, tell Em what they missed, and carry out the test Jo permits."
 {"finish-loan" #("finish-loan" "Em tests Jo's flower under a one-test loan, then returns it.") "finish-spare" #("finish-spare" "Jo keeps their flower while Em tests a separate shop flower.")}
 #(
 (Beat "ask-em" "ask-em" em.id
 "Em manages the public Stone Arch Florist on Pear Tree Row. Nell works here, and her child Jo has brought a paper flower. Em agrees that Nell and Jo may use the work table while they step outside for a short errand. ‘I'll ask before using Jo's flower when I return,’ Em says. No one has yet made a keeping agreement."
 "Em offers the work table and plans to ask before using Jo's flower." :pattern "ask ?thing about the work table")
 (Beat "ask-nell" "ask-nell" nell.id
 "Nell says she brought her own small notebook from the family home. She uses it for records she chooses to make; it is not the florist's book. ‘If Jo asks me to keep something, I can write exactly what we agree,’ she says. The notebook belongs to Nell and has not been offered to the visitor."
 "Nell brought her own notebook and can record an actual request." :after #("ask-em") :pattern "ask ?thing about her notebook")
 (Beat "ask-jo" "ask-jo" jo.id
 "Jo shows the paper flower they made. ‘I want to know where it will be while I work,’ they say. They are thinking of asking Nell to keep it for them, but have not yet made that request. Nell agrees to listen before writing anything in her notebook. Em stays on Pear Tree Row for the short errand."
 "Jo is thinking about a request about their own paper flower." :after #("ask-nell") :pattern "ask ?thing about the paper flower")
 (Beat "prepare" "prepare" nell.id
 "Nell and Jo go into the public florist and set out the work table Em offered. Nell places her actual notebook open to a blank work page. Jo puts their paper flower at a separate rest. A shop practice flower, a ribbon and a small test mat remain at their own places. Em stays outside and does not hear the next exchange."
 "Nell's notebook, Jo's flower and the separate test materials are set out." :after #("ask-jo") :pattern "set out the work table with ?thing" :reveal #(#(nell.id shop.id) #(jo.id shop.id) #(table shop.id) #(page book.id) #(book.id table) #(rest table) #(supply table) #(flower rest) #(spare supply) #(ribbon table) #(start table) #(turned table) #(jig start)))
 (Beat "inspect-book" "inspect-book" nell.id
 "Nell points to the blank work page of her own notebook. She can write on it without giving the whole notebook to someone else. Jo checks that the flower is at their rest, not already in the test mat. Em has not returned. Nell will wait for Jo's exact request before making an entry."
 "The notebook page is blank and Jo's flower remains at its rest." :after #("prepare") :pattern "inspect the notebook page with ?thing")
 (Beat "request-keeping" "request-keeping" jo.id
 "Jo asks Nell, ‘Please keep my paper flower at this rest until I ask for it.’ Nell repeats the request and agrees. Jo does not offer it for a test in that exchange. Em is still outside, so they do not hear the request or Nell's answer. The flower remains at the rest while Nell prepares to write."
 "Jo asked Nell to keep the flower and Nell agreed." :after #("inspect-book") :pattern "ask nell to keep the flower with ?thing")
 (Beat "record-keeping" "record-keeping" nell.id
 "Nell writes JO: KEEP THE PAPER FLOWER UNTIL JO ASKS on the open page of her actual notebook. Jo reads it and agrees that it matches the request and Nell's answer. The actual paper flower stays at Jo's rest; the ribbon and separate shop flower have not been used. Em remains outside and has not seen this entry."
 "Nell recorded Jo's actual keeping agreement in her notebook." :after #("request-keeping") :pattern "record the keeping request with ?thing" :reveal #(#(entry page)))
 (Beat "check-entry" "check-entry" jo.id
 "Jo points to the words on Nell's page and then to their own paper flower at the rest. ‘That says to ask me, not that nobody can ever use it,’ they say. Nell agrees that a later request still needs Jo's answer. The entry records their present agreement; it is not a loan to someone who was not there."
 "Jo checks that the entry records a keeping request, not a loan to anyone." :after #("record-keeping") :pattern "check the keeping entry with ?thing")
 (Beat "arrive-em" "arrive-em" nell.id
 "Nell calls Em back from Pear Tree Row. Em comes to the work table after Jo's request and Nell's entry. They see the paper flower at Jo's rest but have not heard the agreement or read the notebook. Em says they would like to test a ribbon around one paper flower and asks what the flower at the rest is for."
 "Em arrives after the agreement and sees the flower without knowing its terms." :after #("check-entry") :pattern "call em back with ?thing" :reveal #(#(em.id shop.id)))
 (Beat "ask-before" "ask-before" em.id
 "You ask Em whether Jo agreed to let anyone use the paper flower. ‘I can see it there, but I was outside and haven't heard what Jo and Nell agreed,’ Em says. They leave the flower at its rest and ask Nell to tell them. Seeing an object at the table does not tell Em its owner's terms."
 "Em says they missed the agreement and do not yet know its terms." :after #("arrive-em") :pattern "ask ?thing what they know first")
 (Beat "tell-em" "tell-em" nell.id
 "Nell tells Em, ‘Jo asked me to keep their paper flower at this rest until they ask for it, and I agreed. I wrote that on my work page.’ Jo confirms those words. Em thanks them and says they will ask Jo separately before using the flower for the ribbon test. Em did not witness the earlier exchange."
 "Nell reports Jo's request and her agreement to Em." :after #("ask-before") :pattern "tell em about the keeping request with ?thing")
 (Beat "ask-after" "ask-after" em.id
 "You ask Em again what was agreed. ‘Nell told me Jo asked her to keep the flower until Jo asks for it, and Jo confirmed that,’ Em says. ‘I wasn't here when they first agreed.’ Em can now ask a new question without claiming the first request was a loan."
 "Em names Nell and Jo as the people who told them, rather than claiming to have heard the first exchange." :after #("tell-em") :pattern "ask ?thing what they know now")
 (Beat "ask-test" "ask-test" em.id
 "Em asks Jo whether they may use Jo's paper flower for one short ribbon test and then return it to the same rest. ‘You can say no; the shop has a separate practice flower,’ they add. Jo says they want to check the test first. Nell leaves the notebook entry unchanged: the new loan has not yet been agreed."
 "Em asks Jo for a one-test loan and offers a separate shop flower." :after #("ask-after") :pattern "ask jo for the ribbon test with ?thing")
 (Beat "check-test" "check-test" jo.id
 "Jo checks the small test mat and loose ribbon. Em explains that one flower will be set on the mat, the ribbon placed around it, and the mat turned once while everyone watches. The group will check only whether the ribbon stays on that flower during this turn. Jo's flower and the shop flower remain at their separate starting places."
 "Jo checks the planned ribbon turn before deciding." :after #("ask-test") :pattern "check the ribbon test with ?thing")
 (Beat "discuss" "discuss" jo.id
 "Jo considers the request. They could lend their own flower to Em for one turn and have it returned to the same rest, or say no and let Em use the separate shop practice flower. Em accepts either answer and will not move Jo's flower before hearing it. Nell says her notebook still records the original keeping request in both plans."
 "Jo will choose whether the one-test loan is allowed." :after #("check-test") :pattern "discuss the flower choice with ?thing")
 (Beat "choose-loan" "choose-loan" jo.id
 "Jo agrees that Em may use their paper flower for one turn, then must return it to the same rest. Em repeats the limit and agrees. The flower remains at the rest, and the shop flower remains at its supply place until Em actually sets up the test. Nell leaves the original notebook entry unchanged."
 "Jo permits one test and asks for their flower back afterward." :after #("discuss") :group "choice" :pattern "allow one flower test with ?thing")
 (Beat "set-loan" "set-loan" em.id
 "With Jo's permission, Em moves Jo's actual paper flower from the rest to the test mat and places the ribbon around it. The separate shop flower stays at the supply place. The mat has not yet been turned. Jo checks the flower and ribbon in their actual positions before Em begins."
 "Jo's flower and the ribbon are set for the agreed test." :after #("choose-loan") :pattern "set jos flower for the test with ?thing" :reveal #(#(flower jig) #(ribbon flower)))
 (Beat "turn-loan" "turn-loan" em.id
 "Em turns the actual test mat once with Jo's flower and ribbon on it, then leaves it at the turned place. The ribbon remains around that same flower. Jo watches this turn; the shop flower remains unused at the supply place. Nell says they still need to inspect the result and return Jo's loan."
 "The test mat turned once with Jo's flower and ribbon." :after #("set-loan") :pattern "turn jos flower test with ?thing" :reveal #(#(jig turned)))
 (Beat "check-loan" "check-loan" jo.id
 "Jo checks the actual flower on the turned mat. The ribbon is still around it after this one turn. ‘That is the test I agreed to,’ they say. Em agrees to return the flower next rather than treat the result as permission to keep using it. The separate shop flower has not been tested."
 "Jo checked the ribbon after the one agreed turn." :after #("turn-loan") :pattern "check jos flower test with ?thing")
 (Beat "return-flower" "return-flower" em.id
 "Em removes the ribbon from Jo's flower and returns the actual flower to Jo's original rest, as agreed. The ribbon goes back to the table. Nell's keeping entry remains in her notebook, and the shop flower stays at its supply place. Jo checks that the one-test loan has ended."
 "Em returned the same flower to Jo's rest after one test." :after #("check-loan") :pattern "return jos flower with ?thing" :reveal #(#(flower rest) #(ribbon table)))
 (Beat "finish-loan" "finish-loan" nell.id
 "Nell writes JO'S FLOWER: ONE TURN CHECKED; RETURNED on a separate note beside her notebook. Jo and Em agree it describes the one-test check. The original keeping entry stays on Nell's page; Jo's flower is back at its rest and the separate shop flower remains at supply."
 "The loan test and return are recorded separately from the keeping entry." :after #("return-flower") :pattern "finish the flower loan test with ?thing" :reveal #(#(note-a table)))
 (Beat "choose-spare" "choose-spare" jo.id
 "Jo says no to lending their own flower for the test and asks that it remain at the rest. Em accepts and chooses the separate shop practice flower instead. Neither flower has moved yet, and Nell does not change the keeping entry. The ribbon still lies on the table."
 "Jo says no to the loan and Em accepts the separate practice flower." :after #("discuss") :group "choice" :pattern "keep jos flower at rest with ?thing")
 (Beat "set-spare" "set-spare" em.id
 "Em moves the actual shop practice flower from its supply place to the test mat and puts the ribbon around it. Jo's flower remains untouched at its rest. The mat has not yet been turned. Jo checks that the ribbon is on the separate shop flower, not on their own."
 "The separate shop flower and ribbon are set for the test." :after #("choose-spare") :pattern "set the shop flower for the test with ?thing" :reveal #(#(spare jig) #(ribbon spare)))
 (Beat "turn-spare" "turn-spare" em.id
 "Em turns the actual test mat once with the shop flower and ribbon on it, then leaves it at the turned place. The ribbon remains around the shop flower. Jo watches; their own flower stays at the rest. Nell says the group still needs to inspect this actual result before writing a note."
 "The test mat turned once with the separate shop flower." :after #("set-spare") :pattern "turn the shop flower test with ?thing" :reveal #(#(jig turned)))
 (Beat "check-spare" "check-spare" jo.id
 "Jo checks the shop flower on the turned mat and sees the ribbon is still around it. Their own flower remains at its rest and was not used. Em says the observation concerns this flower and one turn; it does not establish what would have happened with Jo's different flower."
 "Jo checked the shop flower after the turn; their own was not tested." :after #("turn-spare") :pattern "check the shop flower test with ?thing")
 (Beat "finish-spare" "finish-spare" nell.id
 "Nell writes SHOP FLOWER: ONE TURN CHECKED; JO'S KEPT AT REST on a separate note beside her notebook. Jo and Em agree. The original keeping entry remains on Nell's page, Jo's flower stays at the rest, and the shop flower and ribbon remain together on the turned mat."
 "The shop test is recorded without claiming Jo's flower was used." :after #("check-spare") :pattern "finish the shop flower test with ?thing" :reveal #(#(note-b table)))
 (Beat "ask-first-late" "ask-first-late" jo.id
 "Jo recalls asking Nell to keep the paper flower at the rest until they asked for it. Nell agreed and wrote that request in her notebook. Em was outside at the time, so Nell later told them and Jo confirmed it. Jo says the later ribbon request was a separate question."
 "Jo recalls the original request and the later report to Em." :after #("discuss") :pattern "ask ?thing about the first request")
 (Beat "ask-owner-late" "ask-owner-late" nell.id
 "Nell says the small notebook is hers and normally stays at her family home. She brought it to the work table herself and has not offered the book to the visitor. Jo's paper flower is Jo's; the notebook records their agreement but does not transfer ownership."
 "Nell identifies her notebook and Jo's separate flower." :after #("discuss") :pattern "ask ?thing about notebook ownership")
 (Beat "ask-missed-late" "ask-missed-late" em.id
 "Em remembers coming back after Nell and Jo had made their agreement. They could see the flower but had not heard the terms until Nell reported them and Jo confirmed. ‘I asked Jo a new question after that,’ Em says. They do not claim to have seen the original exchange."
 "Em recalls missing the first agreement and hearing the later report." :after #("discuss") :pattern "ask ?thing about returning to the table")
 ) :rooms [road.id shop.id home.id] :closed [home.id] :cast {nell.id road.id jo.id road.id em.id road.id}
 :props {book.id home.id table None page None entry None rest None supply None flower None spare None ribbon None jig None start None turned None note-a None note-b None}
 :local {table (Entity "feature" "florist work table" #("work table" "table") "The work table Em offered Nell and Jo.") page (Entity "feature" "Nell's work page" #("work page" "page") "A page in Nell's notebook for her own work record.") entry (Entity "item" "keeping entry" #("keeping entry" "entry") "JO: KEEP THE PAPER FLOWER UNTIL JO ASKS.") rest (Entity "feature" "Jo's flower rest" #("flower rest" "rest") "The separate place Jo chose for their paper flower.") supply (Entity "feature" "shop practice supply" #("supply place" "supply") "The separate place for the shop's practice flower.") flower (Entity "feature" "Jo's paper flower" #("jos flower" "paper flower") "The paper flower Jo made and owns.") spare (Entity "feature" "shop practice flower" #("shop flower" "practice flower") "A separate practice flower offered by Em.") ribbon (Entity "item" "test ribbon" #("ribbon" "test ribbon") "A loose ribbon for one agreed turn check.") jig (Entity "feature" "small test mat" #("test mat") "The mat Em can turn with one flower and ribbon on it.") start (Entity "feature" "mat starting place" #("starting place") "The starting position of the mat on the table.") turned (Entity "feature" "mat turned place" #("turned place") "The position after Em turns the mat once.") note-a (Entity "item" "loan test note" #("loan note") "JO'S FLOWER: ONE TURN CHECKED; RETURNED.") note-b (Entity "item" "shop test note" #("shop note") "SHOP FLOWER: ONE TURN CHECKED; JO'S KEPT AT REST.")}
 :fixtures [book.id table page entry rest supply flower spare ribbon jig start turned note-a note-b] :open-holders {table "on" page "on" book.id "in" rest "on" supply "on" flower "on" spare "on" jig "on" start "on" turned "on"} :aliases {nell.id #("nell") jo.id #("jo") em.id #("em") book.id #("notebook" "nells notebook")} :answers {"entry" entry-answer "em" em-answer "flower" flower-answer "plan" plan-answer "where is the notebook" (fn [w] (at-item w book.id))} :village v))
(setv story-type base entry-room road.id anchor-facts #("nell-reed-notebook" "nell-reed" "jo-reed" "em-daw" "dovecote-21-dove-street" "stone-arch-florist" "pear-tree-row"))
(setv common #("ask em about the work table" "ask nell about her notebook" "ask jo about the paper flower" "set out the work table with nell" "go to stone arch florist" "inspect the notebook page with nell" "ask nell to keep the flower with jo" "record the keeping request with nell" "check the keeping entry with jo" "call em back with nell" "ask em what they know first" "tell em about the keeping request with nell" "ask em what they know now" "ask jo for the ribbon test with em" "check the ribbon test with jo" "discuss the flower choice with jo"))
(setv walkthroughs {"finish-loan" (+ common #("allow one flower test with jo" "set jos flower for the test with em" "turn jos flower test with em" "check jos flower test with jo" "return jos flower with em" "finish the flower loan test with nell")) "finish-spare" (+ common #("keep jos flower at rest with jo" "set the shop flower for the test with em" "turn the shop flower test with em" "check the shop flower test with jo" "finish the shop flower test with nell"))})
(setv optional-walkthroughs {"finish-loan" (+ common #("ask jo about the first request" "ask nell about notebook ownership" "ask em about returning to the table" "allow one flower test with jo" "set jos flower for the test with em" "turn jos flower test with em" "check jos flower test with jo" "return jos flower with em" "finish the flower loan test with nell"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
