"Zaki tests a practice sieve before sorting round counters."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) number-tray (village.fact "copper-key-box-number-tray") scoop (village.fact "copper-key-box-number-tray-sorting-scoop") shop (village.fact "copper-key-box") street (village.one shop.id "street") zaki (village.fact "zaki-ames") mira (village.fact "mira-kaur") ren (village.fact "ren-tan") mixed "number-mixed-place" small-cup "number-small-cup" large-cup "number-large-cup" small "number-two-small-balls" large "number-two-large-balls" test "number-test-sieve" refsmall "number-reference-small" reflarge "number-reference-large" refcup "number-reference-cup" spare "zaki-sieve-practice-set" note "number-sort-note")
(assert (= (get number-tray.fields "access") "staff"))
(assert (= (number-tray.one "building") shop.id))
(assert (in zaki.id (shop.targets "stewards")))
(assert (= (scoop.one "kept-at") number-tray.id))
(assert (scoop.allowed? "shift" zaki.id))
(assert (= (get mira.fields "age") 8))
(setv entry-room street.id anchor-facts #("copper-key-box-number-tray" "copper-key-box-number-tray-sorting-scoop" "copper-key-box" "pond-walk" "zaki-ames" "mira-kaur" "ren-tan"))
(defn result [w] (cond (in "sieve-end" w.story) "Mira sorted the practice balls with the checked sieve; the small group passed and the large group stayed, and both groups were checked by hand." (in "hand-end" w.story) "Mira sorted the practice balls by hand and checked both groups. The sieve was not used for that four-ball sort." True "The four practice balls have not yet been fully sorted."))
(defn reference [w] (if (in "tested" w.story) "The practice sieve has fixed round 4 mm openings. A 3 mm round ball passed; a 5 mm round ball stayed. This test applies to these round practice balls, not whether real seeds are good." "The practice sieve and reference balls have not yet been tested."))
(defn gift [w] (if (in "gave-spare" w.story) "Zaki gave you a separate practice set with a 4 mm-hole sieve and 3 mm and 5 mm round reference balls." "Zaki has not given you the spare practice set."))
(setv story-type
 (connected-story "Four Balls in the Tray" street.id
  "Zaki manages the staff Copper Key Box. At its Number Tray he has four round wooden practice balls: two 3 mm across and two 5 mm across. Mira wants to sort them into small and large groups. Ren asks whether a small sieve with fixed 4 mm round openings can help. Zaki can invite them in, test it with separate reference balls, and then let Mira choose hand sorting or the sieve. None of these balls are seeds."
  "Test the practice sieve, choose a sorting method, and check both groups."
  {"hand-end" #("sorted-by-hand" "Mira sorted and checked both groups by hand.") "sieve-end" #("sorted-by-sieve" "Mira sorted with the checked sieve and checked both groups.")}
  #((Beat "invited" "ask-sorting" zaki.id
      "Zaki says, ‘The Number Tray is in our staff workshop. You may come in with me for this practice, and I will keep the shop scoop at its place.’ Mira wants to sort the four wooden balls. Ren asks Zaki to test the sample sieve first so they know what it actually does with the two reference sizes."
      "Zaki invited the group for a supervised practice at the Number Tray." :reveal #(#(zaki.id number-tray.id) #(mira.id number-tray.id) #(ren.id number-tray.id)) :pattern "ask ?thing about sorting")
    (Beat "heard-mira" "ask-balls" mira.id
      "At the Number Tray, Mira points to four round wooden practice balls in one mixed place. Two are 3 mm across and two are 5 mm across. ‘I want the small ones together and the large ones together,’ she says. Zaki sets two empty cups beside them. The balls are practice objects, not a sample of seeds."
      "Mira wants to separate two small and two large practice balls." :after #("invited") :reveal #(#(mixed number-tray.id) #(small mixed) #(large mixed) #(small-cup number-tray.id) #(large-cup number-tray.id) #(test number-tray.id) #(refsmall zaki.id) #(reflarge zaki.id) #(refcup number-tray.id)) :pattern "ask ?thing about the balls")
    (Beat "small-tested" "test-small" zaki.id
      "Zaki sets the practice sieve above a separate reference cup. He places the round 3 mm reference ball over one fixed round 4 mm opening. It passes into that cup. Mira points to the cup, so they can check the large reference separately without mixing either one with the four practice balls."
      "The 3 mm reference ball passed into the separate reference cup." :after #("heard-mira") :reveal #(#(refsmall refcup)) :pattern "test the small reference with ?thing")
    (Beat "tested" "test-sieve" zaki.id
      "Zaki places the separate round 5 mm reference ball above a fixed round 4 mm opening. It stays above. The 3 mm reference from the first test is still in its separate cup. Mira compares the four practice balls to those reference balls and confirms their sizes match. Ren says this is a test of these round objects and openings, not a claim about seeds."
      "A 3 mm reference ball passed and a 5 mm reference ball stayed." :after #("small-tested") :reveal #(#(reflarge test)) :pattern "test the practice sieve with ?thing")
    (Beat "reset-reference" "reset-reference" zaki.id
      "Zaki takes the large reference ball out of the sieve and the small reference ball out of its cup, then puts both in his separate reference place. Mira checks the sieve and reference cup are empty before the four-ball sort. The two reference balls will not be mixed into the practice batch."
      "Both reference balls were set aside and the sieve was cleared." :after #("tested") :reveal #(#(refsmall zaki.id) #(reflarge zaki.id)) :pattern "set the test balls aside with ?thing")
    (Beat "detail-place" "detail-place" zaki.id
      "Zaki manages this staff workshop and invited the group in for a specific practice. The Number Tray is where they can keep the four wooden balls together before sorting. Its workshop scoop stays in place. A visitor must not treat an invitation to this check as permission to take other tools."
      "The group discussed place." :after #("reset-reference") :pattern "ask ?thing about the number tray")
    (Beat "detail-small" "detail-small" mira.id
      "Mira points to the separate round 3 mm reference ball that passed a 4 mm opening. She compares it with the two small practice balls. They are round and the same size as that reference. Zaki asks her not to mix the reference into the four-ball batch."
      "The group discussed small." :after #("reset-reference") :pattern "ask ?thing about the small test ball")
    (Beat "detail-large" "detail-large" ren.id
      "Ren points to the separate round 5 mm reference ball that stayed above the opening. The two large practice balls match it. A different shape or a different size would need its own check; this test does not establish how an unknown object would pass."
      "The group discussed large." :after #("reset-reference") :pattern "ask ?thing about the large test ball")
    (Beat "detail-method" "detail-method" mira.id
      "Mira can pick each ball by hand, or put the matching practice balls through the tested sieve and then check the two groups. Hand sorting gives her direct handling of each ball. The sieve gives a second action but still needs both groups checked afterward."
      "The group discussed method." :after #("reset-reference") :pattern "ask ?thing what each method does")
    (Beat "detail-gift" "detail-gift" zaki.id
      "Zaki owns a separate small practice set and may give it to a visitor. It has fixed round 4 mm holes and one round reference ball each at 3 mm and 5 mm. A person using it later should compare a local batch to both reference balls before trying the sieve. It says nothing about whether real seeds are good."
      "The group discussed gift." :after #("reset-reference") :pattern "ask ?thing about the spare set")
    (Beat "detail-cups" "detail-cups" ren.id
      "Ren shows the empty small and large cups. They can hold separate groups whether Mira sorts by hand or uses the sieve. The separate reference cup is not one of these two; Zaki will set its test ball aside before the batch goes into either group."
      "The group discussed cups." :after #("reset-reference") :pattern "ask ?thing about the two cups")
    (Beat "detail-note" "detail-note" zaki.id
      "Zaki will write whether Mira sorted the four practice balls by hand or with the tested sieve, and that both groups were checked. The note should not claim that a future batch or real seeds have been tested. Mira asks him to record the actual method, not the one left unused."
      "The group discussed note." :after #("reset-reference") :pattern "ask ?thing about the sort note")
    (Beat "gave-spare" "give-spare" zaki.id
      "Zaki shows you a separate spare practice set that he owns. It contains a small sieve with fixed round 4 mm openings and two separate round reference balls, one 3 mm and one 5 mm across. He gives you the set to keep, apart from the tools for today's sort. ‘Compare a future batch to both reference balls first,’ he says. ‘This is a practice set, not a test of whether real seeds are good.’"
      "Zaki gave you a separate sieve and two reference balls as one practice set." :after #("reset-reference") :reveal #(#(spare "pack")) :pattern "ask ?thing for the spare practice set")
    (Beat "heard-choice" "ask-choice" ren.id
      "Ren says Mira can pick the four balls by hand, or use the tested sieve and then check each group by hand. Mira says hand sorting lets her feel each ball; the sieve moves the groups in one pass but takes the extra tool. Zaki will keep the workshop's Number Tray scoop in its place."
      "Mira can sort by hand or use the tested sieve." :after #("reset-reference") :pattern "ask ?thing about the two methods")
    (Beat "hand-choice" "choose-hand" mira.id
      "Mira chooses hand sorting. She asks Zaki to leave the sieve beside the tray and takes one small ball at a time from the mixed place. She puts the two small balls into the small cup. The two large balls remain in the mixed place for her next action."
      "Mira moved the two small balls by hand." :after #("heard-choice") :group "method" :reveal #(#(small small-cup)) :pattern "choose the hand sort with ?thing")
    (Beat "hand-large" "sort-large" mira.id
      "Mira picks up the two remaining large balls and places them in the large cup. The mixed place is now empty. Ren asks whether the empty place means the groups are correct; Mira says no, they still need to check each cup."
      "Mira moved the two large balls by hand." :after #("hand-choice") :reveal #(#(large large-cup)) :pattern "sort the large balls with ?thing")
    (Beat "hand-end" "finish-hand" zaki.id
      "Zaki checks the small cup with Mira: two 3 mm balls. Ren checks the large cup: two 5 mm balls. Mira is pleased she could feel each one. The mixed place is empty, and the sieve remains beside the tray rather than being used for the four-ball sort."
      "Mira sorted and checked both groups by hand." :after #("hand-large") :reveal #(#(note zaki.id)) :pattern "finish the hand sort with ?thing")
    (Beat "sieve-choice" "choose-sieve" mira.id
      "Mira chooses the tested sieve. Zaki holds it above the small cup while Mira places the four matching round balls into it. The two 3 mm balls pass into the small cup; the two 5 mm balls stay above. They tip the retained group into the large cup. The mixed place is empty, but both groups still need checking."
      "Mira used the checked sieve to separate the two groups." :after #("heard-choice") :group "method" :reveal #(#(small small-cup) #(large large-cup)) :pattern "choose the sieve sort with ?thing")
    (Beat "sieve-check" "check-groups" ren.id
      "Ren checks the small cup by hand against the 3 mm reference: two small balls. Mira checks the large cup against the 5 mm reference: two large balls. Zaki says the check applies to these round practice objects and the fixed openings; it does not sort or test real seeds."
      "Both sieve groups were checked against the matching reference balls." :after #("sieve-choice") :pattern "check both sieve groups with ?thing")
    (Beat "sieve-end" "finish-sieve" zaki.id
      "Mira leaves the two checked groups in their cups. Zaki keeps the workshop scoop in its place and writes the method on a separate note. The tested sieve helped with this set of round balls; the group makes no claim about real seeds or another batch."
      "The sieve-sorted groups were checked and left separate." :after #("sieve-check") :reveal #(#(note zaki.id)) :pattern "finish the sieve sort with ?thing"))
  :rooms [street.id shop.id number-tray.id] :cast {zaki.id street.id mira.id street.id ren.id street.id}
  :props {scoop.id number-tray.id mixed None small-cup None large-cup None small None large None test None refsmall None reflarge None refcup None spare None note None}
  :local {refsmall (Entity "item" "the small reference ball" #("small reference") "A separate round reference ball 3 mm across.") reflarge (Entity "item" "the large reference ball" #("large reference") "A separate round reference ball 5 mm across.") refcup (Entity "feature" "the reference test cup" #("reference cup") "A separate cup beneath the practice sieve for reference tests.") mixed (Entity "feature" "the mixed ball place" #("mixed place") "The place where four round practice balls begin together.") small-cup (Entity "feature" "the small ball cup" #("small cup") "A cup for the two small practice balls.") large-cup (Entity "feature" "the large ball cup" #("large cup") "A cup for the two large practice balls.") small (Entity "item" "the two small practice balls" #("small balls") "Two round wooden balls, each 3 mm across.") large (Entity "item" "the two large practice balls" #("large balls") "Two round wooden balls, each 5 mm across.") test (Entity "item" "the tested practice sieve" #("practice sieve" "sieve") "A small practice sieve with fixed round 4 mm openings.") spare (Entity "item" "Zaki's spare sieve practice set" #("sieve set" "practice set") "A small sieve with fixed round 4 mm openings and two separate round reference balls, 3 mm and 5 mm across.") note (Entity "item" "the sorting method note" #("sort note" "note") "A separate note recording the method used and the checks.")}
  :fixtures [scoop.id mixed small-cup large-cup small large test note refsmall reflarge refcup] :open-holders {mixed "in" small-cup "in" large-cup "in" test "in" refcup "in"} :aliases {zaki.id #("zaki") mira.id #("mira") ren.id #("ren")}
  :answers {"what did the sieve test show" reference "how were the balls sorted" result "what practice set did zaki give" gift "where are the small balls" (fn [w] (at-item w small)) "where are the large balls" (fn [w] (at-item w large))} :village village))
(defclass NumberSieve [story-type]
 (defn before-travel [self room]
  (when (and (in room [shop.id number-tray.id]) (not (in "invited" self.story)))
   (raise (RuleError "The Key Box is a staff workshop. Ask Zaki for an invitation first.")))
  (.before-travel (super) room))
 (defn description [self item]
  (if (= item mixed)
   (cond (or (in "hand-large" self.story) (in "sieve-choice" self.story)) "The mixed place is empty; both groups are in their cups." (in "hand-choice" self.story) "Only the two large balls remain in the mixed place." True "Four round practice balls begin together in the mixed place.")
   (.description (super) item))))
(setv story-type NumberSieve)
(setv walkthroughs {"hand-end" #("ask zaki about sorting" "go to copper key box" "go to number tray" "ask mira about the balls" "test the small reference with zaki" "test the practice sieve with zaki" "set the test balls aside with zaki" "ask ren about the two methods" "choose the hand sort with mira" "sort the large balls with mira" "finish the hand sort with zaki") "sieve-end" #("ask zaki about sorting" "go to copper key box" "go to number tray" "ask mira about the balls" "test the small reference with zaki" "test the practice sieve with zaki" "set the test balls aside with zaki" "ask ren about the two methods" "choose the sieve sort with mira" "check both sieve groups with ren" "finish the sieve sort with zaki")})
(setv optional-walkthroughs {"sieve-end" #("ask zaki about sorting" "go to copper key box" "go to number tray" "ask mira about the balls" "test the small reference with zaki" "test the practice sieve with zaki" "set the test balls aside with zaki" "ask zaki about the number tray" "ask mira about the small test ball" "ask ren about the large test ball" "ask mira what each method does" "ask zaki about the spare set" "ask ren about the two cups" "ask zaki about the sort note" "ask zaki for the spare practice set" "ask ren about the two methods" "choose the sieve sort with mira" "check both sieve groups with ren" "finish the sieve sort with zaki")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
