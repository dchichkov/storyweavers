"The Caller Can Change"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      rin (village.fact "rin-dan") moss (village.one rin.id "parent") home (village.one rin.id "home")
      ray (village.fact "ray-soto") mina (village.fact "mina-soto") red (village.one home.id "street")
      acorn (village.fact "acorn-row") turn-card "rain-game-turn-card")
(assert (= 5 (get rin.fields "age")))
(assert (= "pupil" (get rin.fields "role")))
(assert (in rin.id (moss.targets "child")))
(assert (in mina.id (ray.targets "parent")))
(assert (in acorn.id (red.targets "joins")))
(defn role-answer [w]
  (cond (in "finish-keep" w.story) "Rin kept the caller card and Ray followed with a pause after each word." (in "finish-swap" w.story) "Ray took the caller card by agreement and Rin followed." (in "choose-swap" w.story) "Rin asked Ray to call, and Ray accepted the turn card." (in "choose-keep" w.story) "Rin kept calling and agreed to wait for Ray." (in "choose-rin" w.story) "Rin chose to call in the first practice; Ray agreed to follow." True "The children have not chosen the first plan."))
(defn practice-answer [w]
  (cond (in "try-first" w.story) "Ray asked to wait during the first plan; Rin stopped before the next word." True "The first plan has not yet been tried."))
(defn change-answer [w]
  (cond (in "ask-change" w.story) "Rin may keep calling or ask Ray to take the caller role." True "The children have not discussed changing roles."))
(defn stop-answer [w]
  (cond (in "ask-wait" w.story) "Wait pauses the next call without restarting the whole sequence." True "The children have not explained the wait word."))

