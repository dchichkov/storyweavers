"Three in Change"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) kiosk (village.fact "rose-bend-milk-kiosk") tari (village.one kiosk.id "stewards") farah (village.fact "farah-bakr") dish (village.fact "rose-bend-milk-kiosk-kit-change-dish") slot (village.fact "rose-bend-milk-kiosk-change-slot") marker (village.fact "rose-bend-milk-kiosk-change-slot-location-marker") street (village.one kiosk.id "street") zo (village.fact "zo-webb") one-a "kiosk-one-a" one-b "kiosk-one-b" one-c "kiosk-one-c" two "kiosk-two" record "kiosk-change-record")
(assert (= "public" (get kiosk.fields "access") (get slot.fields "access")))
(assert (= kiosk.id (dish.one "owner") (slot.one "building")))
(assert (= slot.id (get (village.initial-placement marker.id) 0)))
(assert (kiosk.allowed? "manage" tari.id))
(assert (in farah.id (kiosk.targets "workers")))
(defn result-answer [w] (cond (in "finish-two" w.story) "Zo received the two-value coin and one one-value coin; two one-value coins remain in the dish." (in "finish-ones" w.story) "Zo received three one-value coins; the two-value coin remains in the dish." True "Tari has not given Zo the agreed change."))
(defn count-answer [w] (if (in "check-dish" w.story) "The practice change is three; the dish contains one two-value coin and three one-value coins." "The change and available coins have not both been checked."))
(defn marker-answer [w] "The Change Slot marker belongs to the kiosk and stays at its place; Tari handles the kiosk's change dish.")
(setv story-type
 (connected-story "Three in Change" kiosk.id
 "At Rose Bend Milk Kiosk, Tari has agreed that Zo should receive three in change for a practice sale. The change dish has one coin worth two and three coins worth one each. Farah and Zo want to compare two ways to make three before Tari gives the change."
 "Check the agreed change, compare both sets of coins, and choose one to give Zo."
 {"finish-two" #("finish-two" "Zo receives a two-value coin and a one-value coin.") "finish-ones" #("finish-ones" "Zo receives three one-value coins.")}
 #((Beat "ask-tari" "ask-tari" tari.id
    "Tari points to a practice sale at the Milk Kiosk. ‘The agreed change is three,’ they say. ‘I have one coin worth two and three coins worth one each. We can make three in more than one way.’ Farah sets the kiosk's change dish where Zo can see, while Tari keeps the Change Slot marker in its place."
    "Tari offered two ways to make the agreed change of three." :pattern "ask ?thing about the change" :reveal #(#(one-a dish.id) #(one-b dish.id) #(one-c dish.id) #(two dish.id) #(record kiosk.id)))
   (Beat "ask-zo" "ask-zo" zo.id
    "Zo says they want to know what each coin is worth before accepting change. Farah points to the mark on the two-value coin and then to the matching marks on the three one-value coins. Zo reads the values aloud. Tari agrees that the coins may be counted on the counter without moving the kiosk's Change Slot marker."
    "Zo checked the value marks before accepting any coins." :pattern "ask ?thing about the coins" :after #("ask-tari"))
   (Beat "check-dish" "check-dish" farah.id
    "Farah lays the coins out: two, one, one, one. Zo counts four separate coins but adds their values to five. Tari reminds them that the change due is three, not five: some value will stay in the dish. Zo agrees to compare the possible sets rather than take every coin."
    "Farah and Zo checked four coins with a total value of five against change due of three." :pattern "check the change dish with ?thing" :after #("ask-zo"))
   (Beat "try-two" "try-two" zo.id
    "Zo sets the two-value coin beside one one-value coin. ‘Two and one makes three,’ they say. Farah points to the two remaining one-value coins. Tari confirms this set pays the agreed change and would leave two ones for the kiosk. Zo returns the coins to the dish while they try the other set."
    "Zo made three with a two-value coin and a one-value coin." :pattern "try two and one with ?thing" :after #("check-dish"))
   (Beat "try-ones" "try-ones" zo.id
    "Zo sets out all three one-value coins. ‘One, one, one: three,’ they say. Farah points to the two-value coin still in the dish. Tari confirms this set also pays three and would leave the two-value coin for the kiosk. Zo returns the coins to the dish before choosing."
    "Zo made three with three one-value coins." :pattern "try three ones with ?thing" :after #("try-two"))
   (Beat "compare" "compare" farah.id
    "Farah compares the sets. The two-and-one set uses two coins and leaves two ones. The three-ones set uses three coins and leaves the two. Each gives Zo the same value of three. Tari says neither set changes the agreed sale; the difference is which coins each person holds afterward."
    "Farah compared equal change values with different remaining coins." :pattern "compare the two sets with ?thing" :after #("try-ones"))
   (Beat "agree-check" "agree-check" tari.id
    "Tari asks Zo to name the change due once more. ‘Three,’ Zo says. Farah agrees to count the chosen coins aloud before Tari hands them over, and Tari will leave the other coins in the change dish. The group can now choose either set without confusing the number of coins with their total value."
    "Tari and Zo agreed to check value and leave the remaining coins in the dish." :pattern "agree the change check with ?thing" :after #("compare"))
   (Beat "choose-two" "choose-two" tari.id
    "You choose the two-and-one set. Farah points to the two-value coin and one one-value coin. Zo adds them to three. Tari gives those two coins to Zo and leaves the other two one-value coins in the dish. The record names the set rather than claiming every coin has the same value."
    "Tari gave Zo a two and a one, leaving two ones in the dish." :pattern "choose two and one with ?thing" :after #("agree-check") :group "plan" :reveal #(#(two zo.id) #(one-a zo.id) #(record tari.id)))
   (Beat "finish-two" "finish-two" zo.id
    "Zo checks the two coins in hand: two plus one is three. Tari points to the two one-value coins remaining in the dish. Farah reads the record back. Zo has received the agreed change, and the kiosk retains two ones for a later sale."
    "Zo received three in two coins; the dish retains two ones." :pattern "finish the two coin change with ?thing" :after #("choose-two") :group "ending")
   (Beat "choose-ones" "choose-ones" tari.id
    "You choose the three-ones set. Farah points to each one-value coin. Zo counts one, two, three. Tari gives all three to Zo and leaves the two-value coin in the dish. The record names the set rather than treating three coins as a different total value."
    "Tari gave Zo three ones and left the two-value coin in the dish." :pattern "choose three ones with ?thing" :after #("agree-check") :group "plan" :reveal #(#(one-a zo.id) #(one-b zo.id) #(one-c zo.id) #(record tari.id)))
   (Beat "finish-ones" "finish-ones" zo.id
    "Zo checks the three coins in hand: one plus one plus one is three. Tari points to the two-value coin remaining in the dish. Farah reads the record back. Zo has received the agreed change, and the kiosk retains the two for a later sale."
    "Zo received three in three coins; the dish retains the two-value coin." :pattern "finish the three coin change with ?thing" :after #("choose-ones") :group "ending")
   (Beat "ask-sale" "ask-sale" tari.id
    "Tari says this is a practice sale, and the group has already agreed that the change due is three. Zo asks whether they need to work out the price again. Tari says not for this exercise: the question is how to make the agreed value from the available coins. They will keep the sale and the later coins separate."
    "Tari limited the exercise to making the agreed change of three." :pattern "ask ?thing about the practice sale" :after #("ask-tari"))
   (Beat "ask-dish" "ask-dish" farah.id
    "Farah shows the kiosk's change dish with the four practice coins. She works at the kiosk and helps Tari keep them visible while Zo checks. The dish itself belongs to the kiosk; Zo can receive the chosen coins without taking the dish. The Change Slot marker remains at its own place."
    "Farah kept the kiosk dish separate from the coins Zo may receive." :pattern "ask ?thing about the dish" :after #("check-dish"))
   (Beat "ask-count" "ask-count" zo.id
    "Zo counts four coins, then adds their values: two plus one plus one plus one makes five. Tari asks if four coins means a value of four. Zo points to the coin marked two and says no. Counting pieces and adding their values answer different questions. The agreed change is still three."
    "Zo distinguished four coin pieces from their total value of five." :pattern "ask ?thing about the number of coins" :after #("check-dish"))
   (Beat "ask-two" "ask-two" zo.id
    "Zo points to the coin marked two and one coin marked one. Farah asks how much the pair is worth. Zo says three. Tari then asks how many coins that is. ‘Two,’ Zo says. The set has two pieces but a value of three; the group puts it back before choosing."
    "Zo checked both the value and the number of coins in the two-and-one set." :pattern "ask ?thing about the two coin set" :after #("try-two"))
   (Beat "ask-ones" "ask-ones" zo.id
    "Zo lines up the three one-value coins and touches each once. Farah asks whether the order changes their value. Zo moves the first coin to the end and counts again: still three ones, worth three. Tari returns them to the dish with the two-value coin while the choice remains open."
    "Zo counted the three ones again after changing their order." :pattern "ask ?thing about the three ones" :after #("try-ones"))
   (Beat "ask-left-two" "ask-left-two" farah.id
    "Farah takes the two-and-one practice set aside and points to the two ones left behind. Tari asks if those remaining coins add to three. Zo counts two, so they do not. Farah puts every coin back. The chosen set makes the customer's three; the coins left are a separate count for the kiosk."
    "Farah distinguished Zo's two-and-one change from the two ones left in the dish." :pattern "ask ?thing about the two ones left" :after #("compare"))
   (Beat "ask-left-one" "ask-left-one" farah.id
    "Farah takes the three ones aside and points to the two-value coin left behind. Zo says one coin remains, worth two. Tari agrees. One remaining coin and a remaining value of two are both true; they describe different things. The coins return to the dish for the final choice."
    "Farah counted one remaining coin with a value of two in the three-ones plan." :pattern "ask ?thing about the two left" :after #("compare"))
   (Beat "ask-same" "ask-same" tari.id
    "Tari asks Zo whether either plan changes the agreed value. Zo counts two plus one, then one plus one plus one. Both give three. Farah points out that the kiosk will hold different coins afterward. Tari says the customer may use the change either way; they do not need to claim one set is worth more."
    "Tari and Zo confirmed that both sets have the same value." :pattern "ask ?thing about equal value" :after #("compare"))
   (Beat "ask-record" "ask-record" tari.id
    "Tari shows Zo the separate change record. It has space to name the chosen coins and the value of three. Farah asks if it should list all four coins as given. Zo says no: only the chosen set goes to them, and the rest stays in the dish. Tari will complete the record after the choice."
    "Tari will record only the coins actually given to Zo." :pattern "ask ?thing about the record" :after #("agree-check"))
   (Beat "ask-touch" "ask-touch" zo.id
    "Zo asks Farah to point out each value mark again. Farah lets Zo check the two-value coin and then each of the three matching one-value coins. Zo says they can name the values before the handoff. Tari agrees to count aloud as well, so the chosen set is checked by both its marks and the spoken total."
    "Zo checked the value marks and asked for the final count aloud." :pattern "ask ?thing about checking the marks" :after #("agree-check"))
   (Beat "ask-choice" "ask-choice" zo.id
    "Zo names the two sets that work: a two and a one, or three ones. Tari confirms that each makes the agreed three, while Farah names what stays in the dish. Zo is willing to receive either set and asks the visitor to choose. The group will count the chosen set once more before the handoff."
    "Zo accepted either correct set and will check it before receiving it." :pattern "ask ?thing which set to choose" :after #("agree-check"))
   (Beat "ask-marker" "ask-marker" tari.id
    "You ask to use the Change Slot marker as a coin. Tari says it belongs to the kiosk and identifies the place; it has no value in this practice sale. The coins are separate objects in the change dish. Tari can shift the marker while managing the kiosk but keeps it at its slot for this task."
    "Tari kept the kiosk's Change Slot marker separate from the coins." :pattern "ask ?thing about the slot marker" :after #("ask-tari")))
 :rooms [kiosk.id slot.id street.id] :cast {tari.id kiosk.id farah.id kiosk.id zo.id kiosk.id}
 :props {dish.id None marker.id None one-a None one-b None one-c None two None record None}
 :local {one-a (Entity "feature" "the first one-value coin" #("first one") "A practice coin worth one.") one-b (Entity "feature" "the second one-value coin" #("second one") "A practice coin worth one.") one-c (Entity "feature" "the third one-value coin" #("third one") "A practice coin worth one.") two (Entity "feature" "the two-value coin" #("two coin") "A practice coin worth two.") record (Entity "feature" "the change record" #("record") "A record of which coins made the agreed value of three.")}
 :fixtures [dish.id marker.id one-a one-b one-c two record] :open-holders {dish.id "in"} :aliases {tari.id #("tari") farah.id #("farah") zo.id #("zo")}
 :answers {"which coins did zo receive" result-answer "what change was due" count-answer "where is the slot marker" marker-answer} :village village))
(setv entry-room kiosk.id anchor-facts #("rose-bend-milk-kiosk" "rose-bend-milk-kiosk-kit-change-dish" "rose-bend-milk-kiosk-change-slot" "rose-bend-milk-kiosk-change-slot-location-marker" "tari-day" "farah-bakr" "zo-webb" "rose-bend")
 walkthroughs {"finish-two" #("ask tari about the change" "ask zo about the coins" "check the change dish with farah" "try two and one with zo" "try three ones with zo" "compare the two sets with farah" "agree the change check with tari" "choose two and one with tari" "finish the two coin change with zo") "finish-ones" #("ask tari about the change" "ask zo about the coins" "check the change dish with farah" "try two and one with zo" "try three ones with zo" "compare the two sets with farah" "agree the change check with tari" "choose three ones with tari" "finish the three coin change with zo")})
(setv optional-walkthroughs {"finish-two" #("ask tari about the change" "ask tari about the slot marker" "ask tari about the practice sale" "ask zo about the coins" "check the change dish with farah" "ask farah about the dish" "ask zo about the number of coins" "try two and one with zo" "ask zo about the two coin set" "try three ones with zo" "ask zo about the three ones" "compare the two sets with farah" "ask farah about the two ones left" "ask farah about the two left" "ask tari about equal value" "agree the change check with tari" "ask tari about the record" "ask zo about checking the marks" "ask zo which set to choose" "choose two and one with tari" "finish the two coin change with zo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
