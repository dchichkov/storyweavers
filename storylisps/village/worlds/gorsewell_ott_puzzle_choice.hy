"Ott decides what Eva may learn about his puzzle before she visits."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) book (v.fact "ott-piper-puzzle-book") ott (v.one book.id "owner") home (v.one book.id "kept-at") road (v.one home.id "street") eva (v.fact "eva-piper") laundry (v.fact "gorsewell-laundry") way (v.one laundry.id "street") table "ott-puzzle-table" page "ott-puzzle-open-page" tray "ott-puzzle-tray" red "ott-puzzle-red-card" blue "ott-puzzle-blue-card" place "ott-puzzle-empty-place" mark "ott-puzzle-check-mark" note "ott-puzzle-note" eva-card "ott-puzzle-eva-card")
(assert (= (get ott.fields "age") 5))
(assert (= (get home.fields "access") "family"))
(assert (= (get laundry.fields "access") "public"))
(assert (= (book.one "owner") ott.id))
(assert (book.allowed? "shift" ott.id))
(assert (in ott.id (eva.targets "child")))
(assert (laundry.allowed? "manage" eva.id))
(setv entry-room road.id anchor-facts #("ott-piper-puzzle-book" "ott-piper" "eva-piper" "gorsewell-27-whitepath" "whitepath" "gorse-way" "gorsewell-laundry"))
(defn book-place [w] (if (= (.get w.positions book.id) ott.id) "Ott has his puzzle book." (at-item w book.id)))
(defn puzzle-state [w] (cond (in "eva-record" w.story) "Eva put her separate blue square on the page; Ott returned his blue card to the tray." (in "eva-try" w.story) "Eva placed the blue card after looking at the repeating colors herself." (in "hide-answer" w.story) "The open place is empty and both cards are on the tray for Eva to try." (in "check-blue" w.story) "Ott checked the blue card after red, blue, red; it continues the repeating pair." (in "try-blue" w.story) "Ott put the blue card at the open place; he has not yet checked it." (in "check-red" w.story) "Ott found that red would repeat red rather than continue the red, blue pair." (in "try-red" w.story) "Ott put the red card at the open place; he has not yet checked it." True "Ott has not yet tried a card at the open place."))
(defn allowed-report [w] (cond (in "choose-show" w.story) "Ott agreed that the visitor may tell Eva which card he checked." (in "choose-fresh" w.story) "Ott asked the visitor to say he tried the cards without telling Eva the answer." True "Ott has not yet chosen what the visitor may tell Eva."))
(defn eva-knows [w] (cond (in "eva-try" w.story) "Eva chose blue herself after reading the rule; the visitor did not tell her Ott's answer." (in "show-eva" w.story) "The visitor told Eva about blue and Ott later showed her the card." (in "report-show" w.story) "The visitor told Eva that Ott checked blue after the red, blue, red sequence." (in "report-fresh" w.story) "The visitor told Eva that Ott tried both cards and wants her to try the open place; the answer was not reported." (in "ask-before" w.story) "Eva said she was at the laundry and had not seen Ott's card checks." True "Eva has not yet been asked what she knows about Ott's check."))
(defn outcome [w] (cond (in "eva-record" w.story) "Eva tried the open place, then put her own blue square on Ott's page with his agreement." (in "show-eva" w.story) "Ott showed Eva his checked blue card on the page." (in "eva-try" w.story) "Eva tried the open place herself and put the blue card there." True "Eva has not yet seen or tried Ott's puzzle."))
(setv story-type (connected-story "Ott's Puzzle, Ott's Choice" road.id
 "Ott is looking at his own puzzle book on Whitepath while Eva is at the public laundry. He tries two cards at an open place in a repeating color pattern. Before inviting Eva to look, Ott chooses whether the visitor may report his answer or should leave it for Eva to try herself."
 "Help Ott check the pattern, respect what he chooses to share, and bring Eva to the puzzle."
 {"show-end" #("ott-shows-checked-card" "Ott shows Eva the card he checked.") "fresh-end" #("eva-tries-open-place" "Eva tries the open place herself before seeing Ott's answer.")}
 #((Beat "ask-ott" "ask-ott" ott.id
 "On Whitepath, Ott holds his own puzzle book. 'I want to do this one and show Eva,' he says. Eva is working at the public laundry on Gorse Way, so she cannot see his page from here. Ott wants to choose what she hears before she comes. The family home is private; he brought the book outside himself."
 "Ott has his own book and wants to decide what to tell Eva." :pattern "ask ?thing about the puzzle")
 (Beat "ask-place" "ask-place" ott.id
 "Ott points to the empty space after three colors. 'It says red, blue, red, then what?' he asks. The page asks for the red-and-blue pair to repeat. He has a red card and a blue card to try without writing on his book. He says you may watch him place them, but he has not lent you the book."
 "Ott described the repeating pair and invited a look." :after #("ask-ott") :pattern "ask ?thing about the open place")
 (Beat "set-out" "set-out" ott.id
 "Ott puts his book on a small table outside and opens the puzzle page. He sets a separate tray beside it with one red card and one blue card. The page shows red, blue, red and an empty place; neither loose card is there yet. Ott keeps control of his own book and cards."
 "Ott set his book and two cards out for the check." :after #("ask-place") :reveal #(#(table road.id) #(book.id table) #(page book.id) #(place page) #(tray table) #(red tray) #(blue tray)) :pattern "set out the puzzle with ?thing")
 (Beat "check-rule" "check-rule" ott.id
 "Ott points to red, then blue, then red again. 'The pair comes back,' he says. You read the rule with him: repeat red, then blue. He will try one card at the empty place and compare it to that rule before deciding. The two loose cards are not marks in the book."
 "Ott and the visitor checked the repeating rule." :after #("set-out") :pattern "check the color rule with ?thing")
 (Beat "try-red" "try-red" ott.id
 "Ott places the red card at the open place on his page. The page can be seen with the card there. 'Red again?' he asks. He has not yet compared this trial with the repeating red-and-blue pair."
 "Ott put the red card at the open place." :after #("check-rule") :reveal #(#(red place)) :pattern "try the red card with ?thing")
 (Beat "check-red" "check-red" ott.id
 "Ott reads the four colors with the red card in place: red, blue, red, red. 'Two red,' he says. The repeating pair needs blue after that last red. He sees why this try does not continue the stated rule; the red card is still on the page until he moves it."
 "Ott checked the red try against the repeating pair." :after #("try-red") :pattern "check the red try with ?thing")
 (Beat "clear-red" "clear-red" ott.id
 "Ott takes his red card off the open place and puts it back on the tray. The page has an empty place again. He says he wants to try the other card himself. The book remains his and the visitor has not taken it."
 "Ott returned the red card to the tray." :after #("check-red") :reveal #(#(red tray)) :pattern "clear the red card with ?thing")
 (Beat "try-blue" "try-blue" ott.id
 "Ott places the blue card at the open place. Red stays on the tray. 'Now look,' he says, but he has not yet read the four colors against the rule. The blue card rests on the page for inspection."
 "Ott put the blue card at the open place." :after #("clear-red") :reveal #(#(blue place)) :pattern "try the blue card with ?thing")
 (Beat "check-blue" "check-blue" ott.id
 "Ott reads red, blue, red, blue. 'The pair twice,' he says. You agree that blue continues this page's stated rule. Ott leaves the blue card on the page while he thinks about what Eva should hear. Eva has not watched or heard this check."
 "Ott checked that blue continues the repeating pair." :after #("try-blue") :reveal #(#(mark table)) :pattern "check the blue try with ?thing")
 (Beat "ask-share" "ask-share" ott.id
 "Ott says he wants Eva to come and look, but first he wants to choose what you tell her. You can tell her the checked blue card, or say only that he tried the cards so she can try the open place herself. 'My book,' Ott says. You agree not to carry or show it without his permission."
 "Ott considered showing his answer or saving a fresh try for Eva." :after #("check-blue") :pattern "ask ?thing what eva may hear")
 (Beat "choose-show" "choose-show" ott.id
 "Ott points to blue on the page. 'Tell her blue,' he says. He agrees that you may report the checked answer to Eva, and keeps the card on the page for her visit. The permission is to tell Eva this result, not to lend out the book."
 "Ott allowed the visitor to tell Eva his checked answer." :after #("ask-share") :group "choice" :pattern "choose to tell the answer with ?thing")
 (Beat "choose-fresh" "choose-fresh" ott.id
 "Ott says, 'Don't tell blue. She can try.' You agree to say only that he tried the cards and wants Eva to visit. Ott still has the blue card on the page for now; he will remove it before Eva comes. The visitor may not reveal the answer in the report."
 "Ott asked the visitor to keep the answer for Eva to try." :after #("ask-share") :group "choice" :pattern "choose a fresh try with ?thing")
 (Beat "hide-answer" "hide-answer" ott.id
 "Ott takes his blue card off the page and puts it on the tray beside red. The open place is empty again. He closes his hand over neither card; Eva can see both when she comes, but the page does not show which one Ott checked."
 "Ott cleared his checked card so Eva can try the open place." :after #("choose-fresh") :reveal #(#(blue tray)) :pattern "clear the answer for eva with ?thing")
 (Beat "ask-before" "ask-before" eva.id
 "At the public laundry, Eva says she has not seen Ott's puzzle check. 'I stayed here while he worked outside,' she says. 'I know he has his book, but I do not know which card he tried or what he found.' She asks what Ott wants her to hear."
 "Eva said she did not see Ott's check." :after #("ask-share") :pattern "ask ?thing what she saw")
 (Beat "report-show" "report-show" eva.id
 "You tell Eva that Ott tried red and blue and checked blue as the next card in the red-and-blue pair. You also tell her Ott invited her to come and see his page. Eva says she heard the answer from you; she has not yet seen the book."
 "The visitor gave Eva the checked answer with Ott's permission." :after #("choose-show" "ask-before") :pattern "tell ?thing otts checked answer")
 (Beat "report-fresh" "report-fresh" eva.id
 "You tell Eva that Ott tried two cards and wants her to visit and try the open place herself. You do not name the answer. Eva says she knows he tried, but she does not know which card he found continued the rule."
 "The visitor invited Eva without naming Ott's answer." :after #("hide-answer" "ask-before") :pattern "tell ?thing about the fresh try")
 (Beat "hear-show" "hear-show" eva.id
 "Eva says, 'Ott checked blue, and you told me. I did not see his try.' She would like to see his page and hear him explain it. Her words use the report she actually heard, not a claim that she watched."
 "Eva repeated the reported answer and named its source." :after #("report-show") :pattern "ask ?thing what she heard about blue")
 (Beat "hear-fresh" "hear-fresh" eva.id
 "Eva says, 'Ott tried two cards and wants me to try. You did not tell me which one worked.' She wants to see the rule before choosing. She cannot infer the hidden answer from the invitation."
 "Eva repeated the invitation without claiming to know the answer." :after #("report-fresh") :pattern "ask ?thing what she heard about the try")
 (Beat "travel-show" "travel-show" eva.id
 "Eva says she can leave the public laundry for this short visit and goes with you along Gorse Way to Whitepath. Ott waits by his table; his book and blue card remain there. Eva has heard the result but has not yet seen his page."
 "Eva walked to Whitepath after hearing the answer." :after #("hear-show") :reveal #(#(eva.id road.id)) :pattern "walk to ott with ?thing")
 (Beat "travel-fresh" "travel-fresh" eva.id
 "Eva says she can leave the public laundry for this short visit and goes with you along Gorse Way to Whitepath. Ott waits by his table; his book stays open with an empty place and both cards on the tray. Eva has not been told which card Ott checked."
 "Eva walked to Whitepath for her own try." :after #("hear-fresh") :reveal #(#(eva.id road.id)) :pattern "walk for the fresh try with ?thing")
 (Beat "show-eva" "show-eva" ott.id
 "Ott points to his blue card on the page and reads red, blue, red, blue to Eva. 'The pair twice,' he says. Eva says the card matches the report she heard, and thanks him for showing his own work. She does not take the book or card."
 "Ott showed Eva his checked blue card." :after #("travel-show") :pattern "show the checked card with ?thing")
 (Beat "show-end" "show-end" eva.id
 "Eva repeats the pattern with Ott. His blue card remains at the open place in his book, and red remains on the tray. He chose to let you tell her the answer and then showed her himself. Eva thanks the visitor for saying which part came from the report."
 "Ott's checked card stays on the page after the showing." :after #("show-eva") :reveal #(#(note table)) :pattern "finish showing the answer with ?thing")
 (Beat "eva-try" "eva-try" eva.id
 "Eva reads red, blue, red on Ott's page. She asks whether she may place one of the loose cards; Ott nods and points to the tray. Eva chooses blue and puts it at the open place. Only now does she say, 'That makes the pair twice.' Ott smiles; she found it herself."
 "Eva placed blue after reading the rule herself." :after #("travel-fresh") :reveal #(#(blue place)) :pattern "try the open place with ?thing")
 (Beat "eva-record" "eva-record" eva.id
 "Ott asks for his blue card back and puts it beside red on the tray. Eva draws a blue square on a separate small piece of paper and asks if it may mark her try. Ott agrees, and she places her square on the page. His two trial cards remain together on the tray."
 "Eva left her own blue square on the page and Ott took his card back." :after #("eva-try") :reveal #(#(blue tray) #(eva-card place)) :pattern "record evas try with ?thing")
 (Beat "fresh-end" "fresh-end" ott.id
 "Ott tells Eva that blue was the card he checked earlier too. Eva says she knew only that he had tried until she made her own choice. Her separate blue square rests on Ott's page, while both of his trial cards are on the tray. Ott is glad the visitor kept the answer for her fresh try."
 "Eva tried the puzzle before Ott shared his checked card." :after #("eva-record") :reveal #(#(note table)) :pattern "finish evas fresh try with ?thing")
 (Beat "detail-book" "detail-book" ott.id "Ott says the puzzle book is his. He put it on the outside table and invited you to watch, but he did not lend it or ask anyone to take it. He can choose whether to leave a card on his page." "Ott explained control of his book." :after #("set-out") :pattern "ask ?thing whose book it is")
 (Beat "detail-rule" "detail-rule" ott.id "Ott says the page asks for red, then blue, to repeat. A loose card can be tried and removed without writing on his book. He wants the next color to follow that rule, not a guess about Eva's favorite." "Ott explained the page rule." :after #("set-out") :pattern "ask ?thing about the rule")
 (Beat "detail-red" "detail-red" ott.id "Ott says the red try made red twice in a row after red, blue. He removed that card before trying blue. The red card belongs to the trial and did not mark the book." "Ott recalled the red try." :after #("clear-red") :pattern "ask ?thing about the red try")
 (Beat "detail-blue" "detail-blue" ott.id "Ott says the blue try made red, blue, red, blue. That continues the pair named by this page. He will decide what Eva may hear before she visits." "Ott recalled the blue try." :after #("check-blue") :pattern "ask ?thing about the blue try")
 (Beat "detail-privacy" "detail-privacy" ott.id "Ott says he can choose whether the visitor tells Eva the checked answer or leaves it for her own try. His invitation to look at the page is not a loan of his book." "Ott explained the sharing choice." :after #("ask-share") :pattern "ask ?thing about sharing")
 (Beat "detail-eva" "detail-eva" eva.id "Eva says she stayed at the laundry during Ott's check. She can listen to what the visitor is allowed to say, but cannot claim she saw Ott place the cards." "Eva explained what she did not see." :after #("ask-before") :pattern "ask ?thing about being away")
 ) :rooms [road.id way.id laundry.id home.id] :closed [home.id] :cast {ott.id road.id eva.id laundry.id} :props {book.id ott.id table None page None tray None red None blue None place None mark None note None eva-card None}
 :local {table (Entity "feature" "Ott's outside table" #("table") "A small table on Whitepath.") page (Entity "feature" "Ott's puzzle page" #("page" "puzzle page") "The page asks for the red-and-blue pair to repeat.") place (Entity "feature" "the open place" #("open place" "place") "The place after red, blue, red.") tray (Entity "feature" "the card tray" #("tray") "A tray for Ott's loose cards.") red (Entity "feature" "the red card" #("red card") "Ott's loose red trial card.") blue (Entity "feature" "the blue card" #("blue card") "Ott's loose blue trial card.") mark (Entity "feature" "the check mark" #("check mark") "A separate mark that Ott checked the pair.") note (Entity "feature" "the puzzle visit note" #("visit note") "A note of what Ott chose to share.") eva-card (Entity "feature" "Eva's blue square" #("eva square") "A separate small paper square Eva made to mark her try.")}
 :fixtures [book.id table page place tray red blue mark note eva-card] :open-holders {table "on" book.id "in" page "on" place "on" tray "on"} :aliases {ott.id #("ott") eva.id #("eva") book.id #("puzzle book" "book")}
 :answers {"where is otts puzzle book" book-place "what did ott check" puzzle-state "what may the visitor tell eva" allowed-report "what does eva know" eva-knows "what did eva do" outcome "where is the red card" (fn [w] (at-item w red)) "where is the blue card" (fn [w] (at-item w blue))} :village v))
(defclass OttPuzzleChoice [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-book") (.play-beat (super) (beat._replace :reply (+ "Ott says the puzzle book is his and he has not lent it. " (book-place self))))
   (= beat.id "detail-blue") (.play-beat (super) (beat._replace :reply (if (and (in "choose-fresh" self.story) (not (in "eva-try" self.story))) "Ott says he will keep his checked answer for Eva's own try." (+ "Ott recalls reading red, blue, red, blue. " (allowed-report self)))))
   (and (= beat.id "detail-red") (in "choose-fresh" self.story) (not (in "eva-try" self.story))) (.play-beat (super) (beat._replace :reply "Ott says he tried both cards and wants Eva to work out the open place herself."))
   (= beat.id "detail-privacy") (.play-beat (super) (beat._replace :reply (+ (allowed-report self) " " (eva-knows self))))
   (= beat.id "detail-eva") (.play-beat (super) (beat._replace :reply (+ "Eva says she was at the laundry during Ott's check. " (eva-knows self) " " (outcome self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item book.id) (+ "Ott's own puzzle book. " (book-place self)) (= item page) (+ "The page asks for red, then blue, to repeat. " (puzzle-state self)) True (.description (super) item))))
(setv story-type OttPuzzleChoice)
(setv walkthroughs {"show-end" #("ask ott about the puzzle" "ask ott about the open place" "set out the puzzle with ott" "check the color rule with ott" "try the red card with ott" "check the red try with ott" "clear the red card with ott" "try the blue card with ott" "check the blue try with ott" "ask ott what eva may hear" "choose to tell the answer with ott" "go to gorse way" "go to gorsewell laundry" "ask eva what she saw" "tell eva otts checked answer" "ask eva what she heard about blue" "walk to ott with eva" "go to gorse way" "go to whitepath" "show the checked card with ott" "finish showing the answer with eva") "fresh-end" #("ask ott about the puzzle" "ask ott about the open place" "set out the puzzle with ott" "check the color rule with ott" "try the red card with ott" "check the red try with ott" "clear the red card with ott" "try the blue card with ott" "check the blue try with ott" "ask ott what eva may hear" "choose a fresh try with ott" "clear the answer for eva with ott" "go to gorse way" "go to gorsewell laundry" "ask eva what she saw" "tell eva about the fresh try" "ask eva what she heard about the try" "walk for the fresh try with eva" "go to gorse way" "go to whitepath" "try the open place with eva" "record evas try with eva" "finish evas fresh try with ott")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
