"A library visitor corrects a name while a label is being prepared."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) drawer (v.fact "cress-steps-library-label-drawer") library (v.one drawer.id "building") lane (v.one drawer.id "street") tab (v.fact "cress-steps-library-label-drawer-index-tab") sam (v.one library.id "stewards") hal (v.fact "hal-amin") ivy (v.fact "ivy-amin") counter "label-name-counter" first "label-name-first" second "label-name-second" draft "label-name-draft" corrected "label-name-corrected" cover "label-name-cover" card "label-name-card" notice "label-name-notice" shelf "label-name-shelf" envelope "label-name-envelope" file "label-name-file" question "label-name-question")
(assert (= "public" (get drawer.fields "access")))
(assert (= "public" (get library.fields "access")))
(assert (library.allowed? "manage" sam.id))
(assert (in hal.id (library.targets "workers")))
(assert (= library.id (tab.one "owner")))
(assert (= drawer.id (tab.one "kept-at")))
(assert (tab.allowed? "shift" sam.id))
(assert (not (tab.allowed? "take" ivy.id)))
(defn name-answer [w] (cond (in "correct-name" w.story) "Ivy says the story is The Red Boat, not The Blue Boat. The corrected name is her own memory; no library book has yet been found." (in "hear-name" w.story) "Ivy first remembered The Blue Boat, but has not yet checked that name against her picture." True "Ivy has not yet given a remembered story name."))
(defn draft-answer [w] (cond (in "finish-cover" w.story) "The corrected name is visible on the cover over the first draft; the first draft remains beneath it at the library counter." (in "finish-file" w.story) "The corrected name is on a fresh card at the counter; the first draft is in the file envelope." (in "write-corrected" w.story) "The corrected name is on a separate card; the first draft still says The Blue Boat." (in "make-draft" w.story) "The first draft says The Blue Boat; no correction is on the counter yet." True "No name draft has been made."))
(defn search-answer [w] (cond (in "ask-search" w.story) "Sam will use Ivy's corrected name as a clue, not as proof of a particular book. The library search is still to come." True "No search has been agreed, and the remembered name alone does not identify a book."))
(setv story-type (connected-story "The Name on the Card" lane.id
 "Ivy wants to help Hal make a question card for a story she remembers. At the public Label Drawer, Sam offers a blank label and a way to keep a correction visible. Ivy's memory changes when she sees her own picture, so the group must choose how to show the corrected words without pretending they have already found the book."
 "Listen to Ivy, make a draft, hear her correction, and help her choose how the question will be shown."
 {"finish-cover" #("finish-cover" "A corrected cover shows Ivy's name for the story while keeping the first draft underneath.") "finish-file" #("finish-file" "A fresh corrected card is shown and the first draft is kept in a separate file.")}
 #(
 (Beat "ask-sam" "ask-sam" sam.id
 "Sam manages Cress Steps Library at 42 Cress Lane. Ivy has come with Hal, who works here, to ask about a story she remembers. Sam suggests making a question card at the public Label Drawer so that someone can help look later. ‘The card is a question, not a promise that we already know the answer,’ they say. Ivy agrees to give the words she remembers."
 "Sam offers to help make a question card at the public drawer." :pattern "ask ?thing about the question")
 (Beat "hear-name" "hear-name" ivy.id
 "Ivy says she remembers a story called The Blue Boat. She recalls a little boat beside a house and has brought her own drawing of that scene. ‘It may not be exactly the same,’ she says, holding the drawing by its edge. Hal asks whether he should write the name now. Ivy agrees, as long as she can change it if the picture reminds her of something else."
 "Ivy first remembers The Blue Boat and reserves the right to change it." :after #("ask-sam") :pattern "ask ?thing about the story" :reveal #(#(first ivy.id)))
 (Beat "ask-hal" "ask-hal" hal.id
 "Hal says Ivy's drawing belongs to her and she decides whether to show it. He will help write a label, but does not claim the name is correct just because it is written down. ‘If a word changes, we should make the change easy to see,’ he says. Sam says the library has blank cards at the public counter and the existing index tab should stay at its drawer."
 "Hal will help Ivy write without treating her first memory as a confirmed title." :after #("hear-name") :pattern "ask ?thing about the card")
 (Beat "visit-drawer" "visit-drawer" sam.id
 "Sam leads Ivy and Hal from Cress Lane through the public library to the public Label Drawer. The cream index tab belongs to the library and is kept here. Sam may shift it, but Ivy cannot take it. They leave the tab where it helps readers find labels and put a separate blank card on the public counter."
 "The group reaches the public drawer; its library tab remains in place." :after #("ask-hal") :pattern "visit the label drawer with ?thing" :reveal #(#(sam.id drawer.id) #(hal.id drawer.id) #(ivy.id drawer.id) #(counter drawer.id) #(shelf drawer.id) #(card counter) #(envelope counter)))
 (Beat "check-tab" "check-tab" sam.id
 "Sam points out the library's index tab without lifting it. ‘This points to a group of labels. It is not a label for Ivy's story, and the words behind it should stay visible.’ Ivy looks along the drawer and sees the tab where it belongs. Hal sets the blank card beside the counter rather than covering the library tab with it."
 "The library tab stays at its drawer and the blank card is separate." :after #("visit-drawer") :pattern "check the index tab with ?thing")
 (Beat "make-draft" "make-draft" hal.id
 "With Ivy's permission Hal writes THE BLUE BOAT on the first draft card. Ivy reads it aloud and says that is what she remembers for now. Sam places the draft on the counter rather than filing it as a confirmed title. The card is visible to the group; Ivy still holds her drawing. Nothing in the drawer has been changed."
 "The first draft records Ivy's first remembered name." :after #("check-tab") :pattern "write the first name with ?thing" :reveal #(#(draft counter)))
 (Beat "look-picture" "look-picture" ivy.id
 "Ivy lays her own drawing beside the draft. There is a red boat beside a house. ‘I drew this just after hearing the story,’ she says. Hal points out the color without telling her which name she must choose. The picture is a prompt for Ivy's memory, not a library record, and Sam leaves the draft on the counter while Ivy looks again."
 "Ivy's own drawing shows a red boat; the draft still has her first words." :after #("make-draft") :pattern "study the drawing with ?thing" :reveal #(#(first counter)))
 (Beat "correct-name" "correct-name" ivy.id
 "Ivy studies the red boat. ‘I said blue, but I remember it now: The Red Boat. Please change that part.’ Hal repeats the words to make sure he has heard her. Ivy nods. Sam says they can keep the first draft without leaving the wrong color as the visible question. Nobody has looked for the book yet, and Ivy's changed memory does not prove which book she heard."
 "Ivy changes the remembered color from blue to red." :after #("look-picture") :pattern "hear the change from ?thing" :reveal #(#(question counter)))
 (Beat "write-corrected" "write-corrected" hal.id
 "Hal writes THE RED BOAT on a second card and asks Ivy to read it. She says the words now match what she wants to ask. The first draft still reads THE BLUE BOAT; Hal does not quietly rub it out or change the old card. The two actual cards lie separately on the counter while Ivy decides what should be visible to the next reader."
 "A second card carries Ivy's corrected words; the first remains unchanged." :after #("correct-name") :pattern "write the corrected name with ?thing" :reveal #(#(corrected counter)))
 (Beat "test-cover" "test-cover" sam.id
 "Sam shows Ivy a loose paper cover on an empty practice card. It can sit over old writing while leaving the new words visible on top. Ivy lifts and replaces the cover herself; the writing beneath is still there. Sam says she could put the corrected card on a cover over the first draft, or show the corrected card by itself and put the first draft into a separate file envelope."
 "A loose cover can hide an old line without changing it." :after #("write-corrected") :pattern "test the loose cover with ?thing" :reveal #(#(cover counter) #(second counter)))
 (Beat "ask-search" "ask-search" sam.id
 "Ivy asks what happens when somebody sees her card. Sam says they will use The Red Boat as a clue in a later library search. They might find more than one story with similar words, or none, so they will ask Ivy again before saying a book is the one she remembers. Ivy likes that the question can stay a question. Hal agrees not to mark a book as found."
 "The corrected words are a clue for a later search, not a confirmed match." :after #("test-cover") :pattern "ask ?thing about the search")
 (Beat "discuss" "discuss" ivy.id
 "Ivy compares the two ways to leave the question. A cover keeps the first draft close under the corrected words; a separate card and file put the old words away from the visible question. Sam can make either arrangement at the public counter and keep the library index tab in its proper place. Ivy may choose, and Hal will follow her choice rather than deciding for her."
 "Ivy can choose a corrected cover or a fresh card with a separate file." :after #("ask-search") :pattern "discuss the two cards with ?thing")
 (Beat "finish-cover" "finish-cover" ivy.id
 "Ivy chooses the cover. Hal places the first draft under it, and Ivy puts the corrected card on top. THE RED BOAT is visible; THE BLUE BOAT remains underneath, where it can be checked if someone asks how the question changed. Sam leaves the small stack at the counter for the later search. Ivy takes back her drawing. The library tab has not moved."
 "The corrected card is visible over the first draft, and Ivy keeps her drawing." :after #("discuss") :group "ending" :pattern "show the corrected cover with ?thing" :reveal #(#(draft counter) #(cover draft) #(corrected cover) #(notice counter) #(first ivy.id)))
 (Beat "finish-file" "finish-file" ivy.id
 "Ivy chooses the separate card. Hal puts the first draft into the file envelope and places it on the shelf Sam points out. Ivy leaves the corrected card on the public counter, where THE RED BOAT is visible for the later search. She takes back her own drawing. The envelope keeps the first words without making them the current question, and the library tab has not moved."
 "The corrected card is shown and the first draft is filed separately." :after #("discuss") :group "ending" :pattern "show the separate card with ?thing" :reveal #(#(draft envelope) #(envelope shelf) #(corrected counter) #(file shelf) #(first ivy.id)))
 (Beat "ask-memory" "ask-memory" ivy.id
 "Ivy says seeing her own drawing helped her notice that she had said the wrong color. She does not know whether a book in the library has the same name, and she does not ask anyone to treat her drawing as a record of every page. ‘I can tell you what I remember,’ she says, ‘and I can tell you when I change my mind.’"
 "Ivy distinguishes her own memory from a confirmed library match." :after #("correct-name") :pattern "ask ?thing about the memory")
 (Beat "ask-tab" "ask-tab" sam.id
 "Sam explains that the cream tab is the library's own index tab. It stays at the drawer, where its ordinary job is to help readers find a group of labels. The question cards are separate pieces of paper. Sam may shift the tab if needed, but neither the visitor nor Ivy needs to take it for this question."
 "The library index tab remains at the drawer." :after #("check-tab") :pattern "ask ?thing about the tab")
 (Beat "ask-old" "ask-old" hal.id
 "Hal points out that the first draft keeps Ivy's earlier words, THE BLUE BOAT. It is not evidence that the corrected name is wrong; it records what she said before looking at her drawing. The new card says THE RED BOAT. Hal says either arrangement can preserve the first words while making the corrected question plain."
 "The two cards record different moments in Ivy's memory." :after #("write-corrected") :pattern "ask ?thing about the old words")
 ) :rooms [lane.id library.id drawer.id] :cast {sam.id lane.id hal.id lane.id ivy.id lane.id} :props {tab.id drawer.id counter None first None second None draft None corrected None cover None card None notice None shelf None envelope None file None question None}
 :local {counter (Entity "feature" "public label counter" #("label counter") "A public counter beside the Label Drawer.") first (Entity "feature" "Ivy's boat drawing" #("boat drawing") "Ivy's own drawing shows a red boat beside a house.") second (Entity "item" "empty practice card" #("practice card") "An empty card used to try the cover.") draft (Entity "feature" "first name draft" #("first draft") "The first draft reads THE BLUE BOAT.") corrected (Entity "feature" "corrected name card" #("corrected card") "The corrected card reads THE RED BOAT.") cover (Entity "feature" "loose paper cover" #("paper cover") "A loose cover that can hold a card over the first draft.") card (Entity "item" "blank label card" #("blank card") "A spare blank label for the question.") notice (Entity "item" "cover arrangement note" #("cover note") "The corrected words are visible; the first draft is beneath the cover.") shelf (Entity "feature" "question file shelf" #("file shelf") "Sam's chosen place for a file envelope.") envelope (Entity "feature" "first draft envelope" #("file envelope") "An envelope for keeping the first draft separately.") file (Entity "item" "separate file note" #("file note") "The old draft is in the file; the corrected card is at the counter.") question (Entity "item" "changed memory note" #("memory note") "Ivy changed the remembered color from blue to red.")}
 :fixtures [tab.id counter first second draft corrected cover card notice shelf envelope file question] :open-holders {counter "on" shelf "on" draft "on" cover "on" envelope "in"} :aliases {sam.id #("sam") hal.id #("hal") ivy.id #("ivy") tab.id #("index tab")} :answers {"name" name-answer "draft" draft-answer "search" search-answer "where is the first draft" (fn [w] (at-item w draft)) "where is the corrected card" (fn [w] (at-item w corrected))} :village v))
(setv entry-room lane.id anchor-facts #("cress-steps-library-label-drawer" "cress-steps-library-label-drawer-index-tab" "cress-steps-library" "cress-lane" "sam-flint" "hal-amin" "ivy-amin"))
(setv common #("ask sam about the question" "ask ivy about the story" "ask hal about the card" "visit the label drawer with sam" "go to cress steps library" "go to label drawer" "check the index tab with sam" "write the first name with hal" "study the drawing with ivy" "hear the change from ivy" "write the corrected name with hal" "test the loose cover with sam" "ask sam about the search" "discuss the two cards with ivy"))
(setv walkthroughs {"finish-cover" (+ common #("show the corrected cover with ivy")) "finish-file" (+ common #("show the separate card with ivy"))})
(setv optional-walkthroughs {"finish-cover" (+ common #("ask ivy about the memory" "ask sam about the tab" "ask hal about the old words" "show the corrected cover with ivy"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
