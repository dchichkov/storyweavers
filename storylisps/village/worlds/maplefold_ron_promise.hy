"Ron checks who made a drawing before adding a name."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) ron (v.fact "ron-ford") erin (v.fact "erin-muir") tom (v.fact "tom-soto") bag (v.fact "ron-ford-cloth-bag") home (v.one ron.id "home") road (v.one home.id "street") maple (v.fact "maple-drive") table "ron-picture-table" drawing "ron-tree-picture" wrong "ron-wrong-name-label" cover "ron-cover-label" first-note "ron-unknown-note" second-note "ron-checked-note" clue "ron-corner-mark" holder "ron-picture-holder")
(assert (in erin.id (ron.targets "neighbor")))
(assert (in tom.id (ron.targets "neighbor")))
(assert (= (bag.one "owner") ron.id))
(assert (in maple.id (road.targets "joins")))
(setv entry-room road.id anchor-facts #("ron-ford" "erin-muir" "tom-soto" "ron-ford-cloth-bag" home.id road.id "maple-drive"))
(defn result [w] (cond (in "wait-end" w.story) "Ron covered the unconfirmed name and recorded that the maker is not yet known. The drawing stays on Red Sill for a later check." (in "checked-end" w.story) "Erin identified her tree drawing and agreed to have her name beside it. Ron replaced his wrong label after asking her." True "Ron has not yet settled the name beside the drawing."))
(defn evidence [w] (cond (in "heard-erin" w.story) "Erin recognized the corner mark on her drawing and said she made it. She chose whether her name could be shown." (in "compared" w.story) "Tom saw Erin drawing but did not see the finished page; Ron's name label is only a guess." True "Ron and Tom have not yet compared what they saw."))
(setv story-type (connected-story "The Name Beside the Tree" road.id
 "Ron wants to display a tree drawing on Red Sill. He wrote Tom's name on a separate label because he thought Tom made it. Tom remembers seeing Erin draw a tree but did not see the finished page. Ron can leave the maker unknown until later, or take the page to Erin and ask her to identify it and decide about a name."
 "Separate what the neighbors saw from a guess, then leave the drawing with an honest label."
 {"wait-end" #("maker-unknown" "The maker is left unknown for now.") "checked-end" #("maker-checked" "Erin identified her drawing and chose a label.")}
 #((Beat "heard" "ask-picture" ron.id
 "On Red Sill, Ron sets a tree drawing in a small holder. A separate label says Tom made it. Tom looks at the page and says, 'I did not draw that. I saw Erin drawing a tree, but I did not see her finished page.' Ron says he wrote the label from a guess and will not leave the guess as a fact."
 "Tom said the name was wrong; Ron admitted it was a guess." :reveal #(#(table road.id) #(holder table) #(drawing holder) #(wrong holder) #(clue drawing)) :pattern "ask ?thing about the tree")
 (Beat "heard-tom" "ask-tom" tom.id
 "Tom points to a small mark in one corner of the page. 'I saw Erin work on a tree, but I did not see that corner,' he says. Ron agrees the mark might help Erin identify the page, but it does not tell them by itself who made it. Tom asks Ron not to write another name without asking."
 "Tom saw Erin drawing but cannot identify this finished page." :after #("heard") :pattern "ask ?thing what he saw")
 (Beat "compared" "compare-account" ron.id
 "Ron says he saw the page on the table and assumed Tom had made it. Tom repeats that he saw Erin drawing but did not see the finished page. Their accounts do not establish the maker. Ron takes his own bag from beside the table in case the group decides to carry the page to Erin."
 "The two accounts leave the maker unconfirmed." :after #("heard-tom") :pattern "compare what they saw with ?thing")
 (Beat "hear-choice" "ask-options" tom.id
 "Tom says Ron can cover the wrong name and write that the maker is not yet known. Or Ron can carry the page to Erin on Maple Drive and ask if she made it. If Erin recognizes it, Ron must still ask whether she wants her name shown. The page belongs in its holder until Ron chooses a plan."
 "Ron can preserve uncertainty or ask Erin directly." :after #("compared") :pattern "ask ?thing about the two plans")
 (Beat "wait-choice" "cover-name" ron.id
 "Ron puts a clean cover over his wrong Tom label. He writes 'maker not yet known' on it and leaves the tree drawing visible. Tom checks that the cover does not claim Erin made it. Ron says he will ask later, rather than guess another name now."
 "Ron covered the guessed name with an unknown label." :after #("hear-choice") :group "plan" :reveal #(#(cover wrong)) :pattern "cover the guessed name with ?thing")
 (Beat "wait-record" "record-wait" tom.id
 "Tom writes a separate note: he saw Erin drawing a tree, but did not see the finished page. Ron reads it and adds that his own label was a guess. They set the note on the table, apart from the drawing, for whoever asks about the missing name."
 "The note records what Tom saw and what remains unknown." :after #("wait-choice") :reveal #(#(first-note table)) :pattern "record the uncertain account with ?thing")
 (Beat "wait-end" "finish-wait" ron.id
 "The tree remains in the holder on Red Sill with 'maker not yet known' covering the wrong name. The separate note says Tom saw Erin drawing but cannot identify the page. Ron keeps his bag; neither neighbor claims that Erin made this drawing until she can be asked."
 "The drawing stays with an honest unknown label." :after #("wait-record") :pattern "finish the unknown label with ?thing")
 (Beat "ask-choice" "take-picture" ron.id
 "Ron removes the drawing from the holder and places it carefully in his own cloth bag. He covers the wrong label with a note saying the maker is not yet known. Tom says he will stay on Red Sill while Ron asks Erin; seeing the corner mark may help her, but her answer must come from her."
 "Ron carries the drawing to ask Erin." :after #("hear-choice") :group "plan" :reveal #(#(drawing bag.id) #(cover wrong)) :pattern "pack the drawing for erin with ?thing")
 (Beat "walk-erin" "walk-erin" ron.id
 "Ron walks from Red Sill to Maple Drive with the page in his bag. Erin is there and agrees to look at it. Ron says Tom saw her drawing a tree but could not identify the page, so he has come to ask rather than add her name by guess."
 "Ron brought the page to Erin on Maple Drive." :after #("ask-choice") :reveal #(#(ron.id maple.id) #(erin.id maple.id)) :pattern "walk to erin with ?thing")
 (Beat "heard-erin" "ask-erin" erin.id
 "Erin looks at the tree and the small mark in its corner. 'I made this page,' she says. 'I put that mark there when I finished.' Ron asks whether her name may be shown beside it. Erin says yes, on a separate label, and asks him not to write on the drawing itself."
 "Erin identified the page and agreed to a separate name label." :after #("walk-erin") :pattern "ask ?thing about the drawing")
 (Beat "write-name" "write-name" ron.id
 "Ron writes Erin's name on a separate label and shows it to her. Erin checks the name and says it is right. The drawing remains in Ron's bag, untouched by the writing. Ron will return it to the holder on Red Sill with this label, not the old guess."
 "Erin checked her separate name label." :after #("heard-erin") :reveal #(#(second-note ron.id)) :pattern "write the checked name with ?thing")
 (Beat "return-page" "return-page" ron.id
 "Ron walks back to Red Sill with Erin's drawing and the checked label. Erin stays on Maple Drive. Ron says he will put the page in its holder and leave his old guess out of view. Tom is still at the table and can hear what Erin said."
 "Ron returned with the drawing and Erin's checked label." :after #("write-name") :reveal #(#(ron.id road.id)) :pattern "return with the drawing with ?thing")
 (Beat "checked-end" "finish-checked" ron.id
 "Ron puts the tree drawing back in its holder with Erin's checked label beside it. He puts the old Tom label into his own bag. Tom reads the new name and hears that Erin agreed to this separate label. Ron says the corner helped Erin recognize her work; it was not proof by itself."
 "Erin's drawing is shown with her agreed name label." :after #("return-page") :reveal #(#(drawing holder) #(second-note holder) #(wrong bag.id)) :pattern "finish the checked label with ?thing")
 (Beat "detail-tom" "detail-tom" tom.id "Tom says he saw Erin begin a tree drawing but did not stay until she finished. He cannot say that this is the same page. He would be glad to hear Erin identify it, but his own memory is not a name label. Ron agrees to leave that distinction clear." "They discussed tom." :after #("hear-choice") :pattern "ask ?thing about seeing erin")
 (Beat "detail-guess" "detail-guess" ron.id "Ron says he wrote Tom's name because Tom was nearby when he found the page. Tom says being nearby does not mean he made it. Ron agrees, and says he can cover the label rather than write another guess. The drawing is not marked by the separate label." "They discussed guess." :after #("hear-choice") :pattern "ask ?thing about the guessed name")
 (Beat "detail-mark" "detail-mark" tom.id "Tom points out a small mark in the corner. It may help someone recognize the page, but Tom does not know who made it. Ron says a mark can be a useful thing to ask about without becoming proof by itself. They leave the page in the holder while they talk." "They discussed mark." :after #("hear-choice") :pattern "ask ?thing about the corner mark")
 (Beat "detail-unknown" "detail-unknown" ron.id "Ron says he can cover the old label with 'maker not yet known' and leave a note of what Tom actually saw. That means the drawing can remain in the holder without assigning credit to the wrong person. He can still ask Erin later; today's note will not pretend that he already did." "They discussed unknown." :after #("hear-choice") :pattern "ask ?thing about leaving it unknown")
 (Beat "detail-visit" "detail-visit" tom.id "Tom says Erin can look at the actual drawing on Maple Drive. If she recognizes it, Ron can ask about the corner and listen to her answer. Tom cannot promise what she will say. Ron says he will also ask before placing her name beside a drawing in public." "They discussed visit." :after #("hear-choice") :pattern "ask ?thing about asking erin")
 (Beat "detail-display" "detail-display" ron.id "Ron shows the small holder on the public side of Red Sill. The drawing and name label are separate pieces. He can remove the drawing without writing on it, and he can cover or remove the wrong label. Tom says a clear unknown label is better than leaving his name there." "They discussed display." :after #("hear-choice") :pattern "ask ?thing about the holder")
 (Beat "detail-bag" "detail-bag" ron.id "Ron owns the cloth bag beside the table. If he goes to Erin, he can carry the page inside it and keep the old label behind. If he stays, the bag is not needed for the drawing. He will not give the bag or page to someone else without both people agreeing." "They discussed bag." :after #("hear-choice") :pattern "ask ?thing about his bag")
 (Beat "detail-memory" "detail-memory" tom.id "Tom remembers seeing Erin draw a tree, but he did not watch her finish or see the corner. He is sure only about what he observed. Ron says a possible match is a reason to ask Erin, not a reason to put her name on the public label. Tom agrees." "They discussed memory." :after #("hear-choice") :pattern "ask ?thing about remembering")
 (Beat "detail-permission" "detail-permission" ron.id "Ron says making a picture and agreeing to have a name shown are two separate questions. If Erin recognizes the page, he will ask her about the label too. If she cannot be asked today, he can record that the maker is not yet known. Tom says that is a fair wait." "They discussed permission." :after #("hear-choice") :pattern "ask ?thing about showing a name")
 (Beat "detail-table" "detail-table" tom.id "Tom says the note can stay on the table near the holder, while the unknown label is on the holder itself. Someone looking at the picture can see that the name is not known; someone asking why can read the separate account. The note is not a new claim that Erin made it." "They discussed table." :after #("hear-choice") :pattern "ask ?thing about the table")
 (Beat "detail-road" "detail-road" ron.id "Ron points from Red Sill toward Maple Drive. Erin can be asked there if she is willing to look. The page needs to travel with him and then return if it is to go back in the holder. Tom can remain on Red Sill and look after the old label while Ron is away." "They discussed road." :after #("hear-choice") :pattern "ask ?thing about the road")
 (Beat "detail-later" "detail-later" tom.id "Tom says leaving the maker unknown today does not stop Ron asking later. The note can preserve the limited account until then. Ron says the choice saves a walk now but leaves the question open. Tom says that is a real difference from taking the page to Erin." "They discussed later." :after #("hear-choice") :pattern "ask ?thing about another day")
 ) :rooms [road.id maple.id] :cast {ron.id road.id tom.id road.id erin.id maple.id}
 :props {bag.id ron.id table None drawing None wrong None cover None first-note None second-note None clue None holder None}
 :local {table (Entity "feature" "the picture table" #("table") "A table on Red Sill for the picture holder and a note.") holder (Entity "feature" "the picture holder" #("holder") "A holder for the drawing and its separate label.") drawing (Entity "feature" "the tree drawing" #("drawing") "A tree drawing with a small mark in one corner.") wrong (Entity "feature" "the guessed Tom label" #("tom label" "old label") "A separate label on which Ron guessed Tom's name.") cover (Entity "item" "the unknown maker cover" #("unknown cover" "cover") "The cover says the maker is not yet known.") clue (Entity "item" "the corner mark" #("corner mark") "A small mark in a corner of the drawing.") first-note (Entity "item" "the uncertain account" #("account note") "Tom saw Erin drawing a tree but did not see this finished page.") second-note (Entity "item" "Erin's checked name label" #("name label") "Erin checked her name and agreed to its separate display.")}
 :fixtures [bag.id table holder drawing wrong cover clue first-note second-note] :open-holders {table "on" holder "on" drawing "on" wrong "on" bag.id "in"} :aliases {ron.id #("ron") erin.id #("erin") tom.id #("tom")}
 :answers {"what happened to the name" result "what did the neighbors see" evidence "where is the drawing" (fn [w] (at-item w drawing)) "where is the old label" (fn [w] (at-item w wrong)) "where is the checked name" (fn [w] (at-item w second-note))} :village v))
(defclass RonPicture [story-type]
 (defn description [self item]
  (cond (and (= item wrong) (= (.get self.positions wrong) bag.id))
        "Ron's old guessed label is in his bag, away from the displayed drawing."
        (and (= item wrong) (= (.get self.positions cover) wrong))
        "Ron's guessed Tom label is covered by a separate unknown-maker label."
        True (.description (super) item))))
(setv story-type RonPicture)
(setv walkthroughs {"wait-end" #("ask ron about the tree" "ask tom what he saw" "compare what they saw with ron" "ask tom about the two plans" "cover the guessed name with ron" "record the uncertain account with tom" "finish the unknown label with ron") "checked-end" #("ask ron about the tree" "ask tom what he saw" "compare what they saw with ron" "ask tom about the two plans" "pack the drawing for erin with ron" "walk to erin with ron" "go to maple drive" "ask erin about the drawing" "write the checked name with ron" "return with the drawing with ron" "go to red sill" "finish the checked label with ron")})
(setv optional-walkthroughs {"wait-end" #("ask ron about the tree" "ask tom what he saw" "compare what they saw with ron" "ask tom about the two plans" "ask tom about seeing erin" "ask ron about the guessed name" "ask tom about the corner mark" "ask ron about leaving it unknown" "ask tom about asking erin" "ask ron about the holder" "ask ron about his bag" "ask tom about remembering" "ask ron about showing a name" "ask tom about the table" "ask ron about the road" "ask tom about another day" "cover the guessed name with ron" "record the uncertain account with tom" "finish the unknown label with ron")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
