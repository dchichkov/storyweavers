"A Replacement for the Missing Tool"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) rack (v.fact "fernwick-bike-shed-winter-rack") shed (v.one rack.id "building") street (v.one shed.id "street") beth (v.one shed.id "stewards") sam (v.fact "sam-flint") ewan (v.fact "ewan-knox") peg (v.fact "fernwick-bike-shed-winter-rack-rack-peg") spare "rack-replacement-driver" board "rack-replacement-board" screw "rack-replacement-screw" record "rack-replacement-loan-record" settlement "rack-replacement-note" holder "rack-replacement-outside-holder" ledger "rack-replacement-staff-record" before "rack-fit-before" after "rack-fit-after" mark "rack-fit-mark")
(assert (= "staff" (get shed.fields "access") (get rack.fields "access")))
(assert (shed.allowed? "manage" beth.id))
(assert (in sam.id (shed.targets "workers")))
(assert (in beth.id (ewan.targets "parent")))
(assert (= shed.id (peg.one "owner")))
(assert (= rack.id (get (v.initial-placement peg.id) 0)))
(assert (peg.allowed? "shift" beth.id))
(defn result-answer [w] (cond (in "finish-replace" w.story) "Beth accepted Sam's spare as the agreed replacement and placed it at Winter Rack; the original tool remains missing." (in "finish-search" w.story) "Sam kept his spare and the original loan remains open while they search for the missing tool." True "Beth and Sam have not settled the missing-tool loan."))
(defn test-answer [w] (if (in "test-fit" w.story) "Sam's spare turned the single practice screw on the separate board. The test does not prove it fits every screw or every job." "The spare has not yet been tested on the practice screw."))
(defn ownership-answer [w] (cond (in "finish-replace" w.story) "Sam gave the spare to the shed as the agreed replacement; the missing original has not been found." (in "finish-search" w.story) "Sam kept his own spare and still needs to settle the original loan with Beth." True "Sam owns the spare; Beth manages the shed's missing loan tool."))
(setv story-type (connected-story "A Replacement for the Missing Tool" street.id
 "Sam borrowed a small driver from Fernwick Bike Shed and cannot find it. Beth manages the shed and has its loan record at the staff Winter Rack. Sam offers his own spare as a replacement, but Beth wants to test one practice fit and decide whether she accepts it or would rather leave the loan open while they search."
 "Check the loan and the spare, then let Beth decide whether to accept a replacement or keep looking."
 {"finish-replace" #("finish-replace" "Beth accepts Sam's spare and records the agreed replacement.") "finish-search" #("finish-search" "Sam keeps the spare and the missing-tool loan remains open.")}
 #((Beat "ask-sam" "ask-sam" sam.id
   "Sam works at the staff Bike Shed. He says he borrowed the shed's small driver and cannot find it after looking where he expected it. He brings his own spare outside and offers it to Beth, rather than saying the missing tool has been returned. ‘It is mine to give if it suits the shed,’ he says."
   "Sam reported the missing borrowed driver and offered his own spare." :pattern "ask ?thing about the missing tool" :reveal #(#(spare sam.id) #(board street.id) #(screw board) #(before board) #(after board) #(mark before) #(holder street.id) #(settlement street.id)))
   (Beat "ask-beth" "ask-beth" beth.id
   "Beth manages the staff shed and its Winter Rack. She says the loan remains open until they agree what to do. She may accept Sam's spare as a replacement, or let him keep it while they search for the original. She wants to check the recorded loan and try the spare on one separate practice screw first."
   "Beth offered a replacement decision after a loan check and one fit test." :pattern "ask ?thing about the loan" :after #("ask-sam"))
   (Beat "ask-ewan" "ask-ewan" ewan.id
   "Ewan asks whether a driver that looks like the missing one is automatically the same tool. Beth says no. Sam's spare has its own owner and may fit differently. Ewan can watch the practice test and help write what the group actually decides, but will not enter the staff shed or take either tool."
   "Ewan agreed to distinguish Sam's spare from the missing original." :pattern "ask ?thing about the spare" :after #("ask-beth"))
   (Beat "check-record" "check-record" beth.id
   "Beth goes into the staff shed, checks the loan record at Winter Rack, and returns outside. She reports that Sam borrowed one small driver and the record is still open. The original has not been found. Ewan writes ‘one borrowed driver, not returned’ on a separate outside record; the shed's rack peg stays in its own place."
   "Beth checked that one borrowed driver has not been returned." :pattern "check the loan record with ?thing" :after #("ask-ewan") :reveal #(#(record street.id)))
   (Beat "check-spare" "check-spare" sam.id
   "Sam shows the end of his separate spare driver. He owns it and will keep it unless Beth accepts it as a replacement. The practice board has one ordinary flat slot in a screw. Beth says a test on this screw can show a useful fit here, but cannot prove the spare works for every job the missing tool did."
   "Sam identified his spare and the single practice screw for the fit test." :pattern "check the spare tip with ?thing" :after #("check-record"))
   (Beat "test-fit" "test-fit" sam.id
   "Sam seats the tip of the spare in the practice screw on the separate board and turns the screw a small amount. Its small mark moves from the first board reference to the second, while the tip stays in the slot. Ewan points out that they tried one screw, not the missing driver or every screw at the shed. Sam stops and keeps the spare in his hand."
   "Sam's spare turned one practice screw in the separate board." :pattern "test the spare on the board with ?thing" :after #("check-spare") :reveal #(#(mark after)))
   (Beat "compare-plans" "compare-plans" beth.id
   "Beth compares the choices. She can accept Sam's spare for the shed and record that the replacement settles this loan, while still saying the original is missing. Or Sam can keep his spare and continue the search, leaving the loan open. The single fit test helps her decide but does not force it."
   "Beth compared an agreed replacement with an open search." :pattern "compare the replacement plans with ?thing" :after #("test-fit"))
   (Beat "choose-replace" "choose-replace" beth.id
   "Beth chooses to accept Sam's spare as the replacement. Sam confirms he is giving his own tool to the shed, not merely lending it. Beth agrees that this settles the borrowed-tool loan while the original remains missing. Ewan will write both facts separately."
   "Beth accepted Sam's spare as a replacement while the original remains missing." :pattern "choose the replacement with ?thing" :after #("compare-plans") :group "plan")
   (Beat "write-replace" "write-replace" ewan.id
   "Ewan writes ‘Sam gave spare; Beth accepted it for the loan; original still missing’ on the separate note. Beth and Sam read it and agree it matches their decision. Ewan does not write that the original was found or that the one fit test proved every use."
   "Ewan recorded the agreed replacement and the still-missing original." :pattern "write the replacement note with ?thing" :after #("choose-replace") :reveal #(#(settlement street.id)))
   (Beat "give-spare" "give-spare" sam.id
   "Sam gives the spare directly to Beth. She checks it is the same tool they tried on the board and accepts it for the shed. Ewan watches the handoff; the practice board and screw remain outside. Beth will take the replacement inside herself."
   "Sam gave Beth the tested spare for the shed." :pattern "give the spare to beth with ?thing" :after #("write-replace") :reveal #(#(spare beth.id)))
   (Beat "finish-replace" "finish-replace" beth.id
   "Beth carries the accepted spare into the staff shed and places it at Winter Rack. She records the agreed replacement against the loan and returns outside. The original driver remains missing; the Winter Rack peg remains in its own place. Ewan leaves the separate note where the group can read it."
   "Beth placed the accepted replacement at the staff Winter Rack and settled the loan." :pattern "finish the replacement with ?thing" :after #("give-spare") :group "ending" :reveal #(#(spare rack.id)))
   (Beat "choose-search" "choose-search" beth.id
   "Beth chooses to keep the loan open while Sam looks again for the original. She thanks him for offering the spare but does not take it. Sam agrees that his spare remains his and that the borrowed tool is still due. The fit result is kept as a test, not treated as a transfer of ownership."
   "Beth chose to leave the loan open while Sam keeps his spare." :pattern "choose the later search with ?thing" :after #("compare-plans") :group "plan")
   (Beat "write-search" "write-search" ewan.id
   "Ewan writes ‘original still missing; loan open; Sam keeps spare’ on the separate note. Beth and Sam check the words. They agree to meet again after Sam checks the places he has not yet checked, without claiming the tool will be found."
   "Ewan recorded the open loan and Sam's retained spare." :pattern "write the search note with ?thing" :after #("choose-search") :reveal #(#(settlement street.id)))
   (Beat "return-spare" "return-spare" sam.id
   "Sam puts his spare in the separate outside holder, then takes it back into his own hand. Beth confirms she has not accepted it for the shed. Ewan leaves the practice board and screw on the work place. The original borrowed driver is still missing."
   "Sam retained his spare while the original loan stayed open." :pattern "keep the spare with ?thing" :after #("write-search") :reveal #(#(spare sam.id)))
   (Beat "finish-search" "finish-search" beth.id
   "Beth leaves the shed's original loan record open at Winter Rack. Sam keeps his spare and will search again; Ewan's separate note remains outside for this discussion. The rack peg has not moved. Nobody says the original was returned or that a replacement was accepted."
   "The original loan remains open and Sam keeps his spare." :pattern "finish the search plan with ?thing" :after #("return-spare") :group "ending")
   (Beat "ask-shed" "ask-shed" beth.id
   "Beth manages Fernwick Bike Shed, which is a staff place on Bracken Hill. Winter Rack is inside for staff too. She can check its record and carry an accepted tool in herself. Sam works there, but Ewan and the visitor remain on the public street for this discussion."
   "Beth explained the staff shed and outside decision." :pattern "ask ?thing about the shed" :after #("ask-beth"))
   (Beat "ask-peg" "ask-peg" beth.id
   "The Winter Rack peg belongs to the shed and stays at that staff place. Beth may shift it but has not offered it as the missing driver or as Sam's spare. The separate practice board and the proposed replacement are outside; neither is the rack peg."
   "Beth kept the canonical rack peg separate from the missing driver and spare." :pattern "ask ?thing about the rack peg" :after #("check-record"))
   (Beat "ask-search" "ask-search" sam.id
   "Sam says he has looked where he expected the borrowed driver to be and did not find it. He has not looked in every possible place. Beth says that is an honest report of a missing tool, not proof it cannot be found. They can keep searching if she does not accept a replacement."
   "Sam limited his search report to the places he actually checked." :pattern "ask ?thing about the search" :after #("check-record"))
   (Beat "ask-owner" "ask-owner" sam.id
   "Sam points to his spare. It was his before this discussion and remains his until he gives it and Beth accepts it for the shed. The borrowed driver belongs to the shed even though it is missing. Where one object is does not by itself change ownership of the other."
   "Sam distinguished ownership of the spare from the shed's missing tool." :pattern "ask ?thing about the spare owner" :after #("check-spare"))
   (Beat "ask-screw" "ask-screw" ewan.id
   "Ewan points to the single practice screw. It has a flat slot, and Sam can see whether the spare seats and turns it without slipping in this short test. Beth says that result will concern this screw and this turn; the group will not call every possible fit checked."
   "Ewan identified the one practice screw and limited the fit test." :pattern "ask ?thing about the practice screw" :after #("check-spare"))
   (Beat "ask-test" "ask-test" ewan.id
   "Ewan repeats the actual result: Sam seated the spare in the one practice screw and turned it a little. He did not compare it with the missing driver, which has not been found. Beth can use this limited evidence together with Sam's offer and what she thinks."
   "Ewan distinguished the tested spare from the unavailable original." :pattern "ask ?thing what the test showed" :after #("test-fit"))
   (Beat "ask-accept" "ask-accept" beth.id
   "Beth says accepting the replacement would be an agreement between her and Sam, not proof that the original came back. She would record the spare at the shed and the original as still missing. If she prefers a search, Sam keeps his spare and the loan remains open."
   "Beth explained what accepting a replacement would and would not mean." :pattern "ask ?thing about accepting" :after #("compare-plans"))
   (Beat "ask-note" "ask-note" ewan.id
   "Ewan wants the separate note to say both the decision and the status of the original. ‘Replacement accepted; original still missing’ is different from ‘original returned.’ Beth agrees. If no replacement is accepted, the note should instead say the loan remains open and Sam keeps his spare."
   "Ewan planned a note matching the decision and the missing original." :pattern "ask ?thing about the note" :after #("compare-plans")))
 :rooms [street.id shed.id rack.id] :cast {beth.id street.id sam.id street.id ewan.id street.id}
 :props {peg.id None ledger rack.id before None after None mark None spare None board None screw None record None settlement None holder None}
 :local {ledger (Entity "feature" "the staff loan record" #("staff record") "The loan record kept at the Winter Rack.") before (Entity "feature" "the first screw reference" #("first reference") "The screw mark starts at this board reference.") after (Entity "feature" "the second screw reference" #("second reference") "The screw mark reaches this board reference in the test.") mark (Entity "feature" "the screw test mark" #("test mark") "A small mark on the practice screw, compared against the board references.") spare (Entity "feature" "Sam's spare driver" #("spare" "spare driver") "Sam's own small driver, offered as a possible replacement.") board (Entity "feature" "the practice screw board" #("board") "A separate board with one practice screw.") screw (Entity "feature" "the practice screw" #("screw") "One flat-slot screw for a limited fit test.") record (Entity "feature" "the outside loan note" #("loan note") "A separate note of Beth's check of the staff loan record.") settlement (Entity "feature" "the replacement decision note" #("note" "decision note") "A note of the chosen loan decision and the missing original.") holder (Entity "feature" "Sam's outside tool holder" #("holder") "A separate holder for Sam's spare during the outside discussion.")}
 :fixtures [peg.id ledger before after mark spare board screw record settlement holder] :closed [shed.id rack.id] :open-holders {board "on" before "on" after "on" holder "on"} :aliases {beth.id #("beth") sam.id #("sam") ewan.id #("ewan")}
 :answers {"what happened to the missing-tool loan" result-answer "what did the spare fit test show" test-answer "who owns the spare driver" ownership-answer} :village v))
(defclass RackReplacement [story-type]
 (defn description [self item]
  (cond (= item ledger) (if (in "finish-replace" self.story) "The staff record says Beth accepted Sam's spare as the agreed replacement; the original remains missing." "The staff record says Sam's original tool loan remains open; the tool has not been returned.")
        (= item settlement) (cond (in "write-replace" self.story) "The note says Sam gave the spare, Beth accepted it for the loan, and the original remains missing."
                                  (in "write-search" self.story) "The note says the original remains missing, the loan is open, and Sam keeps his spare."
                                  True "A separate note for the decision about the missing loan tool.")
        True (.description (super) item))))
(setv story-type RackReplacement entry-room street.id anchor-facts #("fernwick-bike-shed-winter-rack" "fernwick-bike-shed-winter-rack-rack-peg" "fernwick-bike-shed" "bracken-hill" "beth-knox" "sam-flint" "ewan-knox")
 walkthroughs {"finish-replace" #("ask sam about the missing tool" "ask beth about the loan" "ask ewan about the spare" "check the loan record with beth" "check the spare tip with sam" "test the spare on the board with sam" "compare the replacement plans with beth" "choose the replacement with beth" "write the replacement note with ewan" "give the spare to beth with sam" "finish the replacement with beth") "finish-search" #("ask sam about the missing tool" "ask beth about the loan" "ask ewan about the spare" "check the loan record with beth" "check the spare tip with sam" "test the spare on the board with sam" "compare the replacement plans with beth" "choose the later search with beth" "write the search note with ewan" "keep the spare with sam" "finish the search plan with beth")})
(setv optional-walkthroughs {"finish-replace" #("ask sam about the missing tool" "ask beth about the loan" "ask beth about the shed" "ask ewan about the spare" "check the loan record with beth" "ask beth about the rack peg" "ask sam about the search" "check the spare tip with sam" "ask sam about the spare owner" "ask ewan about the practice screw" "test the spare on the board with sam" "ask ewan what the test showed" "compare the replacement plans with beth" "ask beth about accepting" "ask ewan about the note" "choose the replacement with beth" "write the replacement note with ewan" "give the spare to beth with sam" "finish the replacement with beth")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
