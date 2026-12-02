"A library return with two ways to finish the story."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story instance play-connected])

(setv village (Village)
      context "spring-afternoon"
      noel (village.fact "noel-kim")
      ari (village.fact "ari-kim")
      tess (village.fact "tess-lark")
      edna (village.fact "edna-marsh")
      tess-home (village.one tess.id "home")
      edna-home (village.one edna.id "home")
      walk (village.one tess-home.id "street")
      rise (village.one edna-home.id "street")
      library (village.fact "birchfield-reading-room")
      steps (village.fact "birchfield-reading-room-reading-steps")
      marker (village.fact "birchfield-reading-room-reading-steps-location-marker")
      desk (village.fact "birchfield-reading-room-returns-desk")
      iona (village.one library.id "stewards")
      book "snail-book"
      strip "paper-snail"
      receipt "renewal-slip")

(assert (= (. (village.one noel.id "child") id) ari.id))
(assert (= (. (village.one ari.id "parent") id) noel.id))
(assert (in tess.id (noel.targets "neighbor")))
(assert (in edna.id (tess.targets "neighbor")))
(assert (= (get tess.fields "role") "tailor"))
(assert (= (get tess-home.fields "address") "29 Birch Walk"))
(assert (= (get edna-home.fields "address") "31 Kite Rise"))
(assert (= (get library.fields "use") "library"))
(assert (= (get steps.fields "setting") "outside"))
(assert (= (get desk.fields "setting") "inside"))
(assert (in steps.id (library.targets "places")))
(assert (in desk.id (library.targets "places")))
(assert (= (get (village.initial-placement marker.id) 0) steps.id))
(assert (not (marker.allowed? "take" noel.id)))
(assert (library.allowed? "manage" iona.id))