(setv story-type
 (connected-story "The Caller Can Change" red.id
 "On Red Sill, Rin and Ray are making a rain game with three spoken words: tap, step and still. Rin wants to call first, and Ray will follow. Moss will watch a trial and help them check whether they want to keep those roles or make a new agreement."
 "Try Rin’s first plan, then keep or change the caller for one round."
 {"finish-keep" #("finish-keep" "Rin keeps calling, with longer pauses for Ray.") "finish-swap" #("finish-swap" "Ray takes the caller card and Rin follows.")}
 #(
  (Beat "ask-rin" "ask-rin" rin.id
   "Rin is on Red Sill with Ray and a small card showing three marks. ‘We can play the rain game,’ they say. ‘One person calls tap, step and still. The other follows the words.’ Rin wants to be the caller first. Ray is happy to try following, but asks how they will know when a turn is finished. Moss offers to watch while the children test the first plan."
   "Rin wants to call the first rain game while Ray follows." :pattern "ask ?thing about the game")
  (Beat "ask-ray" "ask-ray" ray.id
   "Ray points to the three marks. ‘I can tap my hand, take a step and then stand still,’ he says. ‘Please leave a little space between the words so I can finish one before the next.’ Rin tries saying the words slowly. Moss asks whether Ray can say wait if he needs more time. ‘Yes,’ Rin says. Ray agrees to use that word rather than hurry through the sequence."
   "Ray wants time between calls and can say wait." :pattern "ask ?thing about following" :after #("ask-rin"))
  (Beat "check-space" "check-space" moss.id
   "Moss checks the public path beside the table. The children can make a small step without blocking the way. Rin puts the card at one side instead of in the walking strip. Ray tries one step and returns to his place. A person can pass without coming between them. Moss says the game can pause for a passer, and neither child needs to finish a word while the path is in use."
   "Moss checked a clear place for a small step and a pause for passers." :pattern "check the space with ?thing" :after #("ask-ray"))
  (Beat "choose-rin" "choose-rin" rin.id
   "Rin chooses to call first and picks up the small turn card. Ray agrees to follow the three words. Moss says this is a first plan, not a rule that must last the whole visit. ‘After the practice, ask each other if you want the same jobs,’ they say. This early choice makes Rin the caller for the trial and gives Ray the first following turn. The card marks who is calling rather than who comes first."
   "Rin chose the caller role for the first practice; Ray will follow." :pattern "choose rin as caller with ?thing" :after #("check-space") :reveal #(#(turn-card rin.id)))
  (Beat "try-first" "try-first" ray.id
   "Rin calls tap. Ray taps his hand. Rin calls step while Ray is still looking at his feet; he says wait. Rin stops and looks at the card. Ray takes the step, then says ready. Rin calls still, and Ray stands still. ‘I wanted you to finish before I said the next word,’ Rin says. Moss asks both children what would help in the real round. They can keep the first jobs with a longer pause or agree to swap."
   "The first practice needed a wait; the children can keep or change the roles." :pattern "try the first plan with ?thing" :after #("choose-rin"))
  (Beat "ask-change" "ask-change" rin.id
   "Rin looks at the turn card. ‘I liked calling, but I also want to try the steps,’ they say. Ray says he can call if Rin wants to follow, or he can follow again if Rin prefers. Moss does not decide for them. Rin asks to see one call in each role before choosing the real round. The first plan is still in place while they talk; the card stays with Rin until a change is agreed."
   "Rin may keep calling or ask Ray to take the caller role." :pattern "ask ?thing about changing jobs" :after #("try-first"))
  (Beat "ask-hand" "ask-hand" ray.id
   "Ray asks Rin whether he can use a raised hand as well as the word wait. Rin says yes and practices stopping after seeing his hand. Moss asks if Rin saw it from the chosen place. ‘Yes, when he holds it above the card,’ they say. Ray lowers his hand and says ready. The extra signal helps Ray ask for time without changing the three words of the game. Neither child has yet chosen the final caller."
   "Ray and Rin practiced a raised hand for wait without changing the three calls." :pattern "ask ?thing about a raised hand" :after #("ask-change"))
  (Beat "ask-listen" "ask-listen" moss.id
   "Moss asks each child to describe the other's job. Rin says the follower needs time to finish a movement. Ray says the caller needs to listen for ready before giving the next word. Moss asks whether one job matters more. Both children shake their heads. The short review lets each child choose a role knowing what the other person needs, rather than treating the card as a prize."
   "Moss helped both children name what the other role needs." :pattern "ask ?thing to review both jobs" :after #("ask-change"))
  (Beat "choose-keep" "choose-keep" rin.id
   "Rin chooses to keep calling and asks Ray to follow again. Ray agrees if Rin waits for his ready after each word. Rin keeps the turn card and practices looking at Ray between calls. This choice keeps the first plan but changes its timing: the caller will not move to the next word until the follower is ready."
   "Rin kept the caller role and agreed to wait for Ray between words." :pattern "keep rin as caller with ?thing" :after #("ask-change") :group "final-role")
  (Beat "choose-swap" "choose-swap" rin.id
   "Rin asks Ray to call so they can follow the steps. Ray says yes and takes the turn card from Rin's hand. Moss asks Rin whether they want to hear the words slowly. ‘Yes, and I can say wait,’ Rin replies. This is a real change to the first plan: Ray becomes caller, Rin becomes follower, and the card changes hands by agreement."
   "Rin changed the plan; Ray accepted the caller card and Rin will follow." :pattern "change the caller with ?thing" :after #("ask-change") :group "final-role" :reveal #(#(turn-card ray.id)))
  (Beat "play-keep" "play-keep" ray.id
   "Rin calls tap and waits while Ray taps his hand. Ray says ready. Rin calls step, waits for both feet to settle, and hears ready again. At still, Ray stands without moving until Rin says the round is done. Moss counts three completed words. The slower pauses let Rin keep the calling role while Ray has time to finish each movement."
   "Rin called all three words and waited for Ray after each." :pattern "play with rin calling and ?thing" :after #("choose-keep"))
  (Beat "play-swap" "play-swap" ray.id
   "Ray holds the card and calls tap. Rin taps, then says ready. Ray calls step; Rin takes one step and says wait before standing still. Ray waits. Rin says ready, and Ray calls still. Moss counts three completed words. Rin got the following turn they asked for, and Ray practiced calling without taking the card before Rin offered it."
   "Ray called all three words and waited when Rin asked." :pattern "play with ray calling and ?thing" :after #("choose-swap"))
  (Beat "finish-keep" "finish-keep" moss.id
   "Moss writes RIN CALLS, RAY FOLLOWS on the back of the turn card for the next round. Rin keeps it and asks Ray if he wants the same roles next time. Ray says they can decide again after a rest. The first plan remained in place, but the timing changed after the practice. Nobody has promised that Rin must always call."
   "Rin kept the caller card for this round; both children may choose again later." :pattern "finish the calling round with ?thing" :after #("play-keep") :group "ending")
  (Beat "finish-swap" "finish-swap" moss.id
   "Moss writes RAY CALLS, RIN FOLLOWS on the back of the turn card for the next round. Ray keeps it until the children choose again. Rin says they liked making the step, and Ray says he liked waiting for ready. The card records the changed agreement rather than the first plan. Neither child has promised to keep the new job forever."
   "Ray keeps the caller card after Rin revised the first plan." :pattern "finish the changed round with ?thing" :after #("play-swap") :group "ending")
  (Beat "ask-card" "ask-card" rin.id
   "You ask whether the turn card is a score. Rin says no. ‘It tells us who has the words,’ they say. Moss points out that the person holding it can offer it to another caller. Ray asks whether he may take it now. Rin says they want to try first, and Ray leaves it with them. The card is their scene paper, not a claim on a shop fixture or a way to count a winner."
   "Rin uses the card to show who is calling, not to keep a score." :pattern "ask ?thing about the turn card" :after #("ask-rin"))
  (Beat "ask-wait" "ask-wait" ray.id
   "You ask Ray what wait should do. He says it should stop the next call until he is ready, not make Rin start the whole sequence again. Rin practices: tap, wait. Ray finishes the tap and says ready. Rin gives the next word. Moss says the pause belongs to the player who needs it. The children can use the same agreement whichever one calls in the real round."
   "Ray and Rin practiced a pause without starting the sequence over." :pattern "ask ?thing what wait means" :after #("ask-ray"))
  (Beat "ask-caller" "ask-caller" moss.id
   "Moss asks you to try calling while watching whether both feet are still moving. It is easy to say the next word before looking. You pause after a practice step and wait for ready. Rin says that gives them time to find the place on the card. Moss explains that a caller has two jobs: offer one word, then listen. Both children can try those jobs before deciding who wants them for the real round."
   "Moss showed that a caller must listen as well as give a word." :pattern "ask ?thing about calling" :after #("try-first"))
  (Beat "ask-follower" "ask-follower" rin.id
   "Rin tries following one practice word while Ray holds the card but does not take the calling job yet. Ray says tap once, with Rin's permission, and Rin taps. ‘I can look at you or my feet,’ Rin says. Moss asks Ray to wait until Rin looks up for the next word. They do not count the trial as a finished round or change the card's holder."
   "Rin tried one following action while the first agreement remained in place." :pattern "ask ?thing to try following" :after #("try-first"))
  (Beat "ask-swap" "ask-swap" ray.id
   "You ask Ray what he would say if Rin wants him to call. ‘I can say yes and take the card. If I need a moment, I can say wait before I take it,’ he says. Rin practices offering the card without letting go until Ray has it. They return it to Rin because the real choice has not yet been made. The handoff is a shared agreement, not a grab for a turn."
   "Ray practiced accepting the caller card only after Rin offers it." :pattern "ask ?thing about taking the card" :after #("ask-change"))
  (Beat "ask-words" "ask-words" moss.id
   "Moss points to the card's three marks and asks the children to name them in order. Rin says tap, step, still. Ray repeats the words and points to the matching marks. ‘We can change a word if both players agree, but let's keep these for one round so the card means the same thing to both of you,’ Moss says. They leave the card with Rin while the caller choice remains open."
   "Moss checked the shared order: tap, step, still." :pattern "ask ?thing about the three words" :after #("ask-change"))
  (Beat "ask-passer" "ask-passer" moss.id
   "You walk past the game place as a visitor. Moss says pause, and both children stop where they are. Ray asks whether the half-finished step counts. Moss says they can finish it after the path is clear, then decide together before the next word. Rin keeps the card rather than putting it in the path. The pause for a passer is different from the wait a follower may ask for, but both stop the next call."
   "Moss practiced pausing the game for a passer without losing the current word." :pattern "ask ?thing about a passer" :after #("check-space"))
  (Beat "ask-next" "ask-next" rin.id
   "You ask Rin whether the person who follows must call next time. ‘We can ask again,’ they say. Ray agrees: he may want to follow twice, or call after a rest. Moss offers to keep the card where both children can reach it between rounds. Today's choice decides one game, not every game. Rin turns the card over so there is room to write the final agreement after they choose."
   "Rin and Ray may choose their roles again after this round." :pattern "ask ?thing about the next round" :after #("ask-change")))
 :rooms [red.id acorn.id]
 :cast {rin.id red.id ray.id red.id moss.id red.id}
 :props {turn-card red.id}
 :local {turn-card (Entity "feature" "the turn card" #("turn card") "The card stays with the person calling the three words.")}
 :fixtures [turn-card]
 :aliases {rin.id #("rin") ray.id #("ray") moss.id #("moss")}
 :answers {"role" role-answer "practice" practice-answer "change" change-answer "stop" stop-answer}
 :village village))
(setv entry-room red.id anchor-facts #("rin-dan" "moss-dan" "maplefold-23-red-sill" "ray-soto" "mina-soto" "red-sill" "acorn-row")
 walkthroughs {"finish-keep" #("ask rin about the game" "ask ray about following" "check the space with moss" "choose rin as caller with rin" "try the first plan with ray" "ask rin about changing jobs" "keep rin as caller with rin" "play with rin calling and ray" "finish the calling round with moss") "finish-swap" #("ask rin about the game" "ask ray about following" "check the space with moss" "choose rin as caller with rin" "try the first plan with ray" "ask rin about changing jobs" "change the caller with rin" "play with ray calling and ray" "finish the changed round with moss")})
(setv optional-walkthroughs {"finish-swap" #("ask rin about the game" "ask rin about the turn card" "ask ray about following" "ask ray what wait means" "check the space with moss" "ask moss about a passer" "choose rin as caller with rin" "try the first plan with ray" "ask moss about calling" "ask rin to try following" "ask rin about changing jobs" "ask ray about taking the card" "ask moss about the three words" "ask rin about the next round" "ask ray about a raised hand" "ask moss to review both jobs" "change the caller with rin" "play with ray calling and ray" "finish the changed round with moss")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
