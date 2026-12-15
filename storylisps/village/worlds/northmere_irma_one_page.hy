"Irma's First Page"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) irma (v.fact "irma-pond") luka (v.fact "luka-pond") aled (v.fact "aled-pond") home (v.one irma.id "home") road (v.one home.id "street") table "irma-page-table" book "irma-page-book" first "irma-page-first" second "irma-page-second" bookmark "irma-page-bookmark" reading "irma-page-reading-card" plan "irma-page-holder-plan" view "irma-page-book-view")
(assert (= "family" (get home.fields "access"))) (assert (= aled.id (luka.one "parent"))) (assert (= irma.id (luka.one "grandparent")))
(defn pages [w] (cond (in "read-first" w.story) "Luka read the first page; the second page is still to read." (in "prepare" w.story) "Luka has not yet read either page in this visit." True "The reading has not yet been set up."))
(defn custody [w] (cond (in "return-book" w.story) "Luka returned Irma's book to her; the short loan ended." (in "choose-keep" w.story) "Luka holds Irma's book under a renewed loan; no return date is set." (in "ask-book" w.story) "Luka holds Irma's book for this reading; no later loan has yet been agreed." (in "prepare" w.story) "Irma's book is on the table; Luka has not borrowed it." True "Irma has not yet set out her book."))
(defn card-answer [w] (if (in "write-note" w.story) "The reading card says FIRST PAGE READ; SECOND STILL TO READ." (if (in "prepare" w.story) "The reading card is blank." "The reading card has not yet been set out.")))
(setv base (connected-story "Irma's First Page" road.id
 "Irma lends Luka her two-page book for a reading. He reads the first page and chooses to stop. Aled records only what was read, and Irma and Luka agree whether the book returns now or stays with him for another reading."
 "Keep the reading record clear and let Irma decide what happens to her book."
 {"finish-return" #("finish-return" "Irma holds her returned book with the bookmark at page one.") "finish-keep" #("finish-keep" "Luka holds Irma's book under a renewed loan.")}
 #(
 (Beat "ask-irma" "ask-irma" irma.id
  "Irma has a small two-page story book of her own. Luka wants to read it, and Aled offers to write a reading note. Irma says Luka may borrow the book for one reading if he wants, but she does not want the note to call the story finished before he has read both pages."
  "Irma has a small two-page story book of her own." :pattern "ask ?thing about the little book")
 (Beat "ask-luka" "ask-luka" luka.id
  "Luka says he wants to read the first page aloud to Irma, but does not know whether he will want the second page today. He can stop and say so. Irma says he can return the book after one page or ask to keep it for another time; either way, she will hear his answer before deciding."
  "Luka says he wants to read the first page aloud to Irma, but does not know whether he will want the second page today." :pattern "ask ?thing about reading" :after #("ask-irma"))
 (Beat "ask-aled" "ask-aled" aled.id
  "Aled says a note could help them remember where Luka stopped. He will write only what Luka has actually read. He will not put FINISHED on a card just because Irma lent the book or because Luka looked at its cover. The book belongs to Irma, and a loan is not a gift."
  "Aled says a note could help them remember where Luka stopped." :pattern "ask ?thing about the reading note" :after #("ask-luka"))
 (Beat "prepare" "prepare" irma.id
  "Irma sets her own closed book on a small public table on Basin Edge. A separate bookmark and a blank reading card lie beside it. Luka and Aled can see the closed book, but the two pages have not been read. Irma says the book can go into Luka's hands only after he asks and she agrees."
  "Irma sets her own closed book on a small public table on Basin Edge." :pattern "set out the book place with ?thing" :after #("ask-aled") :reveal #(#(table road.id) #(book table) #(bookmark table) #(reading table) #(view table) #(first book) #(second book)))
 (Beat "ask-book" "ask-book" luka.id
  "Luka asks Irma if he may borrow her book for a reading. Irma says yes for this reading and expects him to ask before keeping it longer. Luka takes the actual book from the table. The bookmark and blank note stay separate. No page has been read yet."
  "Luka asks Irma if he may borrow her book for a reading." :pattern "ask ?thing to lend the book" :after #("prepare") :reveal #(#(book luka.id)))
 (Beat "read-first" "read-first" luka.id
  "Luka opens the actual book to its first page and reads a short line to Irma. Aled listens. Luka puts the separate bookmark at the first page so they can find where he stopped. The second page has not been read. Luka still holds Irma's book under the agreed loan."
  "Luka opens the actual book to its first page and reads a short line to Irma." :pattern "read the first page with ?thing" :after #("ask-book") :reveal #(#(bookmark first)))
 (Beat "check-stop" "check-stop" irma.id
  "Irma asks Luka which page he has read. Luka says the first and points to the bookmark at that page. He says he is not ready to read the second now. Irma thanks him for saying so. Aled agrees that a bookmark at the first page is evidence of the stop in this reading, not proof that the story is complete."
  "Irma asks Luka which page he has read." :pattern "check where luka stopped with ?thing" :after #("read-first"))
 (Beat "hear-aled" "hear-aled" aled.id
  "Aled says he can write FIRST PAGE READ; SECOND STILL TO READ on the separate card. He will not write FINISHED. Irma says the card can describe the reading without deciding who keeps the book. Luka can ask about the loan after they agree on the words."
  "Aled says he can write FIRST PAGE READ; SECOND STILL TO READ on the separate card." :pattern "ask ?thing what the note can say" :after #("check-stop"))
 (Beat "write-note" "write-note" aled.id
  "Aled writes FIRST PAGE READ; SECOND STILL TO READ on the actual card. Luka reads the words with him and agrees they describe the one page he read. Irma's book is still in Luka's hands with the bookmark at the first page. No one has read the second page."
  "Aled writes FIRST PAGE READ; SECOND STILL TO READ on the actual card." :pattern "write the reading note with ?thing" :after #("hear-aled"))
 (Beat "discuss" "discuss" irma.id
  "Irma asks Luka whether he wants to return the book now or keep it for another reading. Luka says either would work. Irma agrees to accept it back or continue the loan without setting a date. The reading card must remain true in both plans: the second page is still to read."
  "Irma asks Luka whether he wants to return the book now or keep it for another reading." :pattern "discuss the book after reading with ?thing" :after #("write-note"))
 (Beat "ask-return" "ask-return" luka.id
  "Luka says he can give the book back with the bookmark at the first page. That would end today's loan; Irma would hold the book again. He can still ask for another reading later, but that is not yet arranged. Irma agrees to accept the book if he chooses this plan."
  "Luka says he can give the book back with the bookmark at the first page." :pattern "ask ?thing about returning the book" :after #("discuss"))
 (Beat "ask-keep" "ask-keep" irma.id
  "Irma says Luka may keep her book for another reading if he asks now. She would still own it, and he should not say the second page is finished. No return date is agreed. Aled can add who holds the book to a separate plan without changing the reading note."
  "Irma says Luka may keep her book for another reading if he asks now." :pattern "ask ?thing about another reading" :after #("ask-return"))
 (Beat "choose-return" "choose-return" luka.id
  "Luka chooses to return the book to Irma. She agrees to take it back. He still holds it until he actually hands it over, and the bookmark remains at the first page. The reading card still says the second page is to read."
  "Luka chooses to return the book to Irma." :pattern "choose to return the book with ?thing" :after #("ask-keep") :group "choice")
 (Beat "return-book" "return-book" luka.id
  "Luka gives the actual book to Irma and she accepts it. The bookmark remains at the first page, and the short loan has ended. Aled writes a separate plan card: Irma holds the book; one page read. The second page remains unread, and Luka has not arranged another visit."
  "Luka gives the actual book to Irma and she accepts it." :pattern "return the book to irma with ?thing" :after #("choose-return") :reveal #(#(book irma.id) #(plan table)))
 (Beat "check-return" "check-return" irma.id
  "Irma holds her returned book and points to the bookmark still at the first page. Luka confirms he read that page and did not read the next. Aled reads both the reading card and the new holder plan. Neither says the story is finished."
  "Irma holds her returned book and points to the bookmark still at the first page." :pattern "check the returned book with ?thing" :after #("return-book"))
 (Beat "finish-return" "finish-return" aled.id
  "Irma keeps her own book with the bookmark at the first page. Aled leaves the reading card and holder plan on the table. Luka's loan has ended, and the second page remains to read. Irma and Luka may discuss another reading later, but have not set one now."
  "Irma keeps her own book with the bookmark at the first page." :pattern "finish the returned book with ?thing" :after #("check-return") :group "ending")
 (Beat "choose-keep" "choose-keep" luka.id
  "Luka asks to keep Irma's book for another reading, and Irma agrees to continue the loan. Luka continues holding the actual book; the bookmark stays at the first page. The second page is still unread. Aled has not yet written the new holder plan, and no return date is set."
  "Luka asks to keep Irma's book for another reading, and Irma agrees to continue the loan." :pattern "ask to keep the book with ?thing" :after #("ask-keep") :group "choice")
 (Beat "write-keep" "write-keep" aled.id
  "Aled writes a separate plan card: Luka holds Irma's book for another reading; one page read. Luka keeps holding the book and Irma remains its owner. The reading card still says the second page is to read. They do not add a date that Irma and Luka have not agreed."
  "Aled writes a separate plan card: Luka holds Irma's book for another reading; one page read." :pattern "write the renewed book plan with ?thing" :after #("choose-keep") :reveal #(#(plan table)))
 (Beat "check-keep" "check-keep" irma.id
  "Irma asks Luka to point to the bookmark at the first page. He does so while holding her book. Aled reads the separate holder plan and the reading card. Irma confirms she agreed to another reading, not a gift, and no one has read the second page yet."
  "Irma asks Luka to point to the bookmark at the first page." :pattern "check the renewed book plan with ?thing" :after #("write-keep"))
 (Beat "finish-keep" "finish-keep" aled.id
  "Luka keeps holding Irma's book with the bookmark at the first page under the renewed loan. The separate cards record the holder and the one page read. Irma remains the owner, the second page remains unread, and no return date or later reading is claimed."
  "Luka keeps holding Irma's book with the bookmark at the first page under the renewed loan." :pattern "finish the renewed book loan with ?thing" :after #("check-keep") :group "ending")
 (Beat "ask-pages" "ask-pages" luka.id
  "Luka says he has read only the first page in this visit. The second page is still to read, and he may stop without someone calling the book finished. Irma says the bookmark marks where he stopped, not a promise that the rest has happened."
  "Luka says he has read only the first page in this visit." :pattern "ask ?thing about the second page" :after #("check-stop"))
 (Beat "ask-owner" "ask-owner" irma.id
  "Irma says the little book is hers. She can lend it to Luka, but the visitor has not been offered it. A bookmark and a note do not change its ownership. Irma will ask Luka whether he wants to return it after this reading or keep it under a renewed loan."
  "Irma says the little book is hers." :pattern "ask ?thing who owns the book" :after #("prepare"))
 ) :rooms [road.id home.id] :closed [home.id] :cast {irma.id road.id luka.id road.id aled.id road.id} :props {table None book None first None second None bookmark None reading None plan None view None}
 :local {table (Entity "feature" "the reading table" #("reading table" "table") "A public table for Irma's reading.") book (Entity "feature" "Irma's little book" #("little book" "book") "Irma's own two-page story book.") first (Entity "feature" "the first story page" #("first page") "The first of two story pages.") second (Entity "feature" "the second story page" #("second page") "The second of two story pages.") bookmark (Entity "feature" "the reading bookmark" #("bookmark") "A separate bookmark for the page Luka reaches.") reading (Entity "feature" "the reading card" #("reading card") "A separate card about the reading.") plan (Entity "feature" "the book holder plan" #("holder plan") "A separate card for the book's agreed holder.") view (Entity "feature" "the visible book view" #("book view") "A view of Irma's book, not another book.")}
 :fixtures [table book first second bookmark reading plan view] :open-holders {table "on" first "on"} :aliases {irma.id #("irma") luka.id #("luka") aled.id #("aled")} :answers {"what has luka read" pages "who holds irmas book" custody "what does the reading card say" card-answer "where is the bookmark" (fn [w] (at-item w bookmark))} :village v))
(defclass IrmaPage [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "return-book") (not (in "choose-return" self.story))) "Luka and Irma have not agreed to return the book yet." ) (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-pages") (or (in "return-book" self.story) (in "choose-keep" self.story))) (.play-beat (super) (beat._replace :reply (+ (pages self) " " (custody self))))
  (and (= beat.id "ask-owner") (in "ask-book" self.story)) (.play-beat (super) (beat._replace :reply (+ "Irma owns the book. " (custody self))))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item view) (+ (pages self) " " (custody self)) (= item reading) (card-answer self) (= item plan) (cond (in "return-book" self.story) "The plan says Irma holds the book; one page read." (in "write-keep" self.story) "The plan says Luka holds Irma's book for another reading; one page read." True "The holder plan has not yet been written.") True (.description (super) item))))
(setv story-type IrmaPage entry-room road.id anchor-facts #("irma-pond" "aled-pond" "luka-pond" "northmere-27-basin-edge" "basin-edge")
 walkthroughs {"finish-return" #("ask irma about the little book" "ask luka about reading" "ask aled about the reading note" "set out the book place with irma" "ask luka to lend the book" "read the first page with luka" "check where luka stopped with irma" "ask aled what the note can say" "write the reading note with aled" "discuss the book after reading with irma" "ask luka about returning the book" "ask irma about another reading" "choose to return the book with luka" "return the book to irma with luka" "check the returned book with irma" "finish the returned book with aled") "finish-keep" #("ask irma about the little book" "ask luka about reading" "ask aled about the reading note" "set out the book place with irma" "ask luka to lend the book" "read the first page with luka" "check where luka stopped with irma" "ask aled what the note can say" "write the reading note with aled" "discuss the book after reading with irma" "ask luka about returning the book" "ask irma about another reading" "ask to keep the book with luka" "write the renewed book plan with aled" "check the renewed book plan with irma" "finish the renewed book loan with aled")})
(setv optional-walkthroughs {"finish-return" #("ask irma about the little book" "ask luka about reading" "ask aled about the reading note" "set out the book place with irma" "ask irma who owns the book" "ask luka to lend the book" "read the first page with luka" "check where luka stopped with irma" "ask luka about the second page" "ask aled what the note can say" "write the reading note with aled" "discuss the book after reading with irma" "ask luka about returning the book" "ask irma about another reading" "choose to return the book with luka" "return the book to irma with luka" "check the returned book with irma" "finish the returned book with aled")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
