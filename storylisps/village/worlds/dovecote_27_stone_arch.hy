"Two small cuts in a blue loop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "dovecote-27-stone-arch")
      road (v.fact "stone-arch")
      billy (v.fact "billy-dean")
      tim (v.fact "tim-dean")
      anna (v.fact "anna-yu")
      pear (v.fact "pear-tree-row")
      strip "nick-strip"
      board "nick-board"
      clip "nick-clip"
      tray "nick-tray"
      cover "nick-cover"
      label "nick-label")

(assert (= (get home.fields "access") "family"))
(assert (and (= (get billy.fields "pronouns") "he")
             (= (get tim.fields "pronouns") "he")
             (= (get anna.fields "pronouns") "she")
             (< (get tim.fields "age") (get billy.fields "age"))
             (< (get tim.fields "age") (get anna.fields "age"))))
(assert (and (in billy.id (home.targets "residents"))
             (in tim.id (home.targets "residents"))))
(assert (and (in tim.id (billy.targets "child"))
             (in anna.id (billy.targets "neighbor"))))
(assert (and (= (road.attribute "access") "open")
             (in pear.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("dovecote-27-stone-arch" "stone-arch" "billy-dean"
                     "tim-dean" "anna-yu" "pear-tree-row"))

(defn strip-place [w]
  (cond
    (and (= (.get w.positions strip) tray)
         (= (.get w.positions cover) tray))
      "The strip is on the tray, under the paper cover. You can't see it from outside."
    True (at-item w strip)))

(defn strip-owner [w]
  (cond
    (in "test-join" w.story)
      "Billy and Anna both recognize parts of the strip, but neither has proved it is theirs. The join didn't settle it."
    (in "show-anna" w.story)
      "Billy and Anna each think the strip could be theirs. No one has proved it."
    (in "claim" w.story)
      "Billy thinks the strip could be his. The blue loop isn't enough to show that."
    True
      "No owner has been identified."))

(defn tim-saw [w]
  (cond
    (in "test-join" w.story)
      "Tim saw two small cuts, not a letter B. He also found the folded join; neither adult could identify it."
    (in "nicks" w.story)
      "Tim saw that the supposed letter B was two small cuts in the edge."
    (in "steady" w.story)
      "Tim saw the strip reach the wet edge and helped you move it onto the board."
    True
      "Tim is watching the strip at the edge of Stone Arch."))

(defn billy-thought [w]
  (cond
    (in "nicks" w.story)
      "Billy took the two small cuts for a B. Tim showed him the gap between them, and Billy accepted the correction."
    (in "claim" w.story)
      "Billy thinks the blue loop could be from a strip he used. He has also noticed a mark he takes for a B."
    True
      "Billy hasn't yet explained why the strip might be his."))

(defn plan-state [w]
  (cond
    (in "clip-end" w.story)
      "The strip is clipped up with a note saying that its owner is not known."
    (in "cover-end" w.story)
      "The strip is under a cover on the tray. A note on the cover says its owner is not known."
    (in "clip-note" w.story)
      "The strip and the note are on the clip. The last thing is to leave them there."
    (in "cover-note" w.story)
      "The strip is covered on the tray, and the note is on the cover. The last thing is to leave them there."
    (in "hang-strip" w.story)
      "The strip is on the clip. The note has not been added yet."
    (in "tray-strip" w.story)
      "The strip is on the tray, still uncovered."
    (in "choose-clip" w.story)
      "The plan is to use the clip, but the strip has not been moved there."
    (in "choose-cover" w.story)
      "The plan is to use the tray and cover, but the strip has not been moved there."
    (in "weigh" w.story)
      "The clip and the covered tray are both available; no plan has been chosen."
    True
      "There is no agreed plan for the strip yet."))

(setv story-type
 (connected-story
  "Billy, Tim, and the Blue Loop"
  road.id
  "A strip of paper skips across Stone Arch and catches against Billy Dean's boot. A little blue loop is tied through one end. Billy bends to catch it; Tim sees water at the edge of the paving and calls out. The strip might be something Billy lost, or something Anna Yu lost. Anna is just around the bend on Pear Tree Row."
  "Help Billy and Tim test the marks, invite Anna to compare them, and decide where the strip should wait."
  {"clip-end" #("strip-on-clip" "The blue loop hangs in sight, beside a note that leaves the owner unnamed.")
   "cover-end" #("strip-under-cover" "The strip rests under the cover, with its uncertain ownership written outside.")}
  #(
    (Beat "steady" "steady-strip" tim.id
      "Billy reaches down too fast. His boot pushes the strip into the wet edge, and the blue loop darkens. ‘Oh, no,’ he says. Tim catches the other end with a finger. At Tim's request, you lift the strip onto a dry board beside the path. A drop runs off one corner. Billy shakes his head at his own quick catch."
      "The strip went into the wet edge, then onto the dry board."
      :reveal #(#(strip board))
      :pattern "steady the strip with ?thing")

    (Beat "claim" "hear-claim" billy.id
      "Billy holds his hands above the board without touching the paper. ‘I use strips like that when I mark wood,’ he says. ‘And I had one with a blue loop. This could be mine.’ He points to two dark marks at the edge. ‘That looks like a B, doesn't it?’ He sounds pleased to have an answer so soon."
      "Billy thought the strip could be his and read a mark as B."
      :after #("steady")
      :pattern "hear the claim from ?thing")

    (Beat "loop" "compare-loop" tim.id
      "Tim leans close enough to see the blue thread but leaves it tied. ‘Anna had a blue loop too,’ he says quietly. He saw her carry a paper strip earlier, though he didn't see her lose it. Billy's smile slips. Tim points along the loop: the colour is clear, but there is nothing in it that names either person."
      "Tim remembered Anna carrying a similar blue loop."
      :after #("claim")
      :pattern "compare the blue loop with ?thing")

    (Beat "nicks" "test-nicks" tim.id
      "You turn the board toward the light. Tim puts a fingertip beside the marks. ‘That's not a B, Dad. Look: there's a gap.’ The two marks are small cuts in the edge. Billy bends close, then gives a short laugh. ‘I wanted it to be my letter. You were right to make me look again.’ The wet corner stays on the board."
      "Tim corrected Billy's reading: the marks are two small cuts."
      :after #("loop")
      :pattern "test the marks with ?thing")

    (Beat "invite" "invite-comparison" anna.id
      "Anna is on Pear Tree Row with a little blue thread caught at her cuff. ‘A strip with a loop? I did have one,’ she says. ‘I use paper to wrap thread, but I can't say it's mine from that.’ She wants to see the cut edge. She walks ahead to Stone Arch, where Tim and Billy are waiting by the board."
      "Anna agreed to compare the strip and went to Stone Arch."
      :after #("nicks")
      :reveal #(#(anna.id road.id))
      :pattern "invite ?thing to compare the strip")

    (Beat "show-anna" "show-strip" anna.id
      "Back beside the board, Anna studies the loop. ‘Mine was blue, and I made two small cuts in it. But I can't tell you where I left it.’ Billy rubs his chin. He made small cuts in his paper too, to catch a loop. Anna smiles at Tim. ‘You were right to ask me. I want it back if it's mine, not just because it's handy.’"
      "Anna and Billy both recognized the loop and small cuts."
      :after #("invite")
      :pattern "show the strip to ?thing")

    (Beat "test-join" "open-join" tim.id
      "Tim notices a folded join near the middle. You carefully open the fold while he holds the board. There is a short diagonal line inside, but no name. Anna turns her head to see it. ‘I don't remember that line.’ Billy doesn't remember it either. Tim lets the fold rest open. The test gives them another detail, not an owner."
      "The join showed a diagonal line that neither adult recognized."
      :after #("show-anna")
      :pattern "open the folded join with ?thing")

    (Beat "weigh" "weigh-places" billy.id
      "Billy looks from the small clip to the tray and its paper cover. ‘We could leave it where the loop can be seen,’ he says. Anna points out that a covered strip would be less likely to get wet again. Tim wants a note either way, so nobody sees it and thinks the question has already been settled. The strip stays on the board."
      "The group considered a visible clip and a covered tray."
      :after #("test-join")
      :pattern "weigh the waiting places with ?thing")

    (Beat "choose-clip" "choose-clip" tim.id
      "‘The clip,’ you say. Tim nods. He likes the thought that someone passing can recognize the whole strip, not just the blue loop. Anna asks for a note beside it: seeing a strip is not the same as knowing whose it is. Billy reaches toward the clip, then waits. The strip is still lying on the board."
      "The visitor chose the clip; the strip remains on the board."
      :after #("weigh") :group "waiting-choice"
      :pattern "choose the open clip with ?thing")

    (Beat "hang-strip" "hang-strip" tim.id
      "You lift the strip by its dry end. Tim opens the clip and you slide the blue loop under it; he lets the clip close. The strip hangs above the board, with both small cuts and the open fold in view. Billy watches it move in the air. It swings once and stays. ‘That's better than my boot,’ he says."
      "The strip moved from the board to the clip."
      :after #("choose-clip")
      :reveal #(#(strip clip))
      :pattern "hang the blue loop with ?thing")

    (Beat "clip-note" "label-clip" anna.id
      "Anna writes a short note: ‘Found here. Owner not yet known.’ You set it under the same clip, beside rather than over the strip. The blue loop and both small cuts remain visible. ‘Anyone who thinks it's theirs can tell us what they remember,’ Anna says. Billy reads the note aloud, carefully leaving out the B he thought he saw."
      "A note was clipped beside the visible strip."
      :after #("hang-strip")
      :reveal #(#(label clip))
      :pattern "label the open strip with ?thing")

    (Beat "clip-end" "leave-clip" tim.id
      "Tim takes one step back and looks from the path. He can see the blue loop and the note without touching either. ‘Someone might know the fold,’ he says. Billy offers to listen if a person comes to ask about it. Anna gives the hanging paper a last look, then lets the clip do its work. The strip remains in sight."
      "The strip and note remain on the clip."
      :after #("clip-note")
      :pattern "leave the clipped strip with ?thing")

    (Beat "choose-cover" "choose-cover" tim.id
      "‘The covered tray,’ you say. Tim touches the dry paper cover. He would rather keep another drop off the strip than leave every mark in view. Anna asks for a note on top, so a passerby knows there is something to ask about. Billy clears a little space beside the tray. The strip remains on the board for now."
      "The visitor chose the covered tray; the strip remains on the board."
      :after #("weigh") :group "waiting-choice"
      :pattern "choose the covered tray with ?thing")

    (Beat "tray-strip" "place-tray" tim.id
      "You lift the strip by its dry end and set it flat on the tray. Tim keeps the blue loop from folding underneath. The two small cuts face upward, and Anna can still see the diagonal line in the open join. ‘Not covered yet,’ Tim says, holding the paper cover ready. Billy moves the board aside without touching the strip."
      "The strip moved from the board to the uncovered tray."
      :after #("choose-cover")
      :reveal #(#(strip tray))
      :pattern "place the strip in the tray with ?thing")

    (Beat "cover-note" "cover-tray" anna.id
      "Anna writes, ‘Found here. Owner not yet known,’ on a note. You lay the paper cover over the strip and set the note on top. The loop and small cuts disappear beneath the cover. Tim presses a corner of the cover flat. ‘Now ask us before opening it,’ he says. Anna agrees to tell anyone who asks what they found."
      "The cover hid the strip on the tray; the note rests on the cover."
      :after #("tray-strip")
      :reveal #(#(cover tray) #(label cover))
      :pattern "cover the tray with ?thing")

    (Beat "cover-end" "leave-cover" tim.id
      "Tim steps back to read the note. The strip is out of sight, but the words can be seen from the path. Billy offers to lift the cover if someone comes with a good reason to look. Anna keeps the tray where it is. A little air lifts one corner of the note, then lets it settle again."
      "The strip remains under the cover on the tray."
      :after #("cover-note")
      :pattern "leave the covered tray with ?thing")

    (Beat "gust-story" "ask-gust" tim.id
      "‘I saw the loop first,’ Tim says. ‘It came round the bend and caught on Dad's boot. I thought he'd got it, then the paper went into the wet edge.’ He shows you with two fingers how quickly it moved. He is talking about what he saw then, not saying the strip is still at the edge now."
      "Tim described the strip arriving and touching the wet edge."
      :after #("steady")
      :pattern "ask ?thing about the gust")

    (Beat "door-story" "ask-door" billy.id
      "Billy glances toward the blue trim of his home. ‘I was just outside when I saw the paper. I thought I could stop it with my boot.’ He gives the boot a small tap. ‘That wasn't much of a catch, was it?’ The wood and slate of the house stand behind him; he stays on the public path with you."
      "Billy described trying to catch the strip outside his home."
      :after #("steady")
      :pattern "ask ?thing about the catch")

    (Beat "loop-story" "ask-thread" anna.id
      "Anna shows you the thread at her cuff. It is blue, like the loop she remembers, but she doesn't use the colour as a name. ‘I wrap paper round a little thread when I don't want it to tangle,’ she says. ‘Billy uses paper for his work too. We could both have made a loop without seeing the other do it.’"
      "Anna explained why she might have used a blue loop."
      :after #("show-anna")
      :pattern "ask ?thing about her thread")

    (Beat "nick-story" "ask-gap" tim.id
      "Tim makes two little cuts in the air with his fingers. ‘Dad saw a B because he was looking for one. I saw a gap between the marks.’ He doesn't claim the small cuts tell him who made them. ‘Anna and Dad both said they might have done it. That's why I wanted to see the rest of the paper.’"
      "Tim explained the gap between the small cuts."
      :after #("nicks")
      :pattern "ask ?thing about the gap")

    (Beat "billy-story" "ask-letter" billy.id
      "‘A B would have been just right for me,’ Billy says, with a smile at his own mistake. ‘I was ready to call it mine before Tim showed me those small cuts.’ He lowers his voice. ‘Anna's paper could look much the same. I'd rather wait than take her strip by mistake.’ He does not say that the correction proved the strip was Anna's."
      "Billy accepted that the small cuts did not prove ownership."
      :after #("show-anna")
      :pattern "ask ?thing about the letter")

    (Beat "anna-story" "ask-memory" anna.id
      "‘I remember the blue loop and the small cuts,’ Anna says, ‘but I don't remember that line inside the fold.’ She pauses, rubbing the thread at her cuff. ‘Maybe someone else will know it. Maybe I just forgot. Either way, please don't write my name on the strip as if we know.’ She sounds disappointed, but not cross."
      "Anna distinguished what she remembered from what she did not."
      :after #("test-join")
      :pattern "ask ?thing about the folded line")
   )
  :rooms [road.id pear.id home.id]
  :closed [home.id]
  :cast {billy.id road.id tim.id road.id anna.id pear.id}
  :props {strip road.id board road.id clip road.id tray road.id
          cover road.id label None}
  :local {strip (Entity "item" "the paper strip" #("strip" "paper strip")
                   "A paper strip with a blue thread loop and two small cuts in one edge.")
          board (Entity "feature" "the dry board" #("board")
                   "A small board beside the public path.")
          clip (Entity "feature" "the waiting clip" #("clip")
                  "A clip above the board can hold paper in view.")
          tray (Entity "feature" "the shallow tray" #("tray")
                  "A shallow tray with space for a strip of paper.")
          cover (Entity "feature" "the paper cover" #("cover")
                   "A sheet of paper large enough to cover the tray.")
          label (Entity "feature" "the found note" #("note")
                   "The note says: Found here. Owner not yet known.")}
  :fixtures [strip board clip tray cover label]
  :open-holders {board "on" clip "on" tray "on" cover "on"}
  :holder-covers {tray cover}
  :aliases {billy.id #("billy") tim.id #("tim") anna.id #("anna")}
  :answers {"where is the strip" strip-place
            "who owns the strip" strip-owner
            "what did tim see" tim-saw
            "what did billy think" billy-thought
            "what is the plan" plan-state
            "where is anna" (fn [w] (at-item w anna.id))}
  :village v))

(setv common
  #("steady the strip with tim dean"
    "hear the claim from billy"
    "compare the blue loop with tim"
    "test the marks with tim"
    "go to pear tree row"
    "invite anna yu to compare the strip"
    "go to stone arch"
    "show the strip to anna"
    "open the folded join with tim"
    "weigh the waiting places with billy"))

(setv walkthroughs
  {"clip-end"
    (+ common #("choose the open clip with tim"
                "hang the blue loop with tim"
                "label the open strip with anna"
                "leave the clipped strip with tim"))
   "cover-end"
    (+ common #("choose the covered tray with tim"
                "place the strip in the tray with tim"
                "cover the tray with anna"
                "leave the covered tray with tim"))})

(setv optional-walkthroughs
  {"clip-end"
    (+ common #("choose the open clip with tim"
                "hang the blue loop with tim"
                "label the open strip with anna"
                "ask tim about the gust"
                "ask billy about the catch"
                "ask anna about her thread"
                "ask tim about the gap"
                "ask billy about the letter"
                "ask anna about the folded line"
                "leave the clipped strip with tim"))
   "cover-end"
    (+ common #("choose the covered tray with tim"
                "place the strip in the tray with tim"
                "cover the tray with anna"
                "ask tim about the gust"
                "ask billy about the catch"
                "ask anna about her thread"
                "ask tim about the gap"
                "ask billy about the letter"
                "ask anna about the folded line"
                "leave the covered tray with tim"))})
