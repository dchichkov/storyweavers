"Tim and Ivo decide what to do with a rain-marked picture."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) tim (village.fact "tim-dean") billy (village.fact "billy-dean") ivo (village.fact "ivo-daw") bag (village.fact "tim-dean-cloth-bag") home (village.one tim.id "home") street (village.one home.id "street") picture "tim-rain-picture" corner "tim-picture-corner" card "tim-picture-note")
(assert (in tim.id (billy.targets "child")))
(assert (= (bag.one "owner") tim.id))
(assert (bag.allowed? "lend" tim.id))
(assert (not (bag.allowed? "take" ivo.id)))
(assert (= (get tim.fields "role") "student"))
(setv entry-room street.id anchor-facts #("tim-dean" "billy-dean" "ivo-daw" "tim-dean-cloth-bag" "dovecote-27-stone-arch" "stone-arch"))
(defn result [w] (cond (in "draw-end" w.story) "Tim drew a new corner from Ivo's description and gave Ivo the whole picture, with the new corner marked as remembered." (in "fold-end" w.story) "Tim folded the rain-marked corner behind the picture and gave Ivo a smaller view; the lost corner has not been drawn again." True "Tim has not yet decided how to give Ivo the picture."))
(defn evidence [w] (if (in "compared" w.story) "The boat and bank are clear, but rain washed away part of the corner. Ivo remembers a tree there; neither can see the lost lines now." "Tim and Ivo have not yet checked which part of the picture remains."))
(setv story-type
 (connected-story "The Corner in the Rain" street.id
  "Tim promised Ivo a picture of a boat by the bank. On Stone Arch, he takes it from his cloth bag and finds rain has washed away one corner. Tim wants to give the picture today. Ivo remembers a tree in the missing part, but the original lines are gone. Billy offers a clean place to work. Tim can draw a new corner from Ivo's memory or fold the rain-marked corner behind a smaller picture."
  "Examine the picture, hear what Ivo remembers, and help Tim choose how to give it."
  {"draw-end" #("remembered-corner" "Tim drew a new corner from Ivo's memory.") "fold-end" #("smaller-picture" "Tim folded the rain-marked corner behind a smaller view.")}
  #((Beat "heard" "ask-picture" tim.id
      "Tim takes a damp picture from his own bag. ‘I promised Ivo this today, but the rain got in. I don't want to say it still looks just as it did.’ Billy offers a clean board to hold it flat. Tim will keep his bag; Ivo can look at the separate picture with Tim's agreement."
      "Tim wants to give Ivo the picture and be honest about the rain." :pattern "ask ?thing about the picture")
    (Beat "heard-ivo" "ask-memory" ivo.id
      "Ivo remembers a tree at one corner of the bank. ‘I liked the branches going out over the boat,’ he says. Tim remembers drawing a tree but cannot remember every line either. Ivo says he would be happy with a new version if Tim tells him what was added, or with the clear part folded into a smaller picture."
      "Ivo remembers a tree, but not every lost line." :after #("heard") :pattern "ask ?thing what he remembers")
    (Beat "compared" "check-picture" billy.id
      "Billy holds the clean board while Tim opens the picture. The boat and bank are clear; part of one corner is pale where the rain ran. Ivo points where he remembers the tree. There is not enough of the old line to trace it exactly. Tim asks him to describe the shape instead of guessing what the paper still shows."
      "The boat and bank remain; the corner cannot be copied exactly." :after #("heard-ivo") :reveal #(#(picture street.id)) :pattern "check the picture with ?thing")
    (Beat "hear-choice" "ask-choice" ivo.id
      "Ivo says a new tree drawn from his memory would make the picture whole-looking, though it would not be the lost original. A fold would hide the pale corner and keep the remaining lines untouched, but give him a smaller view. Tim says either is a gift; he asks Ivo which version he would like to keep."
      "Ivo can choose a remembered corner or a smaller view." :after #("compared") :pattern "ask ?thing about the two ways")
    (Beat "detail-promise" "detail-promise" tim.id
      "Tim promised to give Ivo the picture today, not to give him a perfect copy of something nobody can see now. He still wants it to feel like a gift. Ivo says he cares that Tim made it for him, and wants to know which part they change together."
      "Tim and Ivo discussed promise." :after #("hear-choice") :pattern "ask ?thing about the promise")
    (Beat "detail-bag" "detail-bag" tim.id
      "Tim says the cloth bag is his and he brought the picture in it. Rain reached one corner while he was outside. He does not offer the bag as part of the gift. Billy suggests putting the picture on the dry board before Tim puts the bag away."
      "Tim and Ivo discussed bag." :after #("hear-choice") :pattern "ask ?thing about the bag")
    (Beat "detail-boat" "detail-boat" ivo.id
      "Ivo points to the boat, which remains clear. He remembers that he liked the line from its bow to the bank. Tim says they should keep those remaining lines visible in either version. A fold can make the view smaller, but need not cover the boat."
      "Tim and Ivo discussed boat." :after #("hear-choice") :pattern "ask ?thing about the boat")
    (Beat "detail-tree" "detail-tree" ivo.id
      "Ivo remembers a tree in the pale corner and branches reaching toward the boat. He cannot remember every small line. If Tim draws it again, Ivo can describe the part he does remember. He does not want either of them to pretend the new lines are the exact old ones."
      "Tim and Ivo discussed tree." :after #("hear-choice") :pattern "ask ?thing about the tree")
    (Beat "detail-rain" "detail-rain" billy.id
      "Billy points to the pale patch where water ran across the corner. The old lines there are too faint to follow exactly. He asks Tim not to press the damp paper while showing Ivo. A clean board can hold the clear portion flat while they decide what to do."
      "Tim and Ivo discussed rain." :after #("hear-choice") :pattern "ask ?thing about the rain")
    (Beat "detail-draw" "detail-draw" tim.id
      "Tim can add a new tree, guided by what Ivo remembers. The picture would again have a tree in that place, but the new marks would be Tim and Ivo’s best attempt, not the lost original. Tim can write a note naming the new corner instead of hiding the change."
      "Tim and Ivo discussed draw." :after #("hear-choice") :pattern "ask ?thing about drawing again")
    (Beat "detail-fold" "detail-fold" tim.id
      "Tim can fold the pale corner behind the clear view. That leaves the boat and bank visible and does not add new lines. The picture becomes smaller, and opening the fold will still show the rain-marked part. Ivo asks that the fold be easy to open."
      "Tim and Ivo discussed fold." :after #("hear-choice") :pattern "ask ?thing about folding")
    (Beat "detail-board" "detail-board" billy.id
      "Billy offers a clean board so Tim can lay the picture flat without putting it on the wet ground. It is separate from Tim’s bag and Ivo’s picture. Billy can hold an edge while they look, but he will not decide what to draw or fold for them."
      "Tim and Ivo discussed board." :after #("hear-choice") :pattern "ask ?thing about the board")
    (Beat "detail-memory" "detail-memory" ivo.id
      "Ivo is sure there was a tree and remembers a branch over the boat. He is less sure how many smaller branches there were. Tim says they can leave those details simple if they draw a new tree. A remembered shape can matter without being an exact record."
      "Tim and Ivo discussed memory." :after #("hear-choice") :pattern "ask ?thing how sure he is")
    (Beat "detail-honest" "detail-honest" tim.id
      "Tim worries that a note about the rain will make the gift feel less special. Ivo says he would rather know what they changed and remember making the choice together. Billy offers a small separate note so the clear part of the picture does not need extra writing."
      "Tim and Ivo discussed honest." :after #("hear-choice") :pattern "ask ?thing about saying what changed")
    (Beat "detail-choice" "detail-choice" ivo.id
      "Ivo says the new tree would fill the pale space, while a fold would keep the remaining lines untouched. The first adds a remembered version; the second gives a smaller view and leaves the tree missing. Tim says he can make either for Ivo and waits for his choice."
      "Tim and Ivo discussed choice." :after #("hear-choice") :pattern "ask ?thing what each way gives")
    (Beat "detail-open" "detail-open" ivo.id
      "Ivo wants to be able to unfold the picture later if he chooses the smaller view. Tim says he can make the fold without cutting or fixing it shut. Billy reminds them that opening it will reveal the same pale corner; a fold hides that part rather than bringing the lines back."
      "Tim and Ivo discussed open." :after #("hear-choice") :pattern "ask ?thing about opening the fold")
    (Beat "detail-new" "detail-new" tim.id
      "Tim asks Ivo to say where the branch he remembers best went. Ivo points above the boat. Tim can draw one line there, then ask Ivo before adding another. Billy says that is a new shared drawing based on memory; there is no need to invent details either person does not remember."
      "Tim and Ivo discussed new." :after #("hear-choice") :pattern "ask ?thing about a new line")
    (Beat "detail-note" "detail-note" billy.id
      "Billy offers two small notes. If Tim draws a tree, the note can say it was drawn again with Ivo. If Tim folds the corner, it can say that the pale part is hidden. The note will go with the picture so Ivo can remember which work was done."
      "Tim and Ivo discussed note." :after #("hear-choice") :pattern "ask ?thing about the note")
    (Beat "detail-gift" "detail-gift" ivo.id
      "Ivo says he wanted Tim’s boat picture, and he still wants it even with a pale corner. Having a say about the new tree or the fold matters to him. Tim says he would rather ask than silently change the picture before handing it over. They can finish it together."
      "Tim and Ivo discussed gift." :after #("hear-choice") :pattern "ask ?thing what makes it a gift")
    (Beat "detail-later" "detail-later" tim.id
      "Tim says Ivo could ask for another drawing another day, but he wants to keep today’s promise if Ivo still wants this one. Ivo does. Billy asks them to choose what happens to the rain-marked corner now, rather than call it fixed before they do anything."
      "Tim and Ivo discussed later." :after #("hear-choice") :pattern "ask ?thing about another day")
    (Beat "draw-choice" "choose-draw" ivo.id
      "Ivo chooses a new tree. Tim asks him to point to where the branches went, then draws a fresh tree in the pale corner. Ivo says one branch should reach farther over the boat. Tim adds it. The new lines are their best remembered version; neither person claims the lost marks have returned."
      "Tim drew a new tree from Ivo's description." :after #("hear-choice") :group "picture" :reveal #(#(corner picture)) :pattern "choose a new corner with ?thing")
    (Beat "draw-check" "check-drawing" billy.id
      "Billy asks Tim to show which part is new. Tim points to the tree and writes ‘drawn again with Ivo’ on a separate note. Ivo compares the branch with his memory and says it feels right to him. Billy says the note lets the picture carry both the gift and what changed in the corner."
      "The note identifies the tree as a new remembered drawing." :after #("draw-choice") :reveal #(#(card street.id)) :pattern "check the new corner with ?thing")
    (Beat "draw-end" "finish-draw" tim.id
      "Tim gives Ivo the whole picture and the note. Ivo thanks him for making the tree again with him. The original corner is gone, but the new one holds a shared memory. Tim puts his empty cloth bag away; it remains his."
      "Ivo received the picture with a new remembered corner." :after #("draw-check") :reveal #(#(picture ivo.id) #(card ivo.id)) :pattern "give the new picture with ?thing")
    (Beat "fold-choice" "choose-fold" ivo.id
      "Ivo chooses the smaller view. Tim folds the pale corner behind the picture along a clean line. The boat and bank remain visible; the washed corner is hidden, not repaired. Ivo asks Tim to leave the fold easy to open, because he may want to look at the whole paper later."
      "Tim folded the rain-marked corner behind a smaller view." :after #("hear-choice") :group "picture" :pattern "choose the smaller picture with ?thing")
    (Beat "fold-check" "check-fold" billy.id
      "Billy holds the folded picture while Ivo points to the boat and bank. Tim opens the fold once to show the pale corner is still there, then folds it back. They write ‘corner hidden, not drawn again’ on a separate note. The clear lines have not been changed."
      "The fold hides the pale corner without drawing it again." :after #("fold-choice") :reveal #(#(card street.id)) :pattern "check the folded picture with ?thing")
    (Beat "fold-end" "finish-fold" tim.id
      "Tim gives Ivo the smaller picture and the note. Ivo likes that he can open the fold later, even though the lost tree has not come back. Tim has kept his promise to give a picture today and has not drawn a tree neither of them can fully remember. His cloth bag remains his."
      "Ivo received the smaller view with the rain-marked corner folded behind." :after #("fold-check") :reveal #(#(picture ivo.id) #(card ivo.id)) :pattern "give the smaller picture with ?thing"))
  :rooms [street.id] :cast {tim.id street.id ivo.id street.id billy.id street.id}
  :props {bag.id tim.id picture None corner None card None}
  :local {picture (Entity "item" "Tim's rain-marked picture" #("picture") "A picture of a boat and bank with a pale rain-marked corner.") corner (Entity "item" "the new tree drawing" #("new tree") "A tree drawn again from Ivo's memory, on the changed corner.") card (Entity "item" "the picture note" #("picture note" "note") "A note about what happened to the rain-marked corner.")}
  :fixtures [bag.id picture corner card] :aliases {tim.id #("tim") ivo.id #("ivo") billy.id #("billy")}
  :answers {"what happened to the picture" result "what did ivo remember" evidence "where is the picture" (fn [w] (at-item w picture)) "where is tim's bag" (fn [w] (at-item w bag.id)) "where is the picture note" (fn [w] (at-item w card))} :village village))
(defclass PictureChoice [story-type]
 (defn description [self item]
  (if (= item picture)
   (cond (in "draw-choice" self.story) "The picture shows a boat and bank, with a new tree drawn in the rain-marked corner." (in "fold-choice" self.story) "The smaller picture shows the boat and bank; the pale corner is folded behind." True (.description (super) item))
   (.description (super) item))))
(setv story-type PictureChoice)
(setv walkthroughs {"draw-end" #("ask tim about the picture" "ask ivo what he remembers" "check the picture with billy" "ask ivo about the two ways" "choose a new corner with ivo" "check the new corner with billy" "give the new picture with tim") "fold-end" #("ask tim about the picture" "ask ivo what he remembers" "check the picture with billy" "ask ivo about the two ways" "choose the smaller picture with ivo" "check the folded picture with billy" "give the smaller picture with tim")})
(setv optional-walkthroughs {"draw-end" #("ask tim about the picture" "ask ivo what he remembers" "check the picture with billy" "ask ivo about the two ways" "ask tim about the promise" "ask tim about the bag" "ask ivo about the boat" "ask ivo about the tree" "ask billy about the rain" "ask tim about drawing again" "ask tim about folding" "ask billy about the board" "ask ivo how sure he is" "ask tim about saying what changed" "ask ivo what each way gives" "ask ivo about opening the fold" "ask tim about a new line" "ask billy about the note" "ask ivo what makes it a gift" "ask tim about another day" "choose a new corner with ivo" "check the new corner with billy" "give the new picture with tim")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
