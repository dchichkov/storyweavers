"Ott Sees the Loop"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) loop (v.fact "haw-garden-hut-tool-hook-loop") hook (v.one loop.id "kept-at") hut (v.one loop.id "owner") road (v.one hook.id "street") gorse (v.fact "gorse-way") jemal (v.one hut.id "stewards") eva (v.fact "eva-piper") ott (v.fact "ott-piper") table "hut-loop-table" tag "hut-loop-eva-tag" stand "hut-loop-street-stand" note "hut-loop-showing-note")
(assert (= "public" (get hut.fields "access"))) (assert (= "public" (get hook.fields "access"))) (assert (= hut.id (hook.one "building"))) (assert (hut.allowed? "manage" jemal.id)) (assert (loop.allowed? "lend" jemal.id)) (assert (not (loop.allowed? "take" eva.id))) (assert (= #(hook.id "shelf") (v.initial-placement loop.id))) (assert (in gorse.id (road.targets "joins"))) (assert (in ott.id (eva.targets "child")))
(defn loop-answer [w] (cond (= (.get w.positions loop.id) hook.id) (if (in "stow-trip" w.story) "Jemal returned the hut loop to the Tool Hook after Eva's loan." "The hut loop is at the Tool Hook.") (= (.get w.positions loop.id) eva.id) "Eva holds the hut loop under the agreed short loan." (= (.get w.positions loop.id) jemal.id) "Jemal holds the returned hut loop before putting it away." (= (.get w.positions loop.id) stand) "The borrowed hut loop is on the street stand on Gorse Way." True "The hut loop has not been set out."))
(defn tag-answer [w] (cond (= (.get w.positions tag) loop.id) "Eva's tag hangs on the hut loop." (= (.get w.positions tag) eva.id) "Eva holds her own tag." (= (.get w.positions tag) table) "Eva's tag is on the hut table." True "Eva has not set out her tag."))
(defn result-answer [w] (cond (in "ott-hut" w.story) "Jemal saw Ott lift Eva's tag at the hut while the loop stayed at the hook." (in "hand-back" w.story) "Eva told Jemal that Ott lifted her tag on Gorse Way while the loop stayed on the stand." True "Jemal has not yet seen or heard what Ott did."))
(defn note-answer [w] (cond (in "stow-trip" w.story) "The note says EVA RETURNED THE LOOP; OTT LIFTED THE TAG ON GORSE WAY. This is Eva's report." (in "ott-hut" w.story) "The note says OTT LIFTED THE TAG AT THE HUT; LOOP STAYED HERE. Jemal watched." (in "visit" w.story) "The showing note is blank." True "The showing note has not been set out."))
(setv base (connected-story "Ott Sees the Loop" road.id
 "Eva wants to show Ott how her tag can come off a supporting loop without taking the loop away. Jemal can lend the public hut's loop for an actual trip to Gorse Way and receive it back, or Eva can invite Ott to see it at the hut without borrowing it."
 "Check the tag and supporting loop, agree where Ott will see them, and carry out the chosen plan."
 {"finish-trip" #("finish-trip" "Eva shows Ott on Gorse Way, then returns the hut loop to Jemal.") "finish-hut" #("finish-hut" "Ott comes to the hut and sees the loop without a loan.")}
 #(
 (Beat "ask-jemal" "ask-jemal" jemal.id
  "Jemal manages the public Haw Garden Hut. Its small cotton loop belongs to the hut and is kept at the Tool Hook. Eva wants to show Ott how to remove a hanging tag without taking the supporting loop away. Jemal can lend the loop for a short trip if he agrees, or Ott can come to the hut instead."
  "Jemal manages the public Haw Garden Hut." :pattern "ask ?thing about the hut loop")
 (Beat "ask-eva" "ask-eva" eva.id
  "Eva says her child Ott is waiting on Gorse Way. She has a separate small tag with its own open string. She wants to show him that the tag can be lifted off a supporting loop without taking the loop away. She asks Jemal before using or borrowing the hut loop; a wish to show Ott is not a loan."
  "Eva says her child Ott is waiting on Gorse Way." :pattern "ask ?thing about showing ott" :after #("ask-jemal"))
 (Beat "visit" "visit" jemal.id
  "Jemal brings Eva into the public Tool Hook inside the public Haw Garden Hut. He leaves the actual hut loop at the hook and sets out a small table. Eva puts her own tag beside it. Ott remains on Gorse Way; he has not seen this demonstration yet."
  "Jemal brings Eva into the public Tool Hook inside the public Haw Garden Hut." :pattern "visit the hut loop with ?thing" :after #("ask-eva") :reveal #(#(jemal.id hook.id) #(eva.id hook.id) #(table hook.id) #(tag table) #(note table)))
 (Beat "check-loop" "check-loop" jemal.id
  "Jemal points to the actual cotton loop at the Tool Hook. It belongs to the hut; he may shift or lend it, but the visitor may not take it. The separate paper tag and its open string belong to Eva. The group will not call the tag the hut loop."
  "Jemal points to the actual cotton loop at the Tool Hook." :pattern "check the supporting loop with ?thing" :after #("visit"))
 (Beat "hang-tag" "hang-tag" eva.id
  "With Jemal’s agreement, Eva hangs her actual tag by its open string on the hut loop. The tag is now held by the loop, and the loop remains at the Tool Hook. Jemal asks her to show the removal without lifting the supporting loop away."
  "With Jemal’s agreement, Eva hangs her actual tag by its open string on the hut loop." :pattern "hang the tag on the hut loop with ?thing" :after #("check-loop") :reveal #(#(tag loop.id)))
 (Beat "remove-tag" "remove-tag" eva.id
  "Eva lifts the open tag string off the supporting loop and puts her tag back on the table. The actual hut loop remains at the Tool Hook. Jemal points to both objects and says this check showed a tag can come away while this loop stays in place. Ott has not seen it yet."
  "Eva lifts the open tag string off the supporting loop and puts her tag back on the table." :pattern "remove the tag without the loop with ?thing" :after #("hang-tag") :reveal #(#(tag table)))
 (Beat "ask-ott" "ask-ott" eva.id
  "Eva says she can show Ott on Gorse Way if Jemal lends the loop for a short trip. She can carry it back to Jemal immediately after the showing. Or she can ask Ott to come to the public hut and watch there. Jemal says Eva can choose; he will lend the hut loop only for the agreed trip, not give it away."
  "Eva says she can show Ott on Gorse Way if Jemal lends the loop for a short trip." :pattern "ask ?thing about the next showing" :after #("remove-tag"))
 (Beat "discuss" "discuss" jemal.id
  "Jemal compares the plans. For the trip, he must physically hand Eva the loop, and she must return it after the showing. For the hut plan, Eva can invite Ott from Gorse Way while the loop stays at the Tool Hook. In either case the tag is Eva’s and Ott can decide whether he wants to watch."
  "Jemal compares the plans." :pattern "discuss the showing places with ?thing" :after #("ask-ott"))
 (Beat "choose-trip" "choose-trip" eva.id
  "Eva asks to borrow the hut loop to show Ott on Gorse Way and promises to return it to Jemal immediately afterward. Jemal agrees to that short loan. The actual loop is still at the hook until he takes it down and hands it to her; Ott has not seen the showing."
  "Eva asks to borrow the hut loop to show Ott on Gorse Way and promises to return it to Jemal immediately afterward." :pattern "ask to borrow the loop for ott with ?thing" :after #("discuss") :group "choice")
 (Beat "lend" "lend" jemal.id
  "Jemal takes the actual hut loop from the Tool Hook and gives it to Eva, who accepts the agreed loan. Eva also takes her own tag. The loop is now in Eva’s care and still belongs to the hut. Jemal remains at the hook; Ott is on Gorse Way."
  "Jemal takes the actual hut loop from the Tool Hook and gives it to Eva, who accepts the agreed loan." :pattern "lend the hut loop to eva with ?thing" :after #("choose-trip") :reveal #(#(loop.id eva.id) #(tag eva.id)))
 (Beat "go-street" "go-street" eva.id
  "Eva carries the borrowed loop and her own tag through Well Steps to the actual public Gorse Way. Ott is there. Jemal stays at the hut and has not seen what happens on this road. The promised return remains to be done."
  "Eva carries the borrowed loop and her own tag through Well Steps to the actual public Gorse Way." :pattern "carry the loop to gorse way with ?thing" :after #("lend") :reveal #(#(eva.id gorse.id)))
 (Beat "ask-ott-trip" "ask-ott-trip" ott.id
  "Ott agrees to watch Eva’s short demonstration. He says he wants to remove the tag himself when she is ready. Eva checks that the small separate street stand is clear; the hut loop is still in her hand until she places it there."
  "Ott agrees to watch Eva’s short demonstration." :pattern "ask ?thing to watch the loop" :after #("go-street"))
 (Beat "set-trip" "set-trip" eva.id
  "Eva sets the actual borrowed hut loop on the separate street stand and hangs her own tag by its open string on the loop. Ott can see the two different objects. Jemal is still at the hut, and the loop has not yet been returned."
  "Eva sets the actual borrowed hut loop on the separate street stand and hangs her own tag by its open string on the loop." :pattern "set the borrowed loop on the stand with ?thing" :after #("ask-ott-trip") :reveal #(#(stand gorse.id) #(loop.id stand) #(tag loop.id)))
 (Beat "ott-trip" "ott-trip" ott.id
  "Ott lifts Eva’s tag string off the hut loop and gives the actual tag back to Eva. The supporting hut loop stays on the street stand. Ott says he saw the tag come away without the loop being taken down. Eva must still collect and return the borrowed loop."
  "Ott lifts Eva’s tag string off the hut loop and gives the actual tag back to Eva." :pattern "lift the tag on gorse way with ?thing" :after #("set-trip") :reveal #(#(tag eva.id)))
 (Beat "collect" "collect" eva.id
  "Eva lifts the actual hut loop from the street stand and holds it. Her tag stays in her other hand. Ott remains on Gorse Way. Jemal is at the hut and has not yet received the loop or heard this result."
  "Eva lifts the actual hut loop from the street stand and holds it." :pattern "collect the borrowed loop with ?thing" :after #("ott-trip") :reveal #(#(loop.id eva.id)))
 (Beat "return-hut" "return-hut" eva.id
  "Eva carries the actual hut loop and her own tag back through Well Steps to the public Tool Hook. Jemal remains there. Eva still holds the loop until she hands it to him; returning to the room is not itself the handoff."
  "Eva carries the actual hut loop and her own tag back through Well Steps to the public Tool Hook." :pattern "carry the loop back to the hut with ?thing" :after #("collect") :reveal #(#(eva.id hook.id)))
 (Beat "hand-back" "hand-back" eva.id
  "Eva gives the actual hut loop to Jemal and he accepts it, ending the short loan. Eva tells him that Ott lifted the tag off while the loop stayed on the street stand. Jemal now knows that reported result. He holds the loop until he puts it back at its usual hook."
  "Eva gives the actual hut loop to Jemal and he accepts it, ending the short loan." :pattern "return the loop to jemal with ?thing" :after #("return-hut") :reveal #(#(loop.id jemal.id)))
 (Beat "stow-trip" "stow-trip" jemal.id
  "Jemal returns the actual hut loop to the Tool Hook. Eva keeps her own tag. Jemal writes a separate note: EVA RETURNED THE LOOP; OTT LIFTED THE TAG ON GORSE WAY. Ott remains on Gorse Way; the note records Eva’s report, not Jemal’s own observation there."
  "Jemal returns the actual hut loop to the Tool Hook." :pattern "put the returned loop away with ?thing" :after #("hand-back") :reveal #(#(loop.id hook.id)))
 (Beat "finish-trip" "finish-trip" jemal.id
  "The hut loop is back at the Tool Hook after Eva’s loan and return. Eva holds her own tag. Ott remains on Gorse Way, and Jemal has Eva’s report of his showing. The visitor never had permission to take the hut loop."
  "The hut loop is back at the Tool Hook after Eva’s loan and return." :pattern "finish the returned loop showing with ?thing" :after #("stow-trip") :group "ending")
 (Beat "choose-hut" "choose-hut" eva.id
  "Eva decides not to borrow the hut loop. She will ask Ott on Gorse Way whether he wants to come to the public hut instead. Jemal agrees to keep the loop at the Tool Hook. Ott has not yet been asked and has not moved."
  "Eva decides not to borrow the hut loop." :pattern "choose to invite ott to the hut with ?thing" :after #("discuss") :group "choice")
 (Beat "go-ask" "go-ask" eva.id
  "Eva walks through Well Steps to Gorse Way to ask Ott herself. Jemal stays at the Tool Hook with the hut loop. Eva’s tag remains on the hut table until she returns; she has not borrowed the loop."
  "Eva walks through Well Steps to Gorse Way to ask Ott herself." :pattern "visit ott on gorse way with ?thing" :after #("choose-hut") :reveal #(#(eva.id gorse.id)))
 (Beat "invite-ott" "invite-ott" ott.id
  "Eva asks Ott if he wants to see the tag at the hut. Ott agrees to go with her. They have not yet left Gorse Way. Jemal is still at the hut and has not heard Ott’s answer directly."
  "Eva asks Ott if he wants to see the tag at the hut." :pattern "ask ?thing to visit the hut" :after #("go-ask"))
 (Beat "walk-together" "walk-together" eva.id
  "Eva and Ott walk together from Gorse Way to the public Tool Hook in Haw Garden Hut. Jemal is waiting there with the hut loop at its usual place. The visitor can follow along the public roads. Ott has not yet lifted the tag."
  "Eva and Ott walk together from Gorse Way to the public Tool Hook in Haw Garden Hut." :pattern "walk to the hut with ott with ?thing" :after #("invite-ott") :reveal #(#(eva.id hook.id) #(ott.id hook.id)))
 (Beat "set-hut" "set-hut" eva.id
  "Eva hangs her own tag by its open string on the actual hut loop at the Tool Hook. Ott and Jemal can see the two objects. The loop has stayed at the hook throughout this plan and has not been lent."
  "Eva hangs her own tag by its open string on the actual hut loop at the Tool Hook." :pattern "hang the tag for ott at the hut with ?thing" :after #("walk-together") :reveal #(#(tag loop.id)))
 (Beat "ott-hut" "ott-hut" ott.id
  "Ott lifts Eva’s tag string off the hut loop and gives her the actual tag. The loop remains at the Tool Hook. Jemal watches Ott do this himself and writes a separate note: OTT LIFTED THE TAG AT THE HUT; LOOP STAYED HERE."
  "Ott lifts Eva’s tag string off the hut loop and gives her the actual tag." :pattern "lift the tag at the hut with ?thing" :after #("set-hut") :reveal #(#(tag eva.id)))
 (Beat "finish-hut" "finish-hut" jemal.id
  "The hut loop remains at the Tool Hook and was not lent. Eva holds her own tag, and Ott is at the hut after the showing. Jemal saw Ott lift the tag and recorded that observed action."
  "The hut loop remains at the Tool Hook and was not lent." :pattern "finish the hut showing with ?thing" :after #("ott-hut") :group "ending")
 (Beat "ask-loop" "ask-loop" jemal.id
  "Jemal says the hut loop is at the Tool Hook."
  "Jemal says the hut loop is at the Tool Hook.." :pattern "ask ?thing where the hut loop is" :after #("visit"))
 (Beat "ask-tag" "ask-tag" eva.id
  "Eva says her tag is on the table."
  "Eva says her tag is on the table.." :pattern "ask ?thing where the tag is" :after #("visit"))
 (Beat "ask-result" "ask-result" jemal.id
  "Jemal has not yet seen or heard a result."
  "Jemal has not yet seen or heard a result.." :pattern "ask ?thing what ott did" :after #("discuss"))
 ) :rooms [road.id hut.id hook.id gorse.id] :cast {jemal.id road.id eva.id road.id ott.id gorse.id} :props {loop.id hook.id table None tag None stand None note None}
 :local {table (Entity "feature" "the hut showing table" #("showing table" "table") "A table for Eva's tag and the showing note.") tag (Entity "feature" "Eva's looped tag" #("eva tag" "tag") "Eva's own paper tag with a separate open string.") stand (Entity "feature" "the street showing stand" #("street stand" "stand") "A separate stand on Gorse Way for the borrowed loop.") note (Entity "feature" "the loop showing note" #("showing note" "note") "A separate record of Ott's showing.")}
 :fixtures [loop.id table tag stand note] :open-holders {table "on" loop.id "on" stand "on"} :aliases {jemal.id #("jemal") eva.id #("eva") ott.id #("ott") loop.id #("hut loop" "supporting loop" "loop")} :answers {"where is the hut loop" loop-answer "where is evas tag" tag-answer "what did ott do" result-answer "what does the showing note say" note-answer "where is ott" (fn [w] (at-item w ott.id))} :village v))
(defclass HutLoop [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "lend") (not (in "choose-trip" self.story))) "Eva and Jemal have not agreed to the short loop loan.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-loop") (.play-beat (super) (beat._replace :reply (loop-answer self))) (= beat.id "ask-tag") (.play-beat (super) (beat._replace :reply (tag-answer self))) (= beat.id "ask-result") (.play-beat (super) (beat._replace :reply (result-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item loop.id) (loop-answer self) (= item tag) (tag-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type HutLoop entry-room road.id anchor-facts #("haw-garden-hut-tool-hook-loop" "haw-garden-hut-tool-hook" "haw-garden-hut" "well-steps" "gorse-way" "jemal-kade" "eva-piper" "ott-piper") walkthroughs {"finish-trip" #("ask jemal about the hut loop" "ask eva about showing ott" "visit the hut loop with jemal" "go to haw garden hut" "go to tool hook" "check the supporting loop with jemal" "hang the tag on the hut loop with eva" "remove the tag without the loop with eva" "ask eva about the next showing" "discuss the showing places with jemal" "ask to borrow the loop for ott with eva" "lend the hut loop to eva with jemal" "carry the loop to gorse way with eva" "go to haw garden hut" "go to well steps" "go to gorse way" "ask ott to watch the loop" "set the borrowed loop on the stand with eva" "lift the tag on gorse way with ott" "collect the borrowed loop with eva" "carry the loop back to the hut with eva" "go to well steps" "go to haw garden hut" "go to tool hook" "return the loop to jemal with eva" "put the returned loop away with jemal" "finish the returned loop showing with jemal") "finish-hut" #("ask jemal about the hut loop" "ask eva about showing ott" "visit the hut loop with jemal" "go to haw garden hut" "go to tool hook" "check the supporting loop with jemal" "hang the tag on the hut loop with eva" "remove the tag without the loop with eva" "ask eva about the next showing" "discuss the showing places with jemal" "choose to invite ott to the hut with eva" "visit ott on gorse way with eva" "go to haw garden hut" "go to well steps" "go to gorse way" "ask ott to visit the hut" "walk to the hut with ott with eva" "go to well steps" "go to haw garden hut" "go to tool hook" "hang the tag for ott at the hut with eva" "lift the tag at the hut with ott" "finish the hut showing with jemal")})
(setv optional-walkthroughs {"finish-hut" #("ask jemal about the hut loop" "ask eva about showing ott" "visit the hut loop with jemal" "go to haw garden hut" "go to tool hook" "ask jemal where the hut loop is" "ask eva where the tag is" "check the supporting loop with jemal" "hang the tag on the hut loop with eva" "remove the tag without the loop with eva" "ask eva about the next showing" "discuss the showing places with jemal" "ask jemal what ott did" "choose to invite ott to the hut with eva" "visit ott on gorse way with eva" "go to haw garden hut" "go to well steps" "go to gorse way" "ask ott to visit the hut" "walk to the hut with ott with eva" "go to well steps" "go to haw garden hut" "go to tool hook" "hang the tag for ott at the hut with eva" "lift the tag at the hut with ott" "finish the hut showing with jemal")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
