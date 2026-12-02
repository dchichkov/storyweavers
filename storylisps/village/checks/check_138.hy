"The Room Round the Mat, a Maple Drive household job sharing space with two pets' routines."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ray (village.fact "ray-soto")
      tom (village.fact "tom-soto")
      mina (village.fact "mina-soto")
      home (village.one ray.id "home")
      maple (village.one home.id "street")
      twill (village.fact "maplefold-twill")
      lead (village.fact "maplefold-twill-lead")
      nip (village.fact "maplefold-nip")
      bowl (village.fact "maplefold-nip-hay-bowl")
      mat (village.fact "maplefold-21-maple-drive-doormat")
      tape (village.fact "tom-soto-tape-measure")
      gloves (village.fact "tom-soto-gloves")
      hat (village.fact "tom-soto-rain-hat")
      tin (village.fact "tom-soto-pocket-tin")
      cup (village.fact "mina-soto-measuring-cup")
      bench "soto-side-bench"
      kitchen "soto-kitchen-table"
      counter "soto-kitchen-counter"
      hutch "soto-nip-hutch"
      feed "soto-hay-spot"
      dog-mat "twill-resting-mat"
      cloth "soto-uncut-table-cloth"
      mark "soto-cloth-length-mark"
      board "soto-flat-spare-board"
      crumb-bowl "soto-flour-bowl")

