"Where Liv's Towel Waits"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) hook (v.fact "leat-road-lifeguard-shed-towel-hook") shed (v.one hook.id "building") road (v.one shed.id "street") zora (v.one shed.id "stewards") liv (v.fact "liv-aster") mo (v.fact "mo-aster") loop (v.fact "leat-road-lifeguard-shed-towel-hook-loop") bag (v.fact "liv-aster-cloth-bag") towel "towel-liv-clean-towel" table "towel-check-table" note "towel-wait-note")
(assert (= "staff" (get hook.fields "access")))
(assert (= "staff" (get shed.fields "access")))
(assert (shed.allowed? "manage" zora.id))
(assert (loop.allowed? "shift" zora.id))
(assert (= hook.id (get (v.initial-placement loop.id) 0)))
(assert (= liv.id (bag.one "owner")))
(assert (bag.allowed? "shift" liv.id))
(assert (= liv.id (mo.one "parent")))
(defn towel-answer [w] (cond (in "hang-towel" w.story) "Liv's towel hangs from the shed loop at the hook; her bag stays empty on the table." (in "pack-towel" w.story) "Liv's towel is folded in her own bag; the shed loop stays at the hook." (in "return-towel" w.story) "Liv took her towel back to the table after the temporary hook test." (in "test-hook" w.story) "Liv's towel is temporarily on the shed loop for the hook test." True "Liv has not yet put her towel in its final place."))
(defn permission-answer [w] "The towel and bag belong to Liv. The hook loop belongs to the staff shed; Zora handles it and keeps it at the Towel Hook.")
(defn limit-answer [w] "The hook check shows where this towel hangs during this visit. It does not promise when it will dry or grant later access to the staff shed.")
(setv story-type (connected-story "Where Liv's Towel Waits" road.id
 "Outside the staff lifeguard shed, Liv has a clean towel for her next lesson. Mo wants to know where it will wait; Zora can invite them to check the shed's Towel Hook. Liv may leave her towel visible on the hook loop during this visit, or fold it into her own bag to take with her. The loop stays under Zora's care either way."
 "Check the actual towel, hook and bag, then let Liv choose its waiting place."
 {"finish-hook" #("finish-hook" "Liv leaves her towel on the shed loop during the visit.") "finish-bag" #("finish-bag" "Liv folds her towel into her own bag.")}
 #((Beat "ask-zora" "ask-zora" zora.id
  "Zora meets the visitor on public Kingfisher Way. ‘The lifeguard shed and its Towel Hook are staff places,’ she says. ‘I can invite you in for one supervised check. The loop belongs to the shed; I will handle it. After the visit, the same invitation does not allow another entry.’"
  "Zora offered one supervised check at the staff towel hook." :pattern "ask ?thing about the hook")
 (Beat "ask-liv" "ask-liv" liv.id
  "Liv shows her own clean towel and cloth bag. She wants to decide whether to leave the towel visible at the hook for this visit or keep it folded in her bag. She will take it herself afterward. Zora agrees that a temporary hook check does not transfer Liv's towel to the shed."
  "Liv retained control of her towel and offered to check two waiting places." :pattern "ask ?thing about the towel" :after #("ask-zora"))
 (Beat "ask-mo" "ask-mo" mo.id
  "Mo says the towel is easy to spot when its edge is visible. If Liv chooses her bag, Mo will ask her before looking inside rather than assuming it is empty. Liv thanks Mo for asking. The group can check the hook and bag without making a claim about how quickly any towel dries."
  "Mo wants to know the towel location and will ask before looking into Liv's bag." :pattern "ask ?thing about finding it" :after #("ask-liv"))
 (Beat "invite" "invite" zora.id
  "Zora invites Liv, Mo and the visitor into the staff shed for one supervised check at Towel Hook. She will stay and handle the shed loop. Liv keeps her own towel and bag. If the visitor leaves the hook room, the invitation ends; the public way remains available outside."
  "Zora invited the group for one supervised towel-hook visit." :pattern "ask ?thing to invite us inside" :after #("ask-mo") :reveal #(#(zora.id hook.id) #(liv.id hook.id) #(mo.id hook.id)))
 (Beat "prepare" "prepare" zora.id
  "At Towel Hook, Zora points to the shed loop at its own place. Liv sets her towel and empty bag on a clean check table. Mo can see both without blocking the staff way. Zora puts a separate note nearby for Liv's chosen arrangement; the towel has not yet been hung or packed."
  "The towel and bag are on a separate table; the shed loop remains at the hook." :pattern "prepare the towel check with ?thing" :after #("invite") :reveal #(#(loop.id hook.id) #(table hook.id) #(towel table) #(bag.id table) #(note hook.id)))
 (Beat "check-loop" "check-loop" zora.id
  "Zora checks the small shed loop at the hook. It can hold the corner tab on Liv's towel for this temporary check, and it returns to the same hook afterward. Zora may shift the loop as steward; Mo and the visitor are not offered it. Liv still owns her separate towel."
  "Zora identified the shed loop and Liv's separate towel tab." :pattern "check the hook loop with ?thing" :after #("prepare"))
 (Beat "check-bag" "check-bag" liv.id
  "Liv opens her own cloth bag on the check table. Its inside is empty and has room for her folded towel. Mo looks only with Liv's invitation. The bag is Liv's, not shed equipment, and the group has not yet put the towel inside."
  "Liv opened her own empty bag for a possible towel placement." :pattern "check the empty bag with ?thing" :after #("check-loop"))
 (Beat "test-hook" "test-hook" zora.id
  "With Liv's agreement, Zora attaches the corner tab on the towel to the shed loop and lets the towel hang. Mo can see the edge of the towel at the hook. Liv checks that the towel remains clear of the staff way. This is a temporary fit test, not a decision to leave the towel here."
  "Zora temporarily hung Liv's towel from the shed loop." :pattern "test the towel on the hook with ?thing" :after #("check-bag") :reveal #(#(towel loop.id)))
 (Beat "return-towel" "return-towel" liv.id
  "Zora releases the towel from the shed loop and gives it back to Liv. Liv sets it on the check table beside her open bag. Mo checks that the loop remains at the hook. The test is complete; Liv has not yet chosen whether to hang the towel again or pack it."
  "Liv recovered her towel after the temporary hook test." :pattern "return the towel to the table with ?thing" :after #("test-hook") :reveal #(#(towel table)))
 (Beat "compare" "compare" mo.id
  "Mo compares the plans. On the hook, Liv's towel edge is visible here and Zora keeps the shed loop. In Liv's bag, the towel is folded for Liv to take with her and cannot be seen without looking into the bag. Both plans leave the staff way clear. Liv says she will choose her own towel place."
  "Mo compared visible hook waiting with packing the towel in Liv's bag." :pattern "compare the towel places with ?thing" :after #("return-towel"))
 (Beat "choose-hook" "choose-hook" liv.id
  "Liv chooses to leave her towel at the hook for the rest of this visit. Zora agrees to attach its corner tab to the shed loop and to remain responsible for the loop. Liv's bag stays on the table. The choice does not mean the towel has moved yet or belongs to the shed."
  "Liv chose the hook for her towel during this visit." :pattern "choose the hook with ?thing" :after #("compare") :group "choice")
 (Beat "hang-towel" "hang-towel" zora.id
  "With Liv's agreement, Zora attaches the corner tab on the towel to the shed loop again. The towel now hangs visibly at the hook. Liv's bag remains empty on the table. Mo checks the staff way is clear, and Zora writes the actual waiting place on the separate note."
  "Zora hung Liv's towel from the shed loop with Liv's agreement." :pattern "hang the towel with ?thing" :after #("choose-hook") :reveal #(#(towel loop.id)))
 (Beat "finish-hook" "finish-hook" liv.id
  "Liv checks that her towel is visible on the hook loop and her empty bag is on the table. Zora's note says the towel waits at the hook during this visit; the loop remains shed equipment. Liv says she will take her towel before leaving. No later collection or drying result is claimed."
  "Liv's towel waits visibly at the hook during the supervised visit." :pattern "finish the hook choice with ?thing" :after #("hang-towel") :group "ending")
 (Beat "choose-bag" "choose-bag" liv.id
  "Liv chooses to fold her towel into her own bag. Zora agrees to keep the shed loop at the hook, empty of Liv's towel. Mo will ask Liv if they need to look inside. The towel is still on the table until Liv actually packs it."
  "Liv chose to keep her towel in her own bag." :pattern "choose the bag with ?thing" :after #("compare") :group "choice")
 (Beat "pack-towel" "pack-towel" liv.id
  "Liv folds her towel and places it inside her own cloth bag. She leaves the bag open on the check table so the group can inspect the result. The shed loop remains at the hook without the towel. Mo checks the actual places, and Zora writes the choice on the separate note."
  "Liv packed her towel in her bag and left the shed loop empty." :pattern "pack the towel with ?thing" :after #("choose-bag") :reveal #(#(towel bag.id)))
 (Beat "finish-bag" "finish-bag" mo.id
  "Mo checks with Liv that her towel is in her open bag on the table. The shed loop stays at the hook without the towel. Zora's note records Liv's chosen waiting place; Liv will take her own bag afterward. No one has already carried it away or claimed the towel belongs to the shed."
  "Liv's towel waits in her own bag and the shed loop remains at the hook." :pattern "finish the bag choice with ?thing" :after #("pack-towel") :group "ending")
 (Beat "ask-loop" "ask-loop" zora.id
  "Zora says the hook loop belongs to the staff shed and is kept at Towel Hook. She is allowed to shift it but will keep it here for this supervised check. Liv's towel is separate and remains Liv's whether it is temporarily attached or not."
  "Zora retained the shed loop at its own hook." :pattern "ask ?thing about the loop" :after #("prepare"))
 (Beat "ask-owner" "ask-owner" liv.id
  "Liv says both the clean towel and her cloth bag are hers. She may open or move the bag, and Mo will ask before looking inside. A shed loop can support the towel without changing who owns it or giving anyone permission to keep it."
  "Liv retained ownership of her towel and bag." :pattern "ask ?thing about ownership" :after #("check-bag"))
 (Beat "ask-edge" "ask-edge" mo.id
  "Mo says the edge of the towel is visible during the temporary hook check. That shows where it is now, but it does not mean Liv has chosen to leave it there. Zora will return it to Liv before the group compares the final plans."
  "Mo distinguished the temporary visible edge from a final choice." :pattern "ask ?thing about the towel edge" :after #("test-hook"))
 (Beat "ask-dry" "ask-dry" zora.id
  "Zora says this exercise checks where a clean towel waits, not how fast wet fabric dries. The group has not timed drying or tested the air. They can describe the visible hook and the open bag without making a later drying claim."
  "Zora limited the check to the present waiting place for the towel." :pattern "ask ?thing about drying" :after #("return-towel"))
 (Beat "ask-note" "ask-note" mo.id
  "Mo says the note should name the place Liv chooses after the actual move. A hook choice is not a hook placement until Zora hangs the towel; a bag choice is not packing until Liv puts it inside. Zora agrees to keep ownership and present location separate."
  "Mo asked the note to follow the actual towel move." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [road.id shed.id hook.id] :cast {zora.id road.id liv.id road.id mo.id road.id}
 :props {loop.id None bag.id liv.id towel None table None note None}
 :local {towel (Entity "feature" "Liv's clean towel" #("towel") "Liv's own clean towel with a corner tab.") table (Entity "feature" "the towel check table" #("table") "A clear table for Liv's towel and bag.") note (Entity "feature" "Zora's towel note" #("note") "A note for the chosen towel waiting place.")}
 :fixtures [loop.id bag.id towel table note] :open-holders {loop.id "on" bag.id "in" table "on"} :aliases {loop.id #("shed loop" "loop") bag.id #("cloth bag" "liv bag") zora.id #("zora") liv.id #("liv") mo.id #("mo")}
 :answers {"where is the towel" towel-answer "who owns the towel and loop" permission-answer "what did the hook test prove" limit-answer} :village v))
(defclass TowelChoice [story-type]
 (defn before-travel [self room]
  (when (in room #(shed.id hook.id))
   (when (not (in "invite" self.story)) (raise (RuleError "Zora must invite you for the supervised hook check first.")))
   (when (and (= room shed.id) (= self.location road.id) (in hook.id self.visited)) (raise (RuleError "That supervised shed visit has ended; the staff room is closed to this visitor.")))
   (when (and (= room hook.id) (in hook.id self.visited)) (raise (RuleError "That supervised hook visit has ended; the staff room is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "hang-towel") (not (in "choose-hook" self.story))) "First compare the towel places and let Liv choose the hook.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-edge") (in "hang-towel" self.story)) (.play-beat (super) (beat._replace :reply "Mo says the towel is visible on the hook again because Liv chose that waiting place after the test." :reason "Mo distinguished the final hook choice from the earlier test."))
        (and (= beat.id "ask-edge") (in "pack-towel" self.story)) (.play-beat (super) (beat._replace :reply "Mo says the towel was visible during the hook test, but Liv has now packed it in her own open bag." :reason "Mo distinguished the earlier hook test from the packed towel."))
        (and (= beat.id "ask-edge") (in "return-towel" self.story)) (.play-beat (super) (beat._replace :reply "Mo says the towel was visible during the hook test and has since returned to Liv on the table." :reason "Mo described the completed temporary test and return."))
        (and (= beat.id "ask-note") (in "hang-towel" self.story)) (.play-beat (super) (beat._replace :reply "Mo reads the note: Liv's towel now waits on the shed loop during this visit; it remains Liv's." :reason "Mo read the completed hook note."))
        (and (= beat.id "ask-note") (in "pack-towel" self.story)) (.play-beat (super) (beat._replace :reply "Mo reads the note: Liv's towel is now packed in Liv's own bag; the shed loop stays at the hook." :reason "Mo read the completed bag note."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item towel) (cond (= (.get self.positions towel) loop.id) "Liv's towel hangs from the shed loop at Towel Hook." (= (.get self.positions towel) bag.id) "Liv's towel is folded inside her own cloth bag." True "Liv's towel is on the check table.")
        (= item loop.id) (if (= (.get self.positions towel) loop.id) "The shed loop remains at Towel Hook and holds Liv's towel by its corner tab." "The shed loop remains at Towel Hook without Liv's towel.")
        (= item bag.id) (if (= (.get self.positions towel) bag.id) "Liv's open cloth bag contains her folded towel." "Liv's cloth bag is empty of the towel on the check table.")
        (= item note) (cond (in "hang-towel" self.story) "Zora's note says Liv's towel waits on the shed loop during this visit." (in "pack-towel" self.story) "Zora's note says Liv's towel is packed in her own bag; the shed loop stays at its hook." True "Zora's note is ready for the actual towel placement.")
        True (.description (super) item))))
(setv story-type TowelChoice entry-room road.id anchor-facts #("leat-road-lifeguard-shed-towel-hook" "leat-road-lifeguard-shed-towel-hook-loop" "leat-road-lifeguard-shed" "kingfisher-way" "zora-fay" "liv-aster" "liv-aster-cloth-bag" "mo-aster")
 walkthroughs {"finish-hook" #("ask zora about the hook" "ask liv about the towel" "ask mo about finding it" "ask zora to invite us inside" "go to leat road lifeguard shed" "go to towel hook" "prepare the towel check with zora" "check the hook loop with zora" "check the empty bag with liv" "test the towel on the hook with zora" "return the towel to the table with liv" "compare the towel places with mo" "choose the hook with liv" "hang the towel with zora" "finish the hook choice with liv")
 "finish-bag" #("ask zora about the hook" "ask liv about the towel" "ask mo about finding it" "ask zora to invite us inside" "go to leat road lifeguard shed" "go to towel hook" "prepare the towel check with zora" "check the hook loop with zora" "check the empty bag with liv" "test the towel on the hook with zora" "return the towel to the table with liv" "compare the towel places with mo" "choose the bag with liv" "pack the towel with liv" "finish the bag choice with mo")})
(setv optional-walkthroughs {"finish-hook" #("ask zora about the hook" "ask liv about the towel" "ask mo about finding it" "ask zora to invite us inside" "go to leat road lifeguard shed" "go to towel hook" "prepare the towel check with zora" "ask zora about the loop" "check the hook loop with zora" "check the empty bag with liv" "ask liv about ownership" "test the towel on the hook with zora" "ask mo about the towel edge" "return the towel to the table with liv" "ask zora about drying" "compare the towel places with mo" "ask mo about the note" "choose the hook with liv" "hang the towel with zora" "finish the hook choice with liv")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
