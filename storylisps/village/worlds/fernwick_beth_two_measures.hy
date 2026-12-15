"Beth tests two ways to carry a measurement to the public bothy."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) ruler (v.fact "beth-knox-pocket-ruler") beth (v.one ruler.id "owner") ewan (v.fact "ewan-knox")
 home (v.one beth.id "home") hill (v.one home.id "street") brae (v.fact "school-brae")
 bothy (v.fact "bracken-bothy") mara (v.one bothy.id "stewards")
 hook (v.fact "bracken-bothy-lost-mittens-hook") loop (v.fact "bracken-bothy-lost-mittens-hook-loop")
 bench (v.fact "bracken-bothy-west-bench") brush (v.fact "bracken-bothy-west-bench-bench-brush")
 tap (v.fact "bracken-bothy-water-tap") cup (v.fact "bracken-bothy-water-tap-rinse-cup")
 route (v.fact "bracken-bothy-kit-route-card")
 strip "beth-measure-strip" card "beth-measure-card" pocket "beth-measure-pocket" sample "beth-measure-sample" board "beth-measure-board")
(assert (= (ruler.one "owner") beth.id)) (assert (ruler.allowed? "lend" beth.id))
(assert (not (ruler.allowed? "take" ewan.id)))
(assert (= (v.initial-placement ruler.id) #(home.id "hook")))
(assert (in beth.id (ewan.targets "parent"))) (assert (in mara.id (beth.targets "neighbor")))
(assert (in brae.id (hill.targets "joins")))
(assert (= (get bothy.fields "access") "public")) (assert (bothy.allowed? "manage" mara.id))
(for [item [loop brush cup route]] (assert (= (item.one "owner") bothy.id))
 (assert (item.allowed? "shift" mara.id)) (assert (not (item.allowed? "take" ewan.id))))

(defn result-answer [w]
 (cond (in "fit-pocket" w.story) "Beth fits the new paper pocket at the hook; its folded strip matches the space without covering the loop."
       (in "keep-strip" w.story) "Beth keeps the folded strip for a later pocket; the bothy's hook and loop remain ready for mittens."
       (in "share-measure" w.story) "Beth gives Ewan the written measurement for a trial at the bench while keeping her ruler."
       True "Beth has not chosen what to do with the measurement."))
(defn method-answer [w]
 (cond (in "choose-ruler" w.story) "Beth chose to use her ruler and write down the width before testing a paper piece."
       (in "choose-fold" w.story) "Beth chose to fold a separate paper strip to the width before checking it against her ruler."
       True "Beth has not chosen a measuring method."))
(defn fit-answer [w]
 (if (in "test-sample" w.story) "The narrow sample fits beside the mittens loop with space to reach it; the wider sample covers part of the loop." "The two sample widths have not yet been tested at the hook."))
(setv story-type
 (connected-story "The Width Beth Carries" hill.id
  (str "Beth wants to make a small paper pocket for a note at Bracken Bothy. It must sit beside the lost mittens hook without covering the loop people use. Her pocket ruler is at hand, and Ewan suggests folding a strip to the space instead of writing a number. Mara manages the public bothy. She will decide whether anything may be placed there after they test it. Beth asks Ewan which way they should carry the width to the work table.")
  "Help Beth choose a measuring method, compare two sample widths, and ask Mara what can stay."
  {"fit-pocket" #("a-pocket-beside-the-loop" "A visitor reaches the mittens loop without moving the new pocket. Mara checks the separate note can be removed and the loop can still do its job. Beth has a fit she can explain rather than a guess that happened to work.")
   "keep-strip" #("a-width-kept-for-later" "Beth folds the measured strip into her notebook. The bothy's hook stays as it was for today's visitors. Mara knows Beth can return with a new pocket after the next booking.")
   "share-measure" #("a-number-at-the-bench" "Ewan reads Beth's written width and marks a fresh piece at the bench. Beth keeps her ruler; the measurement can be tried without making her personal tool part of a loan.")}
  #((Beat "ask-beth" "ask-about-pocket" beth.id
     "‘A note could tell someone where to ask for a lost mitten,’ Beth says. ‘But the loop must still be easy to reach.’ Ewan holds up a wide scrap. ‘This gives the note room.’ Beth points out that it would cover part of the loop. Mara says a separate temporary pocket may be tested if the hook keeps working and she approves the final place. Beth suggests measuring before cutting another scrap."
     "Beth wants a note pocket that leaves the bothy's mittens loop reachable." :pattern "ask ?thing about the pocket")
    (Beat "ask-ruler" "ask-about-ruler" beth.id
     (+ "Beth brought her " (ruler.attribute "hue" "spring-morning") " pocket ruler from its hook at home. It belongs to her; Ewan asks before using it. Beth says he may read it with her, but a loan away from her would need a separate agreement. Ewan offers a folded strip as another way to carry the width. Beth says both can be checked, but asks which they should try first so they know what their first result means.")
     "Beth controls her personal ruler and offers to compare a number with a folded strip." :after #("ask-beth") :pattern "ask ?thing about the ruler")
    (Beat "choose-ruler" "choose-the-ruler" beth.id
     "Beth chooses to begin with her ruler. Ewan will read the mark while she holds it, and they will write the width on a separate card. ‘We can compare paper afterward,’ she says. ‘First let's make sure we agree where the measurement begins.’ Ewan keeps his hands off the ruler until Beth invites him to point. The folded-strip-first plan is set aside for this first test."
     "Beth chooses a written ruler measurement before testing the paper." :after #("ask-ruler") :group "first-method" :pattern "choose the ruler with ?thing")
    (Beat "choose-fold" "choose-the-fold" beth.id
     "Beth chooses Ewan's folded-strip idea. She will place the paper against the two edges and fold it there, without writing a number first. Ewan agrees not to tear the strip until they have checked the fold. ‘Then we can lay it beside the ruler and see whether we carried the same width,’ he says. The ruler-first plan is set aside for this first test."
     "Beth chooses to carry the width on a folded strip before reading a number." :after #("ask-ruler") :group "first-method" :pattern "choose the fold with ?thing")
    (Beat "ask-mara" "ask-about-hook" mara.id
     (+ "Mara manages the public bothy at " (get bothy.fields "address") ". ‘The lost mittens hook and its loop stay available for visitors. You may test paper beside them, but please don't shift the loop or leave the passage blocked.’ The loop belongs to the bothy; Mara may shift it but Ewan cannot take it. She offers the bench for preparing the paper and asks to see any final pocket before it stays.")
     "Mara permits a temporary paper test beside the public hook while the loop and passage remain clear." :after #("ask-ruler") :pattern "ask ?thing about the hook")
    (Beat "read-route" "read-bothy-route" route.id
     (+ "The " (route.attribute "hue" "spring-morning") " route card hangs on the bothy's hook. Beth reads the path to Lost Mittens Hook and West Bench, then leaves the card there for visitors. Ewan traces the route on a separate scrap. ‘We can take the measurement to the bench and bring only the finished sample back,’ he says. Mara agrees that a clear path matters more than doing all the work beside the hook.")
     "The bothy's route card identifies the hook and bench and stays on its hook." :after #("ask-mara") :pattern "read ?thing")
    (Beat "check-loop" "check-the-loop" loop.id
     "At Lost Mittens Hook, Mara shows the space beside the loop without shifting it. Beth holds a wide sample up at the edge; it covers part of the loop. A visitor would have to lift the paper to reach the mitten. Ewan marks the uncovered space on a separate strip. ‘Our pocket must fit this side, not borrow the space that already has a job,’ he says. Mara leaves the loop on its shelf."
     "The available pocket width leaves out the space needed to reach the mittens loop." :after #("read-route") :reveal #(#(strip hook.id) #(sample hook.id)) :pattern "check the space beside ?thing")
    (Beat "measure-ruler" "read-the-width" beth.id
     "Beth holds her ruler with its start at one edge of the clear space. Ewan points to the other edge and reads the mark aloud. Beth writes the same mark on a separate card and asks him to check whether she copied it correctly. He compares the card with the ruler, not with a guess from across the room. They keep the ruler with Beth and take the card to the bench."
     "Beth and Ewan record and check a ruler reading on a separate card." :after #("choose-ruler" "check-loop") :reveal #(#(card hook.id)) :pattern "check the width with ?thing")
    (Beat "measure-fold" "fold-the-width" ewan.id
     "Ewan places the separate strip against one edge and folds it at the other. Beth holds the far end only while he asks her to. They lift the strip without changing the fold, then lay it beside Beth's ruler. The folded length and the read mark agree. Ewan keeps the strip intact, saying they can test the paper fit without cutting off the part that proves where the fold was made."
     "Ewan folds the strip to the clear width and checks it against Beth's ruler." :after #("choose-fold" "check-loop") :pattern "fold the width with ?thing")
    (Beat "make-samples" "make-two-samples" beth.id
     "At the bench, Beth makes one narrow paper sample from the measured width and keeps the earlier wider sample for comparison. Ewan labels them NARROW and WIDE on separate ends so they cannot be confused. He asks whether the narrow one must be correct. ‘It is the sample we will try,’ Beth says. ‘We still have to put it beside the loop and see whether a hand can reach.’ Mara says the hall brush belongs on its shelf, not under the paper."
     "Beth makes a narrow sample and retains the wider sample for a real fit test." :after #("check-loop") :reveal #(#(board bench.id)) :pattern "make two samples with ?thing")
    (Beat "test-sample" "test-both-samples" mara.id
     "Mara holds the wide sample beside the loop and tries to reach the mitten place. Its edge covers part of the loop, so she stops rather than pulling it aside. Beth replaces it with the narrow sample at the measured edge. Mara can put her fingers around the loop without moving the paper. Ewan swaps them once more to confirm the difference. ‘The fit is not just a number,’ Mara says. ‘The loop still has to work.’"
     "The narrow sample leaves the loop reachable; the wide one covers part of it." :after #("make-samples") :pattern "test both samples with ?thing")
    (Beat "check-tap" "ask-about-tap" cup.id
     "The rinse cup remains on its shelf at the public Water Tap. Mara says it belongs to the bothy and should not be used to hold loose paper. Ewan had thought of holding the sample down with it, but Beth folds the sample flat instead. The tap stays available for a visitor, and the paper can be tested without borrowing another piece of bothy equipment."
     "The bothy's rinse cup remains available for its own use; the sample needs no borrowed weight." :after #("test-sample") :pattern "ask mara about the use of ?thing")
    (Beat "check-bench" "ask-about-bench" brush.id
     "Mara uses the bothy's bench brush to clear a small place, then returns it to its shelf. Ewan sits with the paper board at one end while a visitor uses the other. Beth checks that the board does not cover the route from the door to the hook. ‘We can work here without turning the whole bench into our table,’ she says. The visitor can still stop and reach the mittens."
     "Mara returns the bench brush and leaves space for both a visitor and the paper work." :after #("test-sample") :pattern "ask mara about ?thing")
    (Beat "make-pocket" "fold-a-pocket" beth.id
     "Beth folds the narrow sample into a pocket and places a separate note inside. Ewan checks that the note can be taken out without pulling the whole pocket across the loop. Mara holds it temporarily at the measured place and tries the mittens loop again. Both can be reached. She asks Beth not to attach it until they agree what happens when the next group needs the space."
     "A narrow trial pocket holds a note while leaving the mittens loop accessible." :after #("test-sample") :reveal #(#(pocket hook.id)) :pattern "fold a pocket with ?thing")
    (Beat "agree-place" "ask-to-leave-pocket" mara.id
     "Beth asks Mara whether the pocket may remain for today's visitors. Mara checks the next booking and agrees to a temporary placement beside the hook, provided she can remove it without moving the loop. Beth marks the back with today's date and her name. Ewan offers to take it down at the agreed time. Mara accepts that specific arrangement; neither the loop nor the ruler is part of the loan."
     "Mara permits a temporary pocket and Ewan agrees to remove it at the stated time." :after #("make-pocket") :pattern "ask ?thing to leave the pocket")
    (Beat "write-measure" "write-a-width-card" beth.id
     "Beth reads the mark on her ruler and writes it on a fresh card for Ewan. He checks the start point and reads the number back before marking a new scrap. ‘The card carries the measurement, not my ruler,’ Beth says. Ewan agrees to return any trial paper to her for a fit check before it is used at the hook. Mara keeps the existing loop in place."
     "Beth makes a separate checked width card for Ewan while keeping her ruler." :after #("test-sample") :reveal #(#(card bench.id)) :pattern "write a width card with ?thing")
    (Beat "discuss-fit" "discuss-the-fit" mara.id
     "Mara asks what the family wants to do with the tested width. Beth offers a temporary pocket, a folded strip kept for a later attempt, or a written width card for Ewan to try at the bench. ‘The loop stays available in all three,’ Mara says. Ewan points out that a number on a card is useful only if they keep the same start point. Beth adds that a later sample must be checked with a hand at the real loop, not only against the number."
     "The tested fit can become a temporary pocket, a saved strip, or a separate width card." :after #("test-sample") :pattern "discuss the fit with ?thing")
    (Beat "fit-pocket" "place-the-pocket" mara.id
     "With Mara's agreement, Beth places the narrow temporary pocket beside the mittens hook. Mara reaches the loop and takes a note from the pocket without shifting either. Ewan writes the agreed removal time on the back and says he will return for it. Beth puts her ruler away. The public hook keeps its original job, while the separate pocket gives visitors a place for today's note."
     "Mara permits the tested pocket beside the loop for the agreed period." :after #("discuss-fit" "agree-place") :group "fit-result" :reveal #(#(pocket hook.id) #(ruler.id beth.id)) :pattern "place the pocket with ?thing")
    (Beat "keep-strip" "save-the-folded-strip" beth.id
     "Beth keeps the measured strip and both paper samples for a later attempt. Mara leaves the hook and its loop exactly where they were. Ewan writes a reminder to test the final piece with a hand at the real loop, not just compare a number. The group clears the bench for the next visitor. No pocket is left behind today, but the width and the failed wide sample remain useful."
     "Beth keeps the measured strip and samples; the public hook stays unchanged." :after #("discuss-fit") :group "fit-result" :reveal #(#(strip beth.id) #(sample beth.id) #(ruler.id beth.id)) :pattern "save the folded strip with ?thing")
    (Beat "share-measure" "give-the-width-card" beth.id
     "Beth gives Ewan the separate width card while she keeps her own ruler. At the bench he marks a fresh paper piece and checks that he began at the edge Beth named. Mara agrees to look at the piece before anything is placed by the hook. Ewan keeps the card for that trial, not the ruler; the loop and bothy equipment remain in their usual places."
     "Ewan receives a separate width card for a later trial while Beth keeps her ruler." :after #("discuss-fit" "write-measure") :group "fit-result" :reveal #(#(card ewan.id) #(ruler.id beth.id)) :pattern "give the width card with ?thing"))
  :rooms [hill.id home.id brae.id bothy.id hook.id bench.id tap.id] :closed [home.id]
  :cast {beth.id hill.id ewan.id hill.id mara.id bothy.id}
  :props {ruler.id hill.id loop.id None brush.id None cup.id None route.id None strip None card None pocket None sample None board None}
  :local {strip (Entity "item" "the folded width strip" #("strip") "A fold carries the measured width between places.") card (Entity "item" "the width card" #("width card") "A separate card records the width and starting edge.") pocket (Entity "feature" "the temporary note pocket" #("pocket") "A narrow paper pocket fits beside the mittens loop.") sample (Entity "item" "the wide paper sample" #("sample") "The wide sample covers part of the loop.") board (Entity "feature" "the paper work board" #("board") "A small board fits at one end of the bench.")}
  :fixtures [ruler.id loop.id brush.id cup.id route.id strip card sample] :open-holders {board "on" pocket "in"}
  :aliases {beth.id #("beth") ewan.id #("ewan") mara.id #("mara") ruler.id #("ruler") loop.id #("mittens loop") brush.id #("bench brush") cup.id #("rinse cup") route.id #("route card")}
  :answers {"what happened to the pocket" result-answer "which measuring method came first" method-answer "what did the fit test show" fit-answer "where is beth's ruler" (fn [w] (at-item w ruler.id)) "where is the mittens loop" (fn [w] (at-item w loop.id))}
  :village v))
(defclass WidthStory [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "make-samples") (not (or (in "measure-ruler" self.story) (in "measure-fold" self.story))))
    "Choose and complete a measuring method before making samples.")))
 (defn toward-beat [self id]
  (if (and (= id "make-samples") (not (or (in "measure-ruler" self.story) (in "measure-fold" self.story))))
   (self.toward-beat (if (in "choose-fold" self.story) "measure-fold" "measure-ruler"))
   (.toward-beat (super) id))))
(setv story-type WidthStory entry-room hill.id anchor-facts #("beth-knox-pocket-ruler" "beth-knox" "ewan-knox" "mara-gill" "bracken-bothy" "bracken-bothy-lost-mittens-hook-loop" "bracken-bothy-west-bench-bench-brush" "bracken-bothy-water-tap-rinse-cup" "bracken-bothy-kit-route-card"))
(setv walkthroughs {"fit-pocket" #("Ask Beth Knox about the pocket." "Ask Beth Knox about the ruler." "Choose the ruler with Beth Knox." "Go to School Brae." "Go to Bracken Bothy." "Ask Mara Gill about the hook." "Read Bracken Bothy route card." "Go to Lost Mittens Hook." "Check the space beside Lost Mittens Hook loop." "Go to Bracken Bothy." "Go to School Brae." "Go to Bracken Hill." "Check the width with Beth Knox." "Make two samples with Beth Knox." "Go to School Brae." "Go to Bracken Bothy." "Test both samples with Mara Gill." "Discuss the fit with Mara Gill." "Go to School Brae." "Go to Bracken Hill." "Fold a pocket with Beth Knox." "Go to School Brae." "Go to Bracken Bothy." "Ask Mara Gill to leave the pocket." "Place the pocket with Mara Gill.")
 "keep-strip" #("Ask Beth Knox about the pocket." "Ask Beth Knox about the ruler." "Choose the ruler with Beth Knox." "Go to School Brae." "Go to Bracken Bothy." "Ask Mara Gill about the hook." "Read Bracken Bothy route card." "Go to Lost Mittens Hook." "Check the space beside Lost Mittens Hook loop." "Go to Bracken Bothy." "Go to School Brae." "Go to Bracken Hill." "Check the width with Beth Knox." "Make two samples with Beth Knox." "Go to School Brae." "Go to Bracken Bothy." "Test both samples with Mara Gill." "Discuss the fit with Mara Gill." "Go to School Brae." "Go to Bracken Hill." "Save the folded strip with Beth Knox.")
 "share-measure" #("Ask Beth Knox about the pocket." "Ask Beth Knox about the ruler." "Choose the ruler with Beth Knox." "Go to School Brae." "Go to Bracken Bothy." "Ask Mara Gill about the hook." "Read Bracken Bothy route card." "Go to Lost Mittens Hook." "Check the space beside Lost Mittens Hook loop." "Go to Bracken Bothy." "Go to School Brae." "Go to Bracken Hill." "Check the width with Beth Knox." "Make two samples with Beth Knox." "Go to School Brae." "Go to Bracken Bothy." "Test both samples with Mara Gill." "Discuss the fit with Mara Gill." "Go to School Brae." "Go to Bracken Hill." "Write a width card with Beth Knox." "Give the width card with Beth Knox.")})
(setv optional-walkthroughs {"keep-strip"
 #("Ask Beth Knox about the pocket." "Ask Beth Knox about the ruler." "Choose the ruler with Beth Knox."
   "Go to School Brae." "Go to Bracken Bothy." "Ask Mara Gill about the hook." "Read Bracken Bothy route card."
   "Go to Lost Mittens Hook." "Check the space beside Lost Mittens Hook loop."
   "Go to Bracken Bothy." "Go to School Brae." "Go to Bracken Hill." "Check the width with Beth Knox."
   "Make two samples with Beth Knox." "Go to School Brae." "Go to Bracken Bothy." "Test both samples with Mara Gill."
   "Go to Water Tap." "Ask Mara about the use of Water Tap rinse cup." "Go to Bracken Bothy."
   "Discuss the fit with Mara Gill." "Go to School Brae." "Go to Bracken Hill." "Save the folded strip with Beth Knox.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