(setv title "The Reading Steps"
      opening (+ "On the Reading Steps, Noel lifts a small book out of his bag. A corner of the jacket "
                 "is dark from the wet walk over. Ari puts a finger against the snail on the cover "
                 "and keeps it there when Noel stands up.\n\n"
                 "“We said we'd bring it back today,” Noel says. “I thought I could do one little errand "
                 "between runs.” He looks from the returns door to the bus stop, then back down at Ari.")
      goal "Help Ari finish a favorite story. You can return the library copy with a paper snail to take home, or arrange for Edna to read the book aloud."
      beats #(
        (Beat "heard-noel" "discuss-return" noel.id
              (+ "“Will you take this in?” Noel puts the snail book in your hand. "
                 "“I can get the bag done up, or I can hold all the fingers Ari wants me to hold. "
                 "Apparently those are two jobs.” He crouches to Ari's height. "
                 "“You've got time to tell us which bit we stopped at.”")
              "Noel handed you the library copy while he stayed with Ari."
              :pattern "ask ?thing about the book" :reveal #(#(book "pack")))
        (Beat "heard-ari" "hear-snail" ari.id
              (+ "Ari turns the book sideways in your hands and opens it near the end. "
                 "The snail has set off for a house with a yellow door. “That's there,” Ari says, "
                 "tapping the picture. “We didn't do the knocking.” Noel looks at the page, "
                 "then at his watch, and puts the watch arm behind his back.")
              "Ari showed you the last page they had heard."
              :pattern "ask ?thing about the snail" :after #("heard-noel") :carry #(book))
        (Beat "fold-paper" "fold-snail" tess.id
              (+ "Tess has a length of pattern paper tucked under her arm at the front path. "
                 "“We can give that snail a door of his own.” She tears a strip along a ruler, "
                 "curls it round two fingers and scores a little door with the blunt edge of her shears. "
                 "“He'll stand up if you open the door a crack. Don't flatten him for the walk back.”")
              "Tess folded a paper snail that Ari could keep after returning the book."
              :pattern "ask ?thing to fold a snail" :after #("heard-ari") :reveal #(#(strip "here")))
        (Beat "new-story" "share-snail" ari.id
              (+ "You set the curl of paper on the step. Ari opens its little door with a fingernail. "
                 "“Knock, knock,” Noel says softly. Ari gives him a look and knocks on the paper instead. "
                 "Then they put the snail in their pocket with the door still ajar. "
                 "“This one can come home,” Ari says. “That one can go in.”")
              "Ari kept the folded snail and was ready to let the library copy go."
              :pattern "give the paper snail to ?thing" :after #("fold-paper") :carry #(strip)
              :reveal #(#(strip ari.id)) :group "snail-plan")
        (Beat "return-book" "shelve-return" iona.id
              (+ "At the desk, Iona takes the book with both palms so the damp corner doesn't curl. "
                 "“I'll stand it up a little while before it goes back.” She slides it onto the return stack. "
                 "Through the glass you can see Noel on the step, bent over Ari's pocket as if somebody "
                 "quite small is about to answer it.")
              "Iona accepted the snail book at the returns desk and Ari kept Tess's paper snail."
              :pattern "return the snail book to ?thing" :after #("new-story") :carry #(book)
              :reveal #(#(book desk.id)))
        (Beat "edna-agrees" "invite-reader" edna.id
              (+ "From behind the gate Edna listens right through to the part about the yellow door. "
                 "“I can read two pages if you bring the book round. I'll be by the front window till tea.” "
                 "She waits a moment. “Ask if the snail bothers to knock. Some of them walk straight in.”")
              "Edna agreed to finish the story if the library could extend the loan."
              :pattern "ask ?thing to read the book" :after #("heard-ari"))
        (Beat "new-reader" "offer-reader" ari.id
              (+ "“Edna says she can read the pages after the yellow door,” you tell Ari. "
                 "Ari moves a muddy toe from one step to the next. “Will she do the tiny voice?” "
                 "“I'll ask her,” Noel says. He gets his bag off the wet step. "
                 "“If Iona can give us a little more time, we'll go straight up there.”")
              "Ari agreed to hear Edna finish the book under a short renewal."
              :pattern "tell ?thing about edna" :after #("edna-agrees") :group "snail-plan")
        (Beat "renew-book" "extend-loan" iona.id
              (+ "Iona finds a space beneath the date on the slip and writes tomorrow in it. "
                 "“One more day. Show Noel what I've put, so he doesn't think today still counts.” "
                 "She tucks the renewal slip just inside the book, away from the wet corner, "
                 "and hands both back to you.")
              "Iona recorded a one-day renewal and gave you the slip for Noel and Edna."
              :pattern "ask ?thing for a renewal" :after #("new-reader") :carry #(book)
              :reveal #(#(receipt "pack")))
        (Beat "finish-aloud" "deliver-book" edna.id
              (+ "Noel and Ari catch up as Edna takes the book and its slip at the gate. "
                 "She leaves the slip between the pages and finds the picture it was holding. "
                 "“That's a very bright door,” she says. Ari leans over her wrist. "
                 "She puts a hand on the edge of the first page. “Tell me when it's time to knock.”")
              "Edna took custody of the renewed book and started reading the last pages to Ari."
              :pattern "bring the snail book to ?thing" :after #("renew-book") :carry #(book receipt)
              :reveal #(#(book edna.id) #(receipt edna.id)
                        #(noel.id edna-home.id) #(ari.id edna-home.id)))))

(setv ReadingSteps
  (connected-story title steps.id opening goal
    {"return-book" #("returned-with-paper-snail" "Noel holds the bag open while Ari makes sure the paper snail has a seat for the ride home.")
     "finish-aloud" #("renewed-for-edna" "Edna reads the snail's first knock almost under her breath. Ari has to lean in, which seems to suit them both.")}
    beats
    [steps.id walk.id rise.id tess-home.id edna-home.id library.id desk.id]
    :village village
    :cast {noel.id steps.id ari.id steps.id tess.id tess-home.id edna.id edna-home.id iona.id desk.id}
    :props {book noel.id marker.id None strip None receipt None}
    :fixtures #(marker.id)
    :local {book (Entity "item" "the snail book" #("book") "The cloth jacket has a snail on a road and a rain mark on one corner.")
            strip (Entity "item" "the paper snail" #("snail") "A curl of stiff pattern paper with a small door left ajar.")
            receipt (Entity "item" "the renewal slip" #("slip") "Iona has written tomorrow below the original date.")}
    :aliases {noel.id #("noel") ari.id #("ari") tess.id #("tess") edna.id #("edna")
              iona.id #("iona") marker.id #("step marker")}
    :details
    {steps.id "The stone steps are dark in patches. Above them a yellow rectangle of light falls through the reading room window."
     walk.id "Puddles have gathered along Birch Walk. The paving stones between them are almost white where they have dried."
     rise.id "On Kite Rise the wind has started to move the drops from one side of the hedge to the other."
     tess-home.id (+ "At " tess-home.name ", Tess has propped an old ruler against the fence. You can speak to her from the front path.")
     edna-home.id (+ "At " edna-home.name ", the radiators click behind the front window. Edna is just inside the gate.")
     library.id "Inside the reading room the door settles slowly into its frame. The return stack is visible past the coat pegs."
     desk.id "The Returns Desk is a low wooden counter with an empty space beside the stack for wet books to air."
     marker.id (+ "The " (marker.attribute "base" context) " marker sits high on the shelf where the steps meet the doorway.")
     ari.id (+ "Ari in a " (ari.attribute "coat" context) " coat is tracing the snail's shell with one small finger.")
     noel.id "Noel is still in his driver's shoes. He has put the bag down so Ari can use both his hands."
     tess.id "Tess holds her pattern paper away from the rain on the fence, rolling its edge in with one hand."
     edna.id (+ "Edna holds her " (edna.attribute "coat" context) " coat closed with one hand before leaning over the gate.")
     iona.id "Iona is straightening the return stack, getting the corners to line up without squashing the damp paper."}
    :answers
    {"where is the snail book" (fn [world] (at-item world book))
     "who has the paper snail" (fn [world]
       (if (.get world.positions strip) (at-item world strip) "Nobody has folded a paper snail yet."))
     "was the book renewed" (fn [world]
       (cond
          (in "renew-book" world.story) "Yes. Iona extended the loan until tomorrow."
          (= (.get world.positions book) desk.id) "No. The book has been returned."
          True "There is no renewal on the book."))}))

(defn run-ending [id result expected]
  (setv session (AdventureSession (instance ReadingSteps)))
  (when (= id "finish-aloud") (print))
  (print (+ "## " result "\n\n" (* (chr 96) 3) "text\n" (session.look)))
  (defn turn [command]
    (setv reply (session.turn command))
    (print (+ "\n> " command "\n" reply))
    reply)
  (assert (= (turn "Where is the snail book?") "Noel Kim has the snail book."))
  (assert (in "belongs where it is" (turn "Take the step marker.")))
  (assert (= (turn "Was the book renewed?") "There is no renewal on the book."))
  (while (not session.world.ending)
    (setv command (session.world.toward-beat id)
          before (len session.world.history))
    (assert command)
    (turn command)
    (assert (> (len session.world.history) before) command)
    (assert (< (len session.world.history) 30)))
  (assert (= session.world.ending result))
  (assert (= (turn "Where is the snail book?") (get expected 0)))
  (assert (= (turn "Who has the paper snail?") (get expected 1)))
  (assert (= (turn "Was the book renewed?") (get expected 2)))
  (print (* (chr 96) 3))
  session.world)

(defn verify []
  (setv returned (run-ending "return-book" "returned-with-paper-snail"
    ["The snail book is at Returns Desk." "Ari Kim has the paper snail." "No. The book has been returned."])
        renewed (run-ending "finish-aloud" "renewed-for-edna"
    ["Edna Marsh has the snail book." "Nobody has folded a paper snail yet." "Yes. Iona extended the loan until tomorrow."]))
  (assert (= (get returned.positions book) desk.id))
  (assert (= (get returned.positions strip) ari.id))
  (assert (is None (.get returned.positions receipt)))
  (assert (= (get renewed.positions book) (get renewed.positions receipt) edna.id))
  (assert (= (get renewed.positions ari.id) (get renewed.positions noel.id) edna-home.id))
  (assert (is None (.get renewed.positions strip))))

(defn verify-sampler []
  (setv outcomes (Counter (gfor seed (range 36)
    (get (sample-one ReadingSteps (random.Random seed) None "story") "ending"))))
  (assert (= (set outcomes) #{"returned-with-paper-snail" "renewed-for-edna"}) outcomes)
  (print outcomes))

(when (= __name__ "__main__")
  (cond
    (= (cut sys.argv 1 None) ["--play"]) (play-connected ReadingSteps)
    (= (cut sys.argv 1 None) ["--check-sampler"]) (verify-sampler)
    True (verify)))
