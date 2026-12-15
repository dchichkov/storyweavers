"Abel chooses how to write a note on a cold day."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) gloves (v.fact "abel-nunn-gloves") abel (v.one gloves.id "owner") home (v.one gloves.id "kept-at") road (v.one home.id "street") bag (v.fact "abel-nunn-cloth-bag") blythe (v.fact "blythe-pope") table "abel-gloves-writing-table" card "abel-gloves-note-card" mat "abel-gloves-writing-mat" rest "abel-gloves-card-rest" pencil "abel-gloves-pencil" cover "abel-gloves-card-cover")
(assert (= home.id (abel.one "home"))) (assert (= home.id (bag.one "kept-at")))
(assert (= abel.id (bag.one "owner"))) (assert (gloves.allowed? "take" abel.id))
(assert (gloves.allowed? "lend" abel.id)) (assert (not (gloves.allowed? "take" blythe.id)))
(assert (= #(home.id "hook") (v.initial-placement gloves.id))) (assert (in blythe.id (abel.targets "neighbor")))
(defn glove-answer [w] (cond (= (.get w.positions gloves.id) bag.id) (if (in "write-abel" w.story) "Abel keeps his gloves in his own cloth bag after writing." "Abel put his gloves in his own cloth bag before writing.") (= (.get w.positions gloves.id) abel.id) (if (in "wear-gloves" w.story) (if (in "write-blythe" w.story) "Abel keeps wearing his own gloves after Blythe wrote the note." "Abel wears his own gloves while Blythe gets ready to write.") "Abel holds his own gloves.") (= (.get w.positions gloves.id) home.id) "Abel's gloves remain on their hook at home." True "Abel's gloves are not set out."))
(defn card-answer [w] (cond (= (.get w.positions card) blythe.id) "Blythe holds Abel's completed note with his agreement." (= (.get w.positions card) abel.id) "Abel holds his completed note." (in "write-blythe" w.story) "Blythe has written Abel's words; the card remains at the reading rest until he agrees to a handoff." (in "write-abel" w.story) "Abel has written his own words; the card remains at the reading rest until he takes it." (in "prepare" w.story) "The note card is still blank on the mat." True "No note card has been set out."))
(defn choice-answer [w] (cond (in "give-blythe" w.story) "Blythe wrote the agreed words and Abel gave her the finished note to carry." (in "take-note" w.story) "Abel wrote and kept his own note; his gloves are in his bag." (in "write-blythe" w.story) "Blythe wrote Abel's note; Abel has not yet handed it over." (in "write-abel" w.story) "Abel wrote his note; he has not yet taken it from the rest." (in "choose-blythe" w.story) "Abel asked Blythe to write, but the note has not yet been written or handed over." (in "choose-own" w.story) "Abel chose to write himself, but has not yet written or taken the note." True "Abel has not chosen who will write the note."))
(defn report-answer [w] (if (or (in "check-words" w.story) (in "check-words-help" w.story)) "Blythe heard Abel read the finished words and checked them with him." "Blythe has not yet heard a finished note read back."))
(setv base (connected-story "The Words Abel Chooses" road.id
 "On Primrose Road Abel wants to leave his neighbor Blythe a short note about a visit they have agreed to make. It is cold, and his wool gloves are inside at home. Blythe offers to write his words while he keeps warm, but Abel also wants the option to write them himself. Neither offer gives anyone permission to take his things or decide the words for him."
 "Help Abel agree the words and choose who writes, then follow his decision about the finished note."
 {"finish-help" #("blythe-carries-the-note" "Blythe writes the agreed words and carries the note Abel gives her.") "finish-own" #("abel-keeps-the-note" "Abel writes and keeps the agreed note himself.")}
 #(
 (Beat "ask-abel" "ask-abel" abel.id
 "Abel says he and his neighbor Blythe have agreed to meet later at this same place on Primrose Road. He wants the note to say only that: MEET HERE LATER. ‘I don't want to put a time on it when we haven't settled one,’ he says. Blythe agrees and says she can help write if he wants. Abel says the words and the finished note remain his choice."
 "Abel wants a note about an agreed later meeting without inventing a time." :pattern "ask ?thing about the note")
 (Beat "ask-blythe" "ask-blythe" blythe.id
 "Blythe says she can write the words as Abel says them, then read them back before he decides what to do with the card. ‘I can carry it if you ask, but I won't assume that is part of helping,’ she says. Abel appreciates the offer. He also likes to make his own marks and asks for time to choose. The note has not been written."
 "Blythe offers to write and read back Abel's words, with a separate decision about carrying the card." :after #("ask-abel") :pattern "ask ?thing about writing")
 (Beat "ask-gloves" "ask-gloves" abel.id
 "Abel says his blue wool gloves are on their hook at home. They are his own gloves, useful for keeping his hands warm outside. He may bring them out himself; the visitor and Blythe have not been offered them. He will decide whether to wear them or put them in his own bag while making the note. Neither decision has been made yet."
 "Abel controls his own gloves and has not yet chosen whether to wear them." :after #("ask-blythe") :pattern "ask ?thing about the gloves")
 (Beat "bring-gloves" "bring-gloves" abel.id
 "Abel goes into his own home and returns to Primrose Road holding his actual blue wool gloves and his own cloth bag. He does not invite the visitor inside. The bag is empty for this exercise; he can put his gloves in it if he chooses to write without them. Blythe stays outside and waits until he returns."
 "Abel brings his own gloves and bag out from home; Blythe waits on the public road." :after #("ask-gloves") :pattern "bring the gloves with ?thing" :reveal #(#(gloves.id abel.id) #(bag.id abel.id)))
 (Beat "prepare" "prepare" blythe.id
 "Blythe sets a small writing table beside the public road, leaving room to pass. She puts a mat and a blank card on the table, with a separate rest for checking the note and a pencil beside it. A folded cover lies at the edge of the table. Abel keeps his gloves in hand; setting out a card does not decide who writes or who will hold it afterward."
 "Blythe sets out a blank card and writing things without deciding who writes." :after #("bring-gloves") :pattern "prepare the note table with ?thing" :reveal #(#(table road.id) #(mat table) #(card mat) #(rest table) #(pencil table) #(cover table)))
 (Beat "agree-words" "agree-words" abel.id
 "Abel says the words slowly: MEET HERE LATER. Blythe repeats them and asks if HERE means this place on Primrose Road. ‘Yes, by the table,’ he says. She asks whether LATER means a particular hour. Abel shakes his head: ‘We haven't agreed one.’ They will not add a time. The card remains blank while they settle what the words actually mean."
 "Abel and Blythe agree the words and the meeting place, without choosing a time." :after #("prepare") :pattern "agree on the words with ?thing")
 (Beat "ask-help" "ask-help" blythe.id
 "Blythe holds out the pencil for Abel to see but does not start writing. ‘If I write, I will write your words and read them back,’ she says. ‘If you write, I can still read them with you.’ Abel asks whether he must give her the card if she writes it. ‘No,’ Blythe says. ‘Ask me to carry it only if you want me to.’ She puts the pencil back on the table."
 "Blythe separates writing help from any later agreement to carry the note." :after #("agree-words") :pattern "discuss writing help with ?thing")
 (Beat "consider" "consider" abel.id
 "Abel considers the cold air and the note. He could wear his gloves and ask Blythe to write, keeping his hands warm while he checks the words. Or he could put the gloves in his own bag and write the card himself. He says either way he wants to read the finished card before it leaves the table. Blythe agrees and does not reach for the gloves."
 "Abel considers two writing plans and will check the finished words before any handoff." :after #("ask-help") :pattern "consider the writing plans with ?thing")
 (Beat "choose-blythe" "choose-blythe" abel.id
 "Abel asks Blythe to write the note for him and she agrees. He has not put on the gloves yet; the actual card is still blank on the mat. Blythe waits for him to get ready and does not take the card away. Abel may still read and correct the words before he decides who carries them."
 "Abel asks Blythe to write, but the gloves and card have not yet changed." :after #("consider") :group "choice" :pattern "ask blythe to write with ?thing")
 (Beat "wear-gloves" "wear-gloves" abel.id
 "Abel puts on his own blue wool gloves. He keeps them on his hands while Blythe takes the pencil. The gloves remain with their owner: he has not lent them to Blythe or to the visitor. The card is still blank, and the cloth bag stays with Abel."
 "Abel puts on his own gloves while Blythe gets ready to write." :after #("choose-blythe") :pattern "put on the gloves with ?thing")
 (Beat "write-blythe" "write-blythe" blythe.id
 "Blythe writes MEET HERE LATER on the card, saying each word as she makes it. Abel watches from beside the table with his gloves on. She places the actual written card on the separate reading rest so he can inspect it. She does not add an hour or take the card away. The pencil goes back on the table."
 "Blythe writes Abel's three agreed words and places the note on the reading rest." :after #("wear-gloves") :pattern "write abels words with ?thing" :reveal #(#(card rest)))
 (Beat "choose-own" "choose-own" abel.id
 "Abel decides he would like to write the note himself. Blythe agrees to check it with him afterward rather than taking over the pencil. The actual gloves are still in his hand and the card is still blank. Abel says he will put the gloves in his own bag before he begins."
 "Abel chooses to write, but has not yet put away his gloves or written the card." :after #("consider") :group "choice" :pattern "choose to write with ?thing")
 (Beat "stow-gloves" "stow-gloves" abel.id
 "Abel takes his own gloves and puts them in his own cloth bag. The actual pair is now inside the bag that remains with him. He takes the pencil from the table. Blythe keeps her hands clear and waits; neither she nor the visitor has borrowed the gloves. The card remains blank until Abel writes."
 "Abel puts his actual gloves in his own bag before writing." :after #("choose-own") :pattern "put the gloves in the bag with ?thing" :reveal #(#(gloves.id bag.id)))
 (Beat "write-abel" "write-abel" abel.id
 "Abel writes MEET HERE LATER on the card, then places it on the separate reading rest. He puts the pencil down and asks Blythe to check whether he has written what they agreed. He has not given the note away. His gloves remain in his own bag, ready for him to put on later."
 "Abel writes the agreed words and places his note on the reading rest." :after #("stow-gloves") :pattern "write the note with ?thing" :reveal #(#(card rest)))
 (Beat "check-words" "check-words" blythe.id
 "Blythe reads the card aloud: MEET HERE LATER. Abel confirms that HERE means this place on Primrose Road and LATER has no agreed hour yet. ‘That is what I meant,’ he says. Blythe asks what he wants done with the actual note. It remains on the rest while Abel answers; checking the words is not a handoff."
 "Blythe reads the finished words and Abel confirms their limited meaning." :after #("write-abel") :pattern "check the written words with ?thing")
 (Beat "check-words-help" "check-words-help" blythe.id
 "Blythe reads the card aloud: MEET HERE LATER. Abel confirms that HERE means this place on Primrose Road and LATER has no agreed hour yet. ‘That is what I meant,’ he says. Blythe asks what he wants done with the actual note. It remains on the rest while Abel answers; checking the words is not a handoff."
 "Blythe reads the finished words and Abel confirms their limited meaning." :after #("write-blythe") :pattern "check the helped words with ?thing")
 (Beat "offer-carry" "offer-carry" blythe.id
 "Blythe offers to keep the finished card with her as a reminder of their agreement. She says she will not write a time on it. Abel can accept or keep his own card; he has not yet handed it over. His gloves remain on his hands. Blythe waits for his answer without lifting the card from the rest."
 "Blythe offers to carry the finished note but waits for Abel's decision." :after #("check-words-help") :pattern "offer to carry the note with ?thing")
 (Beat "give-blythe" "give-blythe" abel.id
 "Abel asks Blythe to carry the finished note as her reminder and gives her the actual card from the rest. Blythe accepts it. The card still says only MEET HERE LATER; Abel has not chosen an hour. He keeps his own gloves on, and Blythe has not taken or borrowed them."
 "Abel gives Blythe the actual completed note with his agreement." :after #("offer-carry") :pattern "give blythe the note with ?thing" :reveal #(#(card blythe.id)))
 (Beat "check-help" "check-help" blythe.id
 "Blythe holds the actual card and reads the words once more. Abel confirms that he asked her to carry it, not to make a new arrangement for him. He can keep warm in his own gloves. They leave the pencil and rest on the table and keep the public path clear."
 "Blythe holds the note Abel gave her and confirms its limited meaning." :after #("give-blythe") :pattern "check the carried note with ?thing")
 (Beat "finish-help" "finish-help" abel.id
 "Blythe carries the note Abel gave her. Abel wears his own gloves and keeps his bag; the note does not name a time neither person agreed. Blythe helped by writing exactly what Abel asked, and he chose the handoff after reading it."
 "Blythe carries the note and Abel keeps his gloves on." :after #("check-help") :pattern "finish the writing help with ?thing" :group "ending")
 (Beat "take-note" "take-note" abel.id
 "Abel takes the actual note from the reading rest and keeps it himself. Blythe says she will remember their later meeting and does not ask to carry the card. Abel's gloves remain in his bag until he chooses to put them on; he can keep the note without giving away either personal item."
 "Abel takes and keeps the note he wrote himself." :after #("check-words" "write-abel") :pattern "keep the written note with ?thing" :reveal #(#(card abel.id)))
 (Beat "check-own" "check-own" blythe.id
 "Blythe sees Abel holding his own card. She repeats that they have agreed a place but not a time. Abel thanks her for checking the words and says the gloves are still in his bag, so he can put them on when he has put the card away. Blythe does not reach for either."
 "Blythe checks that Abel has kept the note and controls his gloves." :after #("take-note") :pattern "check abels kept note with ?thing")
 (Beat "finish-own" "finish-own" abel.id
 "Abel keeps the note he wrote. His own gloves are in his own bag, and Blythe has helped by checking the words rather than writing or carrying the card. The note records the agreed place without inventing an hour."
 "Abel holds his note and keeps his gloves in his bag." :after #("check-own") :pattern "finish abels own note with ?thing" :group "ending")
 (Beat "ask-location" "ask-location" abel.id "Abel answers about his gloves." "Abel answers about his gloves." :after #("bring-gloves") :pattern "ask ?thing where the gloves are")
 (Beat "ask-card" "ask-card" blythe.id "Blythe answers about the note." "Blythe answers about the note." :after #("prepare") :pattern "ask ?thing where the note is")
 (Beat "ask-plan" "ask-plan" abel.id "Abel answers about his choice." "Abel answers about his choice." :after #("consider") :pattern "ask ?thing what the writing plan is")
 ) :rooms [road.id home.id] :closed [home.id] :cast {abel.id road.id blythe.id road.id} :props {gloves.id home.id bag.id home.id table None card None mat None rest None pencil None cover None}
 :local {table (Entity "feature" "the note writing table" #("writing table" "table") "A small table at the side of Primrose Road.") mat (Entity "feature" "the writing mat" #("writing mat" "mat") "A mat for the blank card.") rest (Entity "feature" "the note reading rest" #("reading rest" "rest") "A rest for reading the finished note.") card (Entity "feature" "the note card" #("note card" "card") "A card for Abel's agreed words.") pencil (Entity "feature" "the note pencil" #("note pencil" "pencil") "A pencil for the note.") cover (Entity "feature" "the folded card cover" #("card cover" "cover") "A separate folded cover at the edge of the table.")}
 :fixtures [gloves.id bag.id table card mat rest pencil cover] :open-holders {table "on" mat "on" rest "on"} :aliases {abel.id #("abel") blythe.id #("blythe") gloves.id #("gloves") bag.id #("cloth bag" "bag")} :answers {"where are abels gloves" glove-answer "where is the note card" card-answer "what is the writing plan" choice-answer "what has blythe checked" report-answer} :village v))
(defclass AbelGloves [base]
 (defn play-beat [self beat] (cond (= beat.id "ask-location") (.play-beat (super) (beat._replace :reply (glove-answer self))) (= beat.id "ask-card") (.play-beat (super) (beat._replace :reply (card-answer self))) (= beat.id "ask-plan") (.play-beat (super) (beat._replace :reply (choice-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item gloves.id) (glove-answer self) (= item card) (card-answer self) True (.description (super) item))))
(setv story-type AbelGloves entry-room road.id anchor-facts #("abel-nunn-gloves" "abel-nunn" "abel-nunn-cloth-bag" "primrose-29-primrose-road" "primrose-road" "blythe-pope")
 walkthroughs {"finish-help" #("ask abel about the note" "ask blythe about writing" "ask abel about the gloves" "bring the gloves with abel" "prepare the note table with blythe" "agree on the words with abel" "discuss writing help with blythe" "consider the writing plans with abel" "ask blythe to write with abel" "put on the gloves with abel" "write abels words with blythe" "check the helped words with blythe" "offer to carry the note with blythe" "give blythe the note with abel" "check the carried note with blythe" "finish the writing help with abel")
 "finish-own" #("ask abel about the note" "ask blythe about writing" "ask abel about the gloves" "bring the gloves with abel" "prepare the note table with blythe" "agree on the words with abel" "discuss writing help with blythe" "consider the writing plans with abel" "choose to write with abel" "put the gloves in the bag with abel" "write the note with abel" "check the written words with blythe" "keep the written note with abel" "check abels kept note with blythe" "finish abels own note with abel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
