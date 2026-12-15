"Kiran chooses how to show one drawing from home."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) home (v.fact "gorsewell-23-well-steps") usha (v.fact "usha-patel") kiran (v.fact "kiran-patel") eva (v.fact "eva-piper") book (v.fact "kiran-patel-notebook") road (v.one home.id "street") table "home-picture-table" page "home-selected-page" copy "home-separate-copy" outside "home-outside-table" note "home-picture-note" closed "home-book-closed-card" marker "home-tree-marker")
(assert (= (get home.fields "access") "family"))
(assert (= (usha.one "home") home.id))
(assert (= (kiran.one "home") home.id))
(assert (in usha.id (kiran.targets "parent")))
(assert (= (book.one "owner") kiran.id))
(assert (= (book.one "kept-at") home.id))
(assert (book.allowed? "lend" kiran.id))
(setv entry-room road.id anchor-facts #("gorsewell-23-well-steps" "usha-patel" "kiran-patel" "kiran-patel-notebook" "eva-piper" "well-steps"))
(defn outcome [w] (cond (in "inside-end" w.story) "Usha invited the visitor inside; Kiran showed one chosen notebook page at the home table and kept the notebook." (in "outside-end" w.story) "Kiran brought a separate copy outside; the notebook remained inside and no invitation to enter was given." True "Kiran has not yet chosen how to show the drawing."))
(defn permission [w] (cond (in "inside-choice" w.story) "Usha invited the visitor to the home table for Kiran's chosen page; Kiran did not offer the whole notebook." (in "outside-choice" w.story) "Kiran chose to bring a separate copy outside. Usha did not invite the visitor into the family home." True "Usha has not invited the visitor inside, and Kiran has not offered a notebook page."))
(setv story-type (connected-story "One Page, Two Places" road.id
 "Kiran wants Eva to see a drawing from their notebook at the family home on Well Steps. Usha can invite the visitor to the home table if Kiran chooses to show that page there. Kiran could instead make a separate copy and bring it outside. Usha chooses whether to invite visitors, and Kiran chooses what to show."
 "Ask both people, choose where Kiran shares the drawing, and follow the agreed limits."
 {"inside-end" #("page-shown-inside" "Kiran showed the chosen page at home.") "outside-end" #("copy-shown-outside" "Kiran showed a separate copy outside.")}
 #((Beat "heard" "ask-picture" kiran.id
 "On Well Steps, Kiran tells Eva they drew a tree in their notebook and would like to show her that one picture. Usha says the notebook is inside the family home. Kiran wants to keep the other pages private and asks how the group can look without opening more than the chosen page."
 "Kiran offered one drawing, not every notebook page." :reveal #(#(outside road.id) #(closed book.id)) :pattern "ask ?thing about the drawing")
 (Beat "heard-usha" "ask-home" usha.id
 "Usha says the home is for family and the visitor should not enter without an invitation. She can invite Eva and the visitor to the table if Kiran wants to show the page inside. Or Kiran can bring a separate copy outside, with the notebook staying in the home. Usha asks Kiran which they prefer."
 "Usha explained that an invitation and Kiran's page choice are separate." :after #("heard") :pattern "ask ?thing about the home")
 (Beat "heard-eva" "ask-eva" eva.id
 "Eva says she is happy to see the selected page inside if invited, or a separate copy outside. She will not turn through the notebook on her own. Kiran says a copy takes an extra step but lets the original stay closed inside. Usha says both plans work for her home."
 "Eva agreed to see only what Kiran chooses to show." :after #("heard-usha") :pattern "ask ?thing about seeing the picture")
 (Beat "make-marker" "make-marker" kiran.id
 "Kiran draws a small tree on a separate marker and shows it to Eva. 'This is how I will find the page I chose,' they say. Usha agrees that the marker does not invite anyone to open the notebook. Kiran keeps it and can use it themselves when finding the page."
 "Kiran made a marker for their chosen page." :after #("heard-eva") :reveal #(#(marker kiran.id)) :pattern "make a page marker with ?thing")
 (Beat "inside-choice" "choose-inside" kiran.id
 "Kiran chooses to show the original page at the home table. Usha invites Eva and you inside for that purpose and leads the way with Kiran. 'Please wait for Kiran to open the chosen page,' she says. Kiran agrees to show that page, not the rest of the notebook."
 "Usha invited the group in for Kiran's chosen page." :after #("heard-eva") :group "sharing" :reveal #(#(usha.id home.id) #(kiran.id home.id) #(eva.id home.id) #(table home.id)) :pattern "choose the home table with ?thing")
 (Beat "open-page" "open-page" kiran.id
 "At the home table, Kiran opens their notebook to the tree drawing and keeps the other pages together. Eva looks at the chosen page and points to the tree. Usha says the invitation is for this visit and this table; Eva does not turn another page."
 "Kiran showed one selected notebook page." :after #("inside-choice") :reveal #(#(page book.id)) :pattern "show the chosen page with ?thing")
 (Beat "inside-end" "finish-inside" kiran.id
 "Kiran closes the notebook and keeps it at home. Eva thanks them for showing the tree. Usha says the visitors can leave by the same door, and Kiran writes a note about showing the one page. The invitation did not give anyone permission to take the notebook or read other pages."
 "Kiran showed one page and kept the notebook at home." :after #("open-page") :reveal #(#(note table) #(page closed)) :pattern "finish the home showing with ?thing")
 (Beat "outside-choice" "choose-outside" kiran.id
 "Kiran chooses to make a separate copy for Eva outside. Usha agrees and says the visitor will wait on Well Steps. Kiran goes into their own home, draws a fresh tree on a separate sheet, and returns with it. The notebook remains inside, and no invitation to enter has been given."
 "Kiran brought a separate tree drawing outside." :after #("heard-eva") :group "sharing" :reveal #(#(copy kiran.id)) :pattern "choose the outside copy with ?thing")
 (Beat "show-copy" "show-copy" kiran.id
 "Kiran sets the separate tree drawing on the outside table for Eva to see. Eva points to the branches and thanks Kiran. The original notebook is still inside. Kiran says Eva may look at the copy here, but that does not give permission to take the notebook or its other pages."
 "Kiran showed the separate copy outside." :after #("outside-choice") :reveal #(#(copy outside)) :pattern "show the outside copy with ?thing")
 (Beat "outside-end" "finish-outside" kiran.id
 "Kiran takes back the separate copy after Eva has looked. Usha thanks the visitors for waiting outside, and Kiran writes a short note about the copy. Their notebook remains closed inside the family home. Making this copy took an extra step but left the original notebook out of the visit."
 "Kiran kept the copy and the notebook stayed inside." :after #("show-copy") :reveal #(#(copy kiran.id) #(note outside)) :pattern "finish the outside showing with ?thing")
 (Beat "detail-home" "detail-home" usha.id "Usha says the home on Well Steps is for family. She can invite a visitor to the table for a particular visit; she has not done that yet. If Kiran chooses an outside copy, the visitor can stay here. An invitation to the home would not itself give access to Kiran's notebook." "They discussed home." :after #("heard-eva") :pattern "ask ?thing about the family home")
 (Beat "detail-book" "detail-book" kiran.id "Kiran owns the notebook inside and may lend it. Today they want to show only the tree page, not offer the entire notebook. They can open the chosen page at the home table if Usha invites the group, or make a separate copy to carry outside." "They discussed book." :after #("heard-eva") :pattern "ask ?thing about the notebook")
 (Beat "detail-page" "detail-page" eva.id "Eva says Kiran offered the tree drawing. She will look at that page only if Kiran opens it, and will not turn to another page. Seeing one drawing does not mean she may take or read the notebook. Kiran says that is the kind of visit they want." "They discussed page." :after #("heard-eva") :pattern "ask ?thing about the chosen page")
 (Beat "detail-copy" "detail-copy" kiran.id "Kiran says they can make a new drawing of the tree on a separate sheet. The copy takes a little extra work but can be carried to the public side. The original notebook would remain inside and closed. Eva says she would be happy to look at the copy." "They discussed copy." :after #("heard-eva") :pattern "ask ?thing about a separate copy")
 (Beat "detail-invite" "detail-invite" usha.id "Usha says she can invite the visitors to the home table if Kiran wants the original shown there. The invitation is for this visit and does not let someone enter at any time. Kiran still decides which page to show and keeps the notebook." "They discussed invite." :after #("heard-eva") :pattern "ask ?thing about an invitation")
 (Beat "detail-outside" "detail-outside" eva.id "Eva says she can wait on Well Steps while Kiran makes a copy. She will not follow Kiran into the family home. Usha can talk with her outside. Once Kiran returns, the group can look at the separate sheet on the outside table." "They discussed outside." :after #("heard-eva") :pattern "ask ?thing about waiting outside")
 (Beat "detail-time" "detail-time" kiran.id "Kiran says copying the tree takes a little time, while opening the original page would be quicker. The copy lets them leave the notebook closed inside. Eva says she can wait if Kiran prefers that. Kiran wants to decide rather than have someone else choose for speed." "They discussed time." :after #("heard-eva") :pattern "ask ?thing about the extra work")
 (Beat "detail-other" "detail-other" usha.id "Usha says Kiran's other notebook pages are not part of this visit. Even if she invites visitors to the home table, Kiran decides what the notebook shows. Eva says she will keep her hands away from the pages and ask Kiran if she needs another look at the tree." "They discussed other." :after #("heard-eva") :pattern "ask ?thing about other pages")
 (Beat "detail-table" "detail-table" eva.id "Eva says Usha has offered a table inside if Kiran chooses that plan. There is also a separate small table outside for a copied drawing. The two tables are in different places; an outside showing does not require the visitor to enter the home." "They discussed table." :after #("heard-eva") :pattern "ask ?thing about the table")
 (Beat "detail-take" "detail-take" kiran.id "Kiran says they own the notebook and can lend it, but they are offering a look at one page today, not a loan. Eva agrees not to take it. In the copy plan Kiran can bring a different sheet outside and decide what to do with that sheet afterward." "They discussed take." :after #("heard-eva") :pattern "ask ?thing about taking the notebook")
 (Beat "detail-note" "detail-note" usha.id "Usha says Kiran can write a short note about what was shown and where. It should distinguish the original page from a separate copy. The note cannot give access to the home or another notebook page; those choices belong to the people who chose." "They discussed note." :after #("heard-eva") :pattern "ask ?thing about a note")
 (Beat "detail-choice" "detail-choice" eva.id "Eva says the home-table plan needs Usha's invitation and Kiran's choice of the original page. The outside plan needs Kiran to make a separate copy while everyone else waits outside. Both let Eva see a tree and leave the rest of the notebook private." "They discussed choice." :after #("heard-eva") :pattern "ask ?thing what each plan changes")
 ) :rooms [road.id home.id] :cast {usha.id road.id kiran.id road.id eva.id road.id}
 :props {book.id home.id table None page None copy None outside None note None closed None marker None}
 :local {marker (Entity "item" "Kiran's tree page marker" #("tree marker" "page marker") "A separate marker Kiran made for finding the chosen page.") table (Entity "feature" "the home table" #("home table") "A family table inside the home.") page (Entity "item" "Kiran's selected tree page" #("tree page") "The one notebook page Kiran chose to show.") copy (Entity "item" "Kiran's separate tree copy" #("tree copy" "copy") "A new drawing Kiran made on a separate sheet.") outside (Entity "feature" "the outside table" #("outside table") "A small table on Well Steps.") note (Entity "item" "the picture visit note" #("visit note" "note") "Kiran's note about what was shown.") closed (Entity "feature" "the closed page place" #("closed page place") "The selected page is no longer open for the visit.")}
 :fixtures [book.id table page copy outside note closed marker] :open-holders {table "on" book.id "in" outside "on"} :aliases {usha.id #("usha") kiran.id #("kiran") eva.id #("eva")}
 :answers {"how was the picture shown" outcome "what permission was given" permission "where is the notebook" (fn [w] (at-item w book.id)) "where is the tree copy" (fn [w] (at-item w copy)) "where is the selected page" (fn [w] (at-item w page))} :village v))
(defclass FamilyPicture [story-type]
 (defn before-travel [self room]
  (when (and (= room home.id) (in "inside-end" self.story))
   (raise (RuleError "Usha's invitation was for the visit that just ended.")))
  (when (and (= room home.id) (not (in "inside-choice" self.story)))
   (raise (RuleError "This is a family home. Usha has not invited you in for this visit.")))
  (.before-travel (super) room))
 (defn description [self item] (cond (and (= item book.id) (in "inside-end" self.story)) "Kiran closed their notebook after showing the chosen tree page." (and (= item book.id) (in "open-page" self.story)) "Kiran opened the notebook to the one tree page they chose to show." (and (= item note) (in "inside-end" self.story)) "Kiran wrote that the original page was shown at the home table." (and (= item note) (in "outside-end" self.story)) "Kiran wrote that a separate copy was shown outside." True (.description (super) item))))
(setv story-type FamilyPicture)
(setv walkthroughs {"inside-end" #("ask kiran about the drawing" "ask usha about the home" "ask eva about seeing the picture" "choose the home table with kiran" "go to 23 well steps" "show the chosen page with kiran" "finish the home showing with kiran") "outside-end" #("ask kiran about the drawing" "ask usha about the home" "ask eva about seeing the picture" "choose the outside copy with kiran" "show the outside copy with kiran" "finish the outside showing with kiran")})
(setv optional-walkthroughs {"outside-end" #("ask kiran about the drawing" "ask usha about the home" "ask eva about seeing the picture" "ask usha about the family home" "ask kiran about the notebook" "ask eva about the chosen page" "ask kiran about a separate copy" "ask usha about an invitation" "ask eva about waiting outside" "ask kiran about the extra work" "ask usha about other pages" "ask eva about the table" "ask kiran about taking the notebook" "ask usha about a note" "ask eva what each plan changes" "make a page marker with kiran" "choose the outside copy with kiran" "show the outside copy with kiran" "finish the outside showing with kiran")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
