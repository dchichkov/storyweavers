"The Pair That Wasn't"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) hook (v.fact "bracken-bothy-lost-mittens-hook") bothy (v.one hook.id "building") street (v.one bothy.id "street") mara (v.one bothy.id "stewards") tom (v.fact "tom-gill") ewan (v.fact "ewan-knox") loop (v.fact "bracken-bothy-lost-mittens-hook-loop") first "mittens-blue-loop" second "mittens-yellow-seam" first-tag "mittens-tom-tag" second-tag "mittens-ewan-tag" note "mittens-check-note" mat "mittens-check-mat")
(assert (= "public" (get bothy.fields "access") (get hook.fields "access")))
(assert (bothy.allowed? "manage" mara.id))
(assert (= mara.id (tom.one "parent")))
(assert (= bothy.id (loop.one "owner")))
(assert (= hook.id (get (v.initial-placement loop.id) 0)))
(assert (loop.allowed? "shift" mara.id))
(defn result-answer [w] (cond (in "finish-take" w.story) "Tom took the blue-loop mitten and Ewan took the yellow-seam mitten; their other mittens were not found here." (in "finish-hold" w.story) "Both mittens remain on the Lost Mittens Hook with separate names; neither other mitten was found." True "Tom and Ewan have not chosen what to do with the two mittens."))
(defn evidence-answer [w] (if (in "compare-claims" w.story) "Tom described a blue loop and Ewan described a yellow seam before Mara showed the mittens. Each recognized one, and both agreed the two did not form their own pair." "The two accounts and mittens have not yet been compared."))
(defn limit-answer [w]
  (if (in "compare-claims" w.story)
    "The checked mittens have different owners. The group has not found either matching mitten or proved where the missing ones are."
    "The group has not checked whether the two mittens are a pair."))
