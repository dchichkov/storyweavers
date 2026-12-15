"A bench key and a place in the shade."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "pear-row-frame-shop-kit-bench-key")
      shop (v.fact "pear-row-frame-shop")
      street (v.fact "dove-street")
      billy (v.fact "billy-dean")
      tim (v.fact "tim-dean")
      rill (v.fact "dovecote-rill")
      ground "bench-try-ground"
      stand "bench-try-stand"
      crate "bench-try-crate"
      mat "bench-try-mat"
      board "bench-try-board"
      cloth "bench-try-cloth"
      tab "bench-try-tab")

(assert (and (= (key.attribute "base") "steel")
             (= (get key.fields "use") "adjust")))
(assert (and (= (key.one "owner") shop.id)
             (key.allowed? "shift" billy.id)))
(assert (= (get shop.fields "access") "staff"))
(assert (and (= (street.attribute "access") "open")
             (in "stone-arch" (street.targets "joins"))))
(assert (and (= (get billy.fields "pronouns") "he")
             (= (get tim.fields "pronouns") "he")
             (< (get tim.fields "age") (get billy.fields "age"))
             (in tim.id (billy.targets "child"))
             (in rill.id (billy.targets "pets"))))

(setv entry-room street.id
      anchor-facts #("pear-row-frame-shop-kit-bench-key"
                     "pear-row-frame-shop"
                     "dove-street"
                     "billy-dean"
                     "tim-dean"
                     "dovecote-rill"))

(defn board-place [w] (at-item w board))
(defn rill-place [w] (at-item w rill.id))
(defn cloth-place [w] (at-item w cloth))
(defn key-place [w] (at-item w key.id))

(defn tim-notice [w]
  (cond
    (in "test-cloth" w.story)
      "Tim saw Rill follow the cloth down to the shade mat. He says that is one thing they saw, not a promise about the next time."
    (in "correct-guess" w.story)
      "Tim noticed that Rill stepped onto the cloth. He wants to see what happens when the cloth is low."
    (in "offer-cloth" w.story)
      "Rill stepped onto the cloth on the crate. Tim has not yet said what he noticed about that step."
    (in "notice-rill" w.story)
      "Tim saw Rill choose the board instead of the practice stand."
    True
      "Tim is watching Rill, but has not yet told you what he saw."))

(defn next-try [w]
  (cond
    (in "test-crate" w.story)
      "The board is on the crate, and Tim has tried its edge there."
    (in "test-stand" w.story)
      "The board is on the practice stand, and Tim has tried its edge there."
    (in "raise-board" w.story)
      "The board is on the crate. Tim has not yet tried its edge there."
    (in "slide-board" w.story)
      "The board is on the practice stand. Tim has not yet tried its edge there."
    (in "choose-crate" w.story)
      "Tim chose the crate. The board has not been moved there yet."
    (in "choose-stand" w.story)
      "Tim chose the practice stand. The board has not been moved there yet."
    (in "compare" w.story)
      "Tim has two places in mind for the board: the practice stand and the crate."
    (in "adjust-stand" w.story)
      "Billy has adjusted the practice stand. Tim has not yet compared the two places."
    (in "test-cloth" w.story)
      "Rill followed the cloth to the shade mat. The board still needs a place for the next try."
    True
      "The next try is not ready. Rill is on the board, and the board is on the ground patch."))

