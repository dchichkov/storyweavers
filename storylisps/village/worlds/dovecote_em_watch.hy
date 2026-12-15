"A timed practice helps a story fit its turn."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) em (village.fact "em-daw") watch (village.fact "em-daw-watch") ivo (village.fact "ivo-daw") cora (village.fact "cora-yu") home (village.one em.id "home") street (village.one home.id "street") long "watch-long-story-card" short "watch-short-story-card" cue "watch-pause-cue")
(assert (= (watch.one "owner") em.id))
(assert (watch.allowed? "lend" em.id))
(assert (not (watch.allowed? "take" ivo.id)))
(assert (in ivo.id (em.targets "child")))
(assert (= (get watch.fields "use") "time"))
(setv entry-room street.id anchor-facts #("em-daw-watch" "em-daw" "ivo-daw" "cora-yu" "dovecote-23-church-spinney" "church-spinney"))
(defn result [w] (cond (in "long-end" w.story) "Ivo and Cora chose the longer story. The practice took fifty seconds, leaving ten seconds of the minute." (in "short-end" w.story) "Ivo and Cora chose the shorter story. The practice took thirty seconds, leaving half the minute for a pause." True "Ivo and Cora have not chosen a story for their minute."))
(defn test-answer [w] (if (in "tested-short" w.story) "On these practices, the longer story took fifty seconds and the shorter story thirty. The results do not promise identical times on every telling." "The two versions have not both been timed."))
(setv story-type
 (connected-story "A Minute for a Story" street.id
  "Ivo and Cora have one minute together to tell a small story at a gathering. Ivo wants the line about a bird; Cora wants time to pause so the listeners can follow. Em has their own watch and offers to time a practice of each version. The longer version keeps the bird line and leaves less of the minute; the shorter version makes more room to pause."
  "Time both practices and choose how to use the minute."
  {"long-end" #("long-story" "The bird line stayed in the longer story.") "short-end" #("short-story" "A shorter story left room for a pause.")}
  #((Beat "heard" "ask-minute" em.id
      "Em holds their own watch. ‘You have one minute for this turn. I can time two practices, but a practice only tells us how long that telling took.’ Ivo offers a longer version with a bird line. Cora offers a shorter one with room to pause. Em keeps the watch; neither child takes it without asking."
      "Em offered to time two practices with their own watch." :pattern "ask ?thing about the minute")
    (Beat "heard-ivo" "ask-story" ivo.id
      "Ivo says the story is about a boat reaching a bank. He likes the line where a bird lands beside it. Cora says she likes the bird too, but worries they will rush the ending. They agree to try both versions aloud and compare the results before choosing."
      "Ivo wants the bird line and Cora wants an unhurried ending." :after #("heard") :pattern "ask ?thing about the story")
    (Beat "tested-long" "time-long" em.id
      "Ivo and Cora tell the longer version together. Em starts the watch when they begin and stops it at the end: fifty seconds. The bird line is there. Ivo is pleased it fits this practice; Cora points out that only ten seconds remain in the minute. They have not yet timed the shorter version."
      "The longer practice took fifty seconds." :after #("heard-ivo") :reveal #(#(long street.id)) :pattern "time the longer story with ?thing")
    (Beat "tested-short" "time-short" em.id
      "The two tell the shorter version. They leave out the bird line and end with the boat at the bank. Em measures thirty seconds. Cora says that leaves thirty seconds of the minute for a pause or slower words. Em reminds them that another telling may take a different time; these are the two practices they actually made."
      "The shorter practice took thirty seconds." :after #("tested-long") :reveal #(#(short street.id)) :pattern "time the shorter story with ?thing")
    (Beat "detail-watch" "detail-watch" em.id
      "Em says the watch is theirs and they use it to tell time. They may lend it, but Ivo and Cora do not need to take it for the practice. Em will start and stop it for each complete telling. The watch goes back on Em’s wrist after they finish."
      "The group discussed watch." :after #("tested-short") :pattern "ask ?thing about the watch")
    (Beat "detail-minute" "detail-minute" cora.id
      "Cora says sixty seconds make a minute. A practice that takes fifty seconds leaves ten in that minute; one that takes thirty leaves thirty. She asks Em to write the practice times so they can compare rather than guess which version leaves more room."
      "The group discussed minute." :after #("tested-short") :pattern "ask ?thing how long a minute lasts")
    (Beat "detail-bird" "detail-bird" ivo.id
      "Ivo likes the moment a bird lands beside the boat. He thinks it makes the bank feel like a place, not just an ending. Cora likes it too but wants a pause the listeners can hear. Ivo says he can give up the bird for this telling if they agree to save it for another."
      "The group discussed bird." :after #("tested-short") :pattern "ask ?thing about the bird line")
    (Beat "detail-ending" "detail-ending" cora.id
      "Cora wants the final words to land after Ivo finishes his line. If they speak over one another, the audience may miss the boat reaching the bank. A cue can remind them who speaks next. She does not want the cue to be mistaken for a promise about the exact time."
      "The group discussed ending." :after #("tested-short") :pattern "ask ?thing about the ending")
    (Beat "detail-fifty" "detail-fifty" em.id
      "Em points to the longer practice result. Fifty seconds out of sixty leaves ten. That is enough for this practice, but a longer pause or slower line could use some of the remaining time. Ivo says they can keep the bird if both speakers watch their pace."
      "The group discussed fifty." :after #("tested-short") :pattern "ask ?thing about fifty seconds")
    (Beat "detail-thirty" "detail-thirty" em.id
      "Em points to the shorter practice result. Thirty seconds leaves thirty in the minute. Cora says that room could allow a clear pause and slower words, but she does not need to fill all of it. Em agrees that unused time is still time they have chosen to leave."
      "The group discussed thirty." :after #("tested-short") :pattern "ask ?thing about thirty seconds")
    (Beat "detail-different" "detail-different" ivo.id
      "Ivo says a person might laugh, pause, or forget a word while speaking. Em says the watch measured these two practices, not every future telling. Cora asks that each card say “in practice” beside the number. They will not call either number a guarantee."
      "The group discussed different." :after #("tested-short") :pattern "ask ?thing why a telling changes")
    (Beat "detail-cue" "detail-cue" cora.id
      "Cora shows a small paper cue for the end of the story. In the long version it can remind her to wait for the bird line before speaking. In the short version it can mark a quiet pause after the boat reaches the bank. The cue does not control the watch."
      "The group discussed cue." :after #("tested-short") :pattern "ask ?thing about the cue")
    (Beat "detail-turn" "detail-turn" ivo.id
      "Ivo gives the first words of the story, then Cora says the ending. He wants her to be able to hear when his part finishes. She asks him to look at her before the handoff. They try that look once without measuring it, then leave the full ending for their chosen version."
      "The group discussed turn." :after #("tested-short") :pattern "ask ?thing about taking turns")
    (Beat "detail-listen" "detail-listen" cora.id
      "Cora wants listeners to have a moment to picture the boat before the final words. Ivo says the bird line also gives them something to picture. They cannot know exactly what each listener will hear, so they work on a clear handoff and a pace they can practice together."
      "The group discussed listen." :after #("tested-short") :pattern "ask ?thing about the listeners")
    (Beat "detail-short" "detail-short" ivo.id
      "Ivo says leaving the bird out of the short version would disappoint him a little. Cora suggests saving that line on the longer card for another telling. He agrees the shorter version still has the boat and bank, and says he can choose it if the pause matters more today."
      "The group discussed short." :after #("tested-short") :pattern "ask ?thing about leaving out the bird")
    (Beat "detail-long" "detail-long" cora.id
      "Cora says she would be happy to keep the bird if they can speak clearly. The fifty-second practice fits, with ten seconds left. She asks Ivo to remember their handoff instead of racing to finish. Ivo agrees to use a cue and not claim they have timed the live telling yet."
      "The group discussed long." :after #("tested-short") :pattern "ask ?thing about keeping the bird")
    (Beat "detail-score" "detail-score" em.id
      "Em says this is not a race. The time check helps them see what fits and what each version leaves room for. Ivo and Cora can choose the longer version for its detail or the shorter one for its pause. Em will not choose a winner by the number on the watch."
      "The group discussed score." :after #("tested-short") :pattern "ask ?thing whether faster wins")
    (Beat "detail-cards" "detail-cards" ivo.id
      "Ivo puts the long and short cards apart. One includes the bird line and records the fifty-second practice; the other ends at the bank and records thirty seconds. He asks Cora to point to the card they choose before they rehearse, so they do not mix the two endings."
      "The group discussed cards." :after #("tested-short") :pattern "ask ?thing about the story cards")
    (Beat "detail-choice" "detail-choice" cora.id
      "Cora says the longer story keeps the bird but leaves less spare time. The shorter story gives more room for a pause but loses that line today. Ivo repeats the two costs. Em asks them to agree on one version rather than promising to do both within the same minute."
      "The group discussed choice." :after #("tested-short") :pattern "ask ?thing what each version costs")
    (Beat "detail-later" "detail-later" ivo.id
      "Ivo would like to tell the bird version another day if they choose the short one now. Cora agrees that a later gathering could have a different time limit. Em says to time or plan for that occasion separately; today’s practice cannot tell them how long every future telling will take."
      "The group discussed later." :after #("tested-short") :pattern "ask ?thing about another telling")
    (Beat "long-choice" "choose-long" ivo.id
      "Ivo chooses the longer version and Cora agrees. The bird stays in their story; they accept that the measured practice left only ten seconds. Cora asks for a small cue at the ending so they remember not to rush. Em writes ‘fifty seconds in practice’ on the card, not a promise about every performance."
      "The longer version keeps the bird line with less spare time." :after #("tested-short") :group "version" :reveal #(#(cue street.id)) :pattern "choose the longer story with ?thing")
    (Beat "long-test" "rehearse-long" cora.id
      "Cora points to the ending cue. Ivo gives the bird line, then waits for Cora to say the final words about the boat reaching the bank. They practice the handoff without starting another timed run. ‘That pause is part of how we tell it,’ Cora says. They will watch their pace at the gathering."
      "The pair practiced a clear handoff at the ending." :after #("long-choice") :pattern "rehearse the longer ending with ?thing")
    (Beat "long-end" "finish-long" em.id
      "Em gives Ivo the longer story card and returns the watch to their own wrist. The bird line remains; the fifty-second practice left ten seconds, so the pair will need to pay attention to pace. Cora keeps the ending cue. They have a chosen version rather than an invented guarantee about the live telling."
      "The longer version was chosen with its smaller time margin." :after #("long-test") :reveal #(#(long ivo.id) #(cue cora.id)) :pattern "finish the longer story with ?thing")
    (Beat "short-choice" "choose-short" ivo.id
      "Ivo agrees to the shorter version after Cora asks for more room to pause. The bird line is left for another telling. Em writes ‘thirty seconds in practice’ on the card, and Cora sets a pause cue beside the ending. The extra room can help them speak slowly, but is not a promise of a fixed live time."
      "The shorter version gives up the bird line for more time." :after #("tested-short") :group "version" :reveal #(#(cue street.id)) :pattern "choose the shorter story with ?thing")
    (Beat "short-test" "rehearse-short" cora.id
      "Cora points to the pause cue after the boat reaches the bank. Ivo waits before she speaks the final words. They try the ending again, leaving a quiet space rather than filling it with the bird line. Em says the cue reminds them to pause; the earlier timing was still only a practice."
      "The pair practiced a quiet pause at the ending." :after #("short-choice") :pattern "rehearse the shorter ending with ?thing")
    (Beat "short-end" "finish-short" em.id
      "Em gives Ivo the shorter story card and returns the watch to their own wrist. Cora keeps the pause cue. The bird line is saved for another telling, while this practice left thirty seconds in the minute. Both speakers can use that room without claiming the next telling will take exactly the same time."
      "The shorter version was chosen with a larger time margin." :after #("short-test") :reveal #(#(short ivo.id) #(cue cora.id)) :pattern "finish the shorter story with ?thing"))
  :rooms [street.id] :cast {em.id street.id ivo.id street.id cora.id street.id}
  :props {watch.id em.id long None short None cue None}
  :local {long (Entity "item" "the longer story card" #("long card") "A card with the bird line and a fifty-second practice result.") short (Entity "item" "the shorter story card" #("short card") "A card without the bird line and a thirty-second practice result.") cue (Entity "item" "the ending pause cue" #("pause cue" "cue") "A small cue marking where the speakers pause at the ending.")}
  :fixtures [watch.id long short cue] :aliases {em.id #("em") ivo.id #("ivo") cora.id #("cora")}
  :answers {"which story did they choose" result "how long did the practices take" test-answer "where is em's watch" (fn [w] (at-item w watch.id)) "where is the pause cue" (fn [w] (at-item w cue))} :village village))
(defclass WatchPractice [story-type]
 (defn description [self item]
  (if (= item cue)
   (cond (in "long-choice" self.story) "The cue marks Cora's handoff after the bird line." (in "short-choice" self.story) "The cue marks a quiet pause after the boat reaches the bank." True (.description (super) item))
   (.description (super) item))))
(setv story-type WatchPractice)
(setv walkthroughs {"long-end" #("ask em about the minute" "ask ivo about the story" "time the longer story with em" "time the shorter story with em" "choose the longer story with ivo" "rehearse the longer ending with cora" "finish the longer story with em") "short-end" #("ask em about the minute" "ask ivo about the story" "time the longer story with em" "time the shorter story with em" "choose the shorter story with ivo" "rehearse the shorter ending with cora" "finish the shorter story with em")})
(setv optional-walkthroughs {"short-end" #("ask em about the minute" "ask ivo about the story" "time the longer story with em" "time the shorter story with em" "ask em about the watch" "ask cora how long a minute lasts" "ask ivo about the bird line" "ask cora about the ending" "ask em about fifty seconds" "ask em about thirty seconds" "ask ivo why a telling changes" "ask cora about the cue" "ask ivo about taking turns" "ask cora about the listeners" "ask ivo about leaving out the bird" "ask cora about keeping the bird" "ask em whether faster wins" "ask ivo about the story cards" "ask cora what each version costs" "ask ivo about another telling" "choose the shorter story with ivo" "rehearse the shorter ending with cora" "finish the shorter story with em")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
