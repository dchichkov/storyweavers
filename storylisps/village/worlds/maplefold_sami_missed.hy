"Sami and Lise decide what to do after a missed meeting."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) sami (village.fact "sami-park") lise (village.fact "lise-clay") tao (village.fact "tao-park") pencil (village.fact "sami-park-pencil") shelter (village.fact "elm-turn-shelter") street (village.one shelter.id "street") cue "missed-speaking-cue" card "missed-new-time-card" note "missed-check-note")
(setv departure (village.fact "acorn-row"))
(assert (= (get shelter.fields "access") "public"))
(assert (in lise.id (shelter.targets "stewards")))
(assert (in lise.id (sami.targets "neighbor")))
(assert (in tao.id (sami.targets "child")))
(assert (= (pencil.one "owner") sami.id))
(assert (pencil.allowed? "lend" sami.id))
(assert (in departure.id (street.targets "joins")))
(setv entry-room street.id anchor-facts #("sami-park" "sami-park-pencil" "lise-clay" "tao-park" "elm-turn-shelter" "elm-turn" "acorn-row"))
(defn outcome [w] (cond (in "now-end" w.story) "Lise practiced one opening now. Sami left later for his errand; the full practice remains for another time." (in "later-end" w.story) "Lise chose a full practice tomorrow at four. Sami set a reminder and a plan to tell her if delayed; they did not practice today." True "Sami and Lise have not yet settled what follows the missed meeting."))
(defn missed [w] (if (in "heard-lise" w.story) "Sami missed the agreed meeting. Lise waited, and he said sorry without asking her to pretend it did not matter." "Lise has not yet described the missed meeting."))
(setv story-type
 (connected-story "The Meeting Sami Missed" street.id
  "Sami and Lise agreed to meet at Elm Turn Shelter so she could practice an opening for a talk. Sami missed the time; Lise waited and then left. They meet now on Elm Turn. Sami wants to make it right, but Lise has another task soon. She can use a few minutes for one opening now, making Sami leave later for his errand, or agree on a longer practice tomorrow."
  "Hear Lise, make a concrete plan together, and do the work that fits today."
  {"now-end" #("one-opening-now" "Lise practiced one opening today.") "later-end" #("practice-tomorrow" "A longer practice was set for tomorrow.")}
  #((Beat "heard" "ask-meeting" sami.id
      "Sami says, ‘Lise and I agreed to meet at the shelter. I lost track of the time and did not come. I should have told her.’ Tao says Lise has returned to Elm Turn but has another task soon. Sami asks to hear from her before deciding what to offer."
      "Sami acknowledged that he missed the meeting." :pattern "ask ?thing about the meeting")
    (Beat "heard-lise" "ask-wait" lise.id
      "Lise says, ‘I waited and did not know if you were coming. I needed to practice my opening, and I did not know what to do while I stood there.’ Sami says he is sorry and does not ask her to treat the missed meeting as nothing. Lise says she has a few minutes now, or can arrange a longer practice tomorrow if the time is clear."
      "Lise described waiting; Sami said sorry." :after #("heard") :pattern "ask ?thing about waiting")
    (Beat "compare" "ask-plans" tao.id
      "Tao says Sami can delay his errand a few minutes for one short opening now, if Lise wants. A longer practice needs another time; Sami suggests four tomorrow and offers to set a reminder. Lise asks what happens if he is delayed again. Sami says he will tell her before the agreed time if he knows he cannot make it."
      "A short practice now or a longer one tomorrow has different costs." :after #("heard-lise") :pattern "ask ?thing about the plans")
    (Beat "detail-promise" "detail-promise" sami.id
      "Sami says he agreed to meet Lise at the shelter and listen to her opening. He lost track of the time and did not send word. Lise says an apology matters, but she also needs a plan she can use. Sami agrees to hear what she has time for before offering one."
      "The group discussed promise." :after #("compare") :pattern "ask ?thing about the promise")
    (Beat "detail-wait" "detail-wait" lise.id
      "Lise says she waited long enough to miss part of another task, then left when Sami did not come. She did not know whether he was delayed or had forgotten. Sami says he should have told her as soon as he knew. She does not have to call that wait useful."
      "The group discussed wait." :after #("compare") :pattern "ask ?thing how long she waited")
    (Beat "detail-talk" "detail-talk" lise.id
      "Lise wants to practice the first words of a talk before giving it to others. She does not need Sami to write it for her. One short try today could help with the opening; a longer meeting tomorrow would leave time for the rest. She wants to choose how to use her limited time."
      "The group discussed talk." :after #("compare") :pattern "ask ?thing about the talk")
    (Beat "detail-errand" "detail-errand" sami.id
      "Sami has an errand today. He can leave a few minutes later if Lise wants one opening now, but cannot offer a full practice before it. If she chooses tomorrow, he can leave now and prepare for the longer meeting. He will not promise both a full practice and the earlier start."
      "The group discussed errand." :after #("compare") :pattern "ask ?thing about the errand")
    (Beat "detail-four" "detail-four" tao.id
      "Tao asks Sami and Lise to name both a time and a place if they wait. Sami offers four tomorrow at Elm Turn Shelter. Lise asks for a note she can keep. Sami will make a separate reminder for himself so the only copy is not in her hands."
      "The group discussed four." :after #("compare") :pattern "ask ?thing about tomorrow at four")
    (Beat "detail-delay" "detail-delay" lise.id
      "Lise says she does not want to wait without knowing again. Sami says if he knows before four that he cannot arrive, he will tell her before the agreed time and ask for a new one. Lise accepts that as a plan for a known delay, not a promise he can predict everything."
      "The group discussed delay." :after #("compare") :pattern "ask ?thing about another delay")
    (Beat "detail-note" "detail-note" sami.id
      "Sami will use his own pencil to write a separate card if Lise chooses tomorrow. It can name four, the shelter, and the plan to tell her if he knows he is delayed. The pencil stays his. Lise can take the card without taking his work or relying on an open “later.”"
      "The group discussed note." :after #("compare") :pattern "ask ?thing about the time card")
    (Beat "detail-short" "detail-short" lise.id
      "Lise says one try today would not cover the whole talk. She wants Sami to listen and let her find a lost word herself if she asks for time. A short cue can carry the opening home. Sami agrees to delay his errand a few minutes if she chooses that plan."
      "The group discussed short." :after #("compare") :pattern "ask ?thing about one opening")
    (Beat "detail-long" "detail-long" lise.id
      "Lise would like to practice the opening and the rest of the talk without rushing. Tomorrow at four could give them that time, but she would not get a real try today. She asks Sami to make the new meeting specific and to take responsibility for a reminder."
      "The group discussed long." :after #("compare") :pattern "ask ?thing about the longer practice")
    (Beat "detail-voice" "detail-voice" tao.id
      "Tao suggests Sami ask before supplying a word when Lise pauses. Lise says sometimes she wants a moment to find it herself. Sami agrees not to take over the talk. Tao can listen too, then say what part was clear instead of pretending the whole talk was practiced."
      "The group discussed voice." :after #("compare") :pattern "ask ?thing how sami can listen")
    (Beat "detail-trust" "detail-trust" lise.id
      "Lise says hearing Sami name what happened helps; she also wants him to do what they agree next. A short practice now is one action, while a time and reminder make a later plan specific. Neither gives back her waiting time. Sami says he understands she can choose either."
      "The group discussed trust." :after #("compare") :pattern "ask ?thing what would help now")
    (Beat "detail-place" "detail-place" tao.id
      "Tao points to the public Elm Turn Shelter where the missed meeting was supposed to happen. Lise helps manage the shelter and can choose whether to use its public area for a later practice. Today they can speak on the street nearby; no one needs to move the shelter’s marker."
      "The group discussed place." :after #("compare") :pattern "ask ?thing about the shelter")
    (Beat "detail-reminder" "detail-reminder" sami.id
      "Sami says he will keep his own reminder if they choose tomorrow. It will name the time and the need to tell Lise before four if he knows he is delayed. Tao asks whether writing it proves he will arrive. Sami says no; it is a step he can take, and he remains responsible."
      "The group discussed reminder." :after #("compare") :pattern "ask ?thing about his reminder")
    (Beat "detail-choice" "detail-choice" lise.id
      "Lise says one opening now gives her a real try and delays Sami’s errand, while tomorrow gives a longer practice but makes her wait. Sami says he can accept either plan. Tao asks Lise not to call the later practice complete before it happens."
      "The group discussed choice." :after #("compare") :pattern "ask ?thing what each plan gives")
    (Beat "detail-feeling" "detail-feeling" lise.id
      "Lise wants Sami to understand that she waited without information. She does not want Tao to decide how she should feel or Sami to rush past it. Sami listens and says he will name the missed meeting when they agree the next step. Lise says she is ready to choose."
      "The group discussed feeling." :after #("compare") :pattern "ask ?thing what she wants sami to hear")
    (Beat "detail-other" "detail-other" sami.id
      "Sami says even a successful opening now would leave the rest of the talk for another practice. A later full meeting is still a plan, not something they have already done. Lise asks him to write that distinction if they make a note. Tao agrees."
      "The group discussed other." :after #("compare") :pattern "ask ?thing about the rest of the talk")
    (Beat "now-choice" "choose-now" lise.id
      "Lise chooses one opening now. Sami agrees to leave later for his errand, and Tao clears a small place near the shelter. Lise writes her first few words on a separate cue. She says this is one attempt, not the whole practice she missed. Sami asks her to begin when ready."
      "Lise chose one opening and Sami accepted a later start." :after #("compare") :group "time" :reveal #(#(cue street.id)) :pattern "choose one opening now with ?thing")
    (Beat "now-practice" "practice-now" lise.id
      "Lise says her opening once, then stops when she loses a word. Sami asks whether she wants the word or a moment to find it herself. She asks for a moment and finds it. Tao says the opening is clearer the second time. Sami listens rather than giving the talk for her."
      "Lise practiced one opening and found a missing word herself." :after #("now-choice") :pattern "practice the opening with ?thing")
    (Beat "now-end" "finish-now" sami.id
      "Sami leaves for Acorn Row later than he planned. Lise keeps the cue and can show Tao the opening she practiced. She says the missed meeting still mattered, but this was a useful first try. The rest of the talk remains for another practice."
      "Lise practiced one opening, and Sami left later." :after #("now-practice") :reveal #(#(cue lise.id) #(sami.id departure.id)) :pattern "finish the short practice with ?thing")
    (Beat "later-choice" "choose-later" lise.id
      "Lise chooses a longer practice tomorrow. Sami writes ‘four tomorrow, Elm Turn Shelter’ on a separate card with his own pencil. Tao asks him to add ‘tell Lise before four if delayed.’ Sami does so and sets a separate reminder for himself. Lise will wait until tomorrow, but the new plan is specific."
      "Sami wrote a time, place, and plan for a delay." :after #("compare") :group "time" :reveal #(#(card street.id) #(note sami.id)) :pattern "choose the longer practice with ?thing")
    (Beat "later-check" "check-later" tao.id
      "Tao reads the card: four tomorrow at the shelter, with Sami to tell Lise before four if he knows he is delayed. Lise asks whether they have practiced today. ‘No,’ Sami says. He shows his reminder and gives her the time card. She accepts the plan while keeping the missed meeting distinct from the future practice."
      "The time and delay plan were checked; no practice happened today." :after #("later-choice") :reveal #(#(card lise.id)) :pattern "check the new time with ?thing")
    (Beat "later-end" "finish-later" sami.id
      "Lise keeps the time card. Sami keeps his reminder and leaves for Acorn Row now. Lise has yet to practice her opening, but knows when and where Sami agreed to meet and when he will tell her if he is late."
      "The new practice is planned, not yet completed." :after #("later-check") :reveal #(#(sami.id departure.id)) :pattern "finish the new meeting plan with ?thing"))
  :rooms [street.id shelter.id departure.id] :cast {sami.id street.id lise.id street.id tao.id street.id}
  :props {pencil.id sami.id cue None card None note None}
  :local {cue (Entity "item" "Lise's opening cue" #("opening cue" "cue") "A small cue for one practiced opening.") card (Entity "item" "the new meeting card" #("meeting card" "card") "A card naming four tomorrow at Elm Turn Shelter and Sami's delay plan.") note (Entity "item" "Sami's reminder" #("reminder") "Sami's separate reminder to meet Lise and tell her before four if delayed.")}
  :fixtures [pencil.id cue card note] :aliases {sami.id #("sami") lise.id #("lise") tao.id #("tao")}
  :answers {"what happened to the meeting" missed "what did lise choose" outcome "where is the opening cue" (fn [w] (at-item w cue)) "where is the meeting card" (fn [w] (at-item w card)) "where is sami's reminder" (fn [w] (at-item w note))} :village village))
(defclass MissedMeeting [story-type]
 (defn description [self item]
  (if (= item card)
   (if (in "later-choice" self.story) "The card says four tomorrow at Elm Turn Shelter, and Sami will tell Lise before four if he knows he is delayed." (.description (super) item))
   (.description (super) item))))
(setv story-type MissedMeeting)
(setv walkthroughs {"now-end" #("ask sami about the meeting" "ask lise about waiting" "ask tao about the plans" "choose one opening now with lise" "practice the opening with lise" "finish the short practice with sami") "later-end" #("ask sami about the meeting" "ask lise about waiting" "ask tao about the plans" "choose the longer practice with lise" "check the new time with tao" "finish the new meeting plan with sami")})
(setv optional-walkthroughs {"later-end" #("ask sami about the meeting" "ask lise about waiting" "ask tao about the plans" "ask sami about the promise" "ask lise how long she waited" "ask lise about the talk" "ask sami about the errand" "ask tao about tomorrow at four" "ask lise about another delay" "ask sami about the time card" "ask lise about one opening" "ask lise about the longer practice" "ask tao how sami can listen" "ask lise what would help now" "ask tao about the shelter" "ask sami about his reminder" "ask lise what each plan gives" "ask lise what she wants sami to hear" "ask sami about the rest of the talk" "choose the longer practice with lise" "check the new time with tao" "finish the new meeting plan with sami")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
