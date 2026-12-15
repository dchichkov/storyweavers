"A counted walk on Pond Walk with a choice about company."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) walk (v.fact "pond-walk") green (v.fact "bell-green") nettle (v.fact "nettle-end")
 safa (v.fact "safa-ames") zaki (v.fact "zaki-ames") home (v.fact "coppermead-25-pond-walk")
 doormat (v.fact "coppermead-25-pond-walk-doormat") cup (v.fact "zaki-ames-measuring-cup") notebook (v.fact "safa-ames-notebook")
 hut (v.fact "pond-watch-hut") route (v.fact "pond-watch-hut-kit-route-card")
 steps (v.fact "pond-watch-hut-reed-steps") marker (v.fact "pond-watch-hut-reed-steps-location-marker")
 bench (v.fact "pond-watch-hut-log-bench") brush (v.fact "pond-watch-hut-log-bench-bench-brush")
 cards "pond-stops-cards" chalk "pond-stops-chalk" strip "pond-stops-strip" seat "pond-stops-seat" sign "pond-stops-sign")
(assert (in green.id (walk.targets "joins"))) (assert (in nettle.id (walk.targets "joins")))
(assert (= (home.one "street") walk.id)) (assert (= (safa.one "parent") zaki.id))
(assert (= (doormat.one "owner") home.id)) (assert (not (doormat.allowed? "shift" "ren-tan")))
(assert (= (cup.one "owner") zaki.id)) (assert (cup.allowed? "shift" zaki.id)) (assert (not (cup.allowed? "take" safa.id)))
(assert (= (notebook.one "owner") safa.id)) (assert (not (notebook.allowed? "take" zaki.id)))
(assert (= (v.initial-placement notebook.id) #(home.id "desk")))
(assert (= (get hut.fields "access") "public"))
(for [item [route marker brush]] (assert (= (item.one "owner") hut.id)))

(defn walk-answer [w]
 (cond (in "walk-with-calls" w.story) "Safa and Zaki take a shared counted walk, calling a stop before either changes pace."
       (in "make-place-cards" w.story) "Safa makes place cards for a later shared walk; the next walker may choose where to pause."
       (in "walk-quietly" w.story) "Safa takes the short quiet walk beside Zaki, choosing each stop without counting aloud."
       True "Safa has not chosen the final walk."))
(defn choice-answer [w]
 (cond (in "choose-shared" w.story) "Safa chose a shared game in which both walkers get a turn to call a stop."
       (in "choose-quiet" w.story) "Safa chose a quiet walk first, without asking anyone to count aloud."
       True "Safa has not chosen a shared game or a quiet walk."))
(defn route-answer [w]
 (if (in "compare-stops" w.story) "The connected streets offer a turn toward Bell Green; the dry top of Reed Steps and Log Bench are different stopping places." "The possible stopping places have not yet been compared."))
(setv story-type
 (connected-story "A Stop Each on Pond Walk" walk.id
  (+ "Safa wants to walk from " (get home.fields "address") " toward Bell Green, but she keeps changing how many steps should come before a stop. Zaki follows her first count and then misses the next one. ‘I thought I had to keep up,’ he says. Safa is not sure whether she wants a game with another person's count or a quiet walk where nobody counts aloud. They decide to choose before making the first mark on the path.")
  "Help Safa choose a way to walk, test the stopping places, and keep the public path clear."
  {"walk-with-calls" #("one-stop-each" "Safa calls the first stop and Zaki calls the next. Each waits until the other has stopped before setting off again. A passerby is waved through without becoming part of their count.")
   "make-place-cards" #("places-for-a-later-walk" "Safa puts the two place cards into her notebook. The next walker can choose the bench or top step before they begin, instead of discovering halfway through that they wanted different stops.")
   "walk-quietly" #("a-walk-without-counting" "Safa stops beside the marker and looks toward the reeds. Zaki stops too, without asking for a number. When she is ready she turns back, and he follows her pace.")}
  #((Beat "ask-safa" "ask-about-counting" safa.id
     "‘Sometimes I want three steps, then I see something and want to stop at two,’ Safa says. Zaki says he thought the first number was a rule that could not change. Safa shakes her head. ‘It can change. I just need to tell you before you walk past me.’ They agree that a stop is not a mistake and that a passerby may need the path whether or not their count is finished."
     "Safa wants to be able to change a count and tell Zaki before either walks on." :pattern "ask ?thing about counting")
    (Beat "check-door" "check-home-door" doormat.id
     "The doormat belongs at Safa and Zaki's home. It stays in place and the visitor waits on the public path. Zaki checks that the door opens freely while Safa puts a separate card to the side. ‘We need a place to begin without standing on the mat or blocking the door,’ he says. Safa steps beside the path and waits for someone carrying a bag to pass before taking her first practice step."
     "The home mat and doorway remain clear; Safa starts from the side of the public path." :after #("ask-safa") :pattern "check the home door by ?thing")
    (Beat "ask-zaki" "ask-about-stopping" zaki.id
     (+ "Zaki points along " walk.name ". ‘Pond Walk joins Bell Green and Nettle End. We can choose a short part of the route, not promise to walk both ways.’ Safa asks if he will count with her. ‘If you want a shared game, yes. If you want to look quietly, I can walk beside you without calling numbers.’ He asks her to choose which kind of walk they will prepare first.")
     "Zaki offers a shared counted game or a quiet walk on a short part of the connected streets." :after #("check-door") :pattern "ask ?thing about stopping")
    (Beat "choose-shared" "choose-shared-counting" safa.id
     "Safa chooses a shared count. ‘I want you to have a turn too,’ she tells Zaki. He suggests that each walker call a stop before the other reaches it. Safa agrees to try, with permission to pause the game for anyone using the path. They set aside the quiet-walk plan for this round; later they can make cards for another shared walk or take the one they practice now."
     "Safa chooses shared counting and gives Zaki a turn to call a stop." :after #("ask-zaki") :group "first-choice" :pattern "choose shared counting with ?thing")
    (Beat "choose-quiet" "choose-a-quiet-walk" safa.id
     "Safa chooses to walk quietly first. ‘I want to look, and I don't want to miss the reeds because I am counting,’ she says. Zaki agrees not to call a number. He will stop when she raises her hand and wait for her to choose the next step. They set aside the shared counting game for this round, keeping the path open for other walkers."
     "Safa chooses a quiet walk and a raised hand to ask Zaki to stop." :after #("ask-zaki") :group "first-choice" :pattern "choose a quiet walk with ?thing")
    (Beat "check-notebook" "ask-about-notebook" safa.id
     (+ "Safa brought her " (notebook.attribute "hue" "spring-morning") " notebook from the desk at home. It belongs to her. Zaki asks before turning a page; Safa opens it to a blank one herself. ‘I can draw where we stop,’ she says, ‘but you don't have to put numbers on it for me.’ She keeps the notebook in her bag and offers a separate scrap for any marks they decide to leave outside.")
     "Safa controls her notebook and offers a separate scrap for public marks." :after #("ask-zaki") :pattern "ask ?thing about the notebook")
    (Beat "check-cup" "ask-about-cup" zaki.id
     (+ "Zaki's " (cup.attribute "hue" "spring-morning") " measuring cup hangs at his home and belongs to him. Safa asks whether it could mark a stop. Zaki says he needs it for measuring and will not leave it in the public path. He offers a separate paper card instead. Safa agrees that a stop should not require moving a tool from its proper place or making someone step around it.")
     "Zaki keeps his personal measuring cup at home and offers a separate paper card." :after #("ask-zaki") :pattern "ask ?thing about the cup")
    (Beat "read-route" "read-hut-route" route.id
     (+ "At the public Pond Watch Hut the " (route.attribute "hue" "spring-morning") " route card shows Log Bench and Reed Steps. It belongs to the hut and remains on its hook. Safa points to the bench and then the steps. ‘Two places, not two numbers,’ she says. Zaki agrees that a place can end a turn even if they have not reached the number of steps they expected. They leave the card for other visitors.")
     "The hut's route card names the bench and steps as possible stopping places." :after #("ask-zaki") :pattern "read ?thing")
    (Beat "check-bench" "check-bench-place" brush.id
     "At Log Bench, the hut's bench brush rests on its shelf. Safa does not take it. Zaki sits at one end while Safa stands beside the clear floor. A visitor can still use the other end. ‘A stop here could be a rest,’ Zaki says. Safa asks whether they have to sit. He says no: either can stand, sit, or say they are ready to move. The brush stays where visitors expect it."
     "Log Bench offers a rest without requiring either walker to sit." :after #("read-route") :pattern "check the bench place by ?thing")
    (Beat "check-step" "check-top-step" marker.id
     "At Reed Steps, the hut's location marker identifies the dry top tread. Safa stops level with it and looks at the reeds. Zaki points out that the lower treads are damp and not part of their game. They stand back when a visitor approaches. The marker remains on its shelf, and Safa says this stop is for looking, not for seeing who can go lower."
     "The marked dry top step is a viewing stop; the lower treads are outside the game." :after #("read-route") :pattern "check the top step by ?thing")
    (Beat "compare-stops" "compare-the-stops" safa.id
     "Safa compares the two places: the bench gives a place to rest, while the top step gives a view of the reeds. Neither needs a score. Zaki asks which she would choose if she were tired. ‘Bench,’ she says. If she wanted to look at the water, she would choose the top step. They agree to name the place before setting out and to change it if either person needs to stop sooner."
     "Safa distinguishes a bench rest from a top-step view and can change the plan sooner." :after #("check-bench" "check-step") :pattern "compare the stops with ?thing")
    (Beat "practice-calls" "practice-taking-turns" zaki.id
     "Safa calls ‘three, then stop’ before they begin. Both take three steps and stop. Zaki calls ‘two, then stop’ for the return. Safa starts a third step but hears him say stop and puts her foot down beside him. They try again more slowly. A passerby approaches, so Zaki says ‘pause’ and both move aside. The next call begins only after the path is clear and both say ready."
     "Safa and Zaki practice alternating stop calls and pausing for a passerby." :after #("choose-shared" "compare-stops") :pattern "practice taking turns with ?thing")
    (Beat "make-cards" "make-stopping-cards" safa.id
     "Safa draws a bench on one card and reeds on another. She checks them with Zaki: the bench means a rest, and the reeds mean the dry top step. They do not write a number on either card. Zaki asks who chooses first. Safa says the next walker can choose, and the other person can ask for a change. She puts the cards in a separate pocket, ready for a later shared walk."
     "Two separate cards let the next walker choose a bench rest or a top-step view." :after #("choose-shared" "compare-stops") :reveal #(#(cards green.id)) :pattern "make stopping cards with ?thing")
    (Beat "practice-quiet" "practice-the-quiet-stop" safa.id
     "Safa walks beside Zaki without a count. She raises her hand before the bench, and he stops without asking how many steps they took. After a moment she lowers her hand and starts again. Zaki follows only when he sees she is ready. They pause at the side for another visitor. Safa says the hand is a request to stop, not a signal that the whole walk is over."
     "A raised hand stops the quiet walk; lowering it and moving again begins the next part." :after #("choose-quiet" "compare-stops") :pattern "practice the quiet stop with ?thing")
    (Beat "check-neighbor" "check-path-for-others" zaki.id
     "Zaki walks the width of the public path with a folded paper held like a parcel. Safa waits at the side until he passes. They see that a card placed in the middle would make him step around it, so they keep their own marks in hand rather than leave them on the path. The street and hut belong to everyone using them; a game can pause without making a passerby responsible for its rules."
     "The walkers keep their marks in hand and pause so others can pass freely." :after #("compare-stops") :pattern "check the path for others with ?thing")
    (Beat "walk-with-calls" "begin-shared-walk" safa.id
     "Safa and Zaki choose the bench for the first stop. Safa calls the first count and waits for Zaki's ready. They stop together, then Zaki calls the return count. When another visitor approaches, both pause at the side and let the visitor pass. They do not count that interruption as a lost turn. The route card and hut brush remain in their places, and the lower steps are not part of the game."
     "Safa and Zaki alternate stop calls on a shared walk, pausing for visitors." :after #("practice-calls") :group "walk-result" :reveal #(#(safa.id bench.id) #(zaki.id bench.id)) :pattern "begin the shared walk with ?thing")
    (Beat "make-place-cards" "save-the-place-cards" safa.id
     "Safa puts the bench and reeds cards into her own notebook for a later shared walk. Zaki asks which card should be first next time. ‘The next person can choose,’ she says, ‘and we can still stop sooner.’ He agrees not to use his measuring cup or the hut's route card as a game marker. They take the separate cards with them and leave the public path clear."
     "Safa keeps two place cards in her own notebook for the next shared walk." :after #("make-cards") :group "walk-result" :reveal #(#(cards notebook.id) #(notebook.id safa.id)) :pattern "save the place cards with ?thing")
    (Beat "walk-quietly" "begin-the-quiet-walk" safa.id
     "Safa chooses the dry top step and walks beside Zaki without counting aloud. She raises a hand when she wants to stop; he stops with her. They look at the reeds, then step aside for a visitor. Safa turns back when she is ready and Zaki follows. The hut marker stays on its shelf, and neither walker goes down the damp treads. The quiet choice has given her time to look."
     "Safa and Zaki take a quiet walk to the marked top step and stop by her signal." :after #("practice-quiet") :group "walk-result" :reveal #(#(safa.id steps.id) #(zaki.id steps.id)) :pattern "begin the quiet walk with ?thing"))
  :rooms [walk.id home.id green.id nettle.id hut.id steps.id bench.id] :closed [home.id] :cast {safa.id walk.id zaki.id walk.id}
  :props {doormat.id walk.id cup.id None notebook.id walk.id route.id None marker.id None brush.id None cards None chalk None strip None seat None sign None}
  :local {cards (Entity "item" "the stopping place cards" #("place cards") "A bench and reeds show two different stopping places.") chalk (Entity "item" "the short chalk" #("chalk") "A separate piece of chalk for a temporary mark.") strip (Entity "item" "the walking strip" #("strip") "A strip for a note about a chosen stop.") seat (Entity "feature" "the waiting place" #("seat") "A place at the side of the path.") sign (Entity "feature" "the stopping sign" #("sign") "A reminder that either walker can pause.")}
  :fixtures [doormat.id cup.id notebook.id route.id marker.id brush.id cards chalk strip] :open-holders {notebook.id "in"}
  :aliases {safa.id #("safa") zaki.id #("zaki") doormat.id #("doormat") cup.id #("measuring cup") notebook.id #("notebook") route.id #("route card") marker.id #("steps marker") brush.id #("bench brush")}
  :answers {"what is the walk plan" walk-answer "what did safa choose first" choice-answer "which stopping places were compared" route-answer "where are the stopping cards" (fn [w] (at-item w cards)) "where is the hut route card" (fn [w] (at-item w route.id))}
  :village v))
(setv entry-room walk.id anchor-facts #("pond-walk" "safa-ames" "zaki-ames" "coppermead-25-pond-walk-doormat" "zaki-ames-measuring-cup" "safa-ames-notebook" "pond-watch-hut" "pond-watch-hut-kit-route-card" "pond-watch-hut-reed-steps-location-marker" "pond-watch-hut-log-bench-bench-brush"))
(setv walkthroughs {"walk-with-calls" #("Ask Safa Ames about counting." "Check the home door by 25 Pond Walk doormat." "Ask Zaki Ames about stopping." "Choose shared counting with Safa Ames." "Go to Bell Green." "Go to Pond Watch Hut." "Read Pond Watch Hut route card." "Go to Log Bench." "Check the bench place by Log Bench bench brush." "Go to Pond Watch Hut." "Go to Reed Steps." "Check the top step by Reed Steps location marker." "Go to Bell Green." "Go to Pond Walk." "Compare the stops with Safa Ames." "Practice taking turns with Zaki Ames." "Begin the shared walk with Safa Ames.")
 "make-place-cards" #("Ask Safa Ames about counting." "Check the home door by 25 Pond Walk doormat." "Ask Zaki Ames about stopping." "Choose shared counting with Safa Ames." "Go to Bell Green." "Go to Pond Watch Hut." "Read Pond Watch Hut route card." "Go to Log Bench." "Check the bench place by Log Bench bench brush." "Go to Pond Watch Hut." "Go to Reed Steps." "Check the top step by Reed Steps location marker." "Go to Bell Green." "Go to Pond Walk." "Compare the stops with Safa Ames." "Make stopping cards with Safa Ames." "Save the place cards with Safa Ames.")
 "walk-quietly" #("Ask Safa Ames about counting." "Check the home door by 25 Pond Walk doormat." "Ask Zaki Ames about stopping." "Choose a quiet walk with Safa Ames." "Go to Bell Green." "Go to Pond Watch Hut." "Read Pond Watch Hut route card." "Go to Log Bench." "Check the bench place by Log Bench bench brush." "Go to Pond Watch Hut." "Go to Reed Steps." "Check the top step by Reed Steps location marker." "Go to Bell Green." "Go to Pond Walk." "Compare the stops with Safa Ames." "Practice the quiet stop with Safa Ames." "Begin the quiet walk with Safa Ames.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
