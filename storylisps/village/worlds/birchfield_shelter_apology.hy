"Naji decides how to ask Tess for another game."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) shelter (v.fact "lime-fold-shelter") road (v.one shelter.id "street") anwar (v.fact "anwar-hess") naji (v.fact "naji-hess") noel (v.fact "noel-kim") tess (v.fact "tess-lark") table "shelter-apology-table" seat "shelter-apology-seat" page "shelter-apology-page" plan "shelter-apology-plan" reply "shelter-apology-reply" rain "shelter-apology-rain" cover "shelter-apology-dry-place" hand "shelter-apology-first-line" endline "shelter-apology-question-line")
(assert (= (get shelter.fields "access") "public"))
(assert (shelter.allowed? "manage" anwar.id))
(assert (in naji.id (anwar.targets "child")))
(assert (in tess.id (noel.targets "neighbor")))
(setv entry-room road.id anchor-facts #("lime-fold-shelter" "orchard-bank" "anwar-hess" "naji-hess" "noel-kim" "tess-lark"))
(defn words [w] (cond (in "ask-question" w.story) "Naji wants to say sorry for missing Tess's turn and ask whether Tess would like another game." (in "say-sorry" w.story) "Naji has chosen words for the apology, but has not yet chosen the question." True "Naji has not yet chosen what to say to Tess."))
(defn answer [w] (cond (in "noel-reply" w.story) "Noel brought back Tess's answer: Tess would like another game, and wants Naji to ask about a time together." (in "naji-reply" w.story) "Tess told Naji she would like another game, and they will choose a time together." (in "noel-tell" w.story) "Noel gave Naji's words to Tess; Noel has not yet returned with Tess's answer." (in "naji-tell" w.story) "Naji gave Tess the apology and question; Tess has not yet answered." True "Tess has not yet answered Naji's question."))
(defn choice [w] (cond (in "noel-choice" w.story) "Naji asked Noel to take the spoken message while Naji kept the page in the shelter." (in "naji-choice" w.story) "Naji chose to wait in the shelter and speak to Tess in person after the rain." True "Naji has not yet chosen how to speak to Tess."))
(setv story-type (connected-story "A Turn to Say Sorry" road.id
 "Naji missed a promised game turn with Tess and wants to say sorry. Rain begins as the neighbors meet near the public Lime Fold Shelter. Naji can ask Noel to take his spoken words to Tess while he waits with the page, or wait for the rain to end and speak to Tess himself. Tess chooses her own answer in either plan."
 "Help Naji find his words and follow his choice for saying them."
 {"noel-end" #("noel-takes-the-message" "Noel takes Naji's words to Tess and brings the answer back.") "naji-end" #("naji-speaks-in-person" "Naji waits for the rain and speaks to Tess himself.")}
 #((Beat "heard" "hear-game" anwar.id
 "On Orchard Bank, Naji tells Anwar that he missed a promised game turn with Tess. 'I didn't say anything when I saw her last,' he says. Rain begins, and Anwar suggests using the public Lime Fold Shelter while Naji decides what to say. Noel and Tess are nearby on the street."
 "Naji wants to make up for a missed turn." :reveal #(#(anwar.id shelter.id) #(naji.id shelter.id) #(noel.id shelter.id) #(tess.id road.id) #(table shelter.id) #(seat shelter.id) #(cover table) #(page naji.id) #(rain road.id)) :pattern "ask ?thing about the missed game")
 (Beat "hear-naji" "hear-naji" naji.id
 "Inside the shelter, Naji keeps his page at the dry place on the table. Noel comes in too; Tess stays on Orchard Bank under her own cover. 'I want to say I am sorry,' Naji says, 'but I don't want Tess to think that means she must play again.' Anwar says Tess can answer for herself."
 "Naji wants to apologize without deciding for Tess." :after #("heard") :reveal #(#(page cover)) :pattern "ask ?thing about tess")
 (Beat "say-sorry" "say-sorry" naji.id
 "Naji writes, 'I am sorry I missed your turn.' He leaves room below for a question. 'That part is mine to say,' he tells Noel. The page stays in the shelter; the question has not yet been chosen."
 "Naji wrote the apology." :after #("hear-naji") :reveal #(#(hand page)) :pattern "write the apology with ?thing")
 (Beat "ask-question" "write-question" naji.id
 "Naji adds, 'Would you like another game?' Anwar reads it back and asks whether Tess may say no. 'Yes,' Naji says. 'I want to ask, not decide for her.' The two lines are on the page; neither has been sent yet."
 "Naji added a question Tess can answer freely." :after #("say-sorry") :reveal #(#(endline page)) :pattern "write the question with ?thing")
 (Beat "ask-plans" "ask-plans" noel.id
 "Noel says he can take those words to Tess now and return with Tess's answer, if Naji wants. Naji can also wait in the shelter until the rain ends and speak to Tess himself. 'You may say it for me, but please use my words,' Naji says. Noel agrees. Anwar says the choice belongs to Naji."
 "Noel offered to carry Naji's words or let him speak later." :after #("ask-question") :pattern "ask ?thing about the message plans")
 (Beat "noel-choice" "choose-noel" naji.id
 "Naji asks Noel to take the spoken message. He keeps the written page at the shelter and reads both lines to Noel: the apology and the question. Noel repeats them back. He has not left the shelter or spoken to Tess yet."
 "Naji chose Noel to take the spoken message." :after #("ask-plans") :group "plan" :pattern "ask noel to carry the words with ?thing")
 (Beat "noel-tell" "tell-tess" noel.id
 "Noel goes out to Tess on Orchard Bank. 'Naji says he is sorry he missed your turn,' he says. 'Would you like another game?' Tess has heard the words, but has not answered yet. Naji remains in the shelter with his page."
 "Noel gave Tess Naji's apology and question." :after #("noel-choice") :reveal #(#(noel.id road.id)) :pattern "carry the words to tess with ?thing")
 (Beat "noel-reply" "hear-noel" noel.id
 "Tess tells Noel, 'Yes, I would like another game. We can choose a time together.' Noel returns to the shelter and tells Naji exactly that. Naji smiles but does not invent a time for Tess. The page remains at the dry place."
 "Noel brought back Tess's answer." :after #("noel-tell") :reveal #(#(noel.id shelter.id)) :pattern "bring the answer with ?thing")
 (Beat "noel-end" "finish-noel" anwar.id
 "Anwar writes that Noel carried Naji's apology and question and returned with Tess's yes. Naji keeps his page at the shelter. Tess has agreed to another game, not to a time already chosen; Naji says he will choose that with Tess later."
 "Noel carried the message and returned with Tess's answer." :after #("noel-reply") :reveal #(#(plan table)) :pattern "finish the carried message with ?thing")
 (Beat "naji-choice" "choose-naji" naji.id
 "Naji decides to speak to Tess himself. He and Noel stay in the shelter while the rain continues. The page remains at the dry place; Tess has not heard the apology or answered the question yet. Naji says he would rather wait and use his own voice."
 "Naji chose to wait and speak himself." :after #("ask-plans") :group "plan" :pattern "wait to speak with ?thing")
 (Beat "rain-ends" "end-rain" anwar.id
 "After a while the rain ends. Anwar looks outside and tells Naji the rain has stopped for now. Naji takes his page from the dry place, ready to speak to Tess. He has not yet gone to Tess or sent the words."
 "The rain stopped and Naji took his page." :after #("naji-choice") :reveal #(#(rain None) #(page naji.id)) :pattern "check the rain with ?thing")
 (Beat "naji-tell" "naji-tell" naji.id
 "Naji goes out to Tess on Orchard Bank. 'I am sorry I missed your turn,' he says. 'Would you like another game?' Tess has heard him but has not answered yet. Naji holds his page; Noel and Anwar remain in the shelter."
 "Naji spoke his apology and question to Tess." :after #("rain-ends") :reveal #(#(naji.id road.id)) :pattern "speak to tess with ?thing")
 (Beat "naji-reply" "hear-tess" tess.id
 "Tess says, 'Yes, I would like another game. We can choose a time together.' Naji thanks Tess for answering and does not claim they have already set a time. He still holds his page on Orchard Bank."
 "Tess answered Naji in person." :after #("naji-tell") :pattern "hear the answer with ?thing")
 (Beat "naji-end" "finish-naji" naji.id
 "Naji returns to the shelter with his page and tells Anwar what Tess said. Anwar writes that Naji waited for the rain and spoke for himself. Tess agreed to another game; the two still need to choose a time together. Noel says he is glad Naji found the words."
 "Naji spoke to Tess and returned with the answer." :after #("naji-reply") :reveal #(#(naji.id shelter.id) #(plan table)) :pattern "finish the direct message with ?thing")
 (Beat "detail-shelter" "detail-shelter" anwar.id "Anwar manages the public Lime Fold Shelter. The roof gives the group a place to wait while the rain passes, and the table has a dry place for Naji's page. The shelter is open to others too; Naji does not claim the whole space for his message." "Anwar described the shelter." :after #("ask-plans") :pattern "ask ?thing about the shelter")
 (Beat "detail-rain" "detail-rain" noel.id "Noel remembers the rain that brought them into the shelter. He is willing to step out to Tess if Naji asks him to take the words. If Naji prefers to speak himself, he can wait in the shelter and check later. Neither plan makes a promise about how long the rain will last." "Noel described the rain." :after #("ask-plans") :pattern "ask ?thing about the rain")
 (Beat "detail-page" "detail-page" naji.id "Naji says the page is his. It holds the apology and the question he chose. Noel may carry those words by speaking them if Naji asks, but the page can stay at the dry place. Naji can take it with him if he chooses to speak himself." "Naji described his page." :after #("ask-plans") :pattern "ask ?thing about the page")
 (Beat "detail-apology" "detail-apology" naji.id "Naji says he is sorry he missed Tess's game turn. He is not asking Noel or Anwar to decide how Tess should answer. He wants Tess to hear his own words, whether Noel carries them or Naji says them in person." "Naji described his apology." :after #("ask-plans") :pattern "ask ?thing about saying sorry")
 (Beat "detail-question" "detail-question" naji.id "Naji asks whether Tess would like another game. He says Tess may say yes or no. Even a yes would not set a time; that would need another choice together. Anwar agrees to keep the question open until Tess answers." "Naji described his question." :after #("ask-plans") :pattern "ask ?thing about the question")
 (Beat "detail-noel" "detail-noel" noel.id "Noel recalls his offer to repeat Naji's words and bring back Tess's own answer. He offered to stay in the shelter too, if Naji wanted to wait and speak himself. Any time for a game is for Tess and Naji to choose." "Noel described his offer." :after #("ask-plans") :pattern "ask ?thing about carrying the words")
 (Beat "detail-direct" "detail-direct" naji.id "Naji explains why he considered speaking himself. He wanted Tess to hear his own voice. The plan meant keeping the page dry in the shelter until the rain stopped, then bringing it out to Tess." "Naji described speaking in person." :after #("ask-plans") :pattern "ask ?thing about speaking in person")
 (Beat "detail-tess" "detail-tess" noel.id "Noel points to Orchard Bank outside the shelter, where Tess can hear the words and answer for herself. 'Any time is for Tess and Naji to choose together,' he says." "Noel described where Tess is." :after #("ask-plans") :pattern "ask ?thing about tess outside")
 (Beat "detail-table" "detail-table" anwar.id "Anwar shows the table and its dry place under the shelter roof. Naji can leave his page there while thinking or while Noel takes the words. The table is a public place; keeping the page dry does not mean anyone else may take it." "Anwar described the dry place." :after #("ask-plans") :pattern "ask ?thing about the dry place")
 (Beat "detail-lines" "detail-lines" naji.id "Naji points to the two lines on his page. One says he is sorry for missing the turn; the other asks whether Tess wants another game. He wants both parts carried together so the apology does not become a demand for a particular answer." "Naji described his two lines." :after #("ask-plans") :pattern "ask ?thing about the two lines")
 (Beat "detail-note" "detail-note" anwar.id "Anwar says his note needs to name who carried the words and what Tess actually answered. 'There is room for a time when Tess and Naji choose one,' he says." "Anwar described the note." :after #("ask-plans") :pattern "ask ?thing about the note")
 (Beat "detail-choice" "detail-choice" noel.id "Noel compares the plans. He can take Naji's exact words to Tess while the rain is still falling, so Naji stays dry but speaks through a friend. Naji can wait and speak directly, which takes longer but uses his own voice. Tess decides the answer either way." "Noel compared the two message plans." :after #("ask-plans") :pattern "ask ?thing what the message plans change")
 ) :rooms [road.id shelter.id] :cast {anwar.id road.id naji.id road.id noel.id road.id tess.id road.id} :props {table None seat None page None plan None rain None cover None hand None endline None}
 :local {table (Entity "feature" "the shelter message table" #("message table" "table") "A public table beneath the shelter roof.") seat (Entity "feature" "the shelter waiting seat" #("waiting seat" "seat") "A place to wait while it rains.") cover (Entity "feature" "the dry page place" #("dry place") "A place on the table where Naji can keep his page dry.") page (Entity "feature" "Naji's message page" #("message page" "page") "Naji's page for his apology and question.") hand (Entity "feature" "the apology line" #("apology line") "I am sorry I missed your turn.") endline (Entity "feature" "the question line" #("question line") "Would you like another game?") rain (Entity "feature" "the rain outside" #("rain") "Rain falling on Orchard Bank.") plan (Entity "feature" "the message plan note" #("plan note" "note") "Anwar's note of who spoke and what Tess answered.")}
 :fixtures [table seat cover page hand endline rain plan] :open-holders {table "on" seat "on" cover "on" page "on"} :aliases {anwar.id #("anwar") naji.id #("naji") noel.id #("noel") tess.id #("tess")}
 :answers {"what words did naji choose" words "what did tess answer" answer "how did naji choose to speak" choice "where is the message page" (fn [w] (at-item w page)) "where is noel" (fn [w] (at-item w noel.id)) "where is naji" (fn [w] (at-item w naji.id))} :village v))
(defclass ShelterApology [story-type]
 (defn play-beat [self beat]
  (when (and (= beat.id "detail-question")
             (or (in "noel-reply" self.story) (in "naji-reply" self.story)))
   (setv beat (beat._replace :reply
    "Naji asked whether Tess would like another game. Tess said yes. 'I still need to ask her about a time,' Naji says. 'We can choose that together.'")))
  (.play-beat (super) beat))
 (defn description [self item]
  (cond
   (and (= item page) (in "ask-question" self.story)) "Naji wrote: I am sorry I missed your turn. Would you like another game?"
   (and (= item page) (in "say-sorry" self.story)) "Naji wrote: I am sorry I missed your turn. The question has not been added."
   (and (= item plan) (in "noel-end" self.story)) "Noel carried Naji's words and returned with Tess's yes; the time is still to be chosen."
   (and (= item plan) (in "naji-end" self.story)) "Naji waited for the rain and heard Tess's yes himself; the time is still to be chosen."
   True (.description (super) item))))
(setv story-type ShelterApology)
(setv walkthroughs {"noel-end" #("ask anwar about the missed game" "go to lime fold shelter" "ask naji about tess" "write the apology with naji" "write the question with naji" "ask noel about the message plans" "ask noel to carry the words with naji" "carry the words to tess with noel" "go to orchard bank" "bring the answer with noel" "go to lime fold shelter" "finish the carried message with anwar") "naji-end" #("ask anwar about the missed game" "go to lime fold shelter" "ask naji about tess" "write the apology with naji" "write the question with naji" "ask noel about the message plans" "wait to speak with naji" "check the rain with anwar" "speak to tess with naji" "go to orchard bank" "hear the answer with tess" "finish the direct message with naji" "go to lime fold shelter")})
(setv optional-walkthroughs {"naji-end" #("ask anwar about the missed game" "go to lime fold shelter" "ask naji about tess" "write the apology with naji" "write the question with naji" "ask noel about the message plans" "ask anwar about the shelter" "ask noel about the rain" "ask naji about the page" "ask naji about saying sorry" "ask naji about the question" "ask noel about carrying the words" "ask naji about speaking in person" "ask noel about tess outside" "ask anwar about the dry place" "ask naji about the two lines" "ask anwar about the note" "ask noel what the message plans change" "wait to speak with naji" "check the rain with anwar" "speak to tess with naji" "go to orchard bank" "hear the answer with tess" "finish the direct message with naji" "go to lime fold shelter")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
