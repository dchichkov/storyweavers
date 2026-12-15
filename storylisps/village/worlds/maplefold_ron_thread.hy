"Ron chooses how a visible mend should look."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) ron (village.fact "ron-ford") case (village.fact "ron-ford-needle-case") bag (village.fact "ron-ford-cloth-bag") erin (village.fact "erin-muir") tom (village.fact "tom-soto") home (village.one ron.id "home") street (village.one home.id "street") sample "ron-thread-sample" dark "ron-dark-repair" pale "ron-pale-repair" spare "ron-dark-thread-spool" note "ron-mend-note")
(assert (= (case.one "owner") ron.id))
(assert (= (bag.one "owner") ron.id))
(assert (case.allowed? "lend" ron.id))
(assert (not (case.allowed? "take" erin.id)))
(assert (in erin.id (ron.targets "neighbor")))
(assert (in tom.id (ron.targets "neighbor")))
(setv entry-room street.id anchor-facts #("ron-ford-needle-case" "ron-ford-cloth-bag" "ron-ford" "erin-muir" "tom-soto" "maplefold-31-red-sill" "red-sill"))
(defn result [w] (cond (in "dark-end" w.story) "Ron mended the bag with a visible dark line. The tear is joined, and Ron can see the repair clearly." (in "pale-end" w.story) "Ron mended the bag with a pale line close to the bag's color. The tear is joined, and the repair is less easy to see." True "Ron has not yet chosen a thread for the bag."))
(defn sample-answer [w] (if (in "compared" w.story) "On Ron's pale practice cloth, both thread samples are the same kind; the dark line is easier to see and the pale line is less visible. This comparison is about appearance, not strength." "The two thread samples have not yet been compared."))
(defn gift [w] (if (in "gave-spare" w.story) "Ron gave you a separate small spool of dark sewing thread. It is a gift, apart from the thread used for his own mend." "Ron has not given you his spare dark thread."))
(setv story-type
 (connected-story "A Line to See" street.id
  "Ron has a small tear in his pale cloth bag. His needle case and two colors of the same kind of thread are ready. Erin likes a visible mend; Ron also likes the idea of a pale line that is less easy to see. Tom offers a scrap for a comparison. Ron can choose either thread for the real mend, and he has a separate spare spool of dark thread he may give away."
  "Compare the thread on a scrap, ask Ron what he wants, and mend his bag."
  {"dark-end" #("dark-mend" "Ron made a visible dark mend.") "pale-end" #("pale-mend" "Ron made a less visible pale mend.")}
  #((Beat "heard" "ask-tear" ron.id
      "Ron shows a small tear in his cloth bag and his own needle case. ‘I can mend this, but I haven't chosen what the line should look like.’ Erin suggests a dark line that shows the work. Tom says pale thread could look close to the cloth color. Ron agrees to compare both on a separate scrap before he decides."
      "Ron wants to compare two thread colors before mending his bag." :pattern "ask ?thing about the tear")
    (Beat "heard-erin" "ask-thread" erin.id
      "Erin says she likes seeing a repair because it shows where care was taken. Ron says he may prefer a quieter line on this bag. Tom has two pieces of the same kind of thread, one dark and one pale, and a pale scrap. They will compare appearance, not assume that one color holds better."
      "Erin and Ron have different preferences about a visible repair." :after #("heard") :pattern "ask ?thing about the thread")
    (Beat "compared" "compare-thread" tom.id
      "Tom places one dark and one pale sewn line on the separate pale scrap. From the same place, Erin points easily to the dark line; Ron has to come closer to see the pale one. Tom says both samples use the same kind of thread. The difference they checked is how easily the lines can be seen on this cloth."
      "The dark line is more visible on the pale scrap." :after #("heard-erin") :reveal #(#(sample street.id)) :pattern "compare the thread samples with ?thing")
    (Beat "detail-case" "detail-case" ron.id
      "Ron owns the needle case and brought it from home. He may lend it, but he prefers to handle his own needle today. Erin and Tom can point to the scrap and help hold the bag with permission. The case will return to Ron after the mend."
      "The group discussed case." :after #("compared") :pattern "ask ?thing about the needle case")
    (Beat "detail-bag" "detail-bag" ron.id
      "The pale cloth bag belongs to Ron. The tear is small, and Ron wants its two edges joined so he can use the bag again. He will choose how the mend looks. Tom offers to hold the edges only after Ron asks; Erin agrees that Ron’s preference decides the color."
      "The group discussed bag." :after #("compared") :pattern "ask ?thing about the bag")
    (Beat "detail-dark" "detail-dark" erin.id
      "Erin can see the dark sample from the place where they stand. She likes a repair that shows where someone worked on an object. Ron says that is a reason to choose it, but he also wants to consider a line that is less visible on his bag."
      "The group discussed dark." :after #("compared") :pattern "ask ?thing about the dark line")
    (Beat "detail-pale" "detail-pale" ron.id
      "Ron looks closely at the pale sample against the pale scrap. It is harder to see from their first place. He likes the quiet appearance, but might later want to find the repair quickly. Tom says both colors are the same kind of thread in this comparison."
      "The group discussed pale." :after #("compared") :pattern "ask ?thing about the pale line")
    (Beat "detail-same" "detail-same" tom.id
      "Tom says the two samples use the same kind of sewing thread, with different colors. They are comparing how each line looks against this pale scrap. The test does not establish which thread holds better. Ron asks that their note avoid claiming more than they checked."
      "The group discussed same." :after #("compared") :pattern "ask ?thing about the kind of thread")
    (Beat "detail-scrap" "detail-scrap" tom.id
      "Tom brought a separate pale scrap for the sample. Sewing two small lines there does not change Ron’s bag. The group can look from the same place at each line before choosing. Tom keeps the scrap after the mend so it is not confused with the repair itself."
      "The group discussed scrap." :after #("compared") :pattern "ask ?thing about the scrap")
    (Beat "detail-distance" "detail-distance" erin.id
      "Erin stands at the same place to compare the dark and pale lines. She can point to the dark line immediately and comes closer to find the pale one. Ron says their observation is about this scrap and this view, not a promise that a color looks the same on every cloth."
      "The group discussed distance." :after #("compared") :pattern "ask ?thing about where she stands")
    (Beat "detail-choice" "detail-choice" ron.id
      "Ron says the dark line is easy to find and makes the work visible, while the pale line is less easy to see against this bag. Either can join the tear in the planned mend. Erin says she will respect his choice even if she prefers the other appearance."
      "The group discussed choice." :after #("compared") :pattern "ask ?thing what each line gives")
    (Beat "detail-edges" "detail-edges" tom.id
      "Tom offers to hold the two edges of the tear together while Ron sews. He will wait for Ron’s permission and will not take the bag away. Ron says he can use the needle from his own case while Tom keeps the edges in place. Erin can check the finished line afterward."
      "The group discussed edges." :after #("compared") :pattern "ask ?thing about holding the edges")
    (Beat "detail-strength" "detail-strength" erin.id
      "Erin says the sample tells them which line was easier to see from their chosen place. It did not test how much weight either line could hold. Tom agrees that color alone is not their evidence for strength. Ron wants the final note to preserve that limit."
      "The group discussed strength." :after #("compared") :pattern "ask ?thing what the test cannot show")
    (Beat "detail-spare" "detail-spare" ron.id
      "Ron says a separate small spool of dark sewing thread is his to give. It is not the thread he needs for the bag, and he has enough for his own work. A visitor may ask for it after the comparison; he can give it for someone who wants a visible dark mend."
      "The group discussed spare." :after #("compared") :pattern "ask ?thing about his spare thread")
    (Beat "detail-gift" "detail-gift" tom.id
      "Tom asks whether a person who receives the spare may use some of it for another mend. Ron says yes: he is offering the small spool as a gift, not lending the only thread he needs. The visitor may carry or offer it, while Ron keeps his needle case and own mend."
      "The group discussed gift." :after #("compared") :pattern "ask ?thing about giving thread")
    (Beat "detail-note" "detail-note" erin.id
      "Erin offers to write a separate note saying which thread Ron chose and that the tear was joined. It should not say the dark line holds more weight or the pale line cannot be seen at all. Ron can keep the note with his bag after checking the actual repair."
      "The group discussed note." :after #("compared") :pattern "ask ?thing about the mending note")
    (Beat "gave-spare" "give-spare" ron.id
      "Ron takes a separate small spool of dark sewing thread from his supplies. ‘I have enough for my own work. Please take this spare with you; it is yours to use or offer to someone who wants a visible dark mend.’ He gives you the spool and keeps his needle case. This gift is separate from either thread he may choose for his bag."
      "Ron gave you a separate spare spool of dark sewing thread." :after #("compared") :reveal #(#(spare "pack")) :pattern "ask ?thing for the spare dark thread")
    (Beat "heard-choice" "ask-choice" ron.id
      "Ron says the dark line would make the repair easy to find, while the pale line would show less on this bag. He asks Erin not to choose for him. Erin agrees: her preference is not a rule for his bag. Tom says he can help hold the edges, but Ron will use his own needle case."
      "Ron can choose a visible dark line or a quieter pale line." :after #("compared") :pattern "ask ?thing about the two lines")
    (Beat "dark-choice" "choose-dark" ron.id
      "Ron chooses dark thread. Tom holds the two edges of the tear together with Ron's permission while Ron takes a needle from his case and sews a short line. The line is clearly visible on the pale bag. Ron returns the needle to his own case; the separate spare spool was not needed for this mend."
      "Ron joined the tear with a visible dark line." :after #("heard-choice") :group "thread" :reveal #(#(dark bag.id)) :pattern "choose the dark thread with ?thing")
    (Beat "dark-check" "check-dark" erin.id
      "Erin looks from the same place used for the sample and points to the dark line. Ron checks that the two edges are joined and opens the bag gently. He likes being able to find the repair. Tom notes that the color choice described how easy it was to see; it did not establish that dark thread holds better."
      "The tear is joined and the dark line is easy to see." :after #("dark-choice") :reveal #(#(note street.id)) :pattern "check the dark mend with ?thing")
    (Beat "dark-end" "finish-dark" ron.id
      "Ron keeps the bag with its visible dark mend and his needle case. Erin likes the line too, but it was Ron's choice. Tom keeps the sample apart from the bag. The group has checked this repair and has not made a rule about how every mend should look."
      "Ron kept his bag with a visible dark mend." :after #("dark-check") :reveal #(#(note ron.id)) :pattern "finish the dark mend with ?thing")
    (Beat "pale-choice" "choose-pale" ron.id
      "Ron chooses pale thread. Tom holds the two edges of the tear together with Ron's permission while Ron takes a needle from his case and sews a short line. The repair is less easy to see against the pale bag. Ron returns the needle to his case and keeps the dark thread separate."
      "Ron joined the tear with a pale line." :after #("heard-choice") :group "thread" :reveal #(#(pale bag.id)) :pattern "choose the pale thread with ?thing")
    (Beat "pale-check" "check-pale" erin.id
      "Erin comes closer to find the pale line. Ron checks that the two edges are joined and opens the bag gently. He likes the quieter appearance. Tom reminds them that they compared how the thread looked on the cloth, not which color would hold better."
      "The tear is joined and the pale line is less easy to see." :after #("pale-choice") :reveal #(#(note street.id)) :pattern "check the pale mend with ?thing")
    (Beat "pale-end" "finish-pale" ron.id
      "Ron keeps the bag with its pale mend and his needle case. Erin would have chosen a dark line, but likes that Ron made the choice for his own bag. Tom keeps the sample apart. The color choice tells them about this appearance, not about every cloth or thread."
      "Ron kept his bag with a less visible pale mend." :after #("pale-check") :reveal #(#(note ron.id)) :pattern "finish the pale mend with ?thing"))
  :rooms [street.id] :cast {ron.id street.id erin.id street.id tom.id street.id}
  :props {case.id ron.id bag.id ron.id sample None dark None pale None spare None note None}
  :local {sample (Entity "item" "the two thread samples" #("sample" "scrap") "A pale scrap with one dark line and one pale line of the same kind of thread.") dark (Entity "item" "the dark repair line" #("dark line") "A visible dark thread line joining the tear in Ron's bag.") pale (Entity "item" "the pale repair line" #("pale line") "A less visible pale thread line joining the tear in Ron's bag.") spare (Entity "item" "Ron's spare dark thread" #("dark thread" "thread spool" "spool") "A small spool of dark sewing thread, given by Ron for a visible mend.") note (Entity "item" "the mending note" #("mend note" "note") "A separate note about Ron's chosen mend.")}
  :fixtures [case.id bag.id sample dark pale note] :open-holders {bag.id "on"} :aliases {ron.id #("ron") erin.id #("erin") tom.id #("tom")}
  :answers {"how was ron's bag mended" result "what did the thread samples show" sample-answer "what dark thread did ron give" gift "where is ron's needle case" (fn [w] (at-item w case.id)) "where is the dark line" (fn [w] (at-item w dark)) "where is the pale line" (fn [w] (at-item w pale))} :village village))
(defclass ThreadChoice [story-type]
 (defn description [self item]
  (if (= item bag.id)
   (cond (in "dark-choice" self.story) "Ron's pale cloth bag has a short, visible dark mend joining the tear." (in "pale-choice" self.story) "Ron's pale cloth bag has a short pale mend joining the tear, less easy to see." True "Ron's pale cloth bag has a small tear awaiting his choice of thread.")
   (.description (super) item))))
(setv story-type ThreadChoice)
(setv walkthroughs {"dark-end" #("ask ron about the tear" "ask erin about the thread" "compare the thread samples with tom" "ask ron about the two lines" "choose the dark thread with ron" "check the dark mend with erin" "finish the dark mend with ron") "pale-end" #("ask ron about the tear" "ask erin about the thread" "compare the thread samples with tom" "ask ron about the two lines" "choose the pale thread with ron" "check the pale mend with erin" "finish the pale mend with ron")})
(setv optional-walkthroughs {"pale-end" #("ask ron about the tear" "ask erin about the thread" "compare the thread samples with tom" "ask ron about the needle case" "ask ron about the bag" "ask erin about the dark line" "ask ron about the pale line" "ask tom about the kind of thread" "ask tom about the scrap" "ask erin about where she stands" "ask ron what each line gives" "ask tom about holding the edges" "ask erin what the test cannot show" "ask ron about his spare thread" "ask tom about giving thread" "ask erin about the mending note" "ask ron for the spare dark thread" "ask ron about the two lines" "choose the pale thread with ron" "check the pale mend with erin" "finish the pale mend with ron")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
