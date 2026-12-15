"Two Claims for Red Ribbon"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) counter (v.fact "littlefield-store-side-counter") store (v.one counter.id "building") road (v.one store.id "street") noel (v.one store.id "stewards") anwar (v.fact "anwar-hess") tess (v.fact "tess-lark") iona (v.fact "iona-bell") token (v.fact "littlefield-store-side-counter-claim-token") first "counter-claim-first-bag" second "counter-claim-second-bag" record "counter-claim-store-record" i-receipt "counter-claim-iona-receipt" t-receipt "counter-claim-tess-receipt" note "counter-claim-waiting-card")
(assert (= "public" (get store.fields "access"))) (assert (= "public" (get counter.fields "access"))) (assert (store.allowed? "manage" noel.id)) (assert (in anwar.id (store.targets "workers"))) (assert (= store.id (token.one "owner"))) (assert (= counter.id (get (v.initial-placement token.id) 0)))
(defn evidence [w] (cond (in "check-tess" w.story) "Tess's shown two mark matches the store record and the remaining two-mark bag. Iona separately checked her one mark." (in "choose-show" w.story) "Tess has exposed a two mark; Noel has not yet compared it with the record and bag." (in "check-iona" w.story) "Iona checked her one mark against the store record and one-mark bag. Tess's number mark is still private." True "Neither customer's receipt has yet been checked against the store record and a bag."))
(defn held [w] (cond (in "offer-tess" w.story) "Iona holds the checked one-mark bag; Tess holds the checked two-mark bag." (in "choose-hold" w.story) "Iona holds the checked one-mark bag; the two-mark bag and waiting card remain at the counter, with Tess's claim not settled." (in "offer-iona" w.story) "Iona holds the checked one-mark bag; the two-mark bag remains at the counter." (in "prepare" w.story) "Both closed bags remain at the counter." True "The two bags have not yet been set out."))
(defn private-answer [w] (if (in "choose-show" w.story) "Tess chose to show only her number mark and kept her private note folded." "Tess's number mark and private note remain folded."))
(setv base (connected-story "Two Claims for Red Ribbon" road.id
 "Tess and Iona have similar claims at the public Side Counter. Their receipts and Noel's separate record can establish which bag is which, but Tess chooses whether to show her number mark or leave her claim not settled."
 "Check only the evidence each customer agrees to show and leave the bags in the agreed hands or at the counter."
 {"finish-both" #("finish-both" "Both checked bags reach their customers.") "finish-hold" #("finish-hold" "Iona's checked bag is handed over; the other claim remains open.")}
 #(
 (Beat "ask-noel" "ask-noel" noel.id
  "Noel manages Littlefield Store. Tess and Iona have each come for a small roll of red ribbon kept at the Side Counter. Their requests sound alike, and two closed paper bags wait there. Noel says a similar description alone does not establish which bag goes with which receipt. The store claim token remains at its shelf."
  "Noel manages Littlefield Store." :pattern "ask ?thing about the two claims")
 (Beat "ask-tess" "ask-tess" tess.id
  "Tess says she has her own folded receipt. She would prefer not to show it unless she chooses to, because it also contains a private note. She is willing to leave her bag at the store if she does not show the number part today. Noel agrees not to open her receipt or treat silence as proof."
  "Tess says she has her own folded receipt." :pattern "ask ?thing about tesss receipt" :after #("ask-noel"))
 (Beat "ask-iona" "ask-iona" iona.id
  "Iona says she has her own receipt and is happy to show its number number to Noel. She wants her own roll, not whichever bag is left. Noel says he can compare the number with his separate store record and the marks on the actual bags. The group will not open either bag to guess."
  "Iona says she has her own receipt and is happy to show its number number to Noel." :pattern "ask ?thing about ionas receipt" :after #("ask-tess"))
 (Beat "visit" "visit" noel.id
  "Noel invites the group to the public Side Counter inside the public store. He will bring the two closed bags and his own record into view. Tess and Iona keep their own receipts. The claim token belongs to the store and stays on its shelf; it is not proof of either customer's order."
  "Noel invites the group to the public Side Counter inside the public store." :pattern "visit the side counter with ?thing" :after #("ask-iona") :reveal #(#(noel.id counter.id) #(anwar.id counter.id) #(tess.id counter.id) #(iona.id counter.id)))
 (Beat "prepare" "prepare" noel.id
  "Noel places two separate closed paper bags on the counter, each said to contain one red ribbon roll. One bag has a clear one mark and the other has a clear two mark. He sets out the store's separate record beside them. Iona holds her receipt and Tess holds her folded receipt. Neither bag has been handed over."
  "Noel places two separate closed paper bags on the counter, each said to contain one red ribbon roll." :pattern "set out the two bags with ?thing" :after #("visit") :reveal #(#(first counter.id) #(second counter.id) #(record counter.id) #(i-receipt iona.id) #(t-receipt tess.id)))
 (Beat "check-bags" "check-bags" anwar.id
  "Anwar points to the one mark on the first actual bag and the two mark on the second. Both people asked for red ribbon, so the shared description alone cannot distinguish the claims. Noel says the marks are useful only when compared with the record and with what each customer chooses to show."
  "Anwar points to the one mark on the first actual bag and the two mark on the second." :pattern "check the two bag marks with ?thing" :after #("prepare"))
 (Beat "read-store" "read-store" noel.id
  "Noel reads his own record: the one-mark bag is paired with a receipt marked one, and the two-mark bag with a receipt marked two. The record does not name either customer. He points to the matching actual bag marks. Tess says a number on a bag does not by itself prove who owns the receipt."
  "Noel reads his own record: the one-mark bag is paired with a receipt marked one, and the two-mark bag with a receipt marked two." :pattern "read the store record with ?thing" :after #("check-bags"))
 (Beat "show-iona" "show-iona" iona.id
  "Iona chooses to show Noel the number part of her own receipt. It has the one mark. Noel compares it to his record and to the one-mark bag. Iona confirms she is claiming that bag and agrees to take it after Noel checks. Her receipt remains in her hand; Tess's receipt remains folded."
  "Iona chooses to show Noel the number part of her own receipt." :pattern "show the receipt with ?thing" :after #("read-store"))
 (Beat "check-iona" "check-iona" noel.id
  "Noel points to Iona's one mark, the matching one entry in his record and the one mark on the actual first bag. Iona confirms those are the marks she meant. The two-mark bag and Tess's folded receipt have not been linked by this check. Noel can offer Iona her bag without guessing about Tess's."
  "Noel points to Iona's one mark, the matching one entry in his record and the one mark on the actual first bag." :pattern "check ionas receipt with ?thing" :after #("show-iona"))
 (Beat "offer-iona" "offer-iona" iona.id
  "Noel offers Iona the checked one-mark bag. Iona accepts it and holds it herself. Her receipt remains with her. The two-mark bag stays at the counter, and Tess has not yet shown her number mark. Taking the first bag does not prove the second is Tess's."
  "Noel offers Iona the checked one-mark bag." :pattern "offer iona her checked bag with ?thing" :after #("check-iona") :reveal #(#(first iona.id)))
 (Beat "discuss" "discuss" tess.id
  "Tess can show just the number part of her receipt while keeping her private note folded, or leave her receipt private and ask Noel to hold the remaining bag until she is ready to check. She agrees to either plan and will choose. Noel says the bag will not be given to her merely because it is the only one left."
  "Tess can show just the number part of her receipt while keeping her private note folded, or leave her receipt private and ask Noel to hold the remaining bag until she is ready to check." :pattern "discuss the remaining claim with ?thing" :after #("offer-iona"))
 (Beat "ask-tess-choice" "ask-tess-choice" tess.id
  "Tess points out that she can fold her receipt so only its number number is visible. She is willing to use that option but does not have to. If she keeps the receipt folded, she wants Noel to hold the bag and make no ownership claim from the remaining position. Iona agrees that her own checked handoff is separate."
  "Tess points out that she can fold her receipt so only its number number is visible." :pattern "ask ?thing about the private note" :after #("discuss"))
 (Beat "choose-show" "choose-show" tess.id
  "Tess chooses to show Noel only the number part of her receipt. She keeps the private note folded. The exposed mark is two. The receipt stays in her hand. Noel must still compare it to the actual two-mark bag and his own record before offering the bag."
  "Tess chooses to show Noel only the number part of her receipt." :pattern "choose to show the number mark with ?thing" :after #("ask-tess-choice") :group "choice")
 (Beat "check-tess" "check-tess" noel.id
  "Noel compares the two on Tess's shown receipt with the two entry in his own record and the two mark on the remaining actual bag. Tess confirms that she is claiming that bag. Her private note stays folded. Noel has checked the two marks against the record; the fact that the first bag went to Iona was not his evidence."
  "Noel compares the two on Tess's shown receipt with the two entry in his own record and the two mark on the remaining actual bag." :pattern "check tesss receipt with ?thing" :after #("choose-show"))
 (Beat "offer-tess" "offer-tess" tess.id
  "Noel offers Tess the checked two-mark bag. Tess accepts it and holds it with her folded receipt. Iona holds the separately checked one-mark bag. Neither bag has been opened for the comparison, and neither customer's receipt has been taken by the store."
  "Noel offers Tess the checked two-mark bag." :pattern "accept the checked bag with ?thing" :after #("check-tess") :reveal #(#(second tess.id)))
 (Beat "finish-both" "finish-both" noel.id
  "Noel checks both actual handoffs: Iona holds the one-mark bag and Tess holds the two-mark bag. Each voluntarily showed an number mark that matched the matching record and bag. Tess's private note remains folded and each person retains their own receipt. The store token remains at its shelf."
  "Noel checks both actual handoffs: Iona holds the one-mark bag and Tess holds the two-mark bag." :pattern "finish the two checked claims with ?thing" :after #("offer-tess") :group "ending")
 (Beat "choose-hold" "choose-hold" tess.id
  "Tess chooses to keep her receipt folded and asks Noel to hold the remaining bag. Noel agrees. He puts a separate waiting card beside the two-mark bag: not yet checked against Tess's receipt. Iona keeps the first bag. The waiting card does not call the remaining bag Tess's."
  "Tess chooses to keep her receipt folded and asks Noel to hold the remaining bag." :pattern "choose to keep the receipt folded with ?thing" :after #("ask-tess-choice") :group "choice" :reveal #(#(note counter.id)))
 (Beat "check-hold" "check-hold" anwar.id
  "Anwar points to the two-mark bag still at the counter and reads Noel's waiting card. Tess still holds her folded receipt, and nobody has seen its number mark. Noel says the record pairs the two mark with a receipt marked two, but the group cannot yet establish whether Tess holds that receipt."
  "Anwar points to the two-mark bag still at the counter and reads Noel's waiting card." :pattern "check the waiting bag with ?thing" :after #("choose-hold"))
 (Beat "finish-hold" "finish-hold" noel.id
  "Noel leaves the two-mark bag at the counter with the waiting card. Tess retains her folded receipt and can choose whether to show its number part later. Iona holds her separately checked one-mark bag. The remaining claim is explicitly not settled; no later collection or ownership has been claimed."
  "Noel leaves the two-mark bag at the counter with the waiting card." :pattern "finish the held claim with ?thing" :after #("check-hold") :group "ending")
 (Beat "ask-token" "ask-token" noel.id
  "Noel says the Side Counter claim token belongs to the store and stays on its shelf. He can lend or shift it, but has not offered it here. This check uses the two customers' own receipts and Noel's record. The token does not establish who holds either receipt and the visitor may not take it."
  "Noel says the Side Counter claim token belongs to the store and stays on its shelf." :pattern "ask ?thing about the claim token" :after #("visit"))
 (Beat "ask-evidence" "ask-evidence" anwar.id
  "Anwar says Iona's receipt confirmed her own one-mark claim. It did not establish who holds the receipt for the other bag. Noel has a two entry and a two-mark bag, but Tess has not yet shown her number mark. They must either ask Tess to show it or leave that claim open."
  "Anwar says Iona's receipt confirmed her own one-mark claim." :pattern "ask ?thing about the remaining bag" :after #("offer-iona"))
 (Beat "ask-privacy" "ask-privacy" tess.id
  "Tess says her private note is still folded. She can decide whether to show only the number on the receipt. Iona's checked bag has already been handed over, but that alone does not establish the remaining claim. Noel will wait for Tess's choice."
  "Tess's private note is folded and the remaining claim still needs her choice." :pattern "ask ?thing about privacy" :after #("discuss"))

 ) :rooms [road.id store.id counter.id] :cast {noel.id road.id anwar.id road.id tess.id road.id iona.id road.id} :props {token.id counter.id first None second None record None i-receipt None t-receipt None note None}
 :local {first (Entity "feature" "the one-mark bag" #("one bag" "first bag") "A closed paper bag with one mark.") second (Entity "feature" "the two-mark bag" #("two bag" "second bag") "A closed paper bag with two marks.") record (Entity "feature" "the store receipt record" #("store record") "Noel's separate record of the bag marks and receipt marks.") i-receipt (Entity "feature" "Iona's receipt" #("iona receipt") "Iona's own receipt.") t-receipt (Entity "feature" "Tess's folded receipt" #("tess receipt") "Tess's own receipt with a private note.") note (Entity "feature" "the waiting card" #("waiting card") "A card for an not settled claim.")}
 :fixtures [token.id first second record i-receipt t-receipt note] :aliases {noel.id #("noel") anwar.id #("anwar") tess.id #("tess") iona.id #("iona") token.id #("claim token")} :answers {"what do the receipts establish" evidence "where are the two bags" held "what did tess show" private-answer "where is the second bag" (fn [w] (at-item w second))} :village v))
(defclass CounterClaims [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "check-tess") (not (in "choose-show" self.story))) "Tess has not chosen to show her number mark.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-privacy") (or (in "choose-show" self.story) (in "choose-hold" self.story))) (.play-beat (super) (beat._replace :reply (private-answer self)))
  (and (= beat.id "ask-evidence") (or (in "choose-show" self.story) (in "choose-hold" self.story))) (.play-beat (super) (beat._replace :reply (evidence self)))
  (and (= beat.id "ask-tess-choice") (or (in "choose-show" self.story) (in "choose-hold" self.story))) (.play-beat (super) (beat._replace :reply (private-answer self)))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item note) "Noel's waiting card says the remaining bag has not been checked against Tess's receipt." (= item record) "The store record pairs bag mark one with receipt mark one and bag mark two with receipt mark two; it gives no customer names." True (.description (super) item))))
(setv story-type CounterClaims entry-room road.id anchor-facts #("littlefield-store-side-counter" "littlefield-store-side-counter-claim-token" "littlefield-store" "birch-walk" "noel-kim" "anwar-hess" "tess-lark" "iona-bell")
 walkthroughs {"finish-both" #("ask noel about the two claims" "ask tess about tesss receipt" "ask iona about ionas receipt" "visit the side counter with noel" "go to littlefield store" "go to side counter" "set out the two bags with noel" "check the two bag marks with anwar" "read the store record with noel" "show the receipt with iona" "check ionas receipt with noel" "offer iona her checked bag with iona" "discuss the remaining claim with tess" "ask tess about the private note" "choose to show the number mark with tess" "check tesss receipt with noel" "accept the checked bag with tess" "finish the two checked claims with noel") "finish-hold" #("ask noel about the two claims" "ask tess about tesss receipt" "ask iona about ionas receipt" "visit the side counter with noel" "go to littlefield store" "go to side counter" "set out the two bags with noel" "check the two bag marks with anwar" "read the store record with noel" "show the receipt with iona" "check ionas receipt with noel" "offer iona her checked bag with iona" "discuss the remaining claim with tess" "ask tess about the private note" "choose to keep the receipt folded with tess" "check the waiting bag with anwar" "finish the held claim with noel")})
(setv optional-walkthroughs {"finish-hold" #("ask noel about the two claims" "ask tess about tesss receipt" "ask iona about ionas receipt" "visit the side counter with noel" "go to littlefield store" "go to side counter" "ask noel about the claim token" "set out the two bags with noel" "check the two bag marks with anwar" "read the store record with noel" "show the receipt with iona" "check ionas receipt with noel" "offer iona her checked bag with iona" "ask anwar about the remaining bag" "discuss the remaining claim with tess" "ask tess about the private note" "choose to keep the receipt folded with tess" "check the waiting bag with anwar" "finish the held claim with noel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