(assert (= #{tom.id mina.id} (set (ray.targets "parent"))))
(assert (= home.id (tom.one "home") (mina.one "home") (twill.one "home") (nip.one "home")))
(assert (= tom.id (twill.one "owner") (nip.one "owner")))
(assert (= twill.id (lead.one "used-with")))
(assert (= nip.id (bowl.one "used-with")))
(assert (= "tailor" (get tom.fields "role")))
(assert (= "cook" (get mina.fields "role")))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))
(assert (not (mat.allowed? "shift" ray.id)))
(for [[owner thing slot] [[tom lead "hook"] [tom bowl "feeding-mat"] [tom tape "hook"] [tom gloves "hook"]
                         [tom hat "hook"] [tom tin "shelf"] [mina cup "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))

(defn job-answer [world]
  (cond
    (= (.get world.positions mark) board)
      "Tom and Ray measured the whole cloth on the converted side bench. Mina had the kitchen table to measure her flour."
    (= (.get world.positions mark) cloth)
      "Ray read the two half-lengths, Mina marked the fold, and Tom took Twill out while they worked in sections."
    True "Ray is still finding a way to keep the entrance open during both jobs."))

(setv RoomRoundMat
  (connected-story
    "The Room Round the Mat" home.id
    "You are Ray Soto at 21 Maple Drive. Tom wants to measure a wide piece of cloth for the kitchen table. Mina wants the same table to measure flour. Twill is at the front door looking up at its lead. Tom asks whether you can get the cloth out without someone having to stand on the mat and hold the end."
    "Keep the way to the door clear. Find room for a full-length measure or divide the two jobs while Tom takes Twill out."
    {"measure-at-bench" #("the-whole-cloth-at-once" "You can see both ends of the cloth without turning round. Tom runs his finger down the tape and says the last number as Mina sets down her cup.")
     "measure-in-halves" #("two-readings-and-a-walk" "You check the two marks with the cloth still folded. From beyond the mat you hear Twill's lead tap once against the door.")}
    #((Beat "fed-nip" "check-hay-before-walk" tom.id
         "Tom takes his gloves off to lift Nip's hay bowl. He puts fresh hay in and returns the bowl to the feeding mat. Nip comes far enough out of the tunnel to pull a stem sideways. Tom takes up his gloves and rain hat again. “Now I can be out with Twill when we find a way through the hall.”"
         "Tom fed Nip before getting ready to walk Twill."
         :reveal #(#(bowl.id feed) #(nip.id feed) #(gloves.id tom.id) #(hat.id tom.id))
         :pattern "ask ?thing what needs doing before the walk")
      (Beat "saw-the-pinch" "try-hall-clearance" mat.id
         "Tom takes Twill's lead from the hook and clips it on. You draw the loose end of the cloth toward the hall to see how far it reaches. Twill waits when Tom tells it to, but Tom has to twist both shoulders to get around the cloth. You bring the end back into the kitchen before anyone steps on it."
         "The cloth cannot stay across the mat. Tom has Twill on its lead."
         :after #("fed-nip")
         :reveal #(#(lead.id tom.id) #(twill.id tom.id) #(cloth kitchen)) :pattern "test the way by ?thing")
      (Beat "heard-mina" "ask-measuring-room" mina.id
         "Mina takes her measuring cup down and shows you the line she needs on it. The counter is too crowded to read the line straight. She sets the flour bowl on the kitchen table. “I can use the whole table while you measure somewhere else, or we could take one end each and swap after the first half.”"
         "Mina needs a steady space for the flour. She can share the table if only half the cloth is out at once."
         :after #("saw-the-pinch") :reveal #(#(cup.id mina.id) #(crumb-bowl kitchen))
         :pattern "ask ?thing how much table she needs")
      (Beat "measured-bench" "try-board-width" tom.id
         "Tom takes down his tape and checks the side bench. It's too narrow to keep the cloth flat by itself. A spare board laid along the bench would give it enough width, if you clear the basket off the near end. Tom sets his pocket tin of clips on the kitchen table with the tape. “Or fold the cloth back at the middle. Mark each reading before you move it.”"
         "The bench can take a board for a full measure. Tom can also lend the tape and clips for two half-length readings."
         :after #("heard-mina") :reveal #(#(tape.id kitchen) #(tin.id kitchen) #(board bench))
         :pattern "check the other measuring place with ?thing")

      (Beat "arranged-bench" "choose-side-bench" tom.id
         "You choose the bench. Tom and Mina lift the basket clear and set the spare board along it. You move the cloth over and check that none of it hangs into the hall. Tom puts the first clip on it. He takes Twill through the doorway in one straight walk, without needing anyone to hold the cloth up."
         "The side bench has become a full-length measuring surface. Tom could take Twill out."
         :after #("measured-bench") :group "measuring-job"
         :reveal #(#(cloth board) #(tom.id maple.id) #(tape.id board) #(tin.id board))
         :pattern "set the board on the side bench with ?thing")
      (Beat "measure-at-bench" "measure-full-length" board
         "Back from the short walk, Tom wipes his shoes at the mat, hangs up the lead and lays the tape flat over the whole cloth. You read the number he points to and he clips the little paper mark to the board beside the place where the hem will go. In the kitchen Mina puts the measured flour in her bowl. You leave the cloth stretched out so he can come back and check the line."
         "The cloth was measured in one piece. Mina used the kitchen table and Twill is back inside."
         :after #("arranged-bench")
         :reveal #(#(mark board) #(tom.id home.id) #(twill.id dog-mat) #(lead.id home.id)
                   #(cup.id kitchen) #(hat.id home.id) #(gloves.id home.id))
         :pattern "measure the whole piece at ?thing")

      (Beat "split-the-work" "choose-halves" mina.id
         "Mina folds the cloth toward the middle so there's room on the table for her bowl. Tom lends you his tape and the closed tin of clips. He takes Twill out while you hold the fold across just one end of the table. You can move between the table and the door without touching any of it."
         "Mina and Ray kept the table in place and divided the measuring work while Tom walked Twill."
         :after #("measured-bench") :group "measuring-job"
         :reveal #(#(tape.id "pack") #(tin.id mina.id) #(tom.id maple.id) #(crumb-bowl counter))
         :pattern "divide the table work with ?thing")
      (Beat "measure-in-halves" "measure-two-parts" kitchen
         "You read the tape on one half. Mina takes a clip from the tin and marks the place. Then you switch sides and measure the other half before you move the clip. You add the two readings for Tom, then help Mina level the flour in her own cup at the other end of the table."
         "Ray supplied two readings and Mina marked the folded cloth. Tom stayed out walking Twill."
         :after #("split-the-work") :carry #(tape.id)
         :reveal #(#(mark cloth) #(cup.id kitchen)) :pattern "measure both halves at ?thing"))
    :rooms [home.id maple.id]
    :cast {tom.id home.id mina.id home.id}
    :props {twill.id home.id lead.id None nip.id hutch bowl.id None mat.id None tape.id None gloves.id None
            hat.id None tin.id None cup.id None bench home.id kitchen home.id counter home.id hutch home.id
            feed hutch dog-mat home.id cloth None mark None board None crumb-bowl None}
    :local {bench (Entity "feature" "the hall side bench" #("bench") "A long bench far enough to the side of the mat.")
            kitchen (Entity "feature" "the kitchen table" #("table") "The work surface Mina and Tom need.")
            counter (Entity "feature" "the kitchen counter" #("counter") "A resting spot for the flour bowl.")
            hutch (Entity "feature" "Nip's hutch" #("hutch") "Nip can feed quietly away from the front door.")
            feed (Entity "feature" "Nip's feeding mat" #("feeding mat") "The spot for the hay bowl.")
            dog-mat (Entity "feature" "Twill's resting mat" #("dog mat") "Where Twill goes after the walk.")
            cloth (Entity "item" "the table cloth" #("cloth") "A wide piece that is easier to inspect flat.")
            mark (Entity "item" "the hem mark" #("mark") "A mark where the hem will go.")
            board (Entity "feature" "the spare board" #("board") "A flat board that can support the cloth along its length.")
            crumb-bowl (Entity "item" "the flour bowl" #("bowl") "Mina needs a flat space beside it for the cup.")}
    :aliases {tom.id #("tom") mina.id #("mina") mat.id #("doormat")}
    :fixtures [lead.id bowl.id mat.id tape.id gloves.id hat.id tin.id cup.id cloth crumb-bowl]
    :open-holders {bench "on" kitchen "on" counter "on" feed "on" hutch "in" dog-mat "on" cloth "on" board "on"}
    :answers {"how did you find more room" job-answer
              "where is the cloth" (fn [world] (at-item world cloth))
              "where is the hem mark" (fn [world] (at-item world mark))
              "where is twill" (fn [world]
                (if (= (.get world.positions twill.id) tom.id)
                  "Twill is with Tom Soto on the lead."
                  (at-item world twill.id)))
              "where is the hay bowl" (fn [world] (at-item world bowl.id))
              "where is the measuring cup" (fn [world] (at-item world cup.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check RoomRoundMat
    {"measure-at-bench" [["How did you find more room?" "converted side bench"]
                         ["Where is the cloth?" "on the spare board"]
                         ["Where is the hem mark?" "on the spare board"]
                         ["Where is Twill?" "on Twill's resting mat"]
                         ["Where is the hay bowl?" "on Nip's feeding mat"]
                         ["Where is the measuring cup?" "on the kitchen table"]]
     "measure-in-halves" [["How did you find more room?" "Ray read the two half-lengths"]
                          ["Where is the cloth?" "on the kitchen table"]
                          ["Where is the hem mark?" "on the table cloth"]
                          ["Where is Twill?" "with Tom Soto on the lead"]
                          ["Where is the hay bowl?" "on Nip's feeding mat"]
                          ["Where is the measuring cup?" "on the kitchen table"]]}))
