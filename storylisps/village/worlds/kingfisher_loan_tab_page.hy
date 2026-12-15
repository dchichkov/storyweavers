"Niall's actual loan tab helps Sue find a place in a separate practice booklet."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) tab (v.fact "kingfisher-museum-store-loan-drawer-index-tab") drawer (v.fact "kingfisher-museum-store-loan-drawer") store (v.one drawer.id "building") road (v.one store.id "street") niall (v.fact "niall-price") sue (v.fact "sue-hale") zora (v.fact "zora-fay"))
(assert (= (tab.one "owner") store.id))
(assert (= (tab.one "kept-at") drawer.id))
(assert (tab.allowed? "shift" niall.id))
(assert (tab.allowed? "take" niall.id))
(assert (not (tab.allowed? "take" sue.id)))
(assert (store.allowed? "manage" niall.id))
(assert (= (get store.fields "access") "staff"))
(assert (= (get drawer.fields "access") "staff"))
(assert (in sue.id (niall.targets "neighbor")))
(assert (in zora.id (niall.targets "neighbor")))
(setv entry-room road.id anchor-facts #("kingfisher-museum-store-loan-drawer-index-tab" "kingfisher-museum-store-loan-drawer" "kingfisher-museum-store" "leat-road" "niall-price" "sue-hale" "zora-fay"))
(setv table "loan-page-table" book "loan-page-booklet" cover "loan-page-cover" hidden "loan-page-hidden" picture "loan-page-picture" open-place "loan-page-open-place" rest "loan-page-tab-rest" stand "loan-page-reading-stand" corner "loan-page-folded-corner" note "loan-page-note")
(defn picture-answer [w] (cond (in "close-after-test" w.story) "The booklet is closed again after the tab led Sue back to the round picture." (in "test-tab" w.story) "Sue reopened the booklet at the tab and the same round picture is visible." (in "close-book" w.story) "The practice booklet is closed; its picture cannot be seen through the cover." (in "open-book" w.story) "The practice booklet is open to a small round picture." (in "prepare" w.story) "The practice booklet is closed; nobody has shown its picture." True "Sue has not yet set out the practice booklet."))
(defn memory-answer [w] (cond (in "close-after-test" w.story) "Zora saw the round picture again when Sue opened at the tab. She remembers it after the booklet closed." (in "test-tab" w.story) "Zora sees the same round picture again on the page Sue opened at the tab." (in "close-book" w.story) "Zora saw the round picture while Sue held the booklet open. She remembers it, but cannot see it through the closed cover." (in "observe" w.story) "Zora saw the round picture, which remains visible in the open booklet." True "Zora has not yet reported seeing the picture."))
(defn plan-answer [w] (cond (in "set-local" w.story) "Sue chose her own folded corner; it marks the closed booklet and Niall returned the original tab to the staff drawer." (in "set-tab" w.story) "Sue chose the red tab for this supervised reading; it marks her closed booklet at the public stand." (in "choose-local" w.story) "Sue chose her own folded corner; the tab remains on the booklet until Niall returns it." (in "choose-tab" w.story) "Sue chose the red tab; the booklet remains on the table until Niall moves it to the stand." True "Sue has not yet chosen how to mark the place."))
(setv story-type (connected-story "The Page Sue Wants Again" road.id
 "Sue has a small practice booklet and wants to find one page again without leaving its picture open. Niall manages the staff Kingfisher Museum Store and offers to test its Loan Drawer index tab at a public table. Zora watches what is actually visible. Sue can keep the tab for one supervised reading or use her own folded corner while Niall returns the tab."
 "Show the page, close it, test the tab, and carry out Sue's choice."
 {"finish-tab" #("place-with-tab" "The closed booklet waits at the public stand with the museum tab marking its page.") "finish-local" #("place-with-corner" "Sue's own folded corner marks the closed booklet and the museum tab is back at its drawer.")}
 #((Beat "ask" "ask-page" niall.id
 "On Leat Road, Sue says she wants to close a small practice booklet and still find one page again. Zora offers to check whether a mark helps without guessing what is hidden inside. Niall manages the staff Museum Store and says its Loan Drawer has an index tab. He can bring it outside for one supervised test without inviting the neighbors into the staff room."
 "Niall offered a supervised public test of the drawer tab." :pattern "ask ?thing about finding a page")
 (Beat "prepare" "prepare-booklet" niall.id
 "Niall goes into the staff store and brings out the actual red Loan Drawer index tab. He sets it at a rest on a public table. Sue puts her separate practice booklet beside it, closed. Zora cannot see the picture inside yet. Niall says the museum owns the tab and he will handle it; a visitor cannot take it simply because the table is public."
 "The closed practice booklet and the actual museum tab are at the table." :after #("ask") :pattern "prepare the page test with ?thing" :reveal #(#(table road.id) #(rest table) #(tab.id rest) #(book table) #(cover book) #(hidden cover) #(picture hidden) #(open-place table) #(stand table)))
 (Beat "ask-show" "ask-show" sue.id
 "Sue says Zora may look at the practice page before they close it. ‘Please wait for me to open it,’ she says. Zora agrees not to guess or move the booklet. Niall says this is Sue's own practice booklet, not a record removed from the museum drawer. The actual museum tab is separate and remains at its rest."
 "Sue agreed to show Zora one practice page." :after #("prepare") :pattern "agree to show the page with ?thing")
 (Beat "open-book" "open-book" sue.id
 "Sue opens her booklet to a practice page and lays it at the open place. A small round picture is visible. Zora can look, but has not yet said what she saw. The red museum tab remains at its separate rest, and no one has put it into the page."
 "Sue opened the practice booklet and showed its picture." :after #("ask-show") :pattern "open the practice booklet with ?thing" :reveal #(#(book open-place) #(picture book)))
 (Beat "observe" "observe-page" zora.id
 "Zora looks at the open page. ‘I can see one small round picture,’ she says. Sue agrees that is the page she wants to find again. Niall asks Zora to remember what she actually saw, while distinguishing that memory from a view through a closed cover. The museum tab has not yet been fitted."
 "Zora saw the round picture while the booklet was open." :after #("open-book") :pattern "ask ?thing what is on the page")
 (Beat "close-book" "close-book" sue.id
 "Sue closes the practice booklet, covering its picture. Zora says she remembers the round picture but cannot see it through the closed cover. Sue wants a way to find the same page again without leaving the picture on view. The tab is still at Niall's rest, and no place has yet been marked."
 "The booklet is closed and Zora remembers the earlier picture." :after #("observe") :pattern "close the practice booklet with ?thing" :reveal #(#(book table) #(picture hidden)))
 (Beat "fit-tab" "fit-tab" niall.id
 "With Sue's agreement, Niall slips the actual red museum tab at the edge of the closed booklet where the chosen page lies. The tab remains partly visible outside the cover. Sue can see where to open, but Zora cannot see the picture through the closed paper. Niall keeps responsibility for the tab and says the drawer index itself has not been changed."
 "Niall fitted the actual red tab to the closed practice booklet." :after #("close-book") :pattern "fit the museum tab with ?thing" :reveal #(#(tab.id book)))
 (Beat "test-tab" "test-tab" sue.id
 "Sue opens the booklet at the visible red tab. The same small round picture is there, and Zora checks it against what she saw earlier. Niall says this test shows the tab returned them to this page; it does not copy a museum loan record. They leave the page open for a moment so everyone can inspect the actual result."
 "Sue opened at the tab and found the same picture." :after #("fit-tab") :pattern "check the marked page with ?thing" :reveal #(#(book open-place) #(picture book)))
 (Beat "close-after-test" "close-after-test" sue.id
 "Sue closes the booklet again with the tab at the tested page. The picture is hidden once more. Zora remembers seeing it on both open looks, but cannot see it through the cover. The actual red tab remains at the booklet, ready for Sue's decision."
 "The tested page is closed again with the tab in place." :after #("test-tab") :pattern "close the marked page with ?thing" :reveal #(#(book table) #(picture hidden)))
 (Beat "offer" "offer-choices" niall.id
 "Niall offers to keep the museum tab on Sue's booklet for one supervised reading at the public stand. Sue also suggests making a small folded corner on her own paper, so Niall can return the tab to the staff drawer now. Zora says either way can mark a place without leaving the picture open. Sue asks for a moment to choose."
 "Sue may choose the museum tab or her own folded corner." :after #("close-after-test") :pattern "ask ?thing about the page plans")
 (Beat "choose-tab" "choose-tab" sue.id
 "Sue chooses the museum tab for this short reading. ‘I can see the red edge clearly,’ she says. Niall agrees to supervise it at the public stand. For now the closed booklet and tab remain on the table; choosing the plan has not yet moved the booklet. The covered picture stays hidden."
 "Sue chose the tab; the booklet has not yet moved to the stand." :after #("offer") :group "plan" :pattern "choose the museum tab with ?thing")
 (Beat "set-tab" "set-tab" niall.id
 "Niall moves Sue's closed booklet to the public reading stand, with the actual museum tab still marking the chosen page. Sue can see the red edge without opening the booklet. The picture remains covered. Niall keeps responsibility for the tab during this one supervised reading and will return it to the drawer afterward."
 "The closed booklet and tab are at the public reading stand." :after #("choose-tab") :pattern "set the tab reading with ?thing" :reveal #(#(book stand)))
 (Beat "finish-tab" "finish-tab" zora.id
 "Zora points to the red tab on Sue's closed booklet. She remembers the round picture she saw, but cannot see it through the cover now. Sue says she can find her place for the supervised reading. Niall remains with the store's tab; it has not been given to Sue or carried away."
 "The museum tab marks the closed booklet for Sue's supervised reading." :after #("set-tab") :pattern "finish the tab reading with ?thing")
 (Beat "choose-local" "choose-local" sue.id
 "Sue chooses a small folded corner of her own paper. ‘I can keep that mark after Niall puts the museum tab away,’ she says. Niall agrees to return the tab to its staff drawer. The tab is still on the booklet and the paper is not yet folded; the decision has not done either action."
 "Sue chose the folded corner; the tab has not yet been returned." :after #("offer") :group "plan" :pattern "choose the paper corner with ?thing")
 (Beat "set-local" "set-local" niall.id
 "Sue makes a small folded corner on her own closed booklet at the chosen place. Niall removes the actual museum tab and carries it back to the staff Loan Drawer, then returns outside. Sue puts the booklet at the public stand. Zora can see the paper corner but not the picture under the cover. The original museum index is not changed."
 "Sue's folded corner marks the booklet and the museum tab is back inside." :after #("choose-local") :pattern "set the paper corner with ?thing" :reveal #(#(corner book) #(tab.id drawer.id) #(book stand)))
 (Beat "finish-local" "finish-local" zora.id
 "Zora points to Sue's folded corner on the closed booklet. She remembers the round picture she saw during the open check, but cannot see it now. Sue can keep her own paper mark. Niall has returned the actual museum tab to its staff drawer; no visitor has taken it."
 "Sue's own paper corner marks the closed booklet." :after #("set-local") :pattern "finish the paper corner with ?thing")
 (Beat "detail-store" "detail-store" niall.id
 "Niall manages the staff Kingfisher Museum Store and its staff Loan Drawer. The small red index tab belongs to the store and normally stays at that drawer. Niall may take or shift it; Sue, Zora and a visitor cannot simply take it. He brought it to the public table for a supervised test. The staff store remains closed to visitors."
 "Niall explained the staff boundary and the tab." :after #("prepare") :pattern "ask ?thing about the loan drawer")
 (Beat "detail-memory" "detail-memory" zora.id
 "Zora says she saw one small round picture while Sue had the booklet open. After Sue closed it, she could remember that view but could not see the picture through the cover. The red tab showed where to open while it was on the booklet; it did not make the picture visible through the cover or tell her anything about a museum loan. Her report concerns Sue's practice page."
 "Zora distinguished her earlier view from the closed booklet." :after #("close-book") :pattern "ask ?thing what she remembers")
 (Beat "detail-book" "detail-book" sue.id
 "Sue says the booklet is her own separate practice paper, not a record from the museum. She chose to show Zora one page and then closed it. A mark at the edge can help her return to that page without leaving the picture open. Niall's red tab belongs to the store even when he places it on Sue's paper for this short check."
 "Sue described her practice booklet." :after #("close-book") :pattern "ask ?thing about the booklet")
 (Beat "detail-tab" "detail-tab" niall.id
 "Niall says the small red tab belongs at the Loan Drawer at the museum and he may shift it. He fitted the actual tab to Sue's separate booklet for a supervised check; he did not move or change any museum loan records. The visible red edge marked where Sue opened during their test. Niall remains responsible for the tab even when the booklet is at the public stand."
 "Niall described the limited tab test." :after #("fit-tab") :pattern "ask ?thing about the red tab")
 (Beat "detail-choice" "detail-choice" sue.id
 "Sue compares the plans. The red tab gives her a visible mark while Niall watches the one reading. Her own folded corner can stay with her paper while Niall returns the tab. Neither requires leaving the picture exposed. Sue wanted to see the actual tab on her booklet before deciding whether she needed it for the next part."
 "Sue compared the two page marks." :after #("offer") :pattern "ask ?thing about choosing a page mark")
 (Beat "detail-corner" "detail-corner" sue.id
 "Sue says she can fold a small corner of her own paper at the chosen page if she wants a mark that stays with her booklet. It is a separate action from choosing that plan; the decision alone does not fold the paper. She would rather make the fold herself than ask Niall to change her booklet. The museum tab can then go back to its drawer."
 "Sue described her own paper corner." :after #("offer") :pattern "ask ?thing about the paper corner")
 (Beat "detail-check" "detail-check" zora.id
 "Zora says Sue opened at the red tab and found the same round picture. Sue then closed the booklet again, hiding the picture. She remembers seeing the picture earlier while the page was open. The group did not test every kind of booklet or establish anything about the order of the museum loan records."
 "Zora described the page-mark check." :after #("close-after-test") :pattern "ask ?thing about the page check")
 (Beat "detail-cover" "detail-cover" sue.id
 "Sue says the cover hides the practice picture when the booklet is closed. She invited Zora to look while it was open, then closed it before trying a place mark. Zora may remember what she saw; that does not make the covered picture visible. The booklet and the tab have different owners and can be handled under different promises."
 "Sue described the booklet cover." :after #("close-book") :pattern "ask ?thing about the booklet cover")
 (Beat "detail-stand" "detail-stand" niall.id
 "Niall points to the public reading stand. Sue can put her closed booklet there for the one reading, whether it is marked by her corner or the museum tab. The stand is outside on Leat Road, not inside the staff store. The place where the booklet rests does not by itself change who owns the booklet or the tab."
 "Niall described the public stand." :after #("offer") :pattern "ask ?thing about the reading stand")
 (Beat "detail-permission" "detail-permission" zora.id
 "Zora says Sue agreed to one look at the practice page and Niall agreed to a supervised test of the museum tab. Neither agreement lets a visitor take the tab or turn Sue's covered page without asking. Zora can help by reporting what she actually saw, including what became hidden again when Sue closed the booklet."
 "Zora described the two promises." :after #("test-tab") :pattern "ask ?thing about the page permission")
 ) :rooms [road.id store.id] :closed [store.id] :cast {niall.id road.id sue.id road.id zora.id road.id}
 :props {drawer.id store.id tab.id drawer.id table None book None cover None hidden None picture None open-place None rest None stand None corner None note None}
 :local {drawer.id (Entity "feature" "the staff Loan Drawer" #("loan drawer" "drawer") "The staff loan drawer inside the museum store.") table (Entity "feature" "the public page table" #("page table" "table") "A public table on Leat Road.") book (Entity "feature" "Sue's practice booklet" #("practice booklet" "booklet") "Sue's separate practice booklet.") cover (Entity "feature" "the booklet cover" #("booklet cover" "cover") "The cover of Sue's practice booklet.") hidden (Entity "feature" "the covered page place" #("covered page place") "The inside of the closed booklet.") picture (Entity "feature" "the practice picture" #("practice picture" "picture") "A small round picture on Sue's practice page.") open-place (Entity "feature" "the open page place" #("open page place") "A place on the table for the open booklet.") rest (Entity "feature" "the tab rest" #("tab rest" "rest") "A public rest for the museum tab during the check.") stand (Entity "feature" "the public reading stand" #("reading stand" "stand") "A place on the table for Sue's closed booklet.") corner (Entity "feature" "the folded paper corner" #("paper corner" "corner") "Sue's folded corner at the chosen page.") note (Entity "feature" "the page note" #("page note") "A separate note about the page practice.")}
 :fixtures [drawer.id tab.id table book cover hidden picture open-place rest stand corner note] :open-holders {table "on" book "on" open-place "on" rest "on" stand "on"} :aliases {tab.id #("museum tab" "red tab") niall.id #("niall") sue.id #("sue") zora.id #("zora")}
 :answers {"what can zora see" picture-answer "what does zora remember" memory-answer "what did sue choose" plan-answer "where is the museum tab" (fn [w] (at-item w tab.id)) "where is the practice booklet" (fn [w] (at-item w book))} :village v))
(defclass LoanTabPage [story-type]
 (defn here? [self id] (cond (and (= id picture) (= (.get self.positions picture) hidden)) False (and (= id hidden) (= (.get self.positions picture) book)) False True (.here? (super) id)))
 (defn description [self id] (cond (and (= id book) (in "close-after-test" self.story)) "Sue's practice booklet is closed again; its picture is covered." (and (= id book) (in "test-tab" self.story)) "Sue's practice booklet is open at the tab, showing its round picture." (and (= id book) (in "close-book" self.story)) "Sue's practice booklet is closed; its picture is covered." (and (= id book) (in "open-book" self.story)) "Sue's practice booklet is open to a small round picture." (and (= id book) (in "prepare" self.story)) "Sue's practice booklet is closed; its picture is covered." True (.description (super) id))))
(setv story-type LoanTabPage)
(setv common #("ask niall about finding a page" "prepare the page test with niall" "agree to show the page with sue" "open the practice booklet with sue" "ask zora what is on the page" "close the practice booklet with sue" "fit the museum tab with niall" "check the marked page with sue" "close the marked page with sue" "ask niall about the page plans"))
(setv walkthroughs {"finish-tab" (+ common #("choose the museum tab with sue" "set the tab reading with niall" "finish the tab reading with zora")) "finish-local" (+ common #("choose the paper corner with sue" "set the paper corner with niall" "finish the paper corner with zora"))})
(setv optional-walkthroughs {"finish-tab" (+ common #("ask niall about the loan drawer" "ask zora what she remembers" "ask sue about the booklet" "ask niall about the red tab" "ask sue about choosing a page mark" "ask sue about the paper corner" "ask zora about the page check" "ask sue about the booklet cover" "ask niall about the reading stand" "ask zora about the page permission" "choose the museum tab with sue" "set the tab reading with niall" "finish the tab reading with zora"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