(setv story-type
  (connected-story
    "Rill and the Borrowed Shade"
    street.id
    "Rill has made an unexpected choice on Dove Street. Instead of going to Billy's little practice stand, Billy's pet is sitting on the loose board that Tim hoped to use. The board is on a patch of ground outside the frame shop. Billy has a cloth in his hand, Tim has an idea he hasn't said yet, and the next try cannot begin with Rill on the board."
    "Help Billy and Tim make room for Rill, then prepare a different place for the board."
    {"stand-end" #("board-on-stand" "The trial board stays on the adjusted practice stand.")
     "crate-end" #("board-on-crate" "The trial board stays on the wooden crate.")}
    #(
      (Beat "notice-rill" "notice-rill" tim.id
        "Tim points down, keeping his voice quiet. ‘Rill went past the stand and sat on the board. I thought we'd have the board up by now.’ The board has a smooth face and a rough little edge. Rill is settled across it, while the empty practice stand waits in the open. Billy gives the stand a confused look."
        "Tim noticed that Rill chose the board."
        :pattern "ask ?thing what rill chose")

      (Beat "try-board" "try-board" billy.id
        "You ask Billy to help lift the board onto the stand. He reaches toward one end, but Rill settles more firmly across the middle. Billy stops with his hand above the wood. ‘Not yet,’ he says in his low voice. The board stays on the ground. Tim watches Rill rather than the stand, as if he has seen something Billy hasn't."
        "The first attempt failed; Rill and the board stayed where they were."
        :after #("notice-rill")
        :pattern "try the board with ?thing")

      (Beat "guess-height" "guess-height" billy.id
        "Billy looks from the board to the wooden crate. ‘Perhaps Rill wants a higher place,’ he says. ‘The stand may not look comfortable.’ He has a soft cloth in his hand and suggests putting it on the crate. Tim opens his mouth, then waits. You can see the shade reaching across the ground, but not across the top of the crate."
        "Billy guessed that Rill wanted a higher place."
        :after #("try-board")
        :pattern "hear ?thing guess the reason")

      (Beat "offer-cloth" "offer-cloth" billy.id
        "At your suggestion Billy spreads the soft cloth on the crate. Rill leaves the board, steps up, and settles on the cloth. The board is clear at last. ‘There,’ Billy says, pleased with his guess. Tim leans close enough to see the edge of the cloth beneath Rill, then looks at the patch of shade beside the crate."
        "Billy placed the cloth on the crate; Rill chose the cloth."
        :after #("guess-height")
        :reveal #(#(cloth crate) #(rill.id cloth))
        :pattern "offer the cloth with ?thing")

      (Beat "correct-guess" "correct-guess" tim.id
        "‘But Rill went onto the cloth,’ Tim says. ‘We don't know if it was the height.’ Billy starts to answer, then closes his mouth. Tim points to the low mat in the shade. ‘Could we try the cloth there? If Rill follows it down, that would tell us more than just looking at the crate.’ Billy nods and asks you to help."
        "Tim questioned Billy's guess and suggested a lower test."
        :after #("offer-cloth")
        :pattern "hear ?thing question the height")

      (Beat "test-cloth" "test-cloth" tim.id
        "You and Tim move the cloth from the crate onto the shade mat. Rill steps down and follows it, then settles again with the cloth beneath. Billy lets out a small laugh. ‘I was too quick about the height.’ Tim smiles, though he adds, ‘We only know what Rill did just now.’ The crate is empty, and the board is still on the ground."
        "The cloth moved to the mat, and Rill followed it."
        :after #("correct-guess")
        :reveal #(#(cloth mat) #(rill.id cloth))
        :pattern "shift the cloth with ?thing")

      (Beat "fetch-key" "fetch-key" billy.id
        "Billy wants to adjust the little practice stand before Tim tries the board again. ‘The shop's bench key should do it,’ he says. He goes into the frame shop himself and comes back with the dull blue steel key in his hand. He holds it up for you and Tim to see, then keeps it while he looks at the stand."
        "Billy brought the shop's bench key outside and holds it."
        :after #("test-cloth")
        :reveal #(#(key.id billy.id))
        :pattern "ask ?thing for the bench key")

      (Beat "adjust-stand" "adjust-stand" billy.id
        "You steady the practice stand while Billy turns the bench key in its adjuster. The small tab comes into view at the low setting. He tests the stand with his palm; it stays level under the pressure. ‘That gives us one place to try,’ he says. He keeps the key in his hand. Tim is already looking at the empty crate as another possibility."
        "Billy adjusted the stand to its low setting."
        :after #("test-cloth" "fetch-key")
        :reveal #(#(tab stand))
        :pattern "turn the bench key with ?thing")

      (Beat "compare" "compare-places" tim.id
        "Tim crouches beside the board and measures its length with his hands. ‘On the stand I can reach the edge without stretching,’ he says. ‘On the crate it will be higher, and I can see underneath more easily.’ He looks at Rill on the shaded cloth. ‘Either way, let's keep the board away from that mat for the next try.’"
        "Tim compared the stand with the crate."
        :after #("adjust-stand")
        :pattern "compare the two places with ?thing")

      (Beat "choose-stand" "choose-stand" tim.id
        "Tim chooses the low practice stand. ‘I want to work at the edge without reaching up,’ he says. Billy likes that the stand has just been adjusted, but waits for Tim to direct the board. The choice hasn't moved it: the board is still on the ground patch. Rill remains settled on the cloth, well away from the stand."
        "Tim chose the stand; the board has not moved."
        :after #("compare")
        :group "board-place-choice"
        :pattern "choose the low stand with ?thing")

      (Beat "slide-board" "slide-board" board
        "You lift the trial board clear of the ground and slide it onto the practice stand. Its long edge comes to rest across the low supports, and the ground patch is empty. Tim holds the far end until you let go. Billy keeps the key in his own hand and watches the small adjustment tab as the board settles."
        "The visitor moved the board onto the stand."
        :after #("choose-stand")
        :reveal #(#(board stand))
        :pattern "slide ?thing onto the stand")

      (Beat "test-stand" "test-stand" tim.id
        "Tim presses the near edge with two fingers, then tries the far edge with his palm. The stand stays level and the board doesn't slide. ‘I can reach both sides from here,’ he says. Billy asks whether Tim wants it higher. ‘Not for this try,’ Tim answers. He leaves the board on the stand and steps back to look along it."
        "Tim tested the board on the low stand."
        :after #("slide-board")
        :pattern "test the low edge with ?thing")

      (Beat "stand-end" "finish-stand" billy.id
        "Billy rests the hand with the key against his side. Tim draws a finger along the board's rough edge, planning where to begin. Rill is still on the cloth in the shade. ‘Next time I'll ask what you saw before I decide what it means,’ Billy tells Tim. Tim grins. The board remains on the stand for their low try."
        "The board remains on the stand for the next try."
        :after #("test-stand")
        :pattern "finish the low setup with ?thing")

      (Beat "choose-crate" "choose-crate" tim.id
        "Tim chooses the wooden crate. ‘I want to see the underside before we start,’ he says. Billy agrees to help him lift the board, although he had expected to use the stand. The choice hasn't moved the board: it is still on the ground patch. The crate is clear now that the cloth is on the shade mat."
        "Tim chose the crate; the board has not moved."
        :after #("compare")
        :group "board-place-choice"
        :pattern "choose the wooden crate with ?thing")

      (Beat "raise-board" "raise-board" board
        "You take one end of the trial board while Tim takes the other. Together you lift it onto the empty crate, leaving a little of the underside visible at each end. The ground patch is clear. Billy watches the board settle and keeps the bench key in his hand. Rill stays on the cloth at the shade mat."
        "The visitor and Tim moved the board onto the crate."
        :after #("choose-crate")
        :reveal #(#(board crate))
        :pattern "lift ?thing onto the crate")

      (Beat "test-crate" "test-crate" tim.id
        "Tim bends to look under one end of the board, then presses the top with his palm. ‘I can see the rough part from here,’ he says. Billy tries the other end and finds it steady on the crate. Tim asks him to leave it there for the next try. The adjusted stand remains empty, its small tab showing."
        "Tim tested the board and saw its underside on the crate."
        :after #("raise-board")
        :pattern "test the raised edge with ?thing")

      (Beat "crate-end" "finish-crate" billy.id
        "Billy keeps the bench key in his hand while Tim points out the rough underside of the board. ‘That's easier to see than it was on the ground,’ Billy says. Tim asks for a moment to look at the other end too. Rill rests on the shaded cloth, and the board stays on the crate for their higher try."
        "The board remains on the crate for the next try."
        :after #("test-crate")
        :pattern "finish the raised setup with ?thing")

      (Beat "remember-board" "remember-board" tim.id
        "‘I saw Rill go past the stand first,’ Tim says. He holds his hands apart to show the width of the board. ‘Then Rill sat right in the middle. I didn't want us to lift it like that.’ He glances at Billy. ‘You stopped when you saw, though.’ Billy gives him a quick smile and says he is glad Tim was watching."
        "Tim described what he saw at the first attempt."
        :after #("try-board")
        :pattern "ask ?thing about the first attempt")

      (Beat "remember-guess" "remember-guess" billy.id
        "Billy rubs his chin. ‘I saw Rill step onto the cloth on the crate and thought that proved my guess. Tim noticed there were two things there: the cloth and the height.’ He smiles at Tim. ‘I could have asked him sooner.’ He doesn't claim to know every reason Rill made the choice; he can only describe what he saw."
        "Billy remembered why Tim questioned his guess."
        :after #("correct-guess")
        :pattern "ask ?thing about his guess")

      (Beat "remember-test" "remember-test" tim.id
        "Tim points to the shade mat. ‘When we moved the cloth down, Rill followed it. That's why I don't think we should count the crate as the reason Rill stepped up.’ He lowers his hand. ‘Rill might choose something else another day. Today, the cloth gave us a way to clear the board without hurrying.’"
        "Tim explained what the cloth test showed him."
        :after #("test-cloth")
        :pattern "ask ?thing about the cloth test")

      (Beat "key-story" "key-story" billy.id
        "Billy opens his hand enough to show the oval key. Its plain blue surface has a soft shine, and the steel feels cool when he turns it between his fingers. ‘It belongs to the shop,’ he says. ‘I use it for an adjustment like this one.’ He closes his hand again. The key stays with him while the work outside continues."
        "Billy showed the shop's steel bench key."
        :after #("fetch-key")
        :pattern "ask ?thing about the steel key")

      (Beat "watch-rest" "watch-rest" rill.id
        "You pause beside the shade mat and watch Rill on the soft cloth. A breeze moves one loose corner, but Rill stays settled. Tim notices you watching and keeps his voice low. ‘That was a better test than just saying Rill liked high places,’ he says. The cloth remains under Rill, and neither of you moves it again."
        "The visitor watched Rill rest on the cloth."
        :after #("test-cloth")
        :pattern "watch ?thing in the shade")
      )
    :rooms [street.id shop.id]
    :closed [shop.id]
    :cast {billy.id street.id tim.id street.id rill.id board}
    :props {key.id shop.id
            ground street.id
            stand street.id
            crate street.id
            mat street.id
            board ground
            cloth billy.id
            tab None}
    :local {ground (Entity "feature" "ground patch" #("patch")
                    "A clear patch of ground beside the practice stand.")
            stand (Entity "feature" "practice stand" #("stand")
                   "A small adjustable stand brought outside for the trial board.")
            crate (Entity "feature" "wooden crate" #("crate")
                   "A wooden crate with a broad, flat top.")
            mat (Entity "feature" "shade mat" #("mat")
                 "A low mat on a shaded part of the pavement.")
            board (Entity "feature" "trial board" #("board")
                   "A loose board with a smooth face and a rough edge.")
            cloth (Entity "feature" "soft cloth" #("cloth")
                   "A soft cloth large enough for Rill to settle on.")
            tab (Entity "feature" "adjustment tab" #("tab")
                 "A small tab showing the low setting of the practice stand.")}
    :details {rill.id "Rill is Billy's pet."
              key.id "A plain, dull blue steel bench key belonging to the frame shop."
              billy.id "Billy Dean speaks in a low voice and has a quick smile."
              tim.id "Tim Dean watches closely and speaks quietly."
              street.id "The paved walk runs past the frame shop on Dove Street."
              shop.id "The frame shop has a wide window and a wooden door."}
    :aliases {billy.id #("billy")
              tim.id #("tim")
              rill.id #("rill")
              key.id #("bench key" "key")
              shop.id #("frame shop")}
    :fixtures [key.id ground stand crate mat board cloth tab rill.id]
    :open-holders {ground "on" stand "on" crate "on" mat "on"
                   board "on" cloth "on"}
    :answers {"where is the trial board" board-place
              "where is rill" rill-place
              "where is the cloth" cloth-place
              "where is the bench key" key-place
              "what did tim notice" tim-notice
              "what is set for the next try" next-try}
    :village v))

(setv common
  #("ask tim what rill chose"
    "where is the trial board"
    "where is rill"
    "try the board with billy"
    "hear billy guess the reason"
    "where is the cloth"
    "offer the cloth with billy"
    "where is the cloth"
    "where is rill"
    "hear tim question the height"
    "what did tim notice"
    "shift the cloth with tim"
    "where is the cloth"
    "where is rill"
    "where is the bench key"
    "ask billy for the bench key"
    "where is the bench key"
    "turn the bench key with billy"
    "compare the two places with tim"))

(setv stand-route
  #("choose the low stand with tim"
    "what is set for the next try"
    "where is the trial board"
    "slide trial board onto the stand"
    "where is the trial board"
    "what is set for the next try"
    "test the low edge with tim"
    "finish the low setup with billy"))

(setv crate-route
  #("choose the wooden crate with tim"
    "what is set for the next try"
    "where is the trial board"
    "lift trial board onto the crate"
    "where is the trial board"
    "what is set for the next try"
    "test the raised edge with tim"
    "finish the raised setup with billy"))

(setv walkthroughs
  {"stand-end" (+ common stand-route)
   "crate-end" (+ common crate-route)})

(setv optional-steps
  #("ask tim about the first attempt"
    "ask billy about his guess"
    "ask tim about the cloth test"
    "ask billy about the steel key"
    "watch rill in the shade"))

(setv optional-walkthroughs
  {"stand-end" (+ common optional-steps stand-route)
   "crate-end" (+ common optional-steps crate-route)})
