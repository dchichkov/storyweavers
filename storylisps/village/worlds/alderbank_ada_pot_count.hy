"Ada Changes the Count"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) ada (v.fact "ada-firth") mei (v.fact "mei-vale") jules (v.fact "jules-penn") bed (v.fact "bed-three") road (v.one bed.id "street") shed (v.one bed.id "building") tin (v.fact "seed-tin") marker (v.fact "bed-three-marker") tray "ada-count-tray" a "ada-count-first-pot" b "ada-count-middle-pot" c "ada-count-last-pot" one "ada-count-one" two "ada-count-two" three "ada-count-three" four "ada-count-four" five "ada-count-five" six "ada-count-six" label "ada-count-label")
(assert (= "public" (get bed.fields "access")))
(assert (= "staff" (get shed.fields "access")))
(assert (= mei.id (tin.one "owner")))
(assert (= bed.id (get (v.initial-placement tin.id) 0)))
(assert (in jules.id (ada.targets "neighbor")))
(defn pieces-answer [w] (if (in "prepare" w.story) "All six separate practice counters are present. Moving them between pots does not add or remove a piece." "The group has not yet checked the six practice counters."))
(defn pots-answer [w] (cond (in "restore-pairs" w.story) "Three occupied pots each hold two counters; the tray is empty." (in "move-middle" w.story) "Two occupied pots each hold three counters; the middle pot and tray are empty." (in "place-pairs" w.story) "Three occupied pots each hold two counters; the tray is empty." (in "prepare" w.story) "All three pots are empty and the six counters are in the tray." True "The group has not yet prepared the practice pots."))
(defn occupied-answer [w]
 (when (not (in "prepare" w.story))
  (return "The group has not yet prepared the practice pots."))
 (setv holders (set (gfor piece #(one two three four five six) (.get w.positions piece)))
       occupied (len (& holders #{a b c})))
 (get #("All three pots are empty." "One pot holds counters." "Two pots hold counters." "Three pots hold counters.") occupied))
(defn rule-answer [w] (cond (in "count-triples" w.story) "The same six counters occupied three pots as pairs, then two pots as groups of three. The individual-piece count stayed six." (in "count-pairs" w.story) "The checked pair setup has three occupied pots and six individual pieces. The changed setup has not yet been checked." True "The group has not yet checked the pair setup under both rules."))
(setv story-type (connected-story "Ada Changes the Count" road.id
 "Ada has three practice pots and six separate counters. Mei counts individual pieces while Jules counts occupied pots. At public Garden Bed Three, they can inspect three pairs, then move the middle pair to make two groups of three and check both rules again. Ada chooses which real arrangement to leave for another learner."
 "Move and inspect six actual counters, compare two counting rules, and leave a labeled arrangement."
 {"finish-pairs" #("finish-pairs" "Three pots each hold two practice counters.") "finish-triples" #("finish-triples" "Two pots each hold three practice counters; the middle pot is empty.")}
 #(
 (Beat "ask-ada" "ask-ada" ada.id
  "Ada, a gardener, meets Mei and her neighbor Jules on Alder Close. She has brought three empty practice pots and six small counters to the public garden bed. Mei counted six things and Jules counted three, though neither thinks a counter was lost. Ada proposes checking what each person counted before calling either answer wrong."
  "Ada, a gardener, meets Mei and her neighbor Jules on Alder Close." :pattern "ask ?thing about the pots")
 (Beat "ask-mei" "ask-mei" mei.id
  "Mei says she wants to count each counter once. ‘If there are six pieces, I want six even when two share a pot,’ she says. The counters belong to this practice; they are not seeds from her own seed tin. She is willing to move them if the group can see every piece afterward."
  "Mei says she wants to count each counter once." :pattern "ask ?thing about the six" :after #("ask-ada"))
 (Beat "ask-jules" "ask-jules" jules.id
  "Jules says he was counting the pots that have something in them, not the individual counters. He guessed three occupied pots before Ada had placed anything. Ada asks him to treat three as a prediction until they make the arrangement and count the pots that actually hold pieces."
  "Jules says he was counting the pots that have something in them, not the individual counters." :pattern "ask ?thing about the three" :after #("ask-mei"))
 (Beat "visit" "visit" ada.id
  "Ada brings Mei and Jules to public Garden Bed Three. The nearby Garden Shed is a staff place, and the group does not enter it. Ada sets out three separate empty practice pots and a tray with six separate counters. Mei's seed tin and the bed marker remain at their own places; no seed is planted in this game."
  "Ada brings Mei and Jules to public Garden Bed Three." :pattern "visit the garden bed with ?thing" :after #("ask-jules") :reveal #(#(ada.id bed.id) #(mei.id bed.id) #(jules.id bed.id) #(tray bed.id) #(a bed.id) #(b bed.id) #(c bed.id) #(label bed.id) #(one tray) #(two tray) #(three tray) #(four tray) #(five tray) #(six tray) #(tin.id bed.id) #(marker.id bed.id)))
 (Beat "prepare" "prepare" mei.id
  "Mei points to each of the six distinct counters on the tray: one, two, three, four, five and six. All six can be checked separately. Ada checks that the three practice pots are empty. Jules agrees to wait for an actual arrangement before calling any pot occupied."
  "Mei points to each of the six distinct counters on the tray: one, two, three, four, five and six." :pattern "check the six practice pieces with ?thing" :after #("visit"))
 (Beat "count-loose" "count-loose" jules.id
  "Jules counts each actual counter on the tray once and gets six. Mei asks how many pots hold counters now. Jules checks all three empty pots and says zero. Ada writes neither a seed count nor a growing result; this is a count of practice pieces and their holders."
  "Jules counts each actual counter on the tray once and gets six." :pattern "count the loose counters with ?thing" :after #("prepare"))
 (Beat "place-pairs" "place-pairs" ada.id
  "Ada and Mei place counters one and two in the first pot, three and four in the middle pot, and five and six in the last pot. The six pieces have really moved from the tray to the three separate pots. Jules can inspect each pot before deciding how many pots are occupied."
  "Ada and Mei place counters one and two in the first pot, three and four in the middle pot, and five and six in the last pot." :pattern "place three pairs with ?thing" :after #("count-loose") :reveal #(#(one a) #(two a) #(three b) #(four b) #(five c) #(six c)))
 (Beat "count-pairs" "count-pairs" jules.id
  "Jules checks each pot: first holds two, middle holds two, last holds two. He counts three occupied pots. Mei counts the actual pieces and still gets six. Ada says both answers are useful when they name their units: three pots with pieces, or six individual counters."
  "Jules checks each pot: first holds two, middle holds two, last holds two." :pattern "count the pair pots with ?thing" :after #("place-pairs"))
 (Beat "compare-rules" "compare-rules" mei.id
  "Mei says counting pieces and counting occupied pots are two rules for the same arrangement. Jules points out that three is no longer just his guess; they have checked three actual holders. Ada asks whether the occupied-pot count would remain three if the same pieces were changed. Nobody has moved them yet."
  "Mei says counting pieces and counting occupied pots are two rules for the same arrangement." :pattern "compare the counting rules with ?thing" :after #("count-pairs"))
 (Beat "move-middle" "move-middle" ada.id
  "Ada moves counter three from the middle pot into the first pot and counter four from the middle into the last. The first now holds one, two and three; the last holds four, five and six. The middle pot is actually empty. All six pieces remain available, and no one has removed or added a counter."
  "Ada moves counter three from the middle pot into the first pot and counter four from the middle into the last." :pattern "regroup the middle pair with ?thing" :after #("compare-rules") :reveal #(#(three a) #(four c)))
 (Beat "count-triples" "count-triples" jules.id
  "Jules checks the three pots again. Two pots hold pieces and the middle is empty, so his occupied-pot count changes from three to two. Mei counts three individual pieces in each occupied pot and still gets six. Ada points to the empty middle pot so the new answer follows the arrangement rather than a label."
  "Jules checks the three pots again." :pattern "count the changed pots with ?thing" :after #("move-middle"))
 (Beat "compare-again" "compare-again" mei.id
  "Mei compares the two checked arrangements: three occupied pots holding pairs, then two occupied pots holding groups of three. The rule ‘count each piece’ gives six both times; the rule ‘count each occupied pot’ gives three and then two. Jules says the number can change because the chosen unit and actual grouping matter."
  "Mei compares the two checked arrangements: three occupied pots holding pairs, then two occupied pots holding groups of three." :pattern "compare both counts again with ?thing" :after #("count-triples"))
 (Beat "discuss" "discuss" ada.id
  "Ada wants to leave one arrangement for the next learner to inspect. She can restore three pots with two pieces each, or leave the two pots with three each and the middle pot empty. Mei and Jules agree to label both the number of pots and the number of pieces. Neither setup is a planting instruction."
  "Ada wants to leave one arrangement for the next learner to inspect." :pattern "discuss the final setup with ?thing" :after #("compare-again"))
 (Beat "choose-pairs" "choose-pairs" ada.id
  "Ada chooses three pairs for the next learner. The counters are still in two groups of three until the middle pieces are actually moved back. Mei will help check all three pots afterward; a choice on its own does not change the physical count."
  "Ada chooses three pairs for the next learner." :pattern "choose the three pair setup with ?thing" :after #("discuss") :group "choice")
 (Beat "restore-pairs" "restore-pairs" mei.id
  "Mei moves counter three from the first pot back to the middle and counter four from the last pot back to the middle. The first now holds one and two, the middle holds three and four, and the last holds five and six. Ada places the pair label beside the pots: three occupied pots; six pieces."
  "Mei moves counter three from the first pot back to the middle and counter four from the last pot back to the middle." :pattern "restore the three pairs with ?thing" :after #("choose-pairs") :reveal #(#(three b) #(four b)))
 (Beat "finish-pairs" "finish-pairs" ada.id
  "Ada checks both pieces in each of the three pots and reads the label with Mei and Jules. The six separate counters remain in their practice pots for the next learner. The actual seed tin and bed marker have not been moved, and the group has not planted anything."
  "Ada checks both pieces in each of the three pots and reads the label with Mei and Jules." :pattern "finish the three pair setup with ?thing" :after #("restore-pairs") :group "ending")
 (Beat "choose-triples" "choose-triples" ada.id
  "Ada chooses the two groups of three. She leaves the pieces in their present positions and asks Mei to check the empty middle pot before making the label. Jules likes that a visible empty holder explains why there are only two occupied pots despite three pots being present."
  "Ada chooses the two groups of three." :pattern "choose the two group setup with ?thing" :after #("discuss") :group "choice")
 (Beat "label-triples" "label-triples" mei.id
  "Mei checks counters one, two and three in the first pot, four, five and six in the last, and no counter in the middle. She places the group label beside the pots: two occupied pots; six pieces. The same six pieces remain in the positions Ada made during the regrouping."
  "Mei checks counters one, two and three in the first pot, four, five and six in the last, and no counter in the middle." :pattern "label the two groups of three with ?thing" :after #("choose-triples"))
 (Beat "finish-triples" "finish-triples" ada.id
  "Ada checks the two groups of three, the empty middle pot and the label with Mei and Jules. The next learner can inspect how six pieces occupy two pots. The actual seed tin and bed marker have not been moved, and the group has not planted anything."
  "Ada checks the two groups of three, the empty middle pot and the label with Mei and Jules." :pattern "finish the two group setup with ?thing" :after #("label-triples") :group "ending")
 (Beat "ask-units" "ask-units" jules.id
  "Jules says he counted occupied pots and Mei counted individual counters. With the pairs in three pots those counts are three and six. If the group moves pieces, the two rules need to be used again to the actual new positions."
  "Jules says he counted occupied pots and Mei counted individual counters." :pattern "ask ?thing about the counting rule" :after #("count-pairs"))
 (Beat "ask-tin" "ask-tin" mei.id
  "Mei says the seed tin belongs to her and is kept at Garden Bed Three. The six counters are separate practice pieces, not seeds taken from the tin. She does not need to open or lend the tin to compare the two counting rules."
  "Mei says the seed tin belongs to her and is kept at Garden Bed Three." :pattern "ask ?thing about the seed tin" :after #("visit"))
 (Beat "ask-label" "ask-label" ada.id
  "Ada says the label should name both the count of occupied pots and the count of individual pieces after the group has settled the actual arrangement. It should not call a practice counter a planted seed or pretend a different grouping is already in place."
  "Ada says the label should name both the count of occupied pots and the count of individual pieces after the group has settled the actual arrangement." :pattern "ask ?thing about the label" :after #("discuss"))
 ) :rooms [road.id shed.id bed.id] :closed [shed.id] :cast {ada.id road.id mei.id road.id jules.id road.id}
 :props {tin.id bed.id marker.id bed.id tray None a None b None c None one None two None three None four None five None six None label None}
 :local {tray (Entity "feature" "the practice counter tray" #("counter tray" "tray") "A tray for the six separate practice counters.") a (Entity "feature" "the first practice pot" #("first pot") "The first of three practice pots.") b (Entity "feature" "the middle practice pot" #("middle pot") "The middle of three practice pots.") c (Entity "feature" "the last practice pot" #("last pot") "The last of three practice pots.") one (Entity "feature" "counter one" #("counter one") "The first practice counter.") two (Entity "feature" "counter two" #("counter two") "The second practice counter.") three (Entity "feature" "counter three" #("counter three") "The third practice counter.") four (Entity "feature" "counter four" #("counter four") "The fourth practice counter.") five (Entity "feature" "counter five" #("counter five") "The fifth practice counter.") six (Entity "feature" "counter six" #("counter six") "The sixth practice counter.") label (Entity "feature" "the counting label" #("counting label" "label") "A label for the selected arrangement.")}
 :fixtures [tin.id marker.id tray a b c one two three four five six label] :open-holders {tray "in" a "in" b "in" c "in"} :aliases {ada.id #("ada") mei.id #("mei") jules.id #("jules") tin.id #("seed tin") marker.id #("bed marker")}
 :answers {"how many counters are there" pieces-answer "how many pots are occupied" occupied-answer "what do the pots hold" pots-answer "what did the two counting rules show" rule-answer} :village v))
(defclass AdaCount [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "count-triples") (not (in "move-middle" self.story))) "First move the middle pair to the outer pots with Ada.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-units") (in "move-middle" self.story) (not (in "count-triples" self.story))) (.play-beat (super) (beat._replace :reply "Jules says two pots now hold the six pieces and the middle pot is empty; the group has not yet checked the new counts together."))
        (and (= beat.id "ask-units") (in "count-triples" self.story)) (.play-beat (super) (beat._replace :reply (rule-answer self)))
        (and (= beat.id "ask-label") (in "restore-pairs" self.story)) (.play-beat (super) (beat._replace :reply "Ada reads the pair label: three occupied pots and six individual pieces."))
        (and (= beat.id "ask-label") (in "label-triples" self.story)) (.play-beat (super) (beat._replace :reply "Ada reads the group label: two occupied pots and six individual pieces."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (in item [one two three four five six]) (+ "Counter " (get {one "one" two "two" three "three" four "four" five "five" six "six"} item) " is in " (cond (= (.get self.positions item) a) "the first pot." (= (.get self.positions item) b) "the middle pot." (= (.get self.positions item) c) "the last pot." True "the tray."))
        (= item tray) (if (= (.get self.positions one) tray) "The tray holds all six separate practice counters." "The practice counter tray is empty.")
        (= item a) (cond (= (.get self.positions one) tray) "The first practice pot is empty." (= (.get self.positions three) a) "The first pot holds counters one, two and three." True "The first pot holds counters one and two.")
        (= item b) (if (= (.get self.positions three) b) "The middle pot holds counters three and four." "The middle practice pot is empty.")
        (= item c) (cond (= (.get self.positions five) tray) "The last practice pot is empty." (= (.get self.positions four) c) "The last pot holds counters four, five and six." True "The last pot holds counters five and six.")
        (= item label) (cond (in "restore-pairs" self.story) "The label says three occupied pots and six individual pieces." (in "label-triples" self.story) "The label says two occupied pots and six individual pieces." True "The label is ready for the final checked arrangement.")
        True (.description (super) item))))
(setv story-type AdaCount entry-room road.id anchor-facts #("ada-firth" "mei-vale" "jules-penn" "bed-three" "seed-tin" "bed-three-marker" "alderbank-garden-shed" "alder-close")
 walkthroughs {"finish-pairs" #("ask ada about the pots" "ask mei about the six" "ask jules about the three" "visit the garden bed with ada" "go to garden bed three" "check the six practice pieces with mei" "count the loose counters with jules" "place three pairs with ada" "count the pair pots with jules" "compare the counting rules with mei" "regroup the middle pair with ada" "count the changed pots with jules" "compare both counts again with mei" "discuss the final setup with ada" "choose the three pair setup with ada" "restore the three pairs with mei" "finish the three pair setup with ada")
 "finish-triples" #("ask ada about the pots" "ask mei about the six" "ask jules about the three" "visit the garden bed with ada" "go to garden bed three" "check the six practice pieces with mei" "count the loose counters with jules" "place three pairs with ada" "count the pair pots with jules" "compare the counting rules with mei" "regroup the middle pair with ada" "count the changed pots with jules" "compare both counts again with mei" "discuss the final setup with ada" "choose the two group setup with ada" "label the two groups of three with mei" "finish the two group setup with ada")})
(setv optional-walkthroughs {"finish-pairs" #("ask ada about the pots" "ask mei about the six" "ask jules about the three" "visit the garden bed with ada" "go to garden bed three" "ask mei about the seed tin" "check the six practice pieces with mei" "count the loose counters with jules" "place three pairs with ada" "count the pair pots with jules" "ask jules about the counting rule" "compare the counting rules with mei" "regroup the middle pair with ada" "count the changed pots with jules" "compare both counts again with mei" "discuss the final setup with ada" "ask ada about the label" "choose the three pair setup with ada" "restore the three pairs with mei" "finish the three pair setup with ada")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
