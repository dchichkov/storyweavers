"Beth decides how much of one notebook page to show Ewan."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) book (v.fact "beth-knox-notebook") beth (v.one book.id "owner") home (v.one book.id "kept-at") hill (v.one home.id "street") brae (v.fact "school-brae") bothy (v.fact "bracken-bothy") mara (v.fact "mara-gill") ewan (v.fact "ewan-knox") table "beth-view-table" tray "beth-view-cover-tray" cover "beth-view-book-cover" page "beth-view-page" upper "beth-view-upper" lower "beth-view-lower" mask "beth-view-mask" upper-mark "beth-view-upper-mark" lower-mark "beth-view-lower-mark" card "beth-view-card" card-mark "beth-view-card-mark" note "beth-view-plan")
(assert (= (get home.fields "access") "family"))
(assert (= (get bothy.fields "access") "public"))
(assert (= (book.one "owner") beth.id))
(assert (book.allowed? "shift" beth.id))
(assert (in ewan.id (beth.targets "child")))
(assert (in mara.id (beth.targets "neighbor")))
(assert (bothy.allowed? "manage" mara.id))
(assert (in brae.id (hill.targets "joins")))
(setv entry-room hill.id anchor-facts #("beth-knox-notebook" "beth-knox" "ewan-knox" "mara-gill" "fernwick-27-bracken-hill" "bracken-hill" "school-brae" "bracken-bothy"))
(defn book-place [w] (at-item w book.id))
(defn view-state [w] (cond (in "close-wait" w.story) "Ewan saw the upper line while the lower part was covered. Beth has since closed the notebook, so the selected page is no longer visible." (in "check-view" w.story) "Ewan saw the upper line while Beth's separate mask covered the lower part; he did not see that covered part." (in "open-book" w.story) "Beth opened the selected page with its lower part covered; Ewan has not yet checked the visible area." (in "set-out" w.story) "Beth's notebook is closed on the table; the separate card is blank." True "Beth has not yet set her notebook on the public table."))
(defn decision [w] (cond (in "choose-copy" w.story) "Beth chose to make a separate copy of the visible upper line for Ewan; the covered lower part remains private." (in "choose-wait" w.story) "Beth chose to close the notebook and wait before making a copy; Ewan accepted that choice." (in "plans" w.story) "Beth is choosing between a copy of the visible line and waiting with the notebook closed." True "Beth has not yet chosen what to give Ewan."))
(defn copy-state [w] (cond (in "give-copy" w.story) "Ewan has the separate card with Beth's copied upper line; the lower part was not copied." (in "make-copy" w.story) "Beth copied the upper line onto the card; Ewan has not yet taken it." (in "close-wait" w.story) "Beth closed the notebook without making a copy; the separate card remains blank on the table." (in "choose-copy" w.story) "Beth chose to copy the upper line, but the card is still blank and has not moved." (in "choose-wait" w.story) "Beth chose to wait, but the notebook is still open and the card is blank." True "Beth has not yet chosen or made a copy."))
(setv story-type (connected-story "Beth's Covered Page" hill.id
 "Beth wants Ewan's help with one visible line in her own notebook, while keeping another part covered. At the public Bothy, Beth opens only the selected page with a separate mask over its lower part. She can make a separate copy of the visible line for Ewan or close the book and wait before copying."
 "Check what Beth actually makes visible, then follow her choice from decision to physical action."
 {"copy-end" #("upper-line-copy-given" "Ewan receives Beth's separate copy of the visible line.") "wait-end" #("notebook-closed-copy-waits" "Beth closes her notebook and the blank card stays on the table.")}
 #((Beat "ask-beth" "ask-beth" beth.id
 "On Bracken Hill, Beth holds her own closed notebook. 'I want Ewan's help with one part of a page,' she says. 'Another part is not ready to share.' She can choose what to show; her family home is private, and the visitor has not been offered the notebook."
 "Beth wants help with one part while keeping another covered." :pattern "ask ?thing about the notebook")
 (Beat "ask-ewan" "ask-ewan" ewan.id
 "Ewan says he would like to look at the part Beth offers. 'A separate copy would let me think about it later,' he says. 'But I don't need the rest of your page.' Beth says she will decide after they check what is actually visible."
 "Ewan wants a clear offered part, not the rest of Beth's page." :after #("ask-beth") :pattern "ask ?thing about helping")
 (Beat "ask-mara" "ask-mara" mara.id
 "Mara, Beth's neighbor, offers a table in the public Bracken Bothy. 'You can keep the entrance clear and sit there for your check,' she says. 'A public table does not mean the notebook belongs to the room.' Beth and Ewan agree to visit."
 "Mara offered a public table without claiming the notebook." :after #("ask-ewan") :pattern "ask ?thing about a table")
 (Beat "walk" "walk" beth.id
 "Beth and Ewan walk with you from Bracken Hill to School Brae. Beth carries her own closed notebook. Mara goes ahead to the public Bothy to clear the table. Nobody has opened the notebook or made a copy during the walk."
 "Beth and Ewan walked to School Brae with the closed notebook." :after #("ask-mara") :reveal #(#(beth.id brae.id) #(ewan.id brae.id) #(mara.id bothy.id)) :pattern "walk to school brae with ?thing")
 (Beat "enter" "enter" mara.id
 "Mara welcomes the group into the public Bothy. She points to a clear table and sets out a small tray for Beth's cover. Beth still has her notebook; Ewan waits until she says what he may see. The family home is not part of this visit."
 "Mara welcomed the group to the public table." :after #("walk") :reveal #(#(beth.id bothy.id) #(ewan.id bothy.id) #(table bothy.id) #(tray table)) :pattern "visit the bothy table with ?thing")
 (Beat "set-out" "set-out" beth.id
 "Beth puts her closed notebook on the table and lays a separate blank card beside it. A paper mask is already in place over the lower part of the selected page, under the closed cover. The cover hides the page for now. Ewan can see the closed notebook and blank card, not the page."
 "Beth set out her closed notebook and a blank card." :after #("enter") :reveal #(#(book.id table) #(cover book.id) #(page book.id) #(upper page) #(lower page) #(mask lower) #(upper-mark upper) #(lower-mark lower) #(card table)) :pattern "set out the notebook with ?thing")
 (Beat "check-closed" "check-closed" ewan.id
 "Ewan looks at the closed cover. 'I can see the book, not the page,' he says. Beth agrees, and points to the separate blank card. She has not yet offered a line to copy. The visitor may inspect the cover but may not take the notebook."
 "Ewan checked that the selected page is still covered." :after #("set-out") :pattern "check the closed notebook with ?thing")
 (Beat "open-book" "open-book" beth.id
 "Beth opens the notebook cover back onto the tray. The selected page is now visible: a short line shows in the upper part, while the separate paper mask still covers the lower part. Beth leaves it there for Ewan and the visitor to inspect. The card remains blank."
 "Beth opened the notebook while leaving the lower part covered." :after #("check-closed") :reveal #(#(cover tray)) :pattern "open the selected page with ?thing")
 (Beat "check-view" "check-view" ewan.id
 "Ewan points to the short upper line. 'I can see this line,' he says. 'I can't see what is under your paper.' Beth says that is the limit she intended. Mara sees the mask from the table but does not claim to know what it covers. No copy has been made."
 "Ewan checked the visible upper line and the covered lower part." :after #("open-book") :pattern "check the offered view with ?thing")
 (Beat "plans" "plans" beth.id
 "Beth says she can draw a separate copy of the upper line on the blank card for Ewan to think about. Or she can close the notebook now and wait before making any copy. Ewan says he would like a copy but accepts waiting. Beth controls her own page and will choose what to do next."
 "Beth offered a copy of the upper line or a wait without copying." :after #("check-view") :pattern "discuss the offered line with ?thing")
 (Beat "choose-copy" "choose-copy" beth.id
 "Beth chooses to copy the upper line onto the separate card for Ewan. Ewan agrees to take only that copy, not the notebook. The card is still blank and on the table; Beth has not yet drawn or handed anything over. The lower part remains covered."
 "Beth chose a separate copy of the upper line." :after #("plans") :group "choice" :pattern "choose to copy the line with ?thing")
 (Beat "make-copy" "make-copy" beth.id
 "Beth draws the short upper line on the separate card. She leaves the card on the table so Ewan can compare it with the offered line. The lower part of the notebook remains under its mask. Ewan has not yet taken the card."
 "Beth drew the offered line on the separate card." :after #("choose-copy") :reveal #(#(card-mark card)) :pattern "copy the upper line with ?thing")
 (Beat "give-copy" "give-copy" beth.id
 "Beth gives Ewan the separate card. He accepts it and says he can think about that one line without seeing the covered part. Beth keeps her notebook open at the table with the lower mask in place; the card is not a loan of the notebook."
 "Ewan accepted the separate copy from Beth." :after #("make-copy") :reveal #(#(card ewan.id)) :pattern "give ewan the line copy with ?thing")
 (Beat "copy-end" "copy-end" ewan.id
 "Ewan thanks Beth for showing where the copy came from. He holds the separate card, while Beth's notebook remains open at the upper line with the lower part covered. Mara leaves the public table clear for them. Ewan has no claim to the rest of the page."
 "Ewan has the line copy and Beth's lower page stays covered." :after #("give-copy") :reveal #(#(note table)) :pattern "finish with the line copy with ?thing")
 (Beat "choose-wait" "choose-wait" beth.id
 "Beth chooses to close her notebook and wait before making a copy. Ewan says he would still like to help another time and agrees not to take the blank card as a copy. The notebook is still open at this moment and the separate card is still blank."
 "Beth chose to close the notebook and wait before copying." :after #("plans") :group "choice" :pattern "choose to wait before copying with ?thing")
 (Beat "close-wait" "close-wait" beth.id
 "Beth folds the notebook cover closed over the selected page. The lower mask stays underneath it. The page is no longer visible; the separate card remains blank on the table. Ewan has not received a copy, and Beth keeps her notebook at the public table."
 "Beth closed the notebook without making a copy." :after #("choose-wait") :reveal #(#(cover book.id)) :pattern "close the notebook to wait with ?thing")
 (Beat "agree-wait" "agree-wait" ewan.id
 "Ewan agrees to ask Beth again another day rather than fill in what he did not see. He leaves the blank card on the table for now. Mara says they can use the public table on a later visit if it is free; no time has been promised."
 "Ewan agreed to wait and left the card blank." :after #("close-wait") :pattern "agree to wait with ?thing")
 (Beat "wait-end" "wait-end" beth.id
 "Beth thanks Ewan for leaving the choice with her. Her notebook is closed on the table, and the separate card is still blank. Ewan knows only the upper line he actually saw during the check; neither a copy nor a time for another visit has been made."
 "Beth's notebook is closed and the blank card remains on the table." :after #("agree-wait") :reveal #(#(note table)) :pattern "finish waiting to copy with ?thing")
 (Beat "detail-owner" "detail-owner" beth.id "Beth says the notebook is hers and she has not lent it. She can choose a page and a covered area before inviting someone to look. A public table does not transfer the notebook." "Beth explained control of her notebook." :after #("set-out") :pattern "ask ?thing who uses the notebook")
 (Beat "detail-view" "detail-view" ewan.id "Ewan says he saw the short upper line while Beth's separate mask covered the lower part. He does not know what is underneath and will not infer it from the shape of the mask." "Ewan explained what he saw." :after #("check-view") :pattern "ask ?thing what he saw")
 (Beat "detail-mask" "detail-mask" beth.id "Beth says the mask stays over the lower part. It lets her offer the upper line without opening the rest to view. The visitor has not been asked to lift it." "Beth explained the mask." :after #("open-book") :pattern "ask ?thing about the mask")
 (Beat "detail-card" "detail-card" ewan.id "Ewan says a separate card could carry a copy of the offered upper line. It starts blank and does not become a copy merely because Beth chooses that plan." "Ewan explained the separate card." :after #("set-out") :pattern "ask ?thing about the blank card")
 (Beat "detail-choice" "detail-choice" beth.id "Beth says a copy would let Ewan think about the upper line later; waiting would leave the card blank. Both plans keep the lower part covered." "Beth compared the two plans." :after #("plans") :pattern "ask ?thing what the choice changes")
 (Beat "detail-table" "detail-table" mara.id "Mara says the Bothy table is public for this visit. Beth still decides what to open and show, and the visitor may not take the notebook merely because it is on the table." "Mara explained the public table." :after #("set-out") :pattern "ask ?thing about the table")
 ) :rooms [hill.id brae.id bothy.id home.id] :closed [home.id] :cast {beth.id hill.id ewan.id hill.id mara.id hill.id} :props {book.id beth.id table None tray None cover None page None upper None lower None mask None upper-mark None lower-mark None card None card-mark None note None}
 :local {table (Entity "feature" "the Bothy reading table" #("table") "A public table Mara offered for the visit.") tray (Entity "feature" "the cover tray" #("tray") "A tray beside the notebook for its opened cover.") cover (Entity "feature" "the notebook cover" #("notebook cover" "cover") "Beth's notebook cover.") page (Entity "feature" "the selected page" #("selected page" "page") "The one notebook page Beth selected.") upper (Entity "feature" "the upper part" #("upper part") "The part Beth offers to show.") lower (Entity "feature" "the lower part" #("lower part") "The part Beth keeps covered.") mask (Entity "feature" "the paper mask" #("paper mask" "mask") "A separate paper cover on the lower part.") upper-mark (Entity "feature" "the upper line" #("upper line") "One short line in the offered upper part.") lower-mark (Entity "feature" "the small mark" #("small mark") "A mark under Beth's mask.") card (Entity "feature" "the separate card" #("card") "A separate card for a possible copy.") card-mark (Entity "feature" "the copied line" #("copied line") "Beth's copy of the upper line.") note (Entity "feature" "the view plan" #("view plan") "A record of Beth's choice.")}
 :fixtures [book.id table tray cover page upper lower mask upper-mark lower-mark card card-mark note] :open-holders {table "on" tray "on" book.id "in" page "on" upper "on" lower "on" card "on"} :holder-covers {book.id cover lower mask} :aliases {beth.id #("beth") ewan.id #("ewan") mara.id #("mara") book.id #("notebook" "book")}
 :answers {"where is beths notebook" book-place "what did ewan see" view-state "what did beth choose" decision "what happened to the copy" copy-state "where is the separate card" (fn [w] (at-item w card)) "where is the notebook cover" (fn [w] (at-item w cover))} :village v))
(defclass BethNotebookView [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ "Beth says the notebook is hers and she has not lent it. " (book-place self))))
   (= beat.id "detail-view") (.play-beat (super) (beat._replace :reply (view-state self)))
   (= beat.id "detail-mask") (.play-beat (super) (beat._replace :reply (+ "Beth says she has kept the lower part under its separate mask. " (view-state self))))
   (= beat.id "detail-card") (.play-beat (super) (beat._replace :reply (copy-state self)))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (decision self) " " (copy-state self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item book.id) (+ "Beth's own notebook. " (view-state self) " " (book-place self)) (= item card) (if (in "make-copy" self.story) "The separate card has Beth's copy of the upper line." "The separate card is blank.") (= item note) (+ (decision self) " " (copy-state self)) True (.description (super) item))))
(setv story-type BethNotebookView)
(setv walkthroughs {"copy-end" #("ask beth about the notebook" "ask ewan about helping" "ask mara about a table" "walk to school brae with beth" "go to school brae" "go to bracken bothy" "visit the bothy table with mara" "set out the notebook with beth" "check the closed notebook with ewan" "open the selected page with beth" "check the offered view with ewan" "discuss the offered line with beth" "choose to copy the line with beth" "copy the upper line with beth" "give ewan the line copy with beth" "finish with the line copy with ewan") "wait-end" #("ask beth about the notebook" "ask ewan about helping" "ask mara about a table" "walk to school brae with beth" "go to school brae" "go to bracken bothy" "visit the bothy table with mara" "set out the notebook with beth" "check the closed notebook with ewan" "open the selected page with beth" "check the offered view with ewan" "discuss the offered line with beth" "choose to wait before copying with beth" "close the notebook to wait with beth" "agree to wait with ewan" "finish waiting to copy with beth")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
