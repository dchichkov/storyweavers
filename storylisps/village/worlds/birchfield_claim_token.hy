"The Token and the Two Parcels"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) store (village.fact "littlefield-store") counter (village.fact "littlefield-store-side-counter") token (village.fact "littlefield-store-side-counter-claim-token") noel (village.one store.id "stewards") anwar (village.fact "anwar-hess") street (village.one store.id "street") first "store-first-parcel" second "store-second-parcel" card "store-parcel-card")
(assert (= "public" (get store.fields "access") (get counter.fields "access")))
(assert (= counter.id (get (village.initial-placement token.id) 0)))
(assert (= store.id (token.one "owner")))
(assert (token.allowed? "lend" noel.id))
(defn result-answer [w] (cond (in "finish-token" w.story) "Noel lent the claim token to Anwar for the first parcel; the second remains with Noel." (in "finish-card" w.story) "Noel kept the claim token and gave Anwar a separate claim card for the first parcel; the second remains with Noel." True "Noel and Anwar have not chosen how to mark the first parcel."))
(defn evidence-answer [w] (if (in "compare-parcels" w.story) "The two parcels look alike, so Noel and Anwar checked their separate marks rather than guessing from size." "The parcels have not yet been compared."))
(defn owner-answer [w] "The claim token belongs to Littlefield Store; Noel may lend it and remains responsible for it.")
(setv story-type
 (connected-story "The Token and the Two Parcels" store.id
 "At Littlefield Store, Noel has two similar parcels waiting at the Side Counter. Anwar will return for one after a short errand. Noel can lend the store's claim token or give Anwar a separate card, but both need a clear way to identify the right parcel without opening either."
 "Compare the parcels and agree how Anwar will claim the first one."
 {"finish-token" #("finish-token" "Anwar borrows the token for the first parcel.") "finish-card" #("finish-card" "Anwar takes a separate card while Noel keeps the token.")}
 #((Beat "ask-noel" "ask-noel" noel.id
    "Noel points to two parcels at the Side Counter. ‘Anwar will collect one after an errand,’ she says. ‘They look much alike, and I would rather check a mark than ask him to open both.’ The claim token belongs to the store. Noel can lend it, or she can keep it here and give Anwar a separate card naming the right parcel."
    "Noel offered a borrowed store token or a separate card for the first parcel." :pattern "ask ?thing about the parcels" :reveal #(#(first store.id) #(second store.id) #(token.id noel.id)))
   (Beat "ask-anwar" "ask-anwar" anwar.id
    "Anwar says he can return after his errand and show Noel whichever claim sign they choose. He does not want the other person's parcel. He asks what the token means: Noel says she will agree its use for this particular parcel and take it back when the parcel is collected. A token by itself does not prove the contents of either parcel."
    "Anwar will return for his parcel and understands that the token identifies the agreed claim." :pattern "ask ?thing about collecting" :after #("ask-noel"))
   (Beat "compare-parcels" "compare-parcels" noel.id
    "Noel sets the two parcels side by side without opening them. They are close in size and wrapped alike. On the first she finds a small mark that matches the note Anwar gave her; the second has a different mark. Anwar checks the first mark too. They agree not to use size alone or reveal either parcel's contents to tell them apart."
    "Noel and Anwar matched the first parcel by its mark rather than its size." :pattern "compare the parcels with ?thing" :after #("ask-anwar"))
   (Beat "check-token" "check-token" noel.id
    "Noel holds the store token beside the first parcel. She says she can lend it to Anwar as their agreed sign for this parcel, but it has no mark showing the contents. Anwar repeats the first parcel's mark and asks her to keep the second parcel separate. Noel does so; if the token is used, she will ask for it back at collection."
    "Noel tied the possible token loan to the checked first parcel." :pattern "check the token with ?thing" :after #("compare-parcels"))
   (Beat "make-card" "make-card" anwar.id
    "Anwar asks Noel to write the first parcel's mark on a separate card. She does and reads it back to him. The card does not describe what is inside. Anwar matches it to the mark on the first parcel while Noel keeps the second beside her. Now the group has a second possible claim sign without having lent the store token."
    "Noel wrote a separate claim card matching the first parcel's mark." :pattern "make a claim card with ?thing" :after #("check-token") :reveal #(#(card store.id)))
   (Beat "test-claim" "test-claim" noel.id
    "Noel turns the first parcel so its mark can be seen and covers the second mark with her hand. Anwar identifies the first from the claim card. They then look at the second and see that its mark differs. Noel points out that the test does not show who owns the second parcel; it only distinguishes these two waiting parcels."
    "Anwar used the first parcel's mark to distinguish it from the second." :pattern "test the claim with ?thing" :after #("make-card"))
   (Beat "agree-return" "agree-return" anwar.id
    "Anwar repeats the plan: he will come back to Noel, show the chosen sign, and check the first parcel's mark before taking it. If he borrows the token, he will return it to the store at collection. If he takes the card, Noel will keep the token at the counter. They have not collected the parcel yet."
    "Anwar agreed to check the mark at collection and return the token if borrowed." :pattern "agree the return with ?thing" :after #("test-claim"))
   (Beat "choose-token" "choose-token" noel.id
    "You choose the token. Noel lends the store's claim token to Anwar for the first parcel and keeps the separate card with the parcels. Anwar repeats that the token comes back at collection. Noel keeps both parcels for now; the second remains separate."
    "Noel lent Anwar the claim token and kept both parcels." :pattern "choose the token with ?thing" :after #("agree-return") :group "plan" :reveal #(#(token.id anwar.id) #(card noel.id) #(first noel.id) #(second noel.id)))
   (Beat "finish-token" "finish-token" anwar.id
    "Anwar checks that he has the token before leaving for his errand. Noel points once more to the first parcel's mark and keeps it apart from the second. The parcel remains at the store until Anwar returns; the token is a loan, not a a gift of the token."
    "Anwar borrowed the token for a later claim; Noel kept both parcels." :pattern "finish the token plan with ?thing" :after #("choose-token") :group "ending")
   (Beat "choose-card" "choose-card" noel.id
    "You choose the separate card. Noel gives it to Anwar and keeps the store token with her. Anwar reads the mark on the card once more. Noel keeps both parcels for now, with the second separate, and agrees to compare the card and first parcel when he returns."
    "Noel gave Anwar the claim card and retained the store token." :pattern "choose the card with ?thing" :after #("agree-return") :group "plan" :reveal #(#(card anwar.id) #(token.id noel.id) #(first noel.id) #(second noel.id)))
   (Beat "finish-card" "finish-card" anwar.id
    "Anwar checks that he has the card before leaving for his errand. Noel puts the store token back at the Side Counter and keeps the first parcel apart from the second. The parcel stays in the store until Anwar returns and they compare its mark with the card."
    "Anwar took the separate card; Noel returned the token and kept both parcels." :pattern "finish the card plan with ?thing" :after #("choose-card") :group "ending" :reveal #(#(token.id counter.id)))
   (Beat "ask-size" "ask-size" anwar.id
    "Anwar places a hand beside each parcel without moving or opening either one. Their sizes look almost the same. Noel asks if he can tell which is his just by looking at the shape. He cannot, so they turn the parcels only enough to see their separate marks. Anwar agrees that a guess based on size could send the wrong parcel away."
    "Anwar found the similar sizes did not identify the parcel." :pattern "ask ?thing about the parcel sizes" :after #("compare-parcels"))
   (Beat "ask-second" "ask-second" noel.id
    "Noel says the second parcel is waiting for someone else. She will keep it at the Side Counter and will not tell Anwar what is inside. Anwar asks if the different mark is enough to keep the parcels apart. Noel says it distinguishes these two while they are together, but she will still check the claim at collection rather than hand either one over by guess."
    "Noel kept the second parcel separate and did not describe its contents." :pattern "ask ?thing about the second parcel" :after #("compare-parcels"))
   (Beat "ask-mark" "ask-mark" anwar.id
    "Anwar describes the small mark on the first parcel to Noel. She points to the matching mark on the note he gave her and asks him to check it again in the light. He does. They do not write the contents on the outside: the mark is enough for this comparison, and neither parcel needs to be opened for the test."
    "Anwar matched the first parcel's mark with his earlier note." :pattern "ask ?thing about the first mark" :after #("compare-parcels"))
   (Beat "ask-token-use" "ask-token-use" noel.id
    "Noel explains that the token will mean this particular claim because she and Anwar agree on it now. It does not carry the parcel's contents or identify every parcel in the store. When Anwar returns, she will use the token as a reminder and check the mark again before handing anything over. Anwar agrees to bring it back with him."
    "Noel limited the meaning of the token to the agreed claim and a later check." :pattern "ask ?thing what the token means" :after #("check-token"))
   (Beat "ask-card-use" "ask-card-use" anwar.id
    "Anwar holds the separate card beside the first parcel. The marks match, while the second parcel has a different mark. He asks whether the card tells someone what is inside. Noel says it does not; it carries only the outside mark they checked together. If they choose this plan, he will show her the card when he returns."
    "Anwar checked that the card shows the outside mark, not the contents." :pattern "ask ?thing what the card shows" :after #("make-card"))
   (Beat "ask-mix" "ask-mix" noel.id
    "You ask what happens if the parcels are moved before Anwar returns. Noel says she will keep them separate, but the mark still matters if their positions change. She asks Anwar to identify the first by the mark rather than by saying it was on the left. They repeat the comparison with the parcels in the opposite order. The checked mark still points to the first."
    "Noel and Anwar identified the first parcel after the positions were changed." :pattern "ask ?thing about changing places" :after #("test-claim"))
   (Beat "ask-lost" "ask-lost" anwar.id
    "Anwar asks what happens if he loses the chosen sign. Noel says he should come back and speak with her; she can check the original note and the parcel rather than giving it to the first person who asks. She will not promise a handoff without checking. Anwar agrees not to treat a lost token as permission for somebody else to collect the parcel."
    "Noel will check the original note if Anwar loses the chosen sign." :pattern "ask ?thing about a lost sign" :after #("agree-return"))
   (Beat "ask-time" "ask-time" anwar.id
    "Anwar says his errand is short but he cannot name an exact return time. Noel agrees to hold the parcel at the store while they wait. She asks him to tell her if he needs another person to collect it instead; that would need a separate agreement. The token or card describes the plan they have made today, not an open offer to anyone."
    "Noel will hold the parcel for Anwar, with a separate agreement needed for another person to collect it." :pattern "ask ?thing about the errand" :after #("agree-return"))
   (Beat "ask-return" "ask-return" noel.id
    "Noel shows the usual place for the token at the Side Counter. If she lends it, Anwar can hand it back when they have checked the parcel. If they choose the card instead, Noel can return the token now. In both plans the store retains ownership. The group leaves the token in Noel's hand while making the choice."
    "Noel will return the token to its counter after the agreed claim or keep it there." :pattern "ask ?thing about returning the token" :after #("agree-return"))
   (Beat "ask-contents" "ask-contents" anwar.id
    "You ask Anwar to describe what is in his parcel. He says he would rather leave it wrapped until he collects it. Noel points to the checked outside mark and agrees that the group has enough information for this claim without opening it. The second parcel stays closed too; its different mark is all they need for the comparison."
    "Anwar kept the parcel closed while Noel used the outside mark." :pattern "ask ?thing about the contents" :after #("agree-return"))
   (Beat "ask-preference" "ask-preference" noel.id
    "Noel says the token is easy to recognize when Anwar returns, but it must come back to the store. Anwar likes the card because it carries the mark directly, but he is willing to borrow and return the token. They agree that either plan can work if Noel checks the first parcel's mark at collection. They ask you to choose the sign for this errand."
    "Noel and Anwar compared the token loan with the marked card." :pattern "ask ?thing which sign to use" :after #("agree-return"))
   (Beat "ask-proof" "ask-proof" anwar.id
    "Anwar points to the token and then to the card. ‘Neither one opens the parcel or tells me what is inside,’ he says. Noel agrees: their use is to help the two of them return to the checked claim. If the mark does not match when he comes back, they will stop and check before handing over anything."
    "Anwar and Noel will stop if the later parcel mark does not match." :pattern "ask ?thing what the sign proves" :after #("agree-return"))
   (Beat "ask-owner" "ask-owner" noel.id
    "You ask whether the token belongs to Anwar if he carries it. Noel says no: it belongs to Littlefield Store, and she may lend it for an agreed claim. Anwar says he will bring it back when he collects the parcel. A separate card is another option if they prefer the token to stay at the counter."
    "Noel explained that the token still belongs to the store if lent." :pattern "ask ?thing who owns the token" :after #("ask-noel")))
 :rooms [store.id counter.id street.id] :cast {noel.id store.id anwar.id store.id}
 :props {token.id None first None second None card None}
 :local {first (Entity "feature" "the first parcel" #("first parcel") "A wrapped parcel with the mark Noel checked with Anwar.") second (Entity "feature" "the second parcel" #("second parcel") "A similar wrapped parcel with a different mark.") card (Entity "feature" "the separate claim card" #("claim card") "A card with the first parcel's checked mark.")}
 :fixtures [token.id first second card] :aliases {noel.id #("noel") anwar.id #("anwar")}
 :answers {"how will anwar claim the parcel" result-answer "how did they tell the parcels apart" evidence-answer "who owns the token" owner-answer} :village village))
(setv entry-room store.id anchor-facts #("littlefield-store-side-counter-claim-token" "littlefield-store-side-counter" "littlefield-store" "noel-kim" "anwar-hess" "birch-walk")
 walkthroughs {"finish-token" #("ask noel about the parcels" "ask anwar about collecting" "compare the parcels with noel" "check the token with noel" "make a claim card with anwar" "test the claim with noel" "agree the return with anwar" "choose the token with noel" "finish the token plan with anwar") "finish-card" #("ask noel about the parcels" "ask anwar about collecting" "compare the parcels with noel" "check the token with noel" "make a claim card with anwar" "test the claim with noel" "agree the return with anwar" "choose the card with noel" "finish the card plan with anwar")})
(setv optional-walkthroughs {"finish-token" #("ask noel about the parcels" "ask noel who owns the token" "ask anwar about collecting" "compare the parcels with noel" "ask anwar about the parcel sizes" "ask noel about the second parcel" "ask anwar about the first mark" "check the token with noel" "ask noel what the token means" "make a claim card with anwar" "ask anwar what the card shows" "test the claim with noel" "ask noel about changing places" "agree the return with anwar" "ask anwar about a lost sign" "ask anwar about the errand" "ask noel about returning the token" "ask anwar about the contents" "ask noel which sign to use" "ask anwar what the sign proves" "choose the token with noel" "finish the token plan with anwar")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
