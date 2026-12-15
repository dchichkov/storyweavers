"Four Projects and Five Pieces"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) shelf (v.fact "fernwick-school-annex-projects-shelf") school (v.one shelf.id "building") street (v.one school.id "street") hal (v.one school.id "stewards") mara (v.fact "mara-gill") lena (v.fact "lena-amin") slip (v.fact "fernwick-school-annex-projects-shelf-stock-slip") one "project-unit-one" two "project-unit-two" three "project-unit-three" four "project-unit-four" part-a "project-part-a" part-b "project-part-b" part-c "project-part-c" part-d "project-part-d" part-e "project-part-e" tray "project-outside-tray" note "project-count-note" loan "project-loan-note")
(assert (= "staff" (get school.fields "access") (get shelf.fields "access")))
(assert (school.allowed? "manage" hal.id))
(assert (in mara.id (school.targets "workers")))
(assert (= hal.id (lena.one "parent")))
(assert (= school.id (slip.one "owner")))
(assert (= shelf.id (get (v.initial-placement slip.id) 0)))
(assert (= 4 (get slip.fields "count")))
(assert (slip.allowed? "shift" hal.id))
(defn result-answer [w] (cond (in "finish-shelf" w.story) "Hal returned all four project items to the staff shelf; the two-part project stayed together." (in "finish-loan" w.story) "Hal lent Lena the two-part project for a matching lesson; the other three project items are on the staff shelf." True "Hal has not chosen where the four project items will go."))
(defn count-answer [w] (if (in "count-parts" w.story) "The four project items have five pieces in this check: one item has two pieces and each of the other three has one." "The project items and their pieces have not both been counted."))
(defn slip-answer [w] "The school stock slip records four items and stays at the staff Projects Shelf. A separate note explains whether one item is on loan.")
(setv story-type (connected-story "Four Projects and Five Pieces" street.id
 "Hal manages the staff Projects Shelf at Fernwick School Annex. Its stock slip records four items. Outside on Fern Road, Lena sees five pieces among four separate project items and thinks the slip must be wrong. Mara asks what the slip counts before they decide whether one two-piece project should go on loan for a lesson."
 "Count the project items and their pieces, then choose whether to keep all four at the shelf or lend one."
 {"finish-shelf" #("finish-shelf" "All four project items return to the staff shelf.") "finish-loan" #("finish-loan" "Lena borrows one two-piece project for a lesson; three remain at the shelf.")}
 #((Beat "ask-lena" "ask-lena" lena.id
   "Lena says she heard that the Projects Shelf stock slip says four, but she can see five separate pieces in the set Hal brought out. ‘One of those numbers must be wrong,’ she says. Hal asks her to count the project items and the pieces separately before deciding. The school and its shelf are for staff, so the group will stay outside."
   "Lena noticed five pieces and questioned the stock count of four." :pattern "ask ?thing about the count" :reveal #(#(tray street.id) #(one tray) #(two tray) #(three tray) #(four tray) #(part-a one) #(part-b one) #(part-c two) #(part-d three) #(part-e four) #(note street.id) #(loan street.id)))
   (Beat "ask-hal" "ask-hal" hal.id
   "Hal manages the staff School Annex and its Projects Shelf. The school stock slip at the shelf records four items; he leaves the slip inside. He has brought four separate project holders outside for this check. One holder contains two pieces, while each of the other three contains one. These are the four items he is checking today."
   "Hal brought out the four project items while keeping the stock slip inside." :pattern "ask ?thing about the projects" :after #("ask-lena"))
   (Beat "ask-mara" "ask-mara" mara.id
   "Mara works at the School Annex. She says an item can contain more than one loose piece. The stock slip says four items, not four individual pieces. Lena asks to open each holder rather than accept that as the answer; Hal agrees to supervise and keep each piece with its holder."
   "Mara distinguished the unit on the stock slip from individual pieces." :pattern "ask ?thing about the stock unit" :after #("ask-hal"))
   (Beat "check-slip" "check-slip" hal.id
   "Hal steps into the staff annex, checks the Projects Shelf stock slip, and returns outside. He reports that it reads four items. The slip stays at the staff shelf; Lena and the visitor do not enter the school to inspect it. Mara writes ‘four items’ on a separate outside note for the comparison."
   "Hal checked the four-item count on the staff slip and returned outside." :pattern "check the stock slip with ?thing" :after #("ask-mara"))
   (Beat "count-items" "count-items" lena.id
   "Lena points to the four holders on the outside tray, counting each holder once: one, two, three, four project items. Mara asks whether the loose pieces inside have been counted yet. Lena says no; four is the number of holders in this check. The stock slip also says four items."
   "Lena counted four project holders as four items." :pattern "count the project items with ?thing" :after #("check-slip"))
   (Beat "check-first" "check-first" lena.id
   "Lena opens the first holder with Hal beside her. Two separate pieces are inside: a base and a matching top. She places both beside that same holder, then puts them back together in it. Mara asks whether two pieces make two project holders. Lena says no: both pieces belong to this one holder."
   "Lena found two pieces belonging to the first project item." :pattern "check the first project with ?thing" :after #("count-items"))
   (Beat "check-others" "check-others" lena.id
   "Lena opens each of the other three holders in turn. Each contains one separate piece, which she returns to its own holder. Hal checks the holders stay apart. Lena says the three single-piece holders contribute three pieces, while the first has two. No piece has been added to or taken from the set."
   "Lena found one piece in each of the other three project items." :pattern "check the other projects with ?thing" :after #("check-first"))
   (Beat "count-parts" "count-parts" mara.id
   "Mara asks Lena to count the pieces: two in the first holder, then one in each of the other three, making five pieces. Lena counts the holders again and gets four. She says both results can be true because they answer different questions. Mara records ‘four project items; five pieces’ on the separate note."
   "The group checked four project items containing five pieces." :pattern "count the project pieces with ?thing" :after #("check-others"))
   (Beat "compare-plans" "compare-plans" hal.id
   "Hal offers two plans. He can put all four project items back at the staff shelf, with the two pieces together in the first holder. Or he can lend Lena that first holder for a matching lesson and return the other three to the shelf. In the second plan the total remains four items, but only three are on the shelf while one is lent."
   "Hal compared keeping all four with lending one two-piece item." :pattern "compare the project plans with ?thing" :after #("count-parts"))
   (Beat "choose-shelf" "choose-shelf" lena.id
   "Lena chooses to keep all four projects together at the shelf for now. She checks that both pieces are back in the first holder and that each other holder has its one piece. Hal prepares to take the whole tray inside; Lena and the visitor remain on the public street."
   "Lena chose to return all four project items to the staff shelf." :pattern "choose all four for the shelf with ?thing" :after #("compare-plans") :group "plan")
   (Beat "check-four" "check-four" mara.id
   "Mara points to each holder on the tray and counts four again. Lena points to the two pieces inside the first without taking either away. The five-piece count has not added a fifth holder. Hal writes on the separate note that all four items are returning to the staff shelf."
   "Mara checked all four holders and retained the two-piece item together." :pattern "check the four returning items with ?thing" :after #("choose-shelf") :reveal #(#(note lena.id)))
   (Beat "finish-shelf" "finish-shelf" hal.id
   "Hal carries the four project holders into the staff annex and puts them at Projects Shelf. He returns outside and tells Lena that all four are at the shelf. The two pieces remain in their one holder, and the stock slip remains at its own staff place. Lena keeps the separate count note."
   "All four project items returned to the staff Projects Shelf." :pattern "finish the shelf return with ?thing" :after #("check-four") :group "ending" :reveal #(#(one shelf.id) #(two shelf.id) #(three shelf.id) #(four shelf.id)))
   (Beat "choose-loan" "choose-loan" lena.id
   "Lena chooses to borrow the first project for a matching lesson. Hal agrees to lend the entire holder with both pieces, not just one piece, and asks Lena to return it directly after the lesson. Mara prepares a separate loan note; the other three project items will go back to the staff shelf."
   "Hal agreed to lend Lena the complete two-piece project item." :pattern "choose the matching loan with ?thing" :after #("compare-plans") :group "plan")
   (Beat "check-loan" "check-loan" lena.id
   "Lena opens the first holder and checks that both the base and matching top are inside. She closes it and repeats the agreement: one project item, two pieces, to be returned directly to Hal after the lesson. Mara writes those terms on the separate loan note without changing the school stock slip."
   "Lena checked both pieces and the return terms for one project item." :pattern "check the loan pieces with ?thing" :after #("choose-loan") :reveal #(#(loan lena.id) #(note lena.id)))
   (Beat "lend-project" "lend-project" hal.id
   "Hal gives Lena the first holder with both pieces still inside. He carries the other three project holders to the staff Projects Shelf and returns outside. Mara checks the outside tray is empty of the four holders. The total set still has four project items: three at the shelf and one with Lena."
   "Lena received one complete project while Hal returned the other three." :pattern "lend the project with ?thing" :after #("check-loan") :reveal #(#(one lena.id) #(two shelf.id) #(three shelf.id) #(four shelf.id)))
   (Beat "finish-loan" "finish-loan" lena.id
   "Lena keeps the two-piece holder and the loan note for her matching lesson. Hal confirms that three project items are at the shelf and the fourth is with Lena, to be returned directly. The stock slip still records four items in the set; the separate loan note accounts for where one is."
   "Lena has one complete project on loan and the other three are at the shelf." :pattern "finish the matching loan with ?thing" :after #("lend-project") :group "ending")
   (Beat "ask-access" "ask-access" hal.id
   "Hal manages the School Annex, which is for staff. The Projects Shelf and its stock slip are inside that staff place. He can check the slip and carry projects out or back himself. Lena and the visitor stay on Fern Road; an outside tray does not make the annex public."
   "Hal explained the staff access and his role carrying the project items." :pattern "ask ?thing about the annex" :after #("ask-hal"))
   (Beat "ask-slip" "ask-slip" hal.id
   "Hal says the stock slip belongs to the school and is kept at Projects Shelf. He may shift it, but has no reason to remove or lend it for this demonstration. Its count is four items. The outside explanation and loan note are separate papers and do not change the slip."
   "Hal kept the school stock slip at the staff shelf." :pattern "ask ?thing about the slip" :after #("check-slip"))
   (Beat "ask-unit" "ask-unit" mara.id
   "Mara asks Lena what is being counted before they read a number. Four project holders answers how many items are in the set. Five loose pieces answers how many pieces those holders contain in this check. Neither number alone says where a loaned holder will be."
   "Mara named the different things counted by four and five." :pattern "ask ?thing about the two counts" :after #("count-parts"))
   (Beat "ask-first" "ask-first" lena.id
   "Lena points to the base and top in the first holder. She can take them apart for a matching lesson, but must keep them together with the holder when returning it. The school counts that holder as one project item; the two parts do not become two separate items on the stock slip."
   "Lena identified the two pieces of the one matching project." :pattern "ask ?thing about the first holder" :after #("check-first"))
   (Beat "ask-others" "ask-others" mara.id
   "Mara points to the other three holders. Each has one piece in this particular set. She asks Lena not to assume that all school projects have one piece or that a different shelf must follow the same count. They are checking four items Hal actually brought out today."
   "Mara limited the one-piece observation to these three holders." :pattern "ask ?thing about the other holders" :after #("check-others"))
   (Beat "ask-loan" "ask-loan" hal.id
   "Hal says a loan does not make the school set contain only three items. It would put one of the four with Lena for an agreed lesson while three wait at the shelf. The separate note can name who borrowed it and the return, leaving the four-item count on the stock slip intact."
   "Hal distinguished total ownership from the number now on the shelf." :pattern "ask ?thing about lending one" :after #("compare-plans"))
   (Beat "ask-shelf" "ask-shelf" lena.id
   "Lena says returning all four together would keep the complete set at the staff shelf, but she would not have the matching project for her lesson today. Hal can bring it out another time. She will choose whether the immediate lesson or the complete shelf set matters more now."
   "Lena compared a complete shelf set with a lesson using one item." :pattern "ask ?thing about keeping all four" :after #("compare-plans"))
   (Beat "ask-note" "ask-note" mara.id
   "Mara shows the separate note with ‘four items, five pieces.’ If Lena borrows one item, the loan note will also say three are at the shelf and the fourth is with her. If none is lent, all four return. The note does not change the school stock slip or imply an extra project."
   "Mara explained how the separate note can record the chosen location." :pattern "ask ?thing about the count note" :after #("compare-plans")))
 :rooms [street.id school.id shelf.id] :cast {hal.id street.id mara.id street.id lena.id street.id}
 :props {slip.id None one None two None three None four None part-a None part-b None part-c None part-d None part-e None tray None note None loan None}
 :local {one (Entity "feature" "the two-piece project holder" #("first holder" "matching project") "One project item with a base and a matching top.") two (Entity "feature" "the second project holder" #("second holder") "One project item with one piece.") three (Entity "feature" "the third project holder" #("third holder") "One project item with one piece.") four (Entity "feature" "the fourth project holder" #("fourth holder") "One project item with one piece.") part-a (Entity "feature" "the matching base" #("base") "One of the two pieces in the first project.") part-b (Entity "feature" "the matching top" #("top") "One of the two pieces in the first project.") part-c (Entity "feature" "the piece from the second project" #("second piece") "The one piece in the second project.") part-d (Entity "feature" "the piece from the third project" #("third piece") "The one piece in the third project.") part-e (Entity "feature" "the piece from the fourth project" #("fourth piece") "The one piece in the fourth project.") tray (Entity "feature" "the outside project tray" #("tray") "A separate tray for checking the project items on Fern Road.") note (Entity "feature" "the project count note" #("count note" "note") "A separate explanation of the four items and five pieces.") loan (Entity "feature" "the project loan note" #("loan note") "A separate note for a possible loan of the complete two-piece project.")}
 :fixtures [slip.id one two three four part-a part-b part-c part-d part-e tray note loan] :closed [school.id shelf.id] :open-holders {tray "on" one "in" two "in" three "in" four "in"} :aliases {hal.id #("hal") mara.id #("mara") lena.id #("lena")}
 :answers {"where are the project items" result-answer "how can four items have five pieces" count-answer "what does the stock slip record" slip-answer} :village v))
(setv entry-room street.id anchor-facts #("fernwick-school-annex-projects-shelf" "fernwick-school-annex-projects-shelf-stock-slip" "fernwick-school-annex" "fern-road" "hal-amin" "mara-gill" "lena-amin")
 walkthroughs {"finish-shelf" #("ask lena about the count" "ask hal about the projects" "ask mara about the stock unit" "check the stock slip with hal" "count the project items with lena" "check the first project with lena" "check the other projects with lena" "count the project pieces with mara" "compare the project plans with hal" "choose all four for the shelf with lena" "check the four returning items with mara" "finish the shelf return with hal") "finish-loan" #("ask lena about the count" "ask hal about the projects" "ask mara about the stock unit" "check the stock slip with hal" "count the project items with lena" "check the first project with lena" "check the other projects with lena" "count the project pieces with mara" "compare the project plans with hal" "choose the matching loan with lena" "check the loan pieces with lena" "lend the project with hal" "finish the matching loan with lena")})
(setv optional-walkthroughs {"finish-shelf" #("ask lena about the count" "ask hal about the projects" "ask hal about the annex" "ask mara about the stock unit" "check the stock slip with hal" "ask hal about the slip" "count the project items with lena" "check the first project with lena" "ask lena about the first holder" "check the other projects with lena" "ask mara about the other holders" "count the project pieces with mara" "ask mara about the two counts" "compare the project plans with hal" "ask hal about lending one" "ask lena about keeping all four" "ask mara about the count note" "choose all four for the shelf with lena" "check the four returning items with mara" "finish the shelf return with hal")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