(setv story-type (connected-story "The Pair That Wasn't" street.id
 "Two similar mittens hang together at Bracken Bothy's Lost Mittens Hook. Tom and Ewan each think they may be their lost pair. Mara asks both to describe what they remember before checking the mittens: the two pieces may look alike without belonging together."
 "Hear both accounts, check both mittens, and agree whether each person takes one or leaves both for later."
 {"finish-take" #("finish-take" "Tom and Ewan each take the mitten they recognize.") "finish-hold" #("finish-hold" "Mara leaves both separately named mittens at the hook.")}
 #((Beat "ask-mara" "ask-mara" mara.id
   "Mara manages the public Bracken Bothy. Two similar mittens hang together at the Lost Mittens Hook. ‘Tom and Ewan each say they may be theirs,’ she says. ‘I haven't called either mitten a match yet. Let's ask what each remembers before we take a close look.’ The hook's own loop stays where the Bothy keeps it."
   "Mara held two similar mittens at the public hook for a careful check." :pattern "ask ?thing about the mittens")
   (Beat "ask-tom" "ask-tom" tom.id
   "Tom says his lost mittens were dark and had a small blue loop on one cuff. He cannot remember whether the other mitten had a loop. ‘I thought these might be my pair,’ he says, ‘but I haven't seen their cuffs yet.’ Mara asks Ewan to describe his before they visit the hook."
   "Tom remembered a blue loop on one cuff but did not describe both mittens." :pattern "ask ?thing what he remembers" :after #("ask-mara"))
   (Beat "ask-ewan" "ask-ewan" ewan.id
   "Ewan says his dark mittens looked much like Tom's, but one had a yellow line of repair along the side. He remembers mending it with Beth. He has not checked the mittens on the hook. ‘I thought they might be my pair too,’ he says. Tom agrees both should look before either takes anything."
   "Ewan remembered a yellow repair on one mitten but has not checked the hook." :pattern "ask ?thing about his mittens" :after #("ask-tom"))
   (Beat "visit-hook" "visit-hook" mara.id
   "Mara, Tom and Ewan go to the public Lost Mittens Hook inside the Bothy with you. Two dark mittens hang together, looking much alike from the doorway. Mara places a low mat below the hook for checking them one at a time. The Bothy's own hook loop remains at its place; it is not a mark on either mitten."
   "The group reached the public hook and prepared a separate checking mat." :pattern "visit the mittens hook with ?thing" :after #("ask-ewan") :reveal #(#(mara.id hook.id) #(tom.id hook.id) #(ewan.id hook.id) #(first hook.id) #(second hook.id) #(mat hook.id) #(first-tag hook.id) #(second-tag hook.id) #(note hook.id)))
   (Beat "check-first" "check-first" tom.id
   "Mara places the first mitten on the mat. Tom checks the cuff and finds a small blue loop like the one he described before seeing it. Ewan looks for his yellow side repair and does not see one on this mitten. Tom recognizes it as one of his; he does not claim to know where its other mitten is."
   "Tom recognized the blue-loop mitten, while Ewan did not find his repair on it." :pattern "check the first mitten with ?thing" :after #("visit-hook") :reveal #(#(first mat)))
   (Beat "check-second" "check-second" ewan.id
   "Mara places the second mitten beside the first. Ewan finds a yellow line of repair along its side, matching the detail he gave earlier. Tom checks its cuff and finds no blue loop there. Ewan recognizes it as one of his; he cannot say where the other mitten from his pair is."
   "Ewan recognized the yellow-seam mitten, while Tom did not find his loop on it." :pattern "check the second mitten with ?thing" :after #("check-first") :reveal #(#(second mat)))
   (Beat "compare-claims" "compare-claims" mara.id
   "Mara asks them to compare both accounts with both mittens. Tom identifies the blue-loop mitten and Ewan identifies the yellow-seam mitten. They agree the two hanging together were not one of their pairs: each has recognized one of his own, and neither has found his other mitten here. Mara says hanging together was not proof of shared ownership."
   "Tom and Ewan agreed that each recognized a different mitten." :pattern "compare the two claims with ?thing" :after #("check-second"))
   (Beat "compare-plans" "compare-plans" tom.id
   "Tom and Ewan compare their choices. They can each take the mitten they recognized and look for its other mitten later. Or both can leave their mittens on the hook, with separate names, while they ask again about the other mittens. Mara will not give either person the other's mitten or call either pair complete."
   "Tom and Ewan compared taking their own mittens with leaving both separately named." :pattern "compare the mitten plans with ?thing" :after #("compare-claims"))
   (Beat "choose-take" "choose-take" tom.id
   "Tom chooses to take the blue-loop mitten and Ewan agrees to take the yellow-seam one. Both say they will keep looking for their own other mittens. Mara checks each person is ready to receive the mitten he identified; no one takes the other person's piece."
   "Tom and Ewan agreed to take their own recognized mittens." :pattern "choose to take the mittens with ?thing" :after #("compare-plans") :group "plan")
   (Beat "give-first" "give-first" mara.id
   "Mara gives the blue-loop mitten directly to Tom. He checks its cuff once more and holds it himself. Ewan keeps watching the other mitten on the mat; the Bothy's own hook loop has not been moved. The other mitten is not among the two checked pieces."
   "Mara returned the blue-loop mitten to Tom." :pattern "give tom his mitten with ?thing" :after #("choose-take") :reveal #(#(first tom.id)))
   (Beat "give-second" "give-second" mara.id
   "Mara gives the yellow-seam mitten directly to Ewan. He checks the repair and holds it himself. Tom and Ewan each have one mitten, not a complete pair. Mara writes that the two checked pieces were claimed separately and that their other mittens were not found here."
   "Mara returned the yellow-seam mitten to Ewan and recorded the separate claims." :pattern "give ewan his mitten with ?thing" :after #("give-first") :reveal #(#(second ewan.id) #(note mara.id)))
   (Beat "finish-take" "finish-take" tom.id
   "Tom keeps the blue-loop mitten and Ewan keeps the yellow-seam mitten. Mara keeps the check note at the Bothy. The Lost Mittens Hook no longer holds these two pieces, and neither child claims that his other mitten has been found."
   "Tom and Ewan each have their own checked mitten; their other mittens remain missing." :pattern "finish the separate claims with ?thing" :after #("give-second") :group "ending")
   (Beat "choose-hold" "choose-hold" tom.id
   "Tom and Ewan choose to leave their mittens at the hook while they ask about their other mittens. Tom agrees to a tag naming him on the blue-loop mitten; Ewan agrees to a separate tag naming him on the yellow-seam mitten. Mara will keep both at the public hook, not describe them as one pair."
   "Both owners chose to leave their own mittens with separate tags." :pattern "choose to leave the mittens with ?thing" :after #("compare-plans") :group "plan")
   (Beat "tag-first" "tag-first" mara.id
   "Mara writes Tom's name on the first separate tag and attaches it to the blue-loop mitten with his agreement. Tom checks both the name and the blue loop. The tag identifies the mitten he recognized; it does not say his other mitten has been found."
   "Mara separately tagged Tom's recognized mitten." :pattern "tag toms mitten with ?thing" :after #("choose-hold") :reveal #(#(first-tag first)))
   (Beat "tag-second" "tag-second" mara.id
   "Mara writes Ewan's name on the second tag and attaches it to the yellow-seam mitten with his agreement. Ewan checks the repair and his name. Mara hangs the two mittens separately at the Lost Mittens Hook, leaving the Bothy's own hook loop at its original place."
   "Mara separately tagged Ewan's mitten and returned both to the hook." :pattern "tag ewans mitten with ?thing" :after #("tag-first") :reveal #(#(second-tag second) #(first hook.id) #(second hook.id)))
   (Beat "finish-hold" "finish-hold" ewan.id
   "Ewan and Tom leave the two separately named mittens at the hook and will ask about their other mittens later. Mara keeps a note that these are two different owners' pieces, not one complete pair. The tags stay with their respective mittens, and the Bothy's hook loop stays in place."
   "The two named mittens remain separately at the public hook." :pattern "finish the mitten hold with ?thing" :after #("tag-second") :group "ending" :reveal #(#(note mara.id)))
   (Beat "ask-bothy" "ask-bothy" mara.id
   "Mara manages Bracken Bothy, a public place on School Brae. The Lost Mittens Hook is a public place inside it. She can look after items waiting there, but a hook holding two pieces does not by itself say who owns them. Tom and Ewan can inspect the pieces with her before choosing."
   "Mara explained the public hook and the limit of its location." :pattern "ask ?thing about the bothy" :after #("ask-mara"))
   (Beat "ask-loop" "ask-loop" mara.id
   "The Bothy's own hook loop belongs at the Lost Mittens Hook. Mara may shift it but has left it in place. Tom's remembered blue loop is on a mitten's cuff; it is not the Bothy loop and does not give anyone the right to take that equipment."
   "Mara distinguished the Bothy hook loop from Tom's described cuff loop." :pattern "ask ?thing about the hook loop" :after #("visit-hook"))
   (Beat "ask-before" "ask-before" tom.id
   "Tom says he described the blue cuff loop before Mara placed a mitten on the mat. He could be mistaken, so Ewan may check it too. A description is useful evidence for this claim; the fact that the two mittens hang side by side does not establish that they are one pair."
   "Tom explained why he gave the cuff detail before looking." :pattern "ask ?thing about his account" :after #("ask-tom"))
   (Beat "ask-repair" "ask-repair" ewan.id
   "Ewan remembers Beth helping mend one side with yellow thread. He does not say every dark mitten with yellow thread must be his. He wants to compare the actual seam and hear Tom's view before taking the piece. Mara keeps both mittens at the hook until they are ready to inspect."
   "Ewan limited his repair description to the mitten he remembers." :pattern "ask ?thing about the repair" :after #("ask-ewan"))
   (Beat "ask-pair" "ask-pair" tom.id
   "Tom points to the two different marks. The first matches his cuff description and the second matches Ewan's repair description. He agrees that taking both as his would ignore Ewan's claim. The visible marks and each owner's account support separate claims, not a complete pair for either boy."
   "Tom accepted the separate claims rather than taking both pieces." :pattern "ask ?thing about the pair" :after #("compare-claims"))
   (Beat "ask-mates" "ask-mates" ewan.id
   "Ewan says his other mitten may be somewhere else, but the two checked pieces do not show where. Tom says the same about his other mitten. Mara agrees to record only that each recognized one mitten here, and to keep the search for the other two open."
   "Ewan and Tom left where their other mittens are unknown." :pattern "ask ?thing about the other mittens" :after #("compare-claims"))
   (Beat "ask-tags" "ask-tags" mara.id
   "Mara holds up two separate blank tags. If both owners choose the hold, she can put Tom's name with the blue-loop mitten and Ewan's with the yellow-seam mitten. The tags would record their checked claims, not turn the two pieces into a matched pair."
   "Mara offered separate tags only if both owners choose to leave the mittens." :pattern "ask ?thing about the tags" :after #("compare-plans"))
   (Beat "ask-note" "ask-note" ewan.id
   "Ewan wants the note to say that both names refer to different pieces and that the other mittens remain missing. Mara agrees whether the children take the two pieces or leave them at the hook. A record should match the actual handoff or hold, not predict finding them later."
   "Ewan asked for a note that keeps the two claims and other mittens distinct." :pattern "ask ?thing about the note" :after #("compare-plans")))
 :rooms [street.id bothy.id hook.id] :cast {mara.id street.id tom.id street.id ewan.id street.id}
 :props {loop.id None first None second None first-tag None second-tag None note None mat None}
 :local {first (Entity "feature" "the blue-loop mitten" #("first mitten" "blue mitten") "A dark mitten with a small blue loop on its cuff.") second (Entity "feature" "the yellow-seam mitten" #("second mitten" "yellow mitten") "A dark mitten with a yellow repair along one side.") first-tag (Entity "feature" "Tom's mitten tag" #("tom tag" "first tag") "A separate tag for the blue-loop mitten if Tom leaves it.") second-tag (Entity "feature" "Ewan's mitten tag" #("ewan tag" "second tag") "A separate tag for the yellow-seam mitten if Ewan leaves it.") note (Entity "feature" "Mara's mitten check note" #("note") "A note of the checked separate mitten claims and other mittens.") mat (Entity "feature" "the mitten checking mat" #("mat") "A low separate mat for comparing the two mittens.")}
 :fixtures [loop.id first second first-tag second-tag note mat] :open-holders {first "on" second "on" mat "on"} :aliases {mara.id #("mara") tom.id #("tom") ewan.id #("ewan")}
 :answers {"what happened to the two mittens" result-answer "how were the mitten claims checked" evidence-answer "were the other mittens found" limit-answer} :village v))
(setv entry-room street.id anchor-facts #("bracken-bothy-lost-mittens-hook" "bracken-bothy-lost-mittens-hook-loop" "bracken-bothy" "school-brae" "mara-gill" "tom-gill" "ewan-knox")
 walkthroughs {"finish-take" #("ask mara about the mittens" "ask tom what he remembers" "ask ewan about his mittens" "visit the mittens hook with mara" "go to bracken bothy" "go to lost mittens hook" "check the first mitten with tom" "check the second mitten with ewan" "compare the two claims with mara" "compare the mitten plans with tom" "choose to take the mittens with tom" "give tom his mitten with mara" "give ewan his mitten with mara" "finish the separate claims with tom") "finish-hold" #("ask mara about the mittens" "ask tom what he remembers" "ask ewan about his mittens" "visit the mittens hook with mara" "go to bracken bothy" "go to lost mittens hook" "check the first mitten with tom" "check the second mitten with ewan" "compare the two claims with mara" "compare the mitten plans with tom" "choose to leave the mittens with tom" "tag toms mitten with mara" "tag ewans mitten with mara" "finish the mitten hold with ewan")})
(setv optional-walkthroughs {"finish-take" #("ask mara about the mittens" "ask mara about the bothy" "ask tom what he remembers" "ask tom about his account" "ask ewan about his mittens" "ask ewan about the repair" "visit the mittens hook with mara" "go to bracken bothy" "go to lost mittens hook" "ask mara about the hook loop" "check the first mitten with tom" "check the second mitten with ewan" "compare the two claims with mara" "ask tom about the pair" "ask ewan about the other mittens" "compare the mitten plans with tom" "ask mara about the tags" "ask ewan about the note" "choose to take the mittens with tom" "give tom his mitten with mara" "give ewan his mitten with mara" "finish the separate claims with tom")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
